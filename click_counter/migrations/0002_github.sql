-- GitHub's own download counts, one row per release, refreshed on a schedule.
CREATE TABLE github (
  tag TEXT PRIMARY KEY,
  published TEXT NOT NULL,
  android INTEGER NOT NULL,
  windows INTEGER NOT NULL,
  linux INTEGER NOT NULL,
  macos INTEGER NOT NULL
) WITHOUT ROWID;
