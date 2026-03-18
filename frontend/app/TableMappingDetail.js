"use client";

import {
    Play,
    ArrowLeft,
    ArrowRight,
    Loader2,
    CheckCircle,
    XCircle,
    ChevronDown,
    Database,
    Type,
    GitBranch,
    Sparkles
} from "lucide-react";

const POSTGRES_TYPES = [
    { label: "Automatic", value: "auto" },
    {
        label: "Numbers",
        types: [
            { label: "INT", value: "integer" },
            { label: "BIGINT", value: "bigint" },
            { label: "DECIMAL", value: "numeric" },
            { label: "DOUBLE", value: "double precision" }
        ]
    },
    {
        label: "Text",
        types: [
            { label: "TEXT", value: "text" },
            { label: "VARCHAR", value: "varchar" },
            { label: "UUID", value: "uuid" }
        ]
    },
    {
        label: "Date",
        types: [
            { label: "TIMESTAMP", value: "timestamp" },
            { label: "DATE", value: "date" }
        ]
    },
    {
        label: "Other",
        types: [
            { label: "BOOL", value: "boolean" },
            { label: "JSONB", value: "jsonb" }
        ]
    }
];

const formatRelationLabel = (relation) => {
    if (!relation?.table) return "Unknown table";
    if (relation.column && relation.referencedColumn) {
        return `${relation.table} (${relation.column} -> ${relation.referencedColumn})`;
    }
    if (relation.column) {
        return `${relation.table} (${relation.column})`;
    }
    return relation.table;
};

function RelationshipPill({ relation, tone = "blue" }) {
    const toneClasses =
        tone === "emerald"
            ? "border-emerald-500/30 bg-emerald-500/10 text-emerald-200"
            : "border-blue-500/30 bg-blue-500/10 text-blue-200";

    return (
        <div className={`rounded-xl border px-3 py-2 text-sm font-medium ${toneClasses}`}>
            {formatRelationLabel(relation)}
        </div>
    );
}

function RelationshipDiagram({
    title,
    tableName,
    relations,
    tone = "blue",
    subtitle = "Foreign key view for this table",
    parentLabel = "Depends On",
    childLabel = "Referenced By",
    currentLabel = "Current Table"
}) {
    const parents = Array.isArray(relations?.parents) ? relations.parents : [];
    const children = Array.isArray(relations?.children) ? relations.children : [];
    const toneClasses =
        tone === "emerald"
            ? {
                shell: "border-emerald-500/20 bg-emerald-500/5",
                node: "border-emerald-500/40 bg-emerald-500/10 text-emerald-100",
                caption: "text-emerald-300"
            }
            : {
                shell: "border-blue-500/20 bg-blue-500/5",
                node: "border-blue-500/40 bg-blue-500/10 text-blue-100",
                caption: "text-blue-300"
            };

    return (
        <div className={`rounded-2xl border p-4 ${toneClasses.shell}`}>
            <div className="mb-4 flex items-center gap-2">
                <GitBranch className={`h-4 w-4 ${toneClasses.caption}`} />
                <div>
                    <div className="text-xs font-bold uppercase tracking-[0.16em] text-zinc-500">{title}</div>
                    <div className="mt-1 text-sm text-zinc-400">{subtitle}</div>
                </div>
            </div>

            <div className="space-y-4">
                <div>
                    <div className="mb-2 text-xs font-bold uppercase tracking-[0.16em] text-zinc-500">{parentLabel}</div>
                    <div className="space-y-2">
                        {parents.length > 0 ? parents.map((relation, index) => (
                            <RelationshipPill key={`${relation.table}-${index}`} relation={relation} tone={tone} />
                        )) : (
                            <div className="rounded-xl border border-dashed border-[#30363d] px-3 py-3 text-sm text-zinc-500">
                                No parent table dependency detected.
                            </div>
                        )}
                    </div>
                </div>

                <div className="flex items-center justify-center">
                    <div className={`min-w-[220px] rounded-2xl border px-4 py-3 text-center ${toneClasses.node}`}>
                        <div className="text-xs font-bold uppercase tracking-[0.16em] text-zinc-500">{currentLabel}</div>
                        <div className="mt-1 text-lg font-bold">{tableName || "Unselected"}</div>
                    </div>
                </div>

                <div>
                    <div className="mb-2 text-xs font-bold uppercase tracking-[0.16em] text-zinc-500">{childLabel}</div>
                    <div className="space-y-2">
                        {children.length > 0 ? children.map((relation, index) => (
                            <RelationshipPill key={`${relation.table}-${index}`} relation={relation} tone={tone} />
                        )) : (
                            <div className="rounded-xl border border-dashed border-[#30363d] px-3 py-3 text-sm text-zinc-500">
                                No child table dependency detected.
                            </div>
                        )}
                    </div>
                </div>
            </div>
        </div>
    );
}

