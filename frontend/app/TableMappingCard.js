"use client";

import {
    Play,
    Loader2,
    CheckCircle,
    XCircle,
    Database,
    ExternalLink
} from "lucide-react";

export default function TableMappingCard({
    legacyTable,
    data,
    migrationState = "idle",
    migrationMessage = "",
    isGlobalMigrating = false,
    targetStructure,
    onMigrateTable,
    onExpand
}) {
    const isMigrating = migrationState === "loading";
    const isSuccess = migrationState === "success";
    const isError = migrationState === "error";
    const hasTargetTable = !!data?.targetTable && data.targetTable !== "SKIP";
    const disableMigrate = !hasTargetTable || isMigrating || isGlobalMigrating;
    const currentTargetTable = data?.targetTable;
    const targetTableEntry = (currentTargetTable && targetStructure && targetStructure[currentTargetTable]) || null;
    let targetColsForTable = targetTableEntry || [];

    if (targetColsForTable && !Array.isArray(targetColsForTable) && targetColsForTable.columns) {
        targetColsForTable = Array.isArray(targetColsForTable.columns)
            ? targetColsForTable.columns
            : Object.keys(targetColsForTable.columns);
    }

    targetColsForTable = Array.isArray(targetColsForTable) ? targetColsForTable : [];

    const sourceColsForTable = (data?.columns || []).map((col) => col?.legacy).filter(Boolean);
    const mappedColumnCount = (data?.columns || []).filter((col) => col?.target).length;
    const sourceCoverage = sourceColsForTable.length > 0 ? Math.round((mappedColumnCount / sourceColsForTable.length) * 100) : 0;

    return (
        <div className="animate-slide overflow-hidden rounded-2xl border border-[#30363d] bg-[#161b22] shadow-[0_10px_30px_rgba(0,0,0,0.18)] transition-transform hover:-translate-y-0.5">
            <div className="border-b border-[#30363d] bg-[linear-gradient(135deg,rgba(13,17,23,0.85),rgba(22,27,34,0.95))] px-4 py-4">
                <div className="flex items-start justify-between gap-4">
                    <div className="min-w-0 flex-1">
                        <div className="flex items-center gap-3">
                            <div className="rounded-xl border border-blue-500/20 bg-blue-500/10 p-2">
                                <Database className="h-5 w-5 text-blue-400" />
                            </div>
                            <div className="min-w-0">
                                <div className="truncate text-base font-bold text-white">{legacyTable}</div>
                                <div className="mt-1 text-sm text-zinc-400">
                                    {hasTargetTable ? `Mapped to ${currentTargetTable}` : "No target table selected"}
                                </div>
                            </div>
                        </div>

                        <div className="mt-3 flex flex-wrap gap-2">
                            <span className="rounded-full border border-blue-500/30 bg-blue-500/10 px-3 py-1 text-xs font-bold text-blue-200">
                                Coverage {sourceCoverage}%
                            </span>
                            <span className="rounded-full border border-[#30363d] px-3 py-1 text-xs font-bold text-zinc-300">
                                Source columns {sourceColsForTable.length}
                            </span>
                            <span className="rounded-full border border-[#30363d] px-3 py-1 text-xs font-bold text-zinc-300">
                                Mapped columns {mappedColumnCount}
                            </span>
                            {hasTargetTable ? (
                                <span className="rounded-full border border-emerald-500/30 bg-emerald-500/10 px-3 py-1 text-xs font-bold text-emerald-200">
                                    Target columns {targetColsForTable.length}
                                </span>
                            ) : null}
                        </div>
                    </div>

                    <div className="flex shrink-0 flex-col items-end gap-2">
                        <button
                            type="button"
                            onClick={() => onMigrateTable?.(legacyTable)}
                            disabled={disableMigrate}
                            className={`inline-flex items-center gap-2 rounded-xl border px-3 py-2 text-xs font-bold transition-colors ${
                                !hasTargetTable
                                    ? "cursor-not-allowed border-[#30363d] text-zinc-600"
                                    : isError
                                        ? "border-red-500/40 text-red-300 hover:bg-red-500/10"
                                        : isSuccess
                                            ? "border-green-500/40 text-green-300 hover:bg-green-500/10"
                                            : "border-blue-500/40 text-blue-300 hover:bg-blue-500/10"
                            }`}
                            title={!hasTargetTable ? "Select a target table first" : "Migrate this table"}
                        >
                            {isMigrating ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
                            {!isMigrating && isSuccess ? <CheckCircle className="h-4 w-4" /> : null}
                            {!isMigrating && isError ? <XCircle className="h-4 w-4" /> : null}
                            {!isMigrating && !isSuccess && !isError ? <Play className="h-4 w-4" /> : null}
                            <span>{isMigrating ? "RUNNING" : "MIGRATE"}</span>
                        </button>

                        <button
                            type="button"
                            onClick={() => onExpand?.(legacyTable)}
                            className="inline-flex items-center gap-2 rounded-xl border border-[#30363d] px-3 py-2 text-xs font-bold text-zinc-300 transition-colors hover:bg-[#0d1117]"
                        >
                            <span>OPEN DETAIL</span>
                            <ExternalLink className="h-4 w-4" />
                        </button>
                    </div>
                </div>
            </div>

            {migrationMessage ? (
                <div className={`px-4 py-3 text-sm font-medium ${
                    isError ? "bg-red-500/5 text-red-200" : isSuccess ? "bg-green-500/5 text-green-200" : "bg-[#0d1117]/20 text-zinc-300"
                }`}>
                    {migrationMessage}
                </div>
            ) : null}
        </div>
    );
}
