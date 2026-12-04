const classTables = [
  "students",
  "adults",
  "permissions",
  "classes",
  "class_sessions",
  "roster",
  "events",
  "operations",
  "backups",
];

export function recordTables(version) {
  if (version === 1) return classTables;
  if (version === 2) {
    // Restore saved person IDs first. Deferred class references resolve on commit.
    return ["people", ...classTables, "households", "household_members"];
  }
  throw new Error("Use backup tools compatible with this schema version.");
}