export default function TableMappingDetail({
    legacyTable,
    data,
    migrationState = "idle",
    migrationMessage = "",
    isGlobalMigrating = false,
    targetStructure,
    sourceRelationships = {},
    mapperMode = "algorithm",
    mappingInsight = null,
    aiSuggestionState = { state: "idle", message: "" },
    conversionMapping = {},
    targetColumnDefaults = {},
    onTableChange,
    onColumnChange,
    onConversionChange,
    onTargetColumnDefaultChange,
    onSuggestWithAI,
    onMigrateTable,
    onClose
}) {
    if (!legacyTable || !data) return null;

    const isSkipped = !data.targetTable || data.targetTable === "SKIP";
    const isMigrating = migrationState === "loading";
    const isSuccess = migrationState === "success";
    const isError = migrationState === "error";
    const hasTargetTable = !!data.targetTable && data.targetTable !== "SKIP";
    const disableMigrate = !hasTargetTable || isMigrating || isGlobalMigrating;
    const currentTargetTable = data.targetTable;
    const targetTableEntry = (currentTargetTable && targetStructure && targetStructure[currentTargetTable]) || null;
    let targetColsForTable = targetTableEntry || [];

    if (targetColsForTable && !Array.isArray(targetColsForTable) && targetColsForTable.columns) {
        targetColsForTable = Array.isArray(targetColsForTable.columns)
            ? targetColsForTable.columns
            : Object.keys(targetColsForTable.columns);
    }

    targetColsForTable = Array.isArray(targetColsForTable) ? targetColsForTable : [];

    const targetColumnTypes =
        targetTableEntry &&
            !Array.isArray(targetTableEntry) &&
            targetTableEntry.columns &&
            !Array.isArray(targetTableEntry.columns)
            ? targetTableEntry.columns
            : {};

    const sourceColsForTable = (data.columns || []).map((col) => col?.legacy).filter(Boolean);
    const mappedSourceCols = new Set(
        (data.columns || [])
            .filter((col) => col?.target)
            .map((col) => col.legacy)
    );
    const mappedTargetCols = new Set(
        (data.columns || [])
            .map((col) => col?.target)
            .filter(Boolean)
    );
    const unmappedTargetCols = targetColsForTable.filter((col) => !mappedTargetCols.has(col));
    const sourceRelationInfo = sourceRelationships?.[legacyTable] || { parents: [], children: [] };
    const mappedColumnCount = mappedSourceCols.size;
    const sourceCoverage = sourceColsForTable.length > 0 ? Math.round((mappedColumnCount / sourceColsForTable.length) * 100) : 0;
    const aiState = aiSuggestionState?.state || "idle";
    const aiMessage = aiSuggestionState?.message || "";
    const hasGroqMode = mapperMode === "hybrid-groq";

    return (
        <div className="rounded-[28px] border border-[#30363d] bg-[#161b22] shadow-[0_24px_80px_rgba(0,0,0,0.28)]">
            <div className="border-b border-[#30363d] bg-[linear-gradient(135deg,rgba(30,41,59,0.65),rgba(13,17,23,0.95))] px-5 py-5 sm:px-6">
                <div className="flex flex-col gap-4 lg:flex-row lg:items-start lg:justify-between">
                    <div className="space-y-3">
                        <div className="flex flex-wrap items-center gap-3">
                            {onClose ? (
                                <button
                                    type="button"
                                    onClick={onClose}
                                    className="inline-flex items-center gap-2 rounded-xl border border-[#30363d] bg-[#0d1117]/70 px-3 py-2 text-xs font-bold text-zinc-300 transition-colors hover:bg-[#0d1117]"
                                >
                                    <ArrowLeft className="h-4 w-4" />
                                    Back To Workspace
                                </button>
                            ) : null}
                            <span className="rounded-full border border-blue-500/30 bg-blue-500/10 px-3 py-1 text-[10px] font-bold uppercase tracking-[0.18em] text-blue-200">
                                Table Detail
                            </span>
                        </div>

                        <div className="flex items-start gap-3">
                            <div className="rounded-2xl border border-blue-500/20 bg-blue-500/10 p-3">
                                <Database className="h-6 w-6 text-blue-300" />
                            </div>
                            <div>
                                <h2 className="text-2xl font-bold tracking-tight text-white">{legacyTable}</h2>
                                <p className="mt-1 text-sm text-zinc-400">
                                    {hasTargetTable ? `Mapped to ${currentTargetTable}` : "No target table selected yet"}
                                </p>
                            </div>
                        </div>

                        <div className="flex flex-wrap gap-2">
                            <span className="rounded-full border border-blue-500/30 bg-blue-500/10 px-3 py-1 text-xs font-bold text-blue-200">
                                Coverage {sourceCoverage}%
                            </span>
                            <span className="rounded-full border border-[#30363d] px-3 py-1 text-xs font-bold text-zinc-300">
                                Source columns {sourceColsForTable.length}
                            </span>
                            <span className="rounded-full border border-[#30363d] px-3 py-1 text-xs font-bold text-zinc-300">
                                Mapped columns {mappedColumnCount}
                            </span>
                            <span className="rounded-full border border-emerald-500/30 bg-emerald-500/10 px-3 py-1 text-xs font-bold text-emerald-200">
                                Target columns {targetColsForTable.length}
                            </span>
                        </div>
                    </div>

                    <div className="flex w-full flex-col gap-3 lg:max-w-sm">
                        <div className="rounded-2xl border border-[#30363d] bg-[#0d1117]/65 p-3">
                            <div className="mb-2 text-[10px] font-bold uppercase tracking-[0.18em] text-zinc-500">
                                Target Table
                            </div>
                            <div className="relative">
                                <select
                                    className="w-full appearance-none rounded-xl border border-[#30363d] bg-[#0d1117] px-3 py-3 pr-10 text-sm font-semibold text-zinc-100 outline-none transition-colors hover:border-zinc-500"
                                    value={data.targetTable || "SKIP"}
                                    onChange={(e) => onTableChange(legacyTable, e.target.value)}
                                >
                                    <option value="SKIP">SKIP</option>
                                    {targetStructure && Object.keys(targetStructure)
                                        .filter((tableName) => !String(tableName).startsWith("__"))
                                        .sort()
                                        .map((tableName) => (
                                            <option key={tableName} value={tableName}>{tableName}</option>
                                        ))}
                                </select>
                                <ChevronDown className="pointer-events-none absolute right-3 top-1/2 h-4 w-4 -translate-y-1/2 text-zinc-500" />
                            </div>
                        </div>

                        <button
                            type="button"
                            onClick={() => onSuggestWithAI?.(legacyTable)}
                            disabled={aiState === "loading" || isGlobalMigrating}
                            className={`inline-flex items-center justify-center gap-2 rounded-2xl border px-4 py-3 text-sm font-bold transition-colors ${
                                aiState === "error"
                                    ? "border-amber-500/40 bg-amber-500/10 text-amber-200 hover:bg-amber-500/15"
                                    : "border-fuchsia-500/30 bg-fuchsia-500/10 text-fuchsia-200 hover:bg-fuchsia-500/15"
                            } ${aiState === "loading" || isGlobalMigrating ? "cursor-not-allowed opacity-70" : ""}`}
                        >
                            {aiState === "loading" ? <Loader2 className="h-4 w-4 animate-spin" /> : <Sparkles className="h-4 w-4" />}
                            <span>{hasGroqMode ? "Refresh With Groq" : "Suggest With Groq"}</span>
                        </button>

                        <button
                            type="button"
                            onClick={() => onMigrateTable?.(legacyTable)}
                            disabled={disableMigrate}
                            className={`inline-flex items-center justify-center gap-2 rounded-2xl border px-4 py-3 text-sm font-bold transition-colors ${!hasTargetTable
                                    ? "cursor-not-allowed border-[#30363d] text-zinc-600"
                                    : isError
                                        ? "border-red-500/40 bg-red-500/10 text-red-200 hover:bg-red-500/15"
                                        : isSuccess
                                            ? "border-green-500/40 bg-green-500/10 text-green-200 hover:bg-green-500/15"
                                            : "border-blue-500/40 bg-blue-500/10 text-blue-200 hover:bg-blue-500/15"
                                }`}
                        >
                            {isMigrating ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
                            {!isMigrating && isSuccess ? <CheckCircle className="h-4 w-4" /> : null}
                            {!isMigrating && isError ? <XCircle className="h-4 w-4" /> : null}
                            {!isMigrating && !isSuccess && !isError ? <Play className="h-4 w-4" /> : null}
                            <span>{isMigrating ? "Migrating..." : "Migrate This Table"}</span>
                        </button>
                    </div>
                </div>
            </div>

            {migrationMessage ? (
                <div className={`border-b border-[#30363d] px-5 py-3 text-sm font-medium sm:px-6 ${isError ? "bg-red-500/5 text-red-200" : isSuccess ? "bg-green-500/5 text-green-200" : "bg-[#0d1117]/20 text-zinc-300"
                    }`}>
                    {migrationMessage}
                </div>
            ) : null}

            <div className="space-y-5 p-5 sm:p-6">
                <div className="rounded-2xl border border-fuchsia-500/20 bg-fuchsia-500/5 p-4">
                    <div className="flex flex-col gap-3 lg:flex-row lg:items-start lg:justify-between">
                        <div>
                            <div className="flex items-center gap-2">
                                <Sparkles className="h-4 w-4 text-fuchsia-300" />
                                <div className="text-xs font-bold uppercase tracking-[0.16em] text-fuchsia-200">
                                    {hasGroqMode ? "Groq Hybrid Review" : "Groq Suggestion Available"}
                                </div>
                            </div>
                            <p className="mt-2 text-sm text-zinc-300">
                                {mappingInsight?.notes ||
                                    mappingInsight?.decision_reason ||
                                    "Use Groq to review semantic table meaning, foreign keys, and column intent for this table."}
                            </p>
                            {aiMessage ? (
                                <div className={`mt-2 text-xs font-medium ${
                                    aiState === "error" ? "text-amber-300" : "text-fuchsia-200"
                                }`}>
                                    {aiMessage}
                                </div>
                            ) : null}
                        </div>

                        <div className="flex flex-wrap gap-2 text-xs font-bold">
                            <span className="rounded-full border border-[#30363d] px-3 py-1 text-zinc-300">
                                Mode {mapperMode === "hybrid-groq" ? "Groq Hybrid" : "Algorithm"}
                            </span>
                            {mappingInsight?.algorithm_target_table ? (
                                <span className="rounded-full border border-blue-500/30 bg-blue-500/10 px-3 py-1 text-blue-200">
                                    Algorithm {mappingInsight.algorithm_target_table}
                                </span>
                            ) : null}
                            {mappingInsight?.ai_target_table ? (
                                <span className="rounded-full border border-fuchsia-500/30 bg-fuchsia-500/10 px-3 py-1 text-fuchsia-200">
                                    Groq {mappingInsight.ai_target_table}
                                </span>
                            ) : null}
                            {mappingInsight?.final_target_table ? (
                                <span className="rounded-full border border-emerald-500/30 bg-emerald-500/10 px-3 py-1 text-emerald-200">
                                    Final {mappingInsight.final_target_table}
                                </span>
                            ) : null}
                            {typeof mappingInsight?.ai_confidence === "number" ? (
                                <span className="rounded-full border border-[#30363d] px-3 py-1 text-zinc-300">
                                    Groq confidence {Math.round(mappingInsight.ai_confidence * 100)}%
                                </span>
                            ) : null}
                            {mappingInsight?.manual_override ? (
                                <span className="rounded-full border border-amber-500/30 bg-amber-500/10 px-3 py-1 text-amber-200">
                                    Manual override active
                                </span>
                            ) : null}
                        </div>
                    </div>

                    {Array.isArray(mappingInsight?.review_focus) && mappingInsight.review_focus.length > 0 ? (
                        <div className="mt-3 rounded-xl border border-[#30363d] bg-[#0d1117]/40 px-3 py-3 text-xs text-zinc-400">
                            Review focus: {mappingInsight.review_focus.join(", ")}
                        </div>
                    ) : null}
                </div>

                {/* <div className="grid items-start gap-4">
                    <RelationshipDiagram
                        title="Legacy Schema ER Diagram"
                        tableName={legacyTable}
                        relations={sourceRelationInfo}
                        tone="blue"
                        subtitle="Shows how this old table depends on other old tables in the legacy schema."
                        parentLabel="Depends On Old Tables"
                        childLabel="Old Tables Depending On This"
                        currentLabel="Current Old Table"
                    />
                </div> */}

                {isSkipped ? (
                    <div className="rounded-3xl border border-dashed border-[#30363d] bg-[#0d1117]/50 px-6 py-8 text-center">
                        <div className="text-sm font-semibold text-white">Select a target table to continue with column mapping.</div>
                        <p className="mt-2 text-sm text-zinc-500">
                            The ER diagram above is source-only, so you can review old-table dependencies before mapping this table.
                        </p>
                    </div>
                ) : (
                    <div className="overflow-hidden rounded-2xl border border-[#30363d]/60 bg-[#0d1117]/35">
                        <div className="border-b border-[#30363d]/50 bg-[#0d1117]/40 px-4 py-4">
                            <div className="text-xs font-bold uppercase tracking-[0.16em] text-zinc-500">
                                Source Table Columns ({sourceColsForTable.length})
                            </div>
                            <div className="mt-2 flex flex-wrap gap-2">
                                {sourceColsForTable.map((colName) => (
                                    <span
                                        key={colName}
                                        className={`rounded-lg border px-2 py-1 text-xs font-semibold ${mappedSourceCols.has(colName)
                                                ? "border-blue-500/30 bg-blue-500/10 text-blue-200"
                                                : "border-[#30363d] text-zinc-400"
                                            }`}
                                    >
                                        {colName}
                                    </span>
                                ))}
                            </div>
                            <div className="mt-2 text-xs text-zinc-500">
                                Selected source columns: {mappedSourceCols.size}/{sourceColsForTable.length}
                            </div>

                            <div className="mt-4 text-xs font-bold uppercase tracking-[0.16em] text-zinc-500">
                                Target Table Columns ({targetColsForTable.length})
                            </div>
                            <div className="mt-2 flex flex-wrap gap-2">
                                {targetColsForTable.map((colName) => (
                                    <span
                                        key={colName}
                                        className={`rounded-lg border px-2 py-1 text-xs font-semibold ${mappedTargetCols.has(colName)
                                                ? "border-emerald-500/30 bg-emerald-500/10 text-emerald-200"
                                                : "border-[#30363d] text-zinc-400"
                                            }`}
                                    >
                                        {colName}
                                    </span>
                                ))}
                                {targetColsForTable.length === 0 ? (
                                    <span className="text-sm text-zinc-600">No target columns detected</span>
                                ) : null}
                            </div>
                            <div className="mt-2 text-xs text-zinc-500">
                                Unmapped target columns: {unmappedTargetCols.length}
                            </div>
                        </div>

                        <div className="overflow-x-auto">
                            <table className="w-full border-collapse text-left">
                                <tbody className="divide-y divide-[#30363d]/30">
                                    {(data.columns || []).map((col, index) => {
                                        const legacyKey = `${legacyTable}.${col.legacy}`;
                                        const availableTargetCols = targetColsForTable;
                                        const selectedTargetCol = availableTargetCols.includes(col.target) ? col.target : "";

                                        return (
                                            <tr key={`${col.legacy}-${index}`} className="group hover:bg-[#1f242c]">
                                                <td className="w-[34%] pl-4 pr-3 py-3">
                                                    <div className="flex flex-col">
                                                        <span className="font-mono text-sm font-semibold text-zinc-200">{col.legacy}</span>
                                                        <span className="text-[11px] font-bold uppercase tracking-[0.12em] text-zinc-500">{col.legacy_type}</span>
                                                    </div>
                                                </td>
                                                <td className="w-10 px-2 py-3 text-center">
                                                    <ArrowRight className="mx-auto h-4 w-4 text-zinc-700 transition-colors group-hover:text-zinc-400" />
                                                </td>
                                                <td className="pl-2 pr-4 py-3">
                                                    <div className="flex flex-col gap-2">
                                                        <div className="flex items-center gap-2">
                                                            <div className="relative flex-1">
                                                                <select
                                                                    className={`w-full appearance-none rounded-xl border border-[#30363d]/70 bg-[#0d1117] pl-3 pr-8 py-2 font-mono text-sm outline-none transition-all hover:border-zinc-600 ${selectedTargetCol ? "text-orange-300" : "italic text-zinc-500"
                                                                        }`}
                                                                    value={selectedTargetCol}
                                                                    disabled={!currentTargetTable || availableTargetCols.length === 0}
                                                                    onChange={(e) => {
                                                                        const nextTargetCol = (e.target.value || "").trim();
                                                                        if (!currentTargetTable) return;
                                                                        onColumnChange(
                                                                            legacyKey,
                                                                            nextTargetCol ? `${currentTargetTable}.${nextTargetCol}` : "NULL"
                                                                        );
                                                                    }}
                                                                >
                                                                    <option value="">
                                                                        {availableTargetCols.length > 0 ? "IGNORE / UNMAPPED" : "No target columns"}
                                                                    </option>
                                                                    {availableTargetCols.map((targetCol) => (
                                                                        <option key={targetCol} value={targetCol}>{targetCol}</option>
                                                                    ))}
                                                                </select>
                                                                <ChevronDown className="pointer-events-none absolute right-3 top-1/2 h-4 w-4 -translate-y-1/2 text-zinc-500" />
                                                            </div>
                                                            <button
                                                                type="button"
                                                                className="rounded-xl border border-[#30363d]/70 px-2 py-2 text-xs font-bold text-zinc-400 hover:border-zinc-500 hover:text-zinc-200"
                                                                onClick={() => onColumnChange(legacyKey, "NULL")}
                                                                title="Ignore this column"
                                                            >
                                                                IGN
                                                            </button>
                                                        </div>

                                                        {selectedTargetCol ? (
                                                            <div className="flex flex-wrap items-center gap-3">
                                                                <div className="flex items-center gap-2">
                                                                    <Type className="h-3.5 w-3.5 text-zinc-600" />
                                                                    <span className="text-xs font-bold text-zinc-400">
                                                                        {targetColumnTypes[selectedTargetCol] || "TYPE"}
                                                                    </span>
                                                                </div>
                                                                <div className="h-3 w-px bg-zinc-800" />
                                                                <select
                                                                    className="cursor-pointer border-none bg-transparent p-0 text-xs font-bold uppercase text-blue-300 outline-none"
                                                                    value={conversionMapping[legacyKey] || "auto"}
                                                                    onChange={(e) => onConversionChange(legacyKey, e.target.value)}
                                                                >
                                                                    {POSTGRES_TYPES.map((group) => (
                                                                        group.types ? (
                                                                            <optgroup key={group.label} label={group.label} className="bg-[#0d1117] text-[10px]">
                                                                                {group.types.map((typeOption) => (
                                                                                    <option key={typeOption.value} value={typeOption.value}>{typeOption.label}</option>
                                                                                ))}
                                                                            </optgroup>
                                                                        ) : (
                                                                            <option key={group.value} value={group.value}>{group.label}</option>
                                                                        )
                                                                    ))}
                                                                </select>
                                                            </div>
                                                        ) : null}
                                                    </div>
                                                </td>
                                            </tr>
                                        );
                                    })}
                                </tbody>
                            </table>
                        </div>

                        {currentTargetTable && unmappedTargetCols.length > 0 ? (
                            <div className="border-t border-[#30363d]/50 bg-[#0d1117]/40 px-4 py-4">
                                <div className="flex flex-col gap-2 lg:flex-row lg:items-start lg:justify-between">
                                    <div>
                                        <div className="text-xs font-bold uppercase tracking-[0.16em] text-amber-300">
                                            Defaults For Extra Target Columns
                                        </div>
                                        <p className="mt-2 max-w-3xl text-sm text-zinc-400">
                                            These values are used only when the target table has columns with no source mapping.
                                            Plain text is quoted automatically. Use <span className="font-mono text-zinc-300">NULL</span> for nulls or <span className="font-mono text-zinc-300">sql:NOW()</span> for SQL expressions.
                                        </p>
                                    </div>
                                    <div className="rounded-full border border-amber-500/30 bg-amber-500/10 px-3 py-1 text-xs font-bold text-amber-200">
                                        {unmappedTargetCols.length} extra target columns
                                    </div>
                                </div>

                                <div className="mt-4 grid gap-3">
                                    {unmappedTargetCols.map((targetCol) => {
                                        const defaultKey = `${currentTargetTable}.${targetCol}`;
                                        const currentValue = targetColumnDefaults?.[defaultKey] || "";

                                        return (
                                            <div
                                                key={targetCol}
                                                className="grid gap-3 rounded-2xl border border-[#30363d]/60 bg-[#11161d] p-4 lg:grid-cols-[minmax(0,1.1fr)_minmax(0,1.6fr)_auto]"
                                            >
                                                <div className="min-w-0">
                                                    <div className="font-mono text-sm font-semibold text-amber-200">{targetCol}</div>
                                                    <div className="mt-1 flex items-center gap-2 text-[11px] font-bold uppercase tracking-[0.12em] text-zinc-500">
                                                        <Type className="h-3.5 w-3.5 text-zinc-600" />
                                                        <span>{targetColumnTypes[targetCol] || "TYPE"}</span>
                                                    </div>
                                                </div>

                                                <input
                                                    type="text"
                                                    value={currentValue}
                                                    onChange={(e) => onTargetColumnDefaultChange?.(currentTargetTable, targetCol, e.target.value)}
                                                    placeholder="Example: 0, pending, NULL, sql:NOW()"
                                                    className="w-full rounded-xl border border-[#30363d]/70 bg-[#0d1117] px-3 py-2 text-sm text-zinc-100 outline-none transition-colors hover:border-zinc-600 focus:border-amber-400"
                                                />

                                                <button
                                                    type="button"
                                                    onClick={() => onTargetColumnDefaultChange?.(currentTargetTable, targetCol, "")}
                                                    className="rounded-xl border border-[#30363d]/70 px-3 py-2 text-xs font-bold uppercase tracking-[0.12em] text-zinc-400 transition-colors hover:border-zinc-500 hover:text-zinc-200"
                                                >
                                                    Clear
                                                </button>
                                            </div>
                                        );
                                    })}
                                </div>
                            </div>
                        ) : null}
                    </div>
                )}
            </div>
        </div>
    );
}
