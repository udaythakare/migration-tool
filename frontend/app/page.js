"use client";
import { Suspense, useState, useEffect, useRef } from "react";
import { useRouter, useSearchParams } from "next/navigation";
import {
  Plus,
  Folder,
  Database,
  Zap,
  Save,
  Settings,
  ChevronLeft,
  ChevronRight,
  Terminal,
  DatabaseZap,
  Layout,
  RefreshCw,
  Play,
  StopCircle,
  Search,
  Trash2,
  Maximize2,
  Minimize2,
  ChevronDown,
  ChevronUp
} from "lucide-react";
import TableMappingCard from "./TableMappingCard";
import TableMappingDetail from "./TableMappingDetail";

const LAST_PROJECT_KEY = "migration:last-project-id";
const SIDEBAR_OPEN_KEY = "migration:sidebar-open";

function HomeContent() {
  const router = useRouter();
  const searchParams = useSearchParams();

  // Navigation & Project State
  const [projects, setProjects] = useState([]);
  const [selectedProject, setSelectedProject] = useState(null);
  const [isSidebarOpen, setIsSidebarOpen] = useState(true);
  const [databases, setDatabases] = useState([]);
  const [isRefreshingDatabases, setIsRefreshingDatabases] = useState(false);
  const [isCreatingProject, setIsCreatingProject] = useState(false);
  const [newProject, setNewProject] = useState({ name: "", target_db: "" });

  // Migration State (Linked to Project)
  const [sourceMode, setSourceMode] = useState("connection");
  const [connInfo, setConnInfo] = useState({ host: "", port: 3306, user: "", password: "", database: "" });
  const [legacySchema, setLegacySchema] = useState("");
  const [sourceStructure, setSourceStructure] = useState({});
  const [sourceRelationships, setSourceRelationships] = useState({});
  const [targetStructure, setTargetStructure] = useState(null);
  const [targetSchemaSql, setTargetSchemaSql] = useState("");
  const [targetRelationships, setTargetRelationships] = useState({});
  const [targetFkTree, setTargetFkTree] = useState([]);
  const [mapping, setMapping] = useState({});
  const [mapperMode, setMapperMode] = useState("hybrid-groq");
  const [mappingInsights, setMappingInsights] = useState({});
  const [mappingSummary, setMappingSummary] = useState(null);
  const [targetColumnDefaults, setTargetColumnDefaults] = useState({});
  const [conversionMapping, setConversionMapping] = useState({});
  const [status, setStatus] = useState("idle");
  const [logs, setLogs] = useState([]);
  const [dependencyLevels, setDependencyLevels] = useState({});
  const [sourceDependencyLevels, setSourceDependencyLevels] = useState({});
  const [terminalCollapsed, setTerminalCollapsed] = useState(false);
  const [isFullScreen, setIsFullScreen] = useState(false);
  const [tableSearchQuery, setTableSearchQuery] = useState("");
  const [hideExactMatchTables, setHideExactMatchTables] = useState(false);
  const [excludedTablesInput, setExcludedTablesInput] = useState("");
  const [tableMigrationStatus, setTableMigrationStatus] = useState({});
  const [tableAiSuggestionState, setTableAiSuggestionState] = useState({});
  const [activeMappingId, setActiveMappingId] = useState(null);
  const [deletingProjectId, setDeletingProjectId] = useState(null);
  const [isStopRequested, setIsStopRequested] = useState(false);
  const stopRequestedRef = useRef(false);
  const activeAbortControllerRef = useRef(null);
  const projectIdFromUrl = searchParams.get("project");
  const tableNameFromUrl = searchParams.get("table");

  // Fetch Initial Data
  useEffect(() => {
    fetchProjects();
    fetchTargetSystems(true);
  }, []);

  useEffect(() => {
    if (typeof window === "undefined") return;
    const savedSidebarState = window.localStorage.getItem(SIDEBAR_OPEN_KEY);
    if (savedSidebarState === "false") {
      setIsSidebarOpen(false);
    }
  }, []);

  useEffect(() => {
    if (typeof window === "undefined") return;
    window.localStorage.setItem(SIDEBAR_OPEN_KEY, String(isSidebarOpen));
  }, [isSidebarOpen]);

  useEffect(() => {
    return () => {
      if (activeAbortControllerRef.current) {
        activeAbortControllerRef.current.abort();
      }
    };
  }, []);

  const syncWorkspaceRoute = (projectId, tableName = null, mode = "push") => {
    const params = new URLSearchParams(searchParams.toString());

    if (projectId) {
      params.set("project", String(projectId));
    } else {
      params.delete("project");
    }

    if (tableName) {
      params.set("table", String(tableName));
    } else {
      params.delete("table");
    }

    const nextUrl = params.toString() ? `/?${params.toString()}` : "/";
    router[mode](nextUrl, { scroll: false });
  };

  const fetchProjects = async () => {
    try {
      const res = await fetch("/api/projects");
      const data = await res.json();
      if (!res.ok) {
        throw new Error(data?.error || "Failed to fetch projects");
      }
      if (Array.isArray(data)) setProjects(data);
    } catch (e) { addLog(`Failed to fetch projects: ${e.message}`, "error"); }
  };

  const fetchTargetSystems = async (forceRefresh = false) => {
    setIsRefreshingDatabases(true);
    try {
      const suffix = forceRefresh ? "?refresh=true" : "";
      const res = await fetch(`http://localhost:8000/api/databases${suffix}`, {
        cache: "no-store"
      });
      const data = await res.json();
      if (!res.ok) {
        throw new Error(data?.detail || data?.error || "Failed to fetch target databases");
      }
      setDatabases(data.databases || []);
      if (forceRefresh) {
        addLog("Target database list refreshed", "success");
      }
    } catch (e) {
      addLog(`Failed to fetch target databases: ${e.message}`, "error");
    } finally {
      setIsRefreshingDatabases(false);
    }
  };

  const addLog = (msg, type = "info") => {
    setLogs(prev => [{ msg, type, time: new Date().toLocaleTimeString() }, ...prev]);
  };

  const isAbortError = (err) =>
    err?.name === "AbortError" ||
    String(err?.message || "").toLowerCase().includes("aborted");

  const fetchWithAbort = async (url, options = {}) => {
    const controller = new AbortController();
    activeAbortControllerRef.current = controller;
    try {
      return await fetch(url, { ...options, signal: controller.signal });
    } finally {
      if (activeAbortControllerRef.current === controller) {
        activeAbortControllerRef.current = null;
      }
    }
  };

  const parseSchemaToStructure = (ddlText) => {
    const text = String(ddlText || "");
    if (!text.trim()) return {};

    const tables = {};
    const createTableRegex = /CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`"]?\w+[`"]?\.)?[`"]?(\w+)[`"]?\s*\(([\s\S]*?)\);/gi;
    let match;

    while ((match = createTableRegex.exec(text)) !== null) {
      const tableName = match[1];
      const body = match[2] || "";
      const columns = {};

      body.split("\n").forEach((rawLine) => {
        const line = rawLine.trim().replace(/,$/, "");
        if (!line) return;
        const upper = line.toUpperCase();
        if (
          upper.startsWith("PRIMARY KEY") ||
          upper.startsWith("CONSTRAINT") ||
          upper.startsWith("UNIQUE") ||
          upper.startsWith("FOREIGN KEY") ||
          upper.startsWith("KEY ") ||
          upper.startsWith("INDEX ") ||
          upper.startsWith("FULLTEXT") ||
          upper.startsWith("CHECK")
        ) {
          return;
        }

        const colMatch = line.match(/^[`"]?(\w+)[`"]?\s+([a-zA-Z0-9_]+(?:\(.*?\))?)/);
        if (!colMatch) return;
        const [, colName, colType] = colMatch;
        columns[colName] = colType || "UNKNOWN";
      });

      tables[tableName] = { columns };
    }

    return tables;
  };

  const parseExcludedTables = (rawValue) => {
    const seen = new Set();
    return String(rawValue || "")
      .split(/[\n,\t;]+/)
      .map((value) => value.trim())
      .filter(Boolean)
      .filter((value) => {
        const normalized = value.toLowerCase();
        if (seen.has(normalized)) return false;
        seen.add(normalized);
        return true;
      });
  };

  const parseIdentifierList = (value) =>
    String(value || "")
      .split(",")
      .map((part) => part.replace(/[`"\s]/g, "").trim())
      .filter(Boolean);

  const parseSchemaRelationships = (ddlText, fkTree = []) => {
    const text = String(ddlText || "");
    const graph = {};

    const ensureTable = (tableName) => {
      if (!tableName) return { parents: [], children: [] };
      if (!graph[tableName]) {
        graph[tableName] = { parents: [], children: [] };
      }
      return graph[tableName];
    };

    const addParentRelation = (tableName, parentTable, column = null, referencedColumn = null) => {
      if (!tableName || !parentTable || tableName === parentTable) return;
      const tableGraph = ensureTable(tableName);
      ensureTable(parentTable);

      const relationKey = [parentTable, column || "", referencedColumn || ""].join("|");
      if (tableGraph.parents.some((item) => [item.table, item.column || "", item.referencedColumn || ""].join("|") === relationKey)) {
        return;
      }

      tableGraph.parents.push({
        table: parentTable,
        column,
        referencedColumn
      });
    };

    const createTableRegex = /CREATE\s+TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?(?:[`"]?\w+[`"]?\.)?[`"]?(\w+)[`"]?\s*\(([\s\S]*?)\);/gi;
    let match;

    while ((match = createTableRegex.exec(text)) !== null) {
      const tableName = match[1];
      const body = match[2] || "";
      ensureTable(tableName);

      const constraintRegex = /FOREIGN\s+KEY\s*\(([^)]+)\)\s*REFERENCES\s+(?:[`"]?\w+[`"]?\.)?[`"]?(\w+)[`"]?\s*\(([^)]+)\)/gi;
      let constraintMatch;
      while ((constraintMatch = constraintRegex.exec(body)) !== null) {
        const localColumns = parseIdentifierList(constraintMatch[1]);
        const referencedTable = constraintMatch[2];
        const referencedColumns = parseIdentifierList(constraintMatch[3]);
        addParentRelation(
          tableName,
          referencedTable,
          localColumns[0] || null,
          referencedColumns[0] || null
        );
      }

      body.split("\n").forEach((rawLine) => {
        const line = rawLine.trim().replace(/,$/, "");
        if (!line || /\bFOREIGN\s+KEY\b/i.test(line)) return;
        const inlineReferenceMatch = line.match(/^[`"]?(\w+)[`"]?.*?\bREFERENCES\s+(?:[`"]?\w+[`"]?\.)?[`"]?(\w+)[`"]?(?:\s*\(([^)]+)\))?/i);
        if (!inlineReferenceMatch) return;
        const [, localColumn, referencedTable, referencedColumnList] = inlineReferenceMatch;
        const referencedColumns = parseIdentifierList(referencedColumnList);
        addParentRelation(
          tableName,
          referencedTable,
          localColumn || null,
          referencedColumns[0] || null
        );
      });
    }

    const alterTableRegex = /ALTER\s+TABLE\s+(?:ONLY\s+)?(?:[`"]?\w+[`"]?\.)?[`"]?(\w+)[`"]?[\s\S]*?;/gi;
    let alterMatch;

    while ((alterMatch = alterTableRegex.exec(text)) !== null) {
      const tableName = alterMatch[1];
      const statement = alterMatch[0] || "";
      ensureTable(tableName);

      const constraintRegex = /(?:ADD\s+(?:CONSTRAINT\s+[`"]?\w+[`"]?\s+)?)?FOREIGN\s+KEY\s*\(([^)]+)\)\s*REFERENCES\s+(?:[`"]?\w+[`"]?\.)?[`"]?(\w+)[`"]?\s*\(([^)]+)\)/gi;
      let constraintMatch;
      while ((constraintMatch = constraintRegex.exec(statement)) !== null) {
        const localColumns = parseIdentifierList(constraintMatch[1]);
        const referencedTable = constraintMatch[2];
        const referencedColumns = parseIdentifierList(constraintMatch[3]);
        addParentRelation(
          tableName,
          referencedTable,
          localColumns[0] || null,
          referencedColumns[0] || null
        );
      }
    }

    (Array.isArray(fkTree) ? fkTree : []).forEach((row) => {
      const tableName = row?.table;
      ensureTable(tableName);
      const dependsOn = Array.isArray(row?.depends_on) ? row.depends_on : [];
      dependsOn.forEach((parentTable) => addParentRelation(tableName, parentTable));
    });

    Object.entries(graph).forEach(([tableName, details]) => {
      details.parents.forEach((parent) => {
        const parentGraph = ensureTable(parent.table);
        const childKey = [tableName, parent.column || "", parent.referencedColumn || ""].join("|");
        if (!parentGraph.children.some((item) => [item.table, item.column || "", item.referencedColumn || ""].join("|") === childKey)) {
          parentGraph.children.push({
            table: tableName,
            column: parent.referencedColumn || null,
            referencedColumn: parent.column || null
          });
        }
      });

      details.parents.sort((a, b) => a.table.localeCompare(b.table));
      details.children.sort((a, b) => a.table.localeCompare(b.table));
    });

    return graph;
  };

  const buildUIPreferences = () => ({
    hide_exact_match_tables: false,
    excluded_tables_input: excludedTablesInput
  });

  const buildPersistedTargetStructure = (
    baseTargetStructure = targetStructure,
    progressOverride = tableMigrationStatus,
    schemaSqlOverride = targetSchemaSql,
    fkTreeOverride = targetFkTree
  ) => ({
    ...((baseTargetStructure && typeof baseTargetStructure === "object") ? baseTargetStructure : {}),
    __schema_sql: schemaSqlOverride,
    __fk_tree: Array.isArray(fkTreeOverride) ? fkTreeOverride : [],
    __migration_progress: buildMigrationProgressSnapshot(progressOverride),
    __ui_preferences: buildUIPreferences(),
    __target_column_defaults: targetColumnDefaults,
    __mapping_meta: {
      mapper_mode: mapperMode,
      mapping_insights: mappingInsights,
      mapping_summary: mappingSummary
    }
  });

  const describeMapperMode = (mode) =>
    mode === "hybrid-groq" ? "Groq hybrid mapper" : "algorithm mapper";

  const logMappingSummary = (summary, requestedMode = mapperMode) => {
    if (!summary || typeof summary !== "object") {
      addLog(`Mapping generated with ${describeMapperMode(requestedMode)}`, "success");
      return;
    }

    const usedMode = summary.used_mode || requestedMode;
    const reviewed = Number(summary.ai_reviewed_tables || 0);
    const applied = Number(summary.ai_applied_tables || 0);
    const warning = String(summary.warning || "").trim();

    if (usedMode === "hybrid-groq") {
      addLog(
        `Mapping generated with Groq hybrid mode (${applied}/${reviewed} reviewed tables applied)`,
        "success"
      );
    } else {
      addLog(`Mapping generated with ${describeMapperMode(usedMode)}`, "success");
    }

    if (warning) {
      addLog(warning, "error");
    }
  };

  const fetchTargetSchemaBundle = async (targetDbName = selectedProject?.target_db) => {
    if (!targetDbName) {
      throw new Error("Target database is not selected.");
    }

    const schemaRes = await fetch(`http://localhost:8000/api/databases/${targetDbName}/schema`);
    const schemaData = await schemaRes.json();
    if (!schemaRes.ok) {
      throw new Error(schemaData?.detail || schemaData?.error || "Failed to fetch target schema");
    }

    const schemaSql = String(schemaData?.schema || "");
    const fkTree = Array.isArray(schemaData?.fk_tree) ? schemaData.fk_tree : [];
    setTargetSchemaSql(schemaSql);
    setTargetFkTree(fkTree);
    setTargetRelationships(parseSchemaRelationships(schemaSql, fkTree));

    return schemaData;
  };

  // Flow Handlers
  const handleCreateProject = async () => {
    if (!newProject.name || !newProject.target_db) return;
    try {
      const res = await fetch("/api/projects", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(newProject)
      });
      const data = await res.json();
      if (!res.ok) {
        throw new Error(data?.error || "Project creation failed");
      }
      if (!data || typeof data !== "object" || !data.name || !data.target_db) {
        throw new Error("Project creation returned an invalid response");
      }
      setProjects((prev) => [data, ...prev]);
      if (typeof window !== "undefined") {
        window.localStorage.setItem(LAST_PROJECT_KEY, String(data.id));
      }
      syncWorkspaceRoute(data.id, null, "push");
      await selectProject(data, { syncRoute: false });
      setIsCreatingProject(false);
      setNewProject({ name: "", target_db: "" });
      addLog(`Project '${data.name}' created`, "success");
    } catch (e) { addLog(`Project creation failed: ${e.message}`, "error"); }
  };

  const handleDeleteProject = async (project = selectedProject) => {
    if (!project?.id) return;

    const confirmationMessage = [
      `Delete project "${project.name}"?`,
      "This will also delete its saved mappings from Supabase/local storage."
    ].join("\n");

    if (typeof window !== "undefined" && !window.confirm(confirmationMessage)) {
      return;
    }

    setDeletingProjectId(project.id);
    try {
      const res = await fetch(`/api/projects?id=${encodeURIComponent(project.id)}`, {
        method: "DELETE"
      });
      const data = await res.json();
      if (!res.ok) {
        throw new Error(data?.error || "Failed to delete project");
      }

      setProjects((prev) => prev.filter((item) => String(item?.id) !== String(project.id)));

      if (String(selectedProject?.id) === String(project.id)) {
        setSelectedProject(null);
        setMapping({});
        setTargetStructure(null);
        setTargetSchemaSql("");
        setTargetRelationships({});
        setTargetFkTree([]);
        setLegacySchema("");
        setSourceStructure({});
        setSourceRelationships({});
        setSourceDependencyLevels({});
        setTableMigrationStatus({});
        setTableAiSuggestionState({});
        setTargetColumnDefaults({});
        setMappingInsights({});
        setMappingSummary(null);
        setActiveMappingId(null);
        setStatus("idle");
        syncWorkspaceRoute(null, null, "push");

        if (typeof window !== "undefined") {
          const rememberedProjectId = window.localStorage.getItem(LAST_PROJECT_KEY);
          if (String(rememberedProjectId) === String(project.id)) {
            window.localStorage.removeItem(LAST_PROJECT_KEY);
          }
        }
      }

      addLog(`Project '${project.name}' deleted`, "success");
    } catch (e) {
      addLog(`Project delete failed: ${e.message}`, "error");
    } finally {
      setDeletingProjectId(null);
    }
  };

  const selectProject = async (project, options = {}) => {
    const { tableName = null, syncRoute = true, routeMode = "push" } = options;

    if (syncRoute) {
      syncWorkspaceRoute(project.id, tableName, routeMode);
    }
    if (typeof window !== "undefined") {
      window.localStorage.setItem(LAST_PROJECT_KEY, String(project.id));
    }

    setStatus("loading");
    setSelectedProject(project);
    setMapping({});
    setTableMigrationStatus({});
    setActiveMappingId(null);
    setIsStopRequested(false);
    stopRequestedRef.current = false;
    setSourceDependencyLevels({});
    setSourceStructure({});
    setSourceRelationships({});
    setTargetStructure(null);
    setTargetSchemaSql("");
    setTargetRelationships({});
    setTargetFkTree([]);
    setMapperMode("hybrid-groq");
    setMappingInsights({});
    setMappingSummary(null);
    setTargetColumnDefaults({});
    setTableAiSuggestionState({});
    setExcludedTablesInput("");
    setHideExactMatchTables(false);
    setTableSearchQuery("");
    setIsFullScreen(false);
    addLog(`Switched to project: ${project.name}`);

    // Fetch latest mapping for this project if any
    try {
      const res = await fetch(`/api/mappings?projectId=${project.id}`);
      const data = await res.json();
      if (data && data.length > 0) {
        const last = data[0];
        // Hydrate from DB
        setActiveMappingId(last.id || null);
        setMapping(last.mapping_data || {});
        if (last.source_info) setConnInfo(last.source_info);
        if (last.target_structure) {
          setTargetStructure(last.target_structure);
          setTargetSchemaSql(String(last.target_structure?.__schema_sql || ""));
          setTargetFkTree(Array.isArray(last.target_structure?.__fk_tree) ? last.target_structure.__fk_tree : []);
          setTargetRelationships(
            parseSchemaRelationships(
              last.target_structure?.__schema_sql || "",
              Array.isArray(last.target_structure?.__fk_tree) ? last.target_structure.__fk_tree : []
            )
          );
          const savedProgress = last.target_structure?.__migration_progress;
          const savedUIPreferences = last.target_structure?.__ui_preferences;
          const savedMappingMeta = last.target_structure?.__mapping_meta;
          const savedTargetColumnDefaults = last.target_structure?.__target_column_defaults;
          if (savedProgress?.table_status && typeof savedProgress.table_status === "object") {
            setTableMigrationStatus(savedProgress.table_status);
          }
          if (savedUIPreferences && typeof savedUIPreferences === "object") {
            setHideExactMatchTables(false);
            setExcludedTablesInput(String(savedUIPreferences.excluded_tables_input || ""));
          }
          if (savedTargetColumnDefaults && typeof savedTargetColumnDefaults === "object") {
            setTargetColumnDefaults(savedTargetColumnDefaults);
          }
          if (savedMappingMeta && typeof savedMappingMeta === "object") {
            setMapperMode(savedMappingMeta.mapper_mode || "hybrid-groq");
            setMappingInsights(
              savedMappingMeta.mapping_insights && typeof savedMappingMeta.mapping_insights === "object"
                ? savedMappingMeta.mapping_insights
                : {}
            );
            setMappingSummary(
              savedMappingMeta.mapping_summary && typeof savedMappingMeta.mapping_summary === "object"
                ? savedMappingMeta.mapping_summary
                : null
            );
          }
        }
        if (last.source_schema) {
          setLegacySchema(last.source_schema);
          setSourceStructure(parseSchemaToStructure(last.source_schema));
          setSourceRelationships(parseSchemaRelationships(last.source_schema));
        }
        addLog(`Loaded latest mapping version (v${last.version})`);
      }
      setStatus("ready");
    } catch (e) {
      console.error("Load error", e);
      setStatus("idle");
    }
  };

  useEffect(() => {
    if (!projects.length) return;

    const rememberedProjectId =
      projectIdFromUrl ||
      (typeof window !== "undefined" ? window.localStorage.getItem(LAST_PROJECT_KEY) : null);

    if (!rememberedProjectId) return;

    const matchingProject = projects.find((project) => String(project.id) === String(rememberedProjectId));
    if (!matchingProject) return;
    if (String(selectedProject?.id) === String(matchingProject.id)) return;

    selectProject(matchingProject, {
      tableName: tableNameFromUrl,
      syncRoute: !projectIdFromUrl,
      routeMode: "replace"
    });
  }, [projects, projectIdFromUrl, tableNameFromUrl, selectedProject]);

  // Generation Logic (Step 4)
  const handleGenerateMapping = async () => {
    if (!selectedProject) return;
    setStatus("mapping");
    setTableMigrationStatus({});
    setTableAiSuggestionState({});
    addLog("Analyzing database structures...");

    try {
      let currentSourceSchema = legacySchema;

      // 1. If connection mode and no schema, fetch it first
      if (sourceMode === "connection" && !currentSourceSchema) {
        addLog(`Connecting to source: ${connInfo.database}...`);
        const connRes = await fetch("http://localhost:8000/api/connect-source-db", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify(connInfo)
        });
        const connData = await connRes.json();
        if (connData.schema) {
          currentSourceSchema = connData.schema;
          setLegacySchema(connData.schema);
          setSourceStructure(parseSchemaToStructure(connData.schema));
          setSourceRelationships(parseSchemaRelationships(connData.schema));
          setSourceDependencyLevels(connData.dependency_levels || {});
          addLog("✓ Source schema extracted", "success");
        } else {
          throw new Error(connData.detail || "Source connection failed");
        }
      }

      // 2. Get Target Data
      addLog(`Fetching target schema: ${selectedProject.target_db}...`);
      const schemaData = await fetchTargetSchemaBundle(selectedProject.target_db);

      // 3. Map
      addLog(`Running ${describeMapperMode(mapperMode)}...`);
      const mapRes = await fetch("http://localhost:8000/api/map-schema", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          legacy_schema: currentSourceSchema,
          target_schema: schemaData.schema,
          target_db: selectedProject.target_db,
          mode: mapperMode
        })
      });
      const mapData = await mapRes.json();
      if (!mapRes.ok) {
        throw new Error(mapData?.detail || mapData?.error || "Schema mapping failed");
      }

      const parsedMapping = JSON.parse(mapData.mapping);
      setMapping(parsedMapping);
      setMappingInsights(
        mapData.mapping_insights && typeof mapData.mapping_insights === "object"
          ? mapData.mapping_insights
          : {}
      );
      setMappingSummary(
        mapData.mapping_summary && typeof mapData.mapping_summary === "object"
          ? mapData.mapping_summary
          : null
      );
      setTargetStructure(mapData.target_structure);
      setTableMigrationStatus({});
      setIsStopRequested(false);
      stopRequestedRef.current = false;
      setSourceStructure(
        mapData.legacy_structure && typeof mapData.legacy_structure === "object"
          ? mapData.legacy_structure
          : parseSchemaToStructure(currentSourceSchema)
      );
      setSourceRelationships(parseSchemaRelationships(currentSourceSchema));

      // Auto-save to Supabase immediately after generation
      const savedRes = await fetch("/api/mappings", {
        method: "POST",
        body: JSON.stringify({
          project_id: selectedProject.id,
          version: "1.0.0",
          mapping_data: parsedMapping,
          source_info: connInfo,
          source_schema: currentSourceSchema,
          target_structure: buildPersistedTargetStructure(
            mapData.target_structure,
            {},
            schemaData?.schema || "",
            schemaData?.fk_tree || []
          )
        })
      });
      const saved = await savedRes.json();
      if (saved?.id) setActiveMappingId(saved.id);

      setStatus("ready");
      logMappingSummary(mapData.mapping_summary, mapperMode);
      addLog("Project state synced after mapping generation", "success");
    } catch (e) {
      addLog(`✗ Generation failed: ${e.message}`, "error");
      setStatus("idle");
    }
  };

  const handleSuggestTableWithAI = async (legacyTable) => {
    if (!selectedProject || !legacyTable) return;

    setTableAiSuggestionState((prev) => ({
      ...prev,
      [legacyTable]: { state: "loading", message: "Requesting Groq suggestion..." }
    }));

    try {
      const sourceSchemaText = String(legacySchema || "");
      if (!sourceSchemaText.trim()) {
        throw new Error("Source schema is not loaded yet.");
      }

      let schemaSql = String(targetSchemaSql || "");
      if (!schemaSql.trim()) {
        const schemaData = await fetchTargetSchemaBundle(selectedProject.target_db);
        schemaSql = String(schemaData?.schema || "");
      }

      const mapRes = await fetch("http://localhost:8000/api/map-schema", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          legacy_schema: sourceSchemaText,
          target_schema: schemaSql,
          target_db: selectedProject.target_db,
          mode: "hybrid-groq",
          focus_tables: [legacyTable]
        })
      });
      const mapData = await mapRes.json();
      if (!mapRes.ok) {
        throw new Error(mapData?.detail || mapData?.error || "Groq table suggestion failed");
      }

      const partialMapping = JSON.parse(mapData.mapping || "{}");
      setMapping((prev) => {
        const next = { ...prev };
        Object.keys(next).forEach((key) => {
          if (key.startsWith(`${legacyTable}.`)) {
            delete next[key];
          }
        });
        return { ...next, ...partialMapping };
      });
      setMappingInsights((prev) => ({
        ...prev,
        ...(mapData.mapping_insights && typeof mapData.mapping_insights === "object"
          ? mapData.mapping_insights
          : {})
      }));
      setMappingSummary(
        mapData.mapping_summary && typeof mapData.mapping_summary === "object"
          ? mapData.mapping_summary
          : null
      );
      setTableMigrationStatus((prev) => {
        const next = { ...prev };
        delete next[legacyTable];
        return next;
      });

      const tableInsight =
        mapData.mapping_insights && typeof mapData.mapping_insights === "object"
          ? mapData.mapping_insights[legacyTable]
          : null;
      const note =
        tableInsight?.decision_reason ||
        tableInsight?.notes ||
        "Groq suggestion applied.";

      setTableAiSuggestionState((prev) => ({
        ...prev,
        [legacyTable]: { state: "success", message: note }
      }));
      addLog(`[${legacyTable}] ${note}`, "success");

      const warning = String(mapData?.mapping_summary?.warning || "").trim();
      if (warning) {
        addLog(`[${legacyTable}] ${warning}`, "error");
      }
    } catch (e) {
      setTableAiSuggestionState((prev) => ({
        ...prev,
        [legacyTable]: { state: "error", message: e.message }
      }));
      addLog(`[${legacyTable}] ${e.message}`, "error");
    }
  };

  const handleSaveMapping = async () => {
    if (!selectedProject) return;
    try {
      const payload = {
        project_id: selectedProject.id,
        version: "1.0.0",
        mapping_data: mapping,
        source_info: connInfo,
        source_schema: legacySchema,
        target_structure: buildPersistedTargetStructure(targetStructure, tableMigrationStatus)
      };

      if (activeMappingId) {
        await fetch("/api/mappings", {
          method: "PATCH",
          body: JSON.stringify({
            id: activeMappingId,
            ...payload
          })
        });
      } else {
        const res = await fetch("/api/mappings", {
          method: "POST",
          body: JSON.stringify(payload)
        });
        const saved = await res.json();
        if (saved?.id) {
          setActiveMappingId(saved.id);
          addLog("Project state synced to Supabase", "success");
          return saved.id;
        }
      }
      addLog("Project state synced to Supabase", "success");
      return activeMappingId;
    } catch (e) { addLog("Cloud save failed", "error"); }
    return null;
  };

  const ensureMappingRecord = async () => {
    if (activeMappingId) return activeMappingId;
    return await handleSaveMapping();
  };

  const groupMappingByTable = (flatMapping) => {
    const groups = {};

    // Start with the full source schema so all source columns are visible/editable,
    // even when they were not mapped on the first attempt.
    Object.entries(sourceStructure || {}).forEach(([table, entry]) => {
      if (!groups[table]) groups[table] = { targetTable: null, columns: [] };

      const colsObj = entry?.columns && typeof entry.columns === "object" ? entry.columns : {};
      Object.entries(colsObj).forEach(([colName, colType]) => {
        groups[table].columns.push({
          legacy: colName,
          legacy_type: colType || "UNKNOWN",
          target: null
        });
      });
    });

    Object.entries(flatMapping || {}).forEach(([key, value]) => {
      const [table, col] = key.split(".");
      if (!table || !col) return;
      if (!groups[table]) groups[table] = { targetTable: null, columns: [] };
      if (value && !groups[table].targetTable) groups[table].targetTable = value.split(".")[0];

      const existing = groups[table].columns.find((item) => item.legacy === col);
      const targetCol = value && value.includes(".") ? value.split(".")[1] : null;

      if (existing) {
        existing.target = targetCol;
      } else {
        groups[table].columns.push({
          legacy: col,
          legacy_type: "UNKNOWN",
          target: targetCol
        });
      }
    });

    Object.values(groups).forEach((tableData) => {
      tableData.columns.sort((a, b) => a.legacy.localeCompare(b.legacy));
    });

    return groups;
  };

  const normalizeTableName = (tableName) => String(tableName || "").trim().toLowerCase();
  const getDependencyLevel = (tableName) =>
    Number.isFinite(sourceDependencyLevels?.[tableName]) ? sourceDependencyLevels[tableName] : Number.MAX_SAFE_INTEGER;
  const sortTablesByDependency = (tableNames) =>
    [...tableNames].sort((a, b) => {
      const levelA = getDependencyLevel(a);
      const levelB = getDependencyLevel(b);
      if (levelA !== levelB) return levelA - levelB;
      return a.localeCompare(b);
    });
  const getTableMatchStats = (tableName, tableData) => {
    const columns = Array.isArray(tableData?.columns) ? tableData.columns : [];
    const mappedColumns = columns.filter((column) => column?.target).length;
    const sourceColumnCount = columns.length;
    const sourceCoverage = sourceColumnCount > 0 ? mappedColumns / sourceColumnCount : 0;
    const hasTargetTable = !!tableData?.targetTable && tableData.targetTable !== "SKIP";
    const exactTableMatch = hasTargetTable && normalizeTableName(tableData.targetTable) === normalizeTableName(tableName);

    return {
      hasTargetTable,
      exactTableMatch,
      mappedColumns,
      sourceColumnCount,
      sourceCoverage,
      score:
        (exactTableMatch ? 1000 : 0) +
        (hasTargetTable ? 100 : 0) +
        (sourceCoverage * 100) +
        mappedColumns
    };
  };
  const sortMappingEntriesByMatchStrength = (entries) =>
    [...entries].sort(([tableA, dataA], [tableB, dataB]) => {
      const statsA = getTableMatchStats(tableA, dataA);
      const statsB = getTableMatchStats(tableB, dataB);

      if (statsA.score !== statsB.score) return statsB.score - statsA.score;
      if (statsA.sourceCoverage !== statsB.sourceCoverage) return statsB.sourceCoverage - statsA.sourceCoverage;
      if (statsA.mappedColumns !== statsB.mappedColumns) return statsB.mappedColumns - statsA.mappedColumns;

      const levelA = getDependencyLevel(tableA);
      const levelB = getDependencyLevel(tableB);
      if (levelA !== levelB) return levelA - levelB;

      return tableA.localeCompare(tableB);
    });

  const groupedMapping = groupMappingByTable(mapping);
  const excludedTableNames = parseExcludedTables(excludedTablesInput);
  const excludedTableSet = new Set(excludedTableNames.map(normalizeTableName));
  const sourceTableNames = Object.keys(sourceStructure || {});
  const focusedSourceTableNames = sourceTableNames.filter(
    (tableName) => !excludedTableSet.has(normalizeTableName(tableName))
  );
  const targetTableNames = Object.keys(targetStructure || {}).filter((tableName) => !String(tableName).startsWith("__"));
  const focusedTargetTableNames = targetTableNames.filter(
    (tableName) => !excludedTableSet.has(normalizeTableName(tableName))
  );
  const targetTablesByNormalizedName = new Map(
    focusedTargetTableNames.map((tableName) => [normalizeTableName(tableName), tableName])
  );
  const sourceTablesByNormalizedName = new Set(focusedSourceTableNames.map(normalizeTableName));
  const exactMatchTables = sortTablesByDependency(
    focusedSourceTableNames.filter((tableName) => targetTablesByNormalizedName.has(normalizeTableName(tableName)))
  );
  const exactMatchTableSet = new Set(exactMatchTables.map(normalizeTableName));
  const unmatchedSourceTables = sortTablesByDependency(
    focusedSourceTableNames.filter((tableName) => !exactMatchTableSet.has(normalizeTableName(tableName)))
  );
  const unmatchedTargetTables = focusedTargetTableNames
    .filter((tableName) => !sourceTablesByNormalizedName.has(normalizeTableName(tableName)))
    .sort((a, b) => a.localeCompare(b));
  const groupedMappingEntries = Object.entries(groupedMapping);
  const activeTableDetail = tableNameFromUrl ? groupedMapping[tableNameFromUrl] : null;
  const focusedGroupedMappingEntries = groupedMappingEntries.filter(([tableName]) =>
    !excludedTableSet.has(normalizeTableName(tableName))
  );
  const visibleGroupedMappingEntries = focusedGroupedMappingEntries;
  const worklistMappingEntries = visibleGroupedMappingEntries;
  const sortedWorklistMappingEntries = sortMappingEntriesByMatchStrength(worklistMappingEntries);
  const hiddenExactMatchCount = 0;
  const excludedVisibleCount = groupedMappingEntries.length - focusedGroupedMappingEntries.length;
  const totalTableCount = worklistMappingEntries.length;
  const mappedTableCount = worklistMappingEntries.filter(
    ([, data]) => data?.targetTable
  ).length;
  const mappedLegacyTables = worklistMappingEntries
    .filter(([, data]) => data?.targetTable && data.targetTable !== "SKIP")
    .map(([table]) => table);
  const migratedCount = mappedLegacyTables.filter(
    (table) => tableMigrationStatus[table]?.state === "success"
  ).length;
  const failedCount = mappedLegacyTables.filter(
    (table) => tableMigrationStatus[table]?.state === "error"
  ).length;
  const runningCount = mappedLegacyTables.filter(
    (table) => tableMigrationStatus[table]?.state === "loading"
  ).length;
  const pendingCount = Math.max(
    mappedLegacyTables.length - migratedCount - failedCount - runningCount,
    0
  );

  const buildMigrationProgressSnapshot = (statusMap = tableMigrationStatus) => ({
    updated_at: new Date().toISOString(),
    stop_requested: stopRequestedRef.current,
    counts: {
      mapped: mappedLegacyTables.length,
      migrated: mappedLegacyTables.filter((table) => statusMap[table]?.state === "success").length,
      failed: mappedLegacyTables.filter((table) => statusMap[table]?.state === "error").length,
      running: mappedLegacyTables.filter((table) => statusMap[table]?.state === "loading").length,
      pending: Math.max(
        mappedLegacyTables.length
          - mappedLegacyTables.filter((table) => statusMap[table]?.state === "success").length
          - mappedLegacyTables.filter((table) => statusMap[table]?.state === "error").length
          - mappedLegacyTables.filter((table) => statusMap[table]?.state === "loading").length,
        0
      )
    },
    table_status: statusMap
  });

  const persistMigrationProgress = async (statusMap = tableMigrationStatus) => {
    if (!activeMappingId) return;
    const baseTarget = (targetStructure && typeof targetStructure === "object") ? targetStructure : {};
    const payloadTargetStructure = {
      ...buildPersistedTargetStructure(baseTarget, statusMap)
    };

    try {
      await fetch("/api/mappings", {
        method: "PATCH",
        body: JSON.stringify({
          id: activeMappingId,
          target_structure: payloadTargetStructure
        })
      });
    } catch (e) {
      console.error("Failed to persist migration progress", e);
    }
  };

  useEffect(() => {
    if (!selectedProject || !activeMappingId) return;
    const timer = setTimeout(() => {
      persistMigrationProgress(tableMigrationStatus);
    }, 400);
    return () => clearTimeout(timer);
  }, [tableMigrationStatus, activeMappingId, selectedProject, mappedLegacyTables.length, targetStructure]);

  useEffect(() => {
    if (!selectedProject || !activeMappingId) return;
    const timer = setTimeout(() => {
      fetch("/api/mappings", {
        method: "PATCH",
        body: JSON.stringify({
          id: activeMappingId,
          target_structure: buildPersistedTargetStructure(targetStructure, tableMigrationStatus)
        })
      }).catch((error) => {
        console.error("Failed to persist UI preferences", error);
      });
    }, 400);
    return () => clearTimeout(timer);
  }, [
    excludedTablesInput,
    hideExactMatchTables,
    activeMappingId,
    selectedProject,
    targetStructure,
    tableMigrationStatus,
    targetColumnDefaults,
    mapperMode,
    mappingInsights,
    mappingSummary
  ]);

  const extractFailureReason = (responseData) => {
    const explicitReason = typeof responseData?.reason === "string" ? responseData.reason.trim() : "";
    if (explicitReason) return explicitReason;

    const logs = typeof responseData?.logs === "string" ? responseData.logs : "";
    if (!logs) return "";

    const lines = logs.split("\n").map((line) => line.trim()).filter(Boolean);
    const errorLine = lines.find((line) => /\b(ERROR|FATAL|PANIC)\b/i.test(line));
    if (errorLine) return errorLine.slice(0, 300);

    const psqlLine = lines.find((line) => line.toLowerCase().startsWith("psql:"));
    if (psqlLine) return psqlLine.slice(0, 300);

    const fallback = lines[lines.length - 1] || "";
    return fallback.slice(0, 300);
  };

  const warmSourceConnection = async () => {
    if (!connInfo.host || !connInfo.user || !connInfo.database) {
      throw new Error("Source DB connection is required.");
    }

    let connRes;
    try {
      connRes = await fetchWithAbort("http://localhost:8000/api/connect-source-db", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(connInfo)
      });
    } catch (e) {
      if (isAbortError(e)) {
        throw new Error("Migration stopped by user.");
      }
      throw e;
    }
    const connData = await connRes.json();

    if (!connData.schema) {
      throw new Error(connData.detail || "Unable to connect to source DB");
    }

    setLegacySchema(connData.schema);
    setSourceStructure(parseSchemaToStructure(connData.schema));
    setSourceRelationships(parseSchemaRelationships(connData.schema));
    setSourceDependencyLevels(connData.dependency_levels || {});
    return connData;
  };

  const migrateSingleTable = async (legacyTable) => {
    if (stopRequestedRef.current) {
      throw new Error("Migration stopped by user.");
    }

    const tableInfo = groupedMapping[legacyTable];
    const targetTable = tableInfo?.targetTable;
    if (!targetTable || targetTable === "SKIP") {
      setTableMigrationStatus(prev => ({
        ...prev,
        [legacyTable]: { state: "error", message: "Skipped table. Select a target table first." }
      }));
      addLog(`[${legacyTable}] skipped: no target table selected`, "error");
      return false;
    }

    setTableMigrationStatus(prev => ({
      ...prev,
      [legacyTable]: { state: "loading", message: `Migrating to ${targetTable}...`, updated_at: new Date().toISOString() }
    }));
    addLog(`[${legacyTable}] starting table migration...`);

    try {
      const res = await fetchWithAbort("http://localhost:8000/api/migrate", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          mapping: JSON.stringify(mapping),
          target_column_defaults: targetColumnDefaults,
          target_db: selectedProject.target_db,
          table_name: legacyTable
        })
      });
      const data = await res.json();

      if (data.status === "success") {
        const rows = data.rows_inserted ?? 0;
        const conflicts = data.conflicts ?? 0;
        const message = `Done: ${rows} rows inserted${conflicts ? `, ${conflicts} conflicts` : ""}`;
        setTableMigrationStatus(prev => ({
          ...prev,
          [legacyTable]: {
            state: "success",
            message,
            rows_inserted: rows,
            conflicts,
            updated_at: new Date().toISOString()
          }
        }));
        addLog(`[${legacyTable}] ${message}`, "success");
        return true;
      }

      const reason = extractFailureReason(data);
      const message = reason
        ? `${data.message || "Table migration failed"} Reason: ${reason}`
        : (data.message || "Table migration failed");
      setTableMigrationStatus(prev => ({
        ...prev,
        [legacyTable]: { state: "error", message, updated_at: new Date().toISOString() }
      }));
      addLog(`[${legacyTable}] ${message}`, "error");
      if (data?.logs) {
        addLog(`[${legacyTable}] debug: check server logs for full SQL error output`, "error");
      }
      return false;
    } catch (e) {
      if (isAbortError(e)) {
        const message = "Migration stopped by user.";
        setTableMigrationStatus(prev => ({
          ...prev,
          [legacyTable]: { state: "pending", message, updated_at: new Date().toISOString() }
        }));
        addLog(`[${legacyTable}] ${message}`, "error");
        throw new Error(message);
      }
      setTableMigrationStatus(prev => ({
        ...prev,
        [legacyTable]: { state: "error", message: e.message, updated_at: new Date().toISOString() }
      }));
      addLog(`[${legacyTable}] migration exception: ${e.message}`, "error");
      return false;
    }
  };

  const handleMigrateTable = async (legacyTable) => {
    if (!selectedProject) return;
    if (status === "migrating") {
      addLog(`[${legacyTable}] please wait for full-sequence run or stop it first`, "error");
      return;
    }
    try {
      await ensureMappingRecord();
      const connData = await warmSourceConnection();
      const dependencyMap = connData.dependency_levels || sourceDependencyLevels || {};
      const currentLevel = Number.isFinite(dependencyMap[legacyTable]) ? dependencyMap[legacyTable] : 0;

      if (currentLevel > 0) {
        const blockingTables = worklistMappingEntries
          .filter(([table, data]) => table !== legacyTable && data?.targetTable && data.targetTable !== "SKIP")
          .filter(([table]) => Number.isFinite(dependencyMap[table]) && dependencyMap[table] < currentLevel)
          .filter(([table]) => tableMigrationStatus[table]?.state !== "success")
          .map(([table]) => table);

        if (blockingTables.length) {
          const preview = blockingTables.slice(0, 3).join(", ");
          const extra = blockingTables.length > 3 ? ` +${blockingTables.length - 3} more` : "";
          const message = `Migrate parent-level tables first (e.g. ${preview}${extra}).`;
          setTableMigrationStatus(prev => ({
            ...prev,
            [legacyTable]: { state: "error", message }
          }));
          addLog(`[${legacyTable}] ${message}`, "error");
          return;
        }
      }

      await migrateSingleTable(legacyTable);
    } catch (e) {
      setTableMigrationStatus(prev => ({
        ...prev,
        [legacyTable]: { state: "error", message: e.message, updated_at: new Date().toISOString() }
      }));
      addLog(`[${legacyTable}] ${e.message}`, "error");
    }
  };

  const handleOpenTableDetail = (legacyTable) => {
    if (!selectedProject) return;
    setIsFullScreen(false);
    syncWorkspaceRoute(selectedProject.id, legacyTable, "push");
  };

  const handleCloseTableDetail = () => {
    if (!selectedProject) return;
    syncWorkspaceRoute(selectedProject.id, null, "push");
  };

  const stopMigration = () => {
    stopRequestedRef.current = true;
    setIsStopRequested(true);
    if (activeAbortControllerRef.current) {
      activeAbortControllerRef.current.abort();
    }
    addLog("Stop requested. Finishing current step safely...", "error");
    persistMigrationProgress(tableMigrationStatus);
  };

  const handleTableChange = (legacyTable, targetTable) => {
    const newMapping = { ...mapping };
    Object.keys(newMapping).forEach(key => {
      if (key.startsWith(`${legacyTable}.`)) {
        newMapping[key] = targetTable === "SKIP" ? null : `${targetTable}.SKIP_OR_MANUAL`;
      }
    });
    setMapping(newMapping);
    setTableMigrationStatus(prev => {
      const next = { ...prev };
      delete next[legacyTable];
      return next;
    });
    setMappingInsights((prev) => ({
      ...prev,
      [legacyTable]: {
        ...(prev[legacyTable] || {}),
        manual_override: true,
        status: "manual_override",
        notes: "Manual table override applied in the workspace."
      }
    }));
  };

  const handleColumnChange = (legacyKey, targetFull) => {
    setMapping(prev => ({ ...prev, [legacyKey]: targetFull === "NULL" ? null : targetFull }));
    const [legacyTable] = legacyKey.split(".");
    setTableMigrationStatus(prev => {
      const next = { ...prev };
      delete next[legacyTable];
      return next;
    });
    setMappingInsights((prev) => ({
      ...prev,
      [legacyTable]: {
        ...(prev[legacyTable] || {}),
        manual_override: true,
        status: "manual_override",
        notes: "Manual column mapping change applied in the workspace."
      }
    }));
  };

  const handleConversionChange = (legacyKey, type) => {
    setConversionMapping(prev => ({ ...prev, [legacyKey]: type === "auto" ? null : type }));
  };

  const handleTargetColumnDefaultChange = (targetTable, targetColumn, value) => {
    if (!targetTable || !targetColumn) return;
    const key = `${targetTable}.${targetColumn}`;
    setTargetColumnDefaults((prev) => {
      const next = { ...prev };
      if (!String(value || "").trim()) {
        delete next[key];
      } else {
        next[key] = value;
      }
      return next;
    });
  };

  const startMigration = async () => {
    if (!selectedProject) return;
    await ensureMappingRecord();
    stopRequestedRef.current = false;
    setIsStopRequested(false);
    setStatus("migrating");
    addLog(`Initiating parent → child migration for ${selectedProject.name}...`);
    try {
      const connData = await warmSourceConnection();
      const dependencyMap = connData.dependency_levels || sourceDependencyLevels || {};

      const orderedTables = worklistMappingEntries
        .filter(([, data]) => data?.targetTable && data.targetTable !== "SKIP")
        .map(([legacyTable]) => legacyTable)
        .sort((a, b) => {
          const levelA = Number.isFinite(dependencyMap[a]) ? dependencyMap[a] : Number.MAX_SAFE_INTEGER;
          const levelB = Number.isFinite(dependencyMap[b]) ? dependencyMap[b] : Number.MAX_SAFE_INTEGER;
          if (levelA !== levelB) return levelA - levelB;
          return a.localeCompare(b);
        });

      if (!orderedTables.length) {
        addLog("No mapped tables found to migrate.", "error");
        setStatus("ready");
        return;
      }

      const parentCount = orderedTables.filter(
        (table) => (Number.isFinite(dependencyMap[table]) ? dependencyMap[table] : 0) === 0
      ).length;
      addLog(
        `Dependency plan ready: ${orderedTables.length} tables (${parentCount} parent tables first).`
      );

      for (const table of orderedTables) {
        if (stopRequestedRef.current) {
          addLog("Migration stopped by user.", "error");
          break;
        }
        await migrateSingleTable(table);
      }

      if (!stopRequestedRef.current) {
        addLog("✓ Parent → child migration sequence finished", "success");
      }
    } catch (e) {
      if (String(e?.message || "").toLowerCase().includes("stopped by user")) {
        addLog("Migration stopped by user.", "error");
      } else {
        addLog(`✗ Exception during migration: ${e.message}`, "error");
      }
    }
    setIsStopRequested(false);
    setStatus("ready");
  };

  // Compact rendering helpers
  const renderSidebar = () => (
    isSidebarOpen ? (
      <div className="flex w-72 flex-col border-r border-[#30363d] bg-[#0d1117]">
        <div className="flex items-center justify-between border-b border-[#30363d] bg-[#161b22]/50 p-4">
          <div>
            <h1 className="text-sm font-bold uppercase tracking-widest text-white">Projects</h1>
            <p className="mt-1 text-[10px] uppercase tracking-[0.18em] text-zinc-500">{projects.length} workspaces</p>
          </div>
          <div className="flex items-center gap-2">
            <button
              onClick={() => {
                setIsCreatingProject(true);
                fetchTargetSystems(true);
              }}
              className="rounded-lg p-1.5 text-blue-400 hover:bg-[#30363d]"
              title="Create project"
            >
              <Plus className="h-4 w-4" />
            </button>
            <button
              onClick={() => setIsSidebarOpen(false)}
              className="rounded-lg p-1.5 text-zinc-400 hover:bg-[#30363d] hover:text-white"
              title="Close sidebar"
            >
              <ChevronLeft className="h-4 w-4" />
            </button>
          </div>
        </div>

        <div className="flex-1 space-y-1 overflow-y-auto p-2">
          {projects.map((p, index) => (
            <button
              key={p.id || `${p.name || "project"}-${p.target_db || "db"}-${index}`}
              onClick={() => selectProject(p, { tableName: null, routeMode: "push" })}
              className={`w-full rounded-xl border p-3 text-left text-xs transition-colors ${selectedProject?.id === p.id
                ? "border-blue-500/30 bg-blue-500/10 text-blue-400"
                : "border-transparent text-zinc-400 hover:bg-[#161b22]"
                }`}
            >
              <div className="flex items-center gap-3">
                <Folder className={`h-4 w-4 ${selectedProject?.id === p.id ? "text-blue-400" : "text-zinc-600"}`} />
                <div className="min-w-0 flex-1">
                  <div className="truncate font-medium">{p.name}</div>
                  <div className="mt-1 truncate text-[10px] uppercase tracking-[0.14em] text-zinc-500">{p.target_db}</div>
                </div>
                {selectedProject?.id === p.id ? <ChevronRight className="h-3 w-3" /> : null}
              </div>
            </button>
          ))}
        </div>
      </div>
    ) : (
      <div className="flex w-16 flex-col items-center border-r border-[#30363d] bg-[#0d1117]/95 py-4">
        <button
          onClick={() => setIsSidebarOpen(true)}
          className="rounded-xl border border-[#30363d] bg-[#161b22] p-2 text-zinc-300 hover:bg-[#21262d]"
          title="Open sidebar"
        >
          <ChevronRight className="h-4 w-4" />
        </button>
        <div className="mt-4 rounded-full border border-blue-500/20 bg-blue-500/10 px-2 py-1 text-[10px] font-bold text-blue-200">
          {projects.length}
        </div>
      </div>
    )
  );

  const renderNewProjectModal = () => (
    <div className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-center justify-center p-4">
      <div className="bg-[#161b22] border border-[#30363d] rounded-2xl w-full max-w-sm overflow-hidden shadow-2xl animate-in zoom-in-95 duration-200">
        <div className="p-4 border-b border-[#30363d] bg-[#0d1117]/50">
          <h2 className="text-sm font-bold text-white">Create New Workspace</h2>
        </div>
        <div className="p-5 space-y-4">
          <div>
            <label className="text-[10px] font-bold text-zinc-500 uppercase block mb-1.5">Project Identity</label>
            <input
              type="text"
              placeholder="e.g. Client A Migration"
              className="w-full bg-[#0d1117] border border-[#30363d] rounded-lg p-2 text-xs text-white outline-none focus:border-blue-500"
              value={newProject.name}
              onChange={e => setNewProject({ ...newProject, name: e.target.value })}
            />
          </div>
          <div>
            <div className="flex items-center justify-between mb-1.5">
              <label className="text-[10px] font-bold text-zinc-500 uppercase block">Target Infrastructure</label>
              <button
                type="button"
                onClick={() => fetchTargetSystems(true)}
                disabled={isRefreshingDatabases}
                className="text-[10px] font-bold text-blue-400 disabled:text-zinc-600 hover:text-blue-300"
              >
                {isRefreshingDatabases ? "Refreshing..." : "Refresh DBs"}
              </button>
            </div>
            <select
              className="w-full bg-[#0d1117] border border-[#30363d] rounded-lg p-2 text-xs text-white outline-none"
              value={newProject.target_db}
              onChange={e => setNewProject({ ...newProject, target_db: e.target.value })}
            >
              <option value="">Select Target DB</option>
              {databases.map((db, index) => <option key={`${db}-${index}`} value={db}>{db}</option>)}
            </select>
          </div>
          <div className="flex gap-2 pt-2">
            <button
              onClick={() => setIsCreatingProject(false)}
              className="flex-1 p-2 text-xs font-bold text-zinc-500 hover:text-zinc-400"
            >
              Cancel
            </button>
            <button
              onClick={handleCreateProject}
              className="flex-1 bg-blue-600 hover:bg-blue-500 text-white py-2 rounded-lg text-xs font-bold shadow-lg"
            >
              Initialize
            </button>
          </div>
        </div>
      </div>
    </div>
  );

  return (
    <div className="flex h-screen bg-[#0d1117] text-zinc-300 font-sans selection:bg-blue-500/30 overflow-hidden">
      {renderSidebar()}

      {isCreatingProject && renderNewProjectModal()}

      <div className="flex-1 flex flex-col bg-[#0d1117]">
        {!selectedProject ? (
          <div className="flex-1 flex flex-col items-center justify-center text-center p-10">
            <div className="bg-[#161b22] p-10 rounded-[3rem] border border-[#30363d] shadow-xl">
              <DatabaseZap className="w-16 h-16 text-blue-500 mx-auto mb-6 opacity-50" />
              <h2 className="text-2xl font-bold text-white mb-2 tracking-tight">Select a Project</h2>
              <p className="text-zinc-500 text-xs max-w-xs mx-auto leading-relaxed">
                Choose an existing client project from the sidebar or create a new one to begin the migration sequence.
              </p>
            </div>
          </div>
        ) : (
          <div className="flex-1 flex flex-col overflow-hidden">
            {/* Header / Toolbar */}
            <div className="h-14 border-b border-[#30363d] bg-[#161b22]/30 flex items-center justify-between px-6 shrink-0">
              <div className="flex items-center gap-4">
                {!isSidebarOpen && (
                  <button
                    type="button"
                    onClick={() => setIsSidebarOpen(true)}
                    className="rounded-lg border border-[#30363d] bg-[#0d1117]/70 p-1.5 text-zinc-300 hover:bg-[#0d1117] hover:text-white"
                    title="Open sidebar"
                  >
                    <ChevronRight className="h-4 w-4" />
                  </button>
                )}
                <div className="flex items-center gap-2">
                  <div className="p-1.5 bg-blue-500/20 rounded-md">
                    <Layout className="w-4 h-4 text-blue-400" />
                  </div>
                  <div>
                    <span className="text-sm font-bold text-white tracking-tight">{selectedProject.name}</span>
                    {tableNameFromUrl && (
                      <div className="mt-0.5 text-[10px] uppercase tracking-[0.18em] text-blue-300">
                        Detail View: {tableNameFromUrl}
                      </div>
                    )}
                  </div>
                </div>
                <div className="h-4 w-px bg-zinc-800" />
                <div className="flex items-center gap-2 text-[11px] text-zinc-500 font-medium">
                  <Database className="w-3 h-3" />
                  <span>Target: <span className="text-zinc-300 font-bold">{selectedProject.target_db}</span></span>
                </div>
              </div>

              <div className="flex items-center gap-2">
                <div className="rounded-lg border border-[#30363d] bg-[#0d1117]/70 px-3 py-1.5">
                  <div className="text-[9px] font-bold uppercase tracking-[0.18em] text-zinc-500">Mapper Mode</div>
                  <select
                    value={mapperMode}
                    onChange={(e) => setMapperMode(e.target.value)}
                    className="mt-1 bg-transparent text-[10px] font-bold text-white outline-none"
                  >
                    <option value="hybrid-groq">Groq Hybrid</option>
                    <option value="algorithm">Algorithm Only</option>
                  </select>
                </div>
                <button
                  onClick={() => handleDeleteProject(selectedProject)}
                  disabled={deletingProjectId === selectedProject?.id}
                  className="flex items-center gap-2 px-3 py-1.5 bg-transparent border border-red-500/30 hover:bg-red-500/10 rounded-lg text-[10px] font-bold text-red-300 transition-all disabled:cursor-not-allowed disabled:opacity-60"
                >
                  <Trash2 className="w-3 h-3" />
                  {deletingProjectId === selectedProject?.id ? "DELETING..." : "DELETE PROJECT"}
                </button>
                <button
                  onClick={handleSaveMapping}
                  className="flex items-center gap-2 px-3 py-1.5 bg-transparent border border-[#30363d] hover:bg-[#161b22] rounded-lg text-[10px] font-bold text-zinc-400 transition-all"
                >
                  <Save className="w-3 h-3" />
                  SYNC STATE
                </button>
                <div className="w-px h-6 bg-zinc-800 mx-1" />
                <button
                  onClick={handleGenerateMapping}
                  disabled={status === "mapping"}
                  className="flex items-center gap-2 px-4 py-1.5 bg-blue-600 hover:bg-blue-500 text-white rounded-lg text-[10px] font-bold shadow-md shadow-blue-500/10 transition-all active:scale-95"
                >
                  {status === "mapping" ? <RefreshCw className="w-3 h-3 animate-spin" /> : <Zap className="w-3 h-3" />}
                  GENERATE MAPPING
                </button>
              </div>
            </div>

            {/* Workflow Area */}
            <div className="flex-1 overflow-y-auto p-6 space-y-6 bg-grid-pattern relative">
              {tableNameFromUrl ? (
                <div className="mx-auto max-w-7xl space-y-6">
                  <div className="rounded-3xl border border-[#30363d] bg-[linear-gradient(135deg,rgba(15,23,42,0.78),rgba(13,17,23,0.96))] px-6 py-5 shadow-[0_20px_60px_rgba(0,0,0,0.2)]">
                    <div className="flex flex-col gap-4 lg:flex-row lg:items-center lg:justify-between">
                      <div>
                        <div className="text-[10px] font-bold uppercase tracking-[0.18em] text-blue-300">Expanded Mapping View</div>
                        <h2 className="mt-2 text-2xl font-bold tracking-tight text-white">{tableNameFromUrl}</h2>
                        <p className="mt-2 max-w-2xl text-sm text-zinc-400">
                          Review relationships, adjust column mappings, and migrate this table without losing the rest of the project context.
                        </p>
                      </div>
                      <div className="flex flex-wrap gap-2 text-xs font-bold">
                        <button
                          type="button"
                          onClick={handleCloseTableDetail}
                          className="rounded-xl border border-[#30363d] bg-[#0d1117]/70 px-4 py-2 text-zinc-300 hover:bg-[#0d1117]"
                        >
                          Back To Grid
                        </button>
                        <button
                          type="button"
                          onClick={handleSaveMapping}
                          className="rounded-xl border border-[#30363d] px-4 py-2 text-zinc-300 hover:bg-[#161b22]"
                        >
                          Sync Changes
                        </button>
                      </div>
                    </div>
                  </div>

                  {activeTableDetail ? (
                    <TableMappingDetail
                      legacyTable={tableNameFromUrl}
                      data={activeTableDetail}
                      migrationState={tableMigrationStatus[tableNameFromUrl]?.state || "idle"}
                      migrationMessage={tableMigrationStatus[tableNameFromUrl]?.message || ""}
                      isGlobalMigrating={status === "migrating"}
                      targetStructure={targetStructure}
                      sourceRelationships={sourceRelationships}
                      targetRelationships={targetRelationships}
                      mapperMode={mapperMode}
                      mappingInsight={mappingInsights[tableNameFromUrl] || null}
                      aiSuggestionState={tableAiSuggestionState[tableNameFromUrl] || { state: "idle", message: "" }}
                      conversionMapping={conversionMapping}
                      targetColumnDefaults={targetColumnDefaults}
                      onTableChange={handleTableChange}
                      onColumnChange={handleColumnChange}
                      onConversionChange={handleConversionChange}
                      onTargetColumnDefaultChange={handleTargetColumnDefaultChange}
                      onSuggestWithAI={handleSuggestTableWithAI}
                      onMigrateTable={handleMigrateTable}
                      onClose={handleCloseTableDetail}
                    />
                  ) : (
                    <div className="rounded-3xl border border-dashed border-[#30363d] bg-[#161b22]/80 px-6 py-16 text-center">
                      <div className="text-lg font-semibold text-white">This table is not available in the current mapping.</div>
                      <p className="mt-2 text-sm text-zinc-500">
                        The URL points to a table that is not loaded right now. Return to the mapping grid and open a table again.
                      </p>
                    </div>
                  )}
                </div>
              ) : (
              <>
              {/* Step 3: Source Configuration */}
              <div className={`grid grid-cols-12 gap-6 transition-all duration-500 ${isFullScreen ? 'mt-[-300px] opacity-0 pointer-events-none' : ''}`}>
                <div className="col-span-4 space-y-4">
                  <div className="bg-[#161b22] border border-[#30363d] rounded-xl p-4 shadow-sm">
                    <h3 className="text-[10px] font-bold text-zinc-500 uppercase tracking-[0.2em] mb-4 flex items-center gap-2">
                      <Settings className="w-3 h-3" />
                      Source Connectivity
                    </h3>
                    <div className="space-y-2.5">
                      {["host", "user", "password", "database"].map(f => (
                        <div key={f}>
                          <label className="text-[9px] font-bold text-zinc-600 uppercase mb-1 block px-1">{f}</label>
                          <input
                            type={f === "password" ? "password" : "text"}
                            value={connInfo[f]}
                            onChange={e => setConnInfo({ ...connInfo, [f]: e.target.value })}
                            className="w-full bg-[#0d1117] border border-[#30363d] rounded-lg px-3 py-1.5 text-xs text-white focus:border-blue-500 outline-none"
                            placeholder={`Enter ${f}...`}
                          />
                        </div>
                      ))}
                    </div>
                  </div>
                </div>

                <div className="col-span-8 flex flex-col items-center justify-center border-2 border-dashed border-[#30363d] rounded-2xl opacity-30">
                  <Search className="w-8 h-8 mb-4 border-none" />
                  <p className="text-xs font-medium">Connectivity context active</p>
                </div>
              </div>

              {(sourceTableNames.length > 0 || targetTableNames.length > 0) && (
                <div className={`grid gap-4 ${isFullScreen ? 'grid-cols-3' : 'grid-cols-12'}`}>
                  <div className={`${isFullScreen ? '' : 'col-span-4'} bg-[#161b22] border border-[#30363d] rounded-2xl p-4`}>
                    <div className="flex items-center justify-between gap-3 mb-4">
                      <div>
                        <h3 className="text-[10px] font-bold text-zinc-500 uppercase tracking-[0.2em]">Match Analysis</h3>
                        <p className="text-[11px] text-zinc-400 mt-1">Exact matches and review-needed tables are both visible in the worklist.</p>
                      </div>
                      <div className="px-2.5 py-1 rounded-lg text-[10px] font-bold border border-emerald-500/40 text-emerald-300 bg-emerald-500/10">
                        SHOWING EXACT MATCHES
                      </div>
                    </div>

                    <div className="grid grid-cols-2 gap-3">
                      <div className="rounded-xl border border-[#30363d] bg-[#0d1117]/60 p-3">
                        <div className="text-[9px] font-bold uppercase tracking-[0.16em] text-zinc-500">100% Match Count</div>
                        <div className="mt-2 text-2xl font-bold text-white">{exactMatchTables.length}</div>
                        <div className="mt-1 text-[10px] text-zinc-500">Source: {exactMatchTables.length} | Target: {exactMatchTables.length}</div>
                      </div>
                      <div className="rounded-xl border border-[#30363d] bg-[#0d1117]/60 p-3">
                        <div className="text-[9px] font-bold uppercase tracking-[0.16em] text-zinc-500">Needs Review</div>
                        <div className="mt-2 text-2xl font-bold text-white">{unmatchedSourceTables.length}</div>
                        <div className="mt-1 text-[10px] text-zinc-500">Source tables without exact target-name match</div>
                      </div>
                      <div className="rounded-xl border border-[#30363d] bg-[#0d1117]/60 p-3">
                        <div className="text-[9px] font-bold uppercase tracking-[0.16em] text-zinc-500">Target Only</div>
                        <div className="mt-2 text-2xl font-bold text-white">{unmatchedTargetTables.length}</div>
                        <div className="mt-1 text-[10px] text-zinc-500">Target tables with no exact source-name match</div>
                      </div>
                      <div className="rounded-xl border border-[#30363d] bg-[#0d1117]/60 p-3">
                        <div className="text-[9px] font-bold uppercase tracking-[0.16em] text-zinc-500">Visible Worklist</div>
                        <div className="mt-2 text-2xl font-bold text-white">{worklistMappingEntries.length}</div>
                        <div className="mt-1 text-[10px] text-zinc-500">
                          All mapped tables currently visible
                        </div>
                      </div>
                    </div>

                    <div className="mt-4 rounded-xl border border-[#30363d] bg-[#0d1117]/60 p-3">
                      <div className="flex items-center justify-between gap-3 mb-2">
                        <div>
                          <div className="text-[9px] font-bold uppercase tracking-[0.16em] text-zinc-500">Hide Specific Tables</div>
                          <div className="mt-1 text-[10px] text-zinc-500">Paste table names separated by new line or comma.</div>
                        </div>
                        <button
                          type="button"
                          onClick={() => setExcludedTablesInput("")}
                          className="px-2 py-1 rounded-lg border border-[#30363d] text-[10px] font-bold text-zinc-400 hover:bg-[#161b22]"
                        >
                          CLEAR
                        </button>
                      </div>
                      <textarea
                        value={excludedTablesInput}
                        onChange={(e) => setExcludedTablesInput(e.target.value)}
                        placeholder={"tbl_air_system\ntbl_ard\ntbl_bracket"}
                        className="w-full min-h-28 resize-y bg-[#161b22] border border-[#30363d] rounded-xl px-3 py-2 text-[11px] text-white outline-none focus:border-blue-500"
                      />
                      <div className="mt-2 flex items-center justify-between gap-3 text-[10px] text-zinc-500">
                        <span>Excluded from UI and migration worklist: {excludedTableNames.length}</span>
                        {excludedVisibleCount > 0 && <span>Currently hidden from source mapping cards: {excludedVisibleCount}</span>}
                      </div>
                    </div>
                  </div>

                  <div className={`${isFullScreen ? '' : 'col-span-4'} bg-[#161b22] border border-[#30363d] rounded-2xl p-4`}>
                    <div className="flex items-center justify-between gap-3 mb-4">
                      <div>
                        <h3 className="text-[10px] font-bold text-zinc-500 uppercase tracking-[0.2em]">100% Matches</h3>
                        <p className="text-[11px] text-zinc-400 mt-1">Sorted parent to child using detected source dependency levels.</p>
                      </div>
                      <span className="text-[10px] font-bold uppercase tracking-[0.16em] text-emerald-300">{exactMatchTables.length} tables</span>
                    </div>

                    <div className="space-y-2 max-h-56 overflow-y-auto pr-1 custom-scrollbar">
                      {exactMatchTables.length > 0 ? exactMatchTables.map((tableName) => {
                        const targetTableName = targetTablesByNormalizedName.get(normalizeTableName(tableName)) || tableName;
                        const level = getDependencyLevel(tableName);
                        const hasDependencyInfo = Number.isFinite(level);
                        return (
                          <div key={tableName} className="rounded-xl border border-emerald-500/20 bg-emerald-500/5 px-3 py-2">
                            <div className="flex items-center justify-between gap-3">
                              <span className="text-xs font-semibold text-white">{tableName}</span>
                              <span className="text-[9px] font-bold uppercase tracking-[0.12em] text-emerald-300">
                                {hasDependencyInfo ? `Level ${level}` : "No FK level"}
                              </span>
                            </div>
                            <div className="mt-1 text-[11px] text-zinc-400">Target: {targetTableName}</div>
                          </div>
                        );
                      }) : (
                        <div className="rounded-xl border border-dashed border-[#30363d] px-3 py-5 text-center text-[11px] text-zinc-500">
                          Load source and target schemas to see exact matches.
                        </div>
                      )}
                    </div>
                  </div>

                  <div className={`${isFullScreen ? '' : 'col-span-4'} bg-[#161b22] border border-[#30363d] rounded-2xl p-4`}>
                    <div className="flex items-center justify-between gap-3 mb-4">
                      <div>
                        <h3 className="text-[10px] font-bold text-zinc-500 uppercase tracking-[0.2em]">Non-Matching Tables</h3>
                        <p className="text-[11px] text-zinc-400 mt-1">These are the ones to review or map manually next.</p>
                      </div>
                      <span className="text-[10px] font-bold uppercase tracking-[0.16em] text-amber-300">{unmatchedSourceTables.length} tables</span>
                    </div>

                    <div className="space-y-2 max-h-56 overflow-y-auto pr-1 custom-scrollbar">
                      {unmatchedSourceTables.length > 0 ? unmatchedSourceTables.map((tableName) => {
                        const level = getDependencyLevel(tableName);
                        const hasDependencyInfo = Number.isFinite(level);
                        return (
                          <div key={tableName} className="rounded-xl border border-amber-500/20 bg-amber-500/5 px-3 py-2">
                            <div className="flex items-center justify-between gap-3">
                              <span className="text-xs font-semibold text-white">{tableName}</span>
                              <span className="text-[9px] font-bold uppercase tracking-[0.12em] text-amber-300">
                                {hasDependencyInfo ? `Level ${level}` : "Needs review"}
                              </span>
                            </div>
                          </div>
                        );
                      }) : (
                        <div className="rounded-xl border border-dashed border-[#30363d] px-3 py-5 text-center text-[11px] text-zinc-500">
                          Every detected source table currently has an exact target-name match.
                        </div>
                      )}
                    </div>
                  </div>
                </div>
              )}

              {/* Full Page Mapping Area */}
              <div className={`transition-all duration-500 ${isFullScreen ? 'fixed inset-0 z-[60] bg-[#0d1117] p-10 pt-20 overflow-y-auto' : ''}`}>
                {isFullScreen && (
                  <button
                    onClick={() => setIsFullScreen(false)}
                    className="fixed top-6 right-10 p-2 bg-[#161b22] border border-[#30363d] rounded-full hover:bg-[#30363d] text-white z-[70] transition-all"
                  >
                    <Minimize2 className="w-5 h-5" />
                  </button>
                )}

                <div className={`flex items-center justify-between mb-4 ${!isFullScreen && Object.keys(mapping).length === 0 ? 'hidden' : ''}`}>
                  <div className="flex items-center gap-6">
                    <h3 className="text-[10px] font-bold text-zinc-500 uppercase tracking-[0.2em] flex items-center gap-2">
                      <Layout className="w-3 h-3" />
                      Mapping Architecture {isFullScreen && "(Focus Mode)"}
                    </h3>
                    <span className="text-[10px] font-bold uppercase tracking-[0.16em] text-zinc-400">
                      Mapped Tables: {mappedTableCount}/{totalTableCount}
                    </span>
                    <span className="text-[10px] font-bold uppercase tracking-[0.16em] text-zinc-500">
                      Migrated: {migratedCount} | Pending: {pendingCount} | Failed: {failedCount} | Running: {runningCount}
                    </span>

                    <div className="relative group/search">
                      <Search className="w-3 h-3 text-zinc-600 absolute left-2.5 top-1/2 -translate-y-1/2 group-focus-within/search:text-blue-400 transition-colors" />
                      <input
                        type="text"
                        placeholder="SEARCH TABLES..."
                        value={tableSearchQuery}
                        onChange={(e) => setTableSearchQuery(e.target.value)}
                        className="bg-[#161b22] border border-[#30363d] rounded-lg pl-8 pr-3 py-1 text-[10px] font-bold text-white outline-none focus:border-blue-500/50 focus:ring-1 focus:ring-blue-500/20 w-48 transition-all"
                      />
                    </div>
                  </div>

                  {!isFullScreen && Object.keys(mapping).length > 0 && (
                    <button
                      onClick={() => setIsFullScreen(true)}
                      className="p-1 hover:bg-[#161b22] rounded text-zinc-500 hover:text-white transition-colors"
                      title="Expand to Full Page"
                    >
                      <Maximize2 className="w-3.5 h-3.5" />
                    </button>
                  )}
                </div>

                {Object.keys(mapping).length > 0 ? (
                  <div className={`grid gap-4 ${isFullScreen ? 'grid-cols-3' : 'grid-cols-2'}`}>
                    {sortedWorklistMappingEntries
                      .filter(([tableName]) => tableName.toLowerCase().includes(tableSearchQuery.toLowerCase()))
                      .map(([legacyTable, data]) => (
                        <TableMappingCard
                          key={legacyTable}
                          legacyTable={legacyTable}
                          data={data}
                          migrationState={tableMigrationStatus[legacyTable]?.state || "idle"}
                          migrationMessage={tableMigrationStatus[legacyTable]?.message || ""}
                          isGlobalMigrating={status === "migrating"}
                          targetStructure={targetStructure}
                          onMigrateTable={handleMigrateTable}
                          onExpand={handleOpenTableDetail}
                        />
                      ))}
                    {worklistMappingEntries
                      .filter(([tableName]) => tableName.toLowerCase().includes(tableSearchQuery.toLowerCase()))
                      .length === 0 && (
                        <div className={`${isFullScreen ? 'col-span-3' : 'col-span-2'} h-48 border-2 border-dashed border-[#30363d] rounded-2xl flex flex-col items-center justify-center text-center`}>
                          <Search className="w-7 h-7 mb-3 text-zinc-600" />
                          <p className="text-xs font-medium text-zinc-300">
                            No tables match the current search filter.
                          </p>
                          <p className="text-[11px] text-zinc-500 mt-1">
                            Adjust the search text to see more tables.
                          </p>
                        </div>
                      )}
                  </div>
                ) : (
                  !isFullScreen && (
                    <div className="h-64 border-2 border-dashed border-[#30363d] rounded-2xl flex flex-col items-center justify-center text-center opacity-30">
                      <Search className="w-8 h-8 mb-4" />
                      <p className="text-xs font-medium">Generate mapping to visualize table architecture</p>
                    </div>
                  )
                )}
              </div>
              </>
              )}
            </div>

            {/* Console / Footer */}
            <div className={`border-t border-[#30363d] bg-[#0d1117] flex flex-col transition-all duration-300 overflow-hidden ${terminalCollapsed ? 'h-9' : 'h-40'}`}>
              <div
                className="px-6 py-2 border-b border-[#30363d] flex items-center justify-between bg-[#161b22]/30 cursor-pointer hover:bg-[#161b22]/50 transition-colors"
                onClick={() => setTerminalCollapsed(!terminalCollapsed)}
              >
                <span className="text-[9px] font-bold text-zinc-500 uppercase tracking-widest flex items-center gap-2">
                  <Terminal className="w-3 h-3" />
                  Infrastructure Context
                  {!terminalCollapsed ? <ChevronDown className="w-3 h-3 ml-2 opacity-50" /> : <ChevronUp className="w-3 h-3 ml-2 opacity-50" />}
                </span>
                <span className="text-[9px] text-zinc-600 font-mono">WORKSPACE_ID: {selectedProject.id}</span>
              </div>
              <div className="flex-1 overflow-y-auto p-4 font-mono text-[11px] space-y-1 custom-scrollbar">
                {logs.map((log, i) => (
                  <div key={i} className={`flex gap-3 leading-relaxed ${log.type === 'error' ? 'text-red-400' : log.type === 'success' ? 'text-green-400' : 'text-zinc-500'}`}>
                    <span className="opacity-30">[{log.time}]</span>
                    <span className="shrink-0 font-bold opacity-30 uppercase">{log.type}</span>
                    <span>{log.msg}</span>
                  </div>
                ))}
              </div>
            </div>

            {/* Flow Action Bar */}
            {Object.keys(mapping).length > 0 && (
              <div className="fixed bottom-6 right-6 flex flex-col items-end gap-3 z-50 animate-in slide-in-from-bottom-4 duration-300">
                <button
                  onClick={startMigration}
                  disabled={status === "migrating"}
                  className="bg-green-600 hover:bg-green-500 disabled:bg-green-700/60 disabled:cursor-not-allowed text-white px-6 py-3 rounded-2xl font-bold shadow-[0_8px_30px_rgba(34,197,94,0.3)] flex items-center gap-3 transition-all active:scale-95 group border border-white/10"
                >
                  {status === "migrating" ? (
                    <RefreshCw className="w-4 h-4 animate-spin" />
                  ) : (
                    <Play className="w-4 h-4 fill-current group-hover:scale-110 transition-transform" />
                  )}
                  MIGRATE ALL (PARENT → CHILD)
                </button>
                {status === "migrating" && (
                  <button
                    onClick={stopMigration}
                    disabled={isStopRequested}
                    className="bg-red-600 hover:bg-red-500 disabled:bg-red-700/60 disabled:cursor-not-allowed text-white px-5 py-2 rounded-xl font-bold shadow-[0_8px_30px_rgba(239,68,68,0.3)] flex items-center gap-2 transition-all border border-white/10"
                  >
                    <StopCircle className="w-4 h-4" />
                    {isStopRequested ? "STOPPING..." : "STOP MIGRATION"}
                  </button>
                )}
              </div>
            )}
          </div>
        )}
      </div>

      {status === 'loading' && (
        <div className="fixed inset-0 bg-[#0d1117]/80 backdrop-blur-md z-[100] flex items-center justify-center">
          <div className="flex flex-col items-center gap-4">
            <RefreshCw className="w-10 h-10 text-blue-500 animate-spin" />
            <span className="text-xs font-bold text-white tracking-widest uppercase">Initializing Context...</span>
          </div>
        </div>
      )}
    </div>
  );
}

export default function Home() {
  return (
    <Suspense fallback={<div className="min-h-screen bg-[#0d1117]" />}>
      <HomeContent />
    </Suspense>
  );
}
