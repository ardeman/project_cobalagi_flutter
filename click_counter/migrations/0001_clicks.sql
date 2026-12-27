CREATE TABLE clicks (
  day TEXT NOT NULL,
  button TEXT NOT NULL,
  count INTEGER NOT NULL,
  PRIMARY KEY (day, button)
) WITHOUT ROWID;
