-- Migration 0002: Add analytics_events table
CREATE TABLE IF NOT EXISTS analytics_events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  project_id TEXT DEFAULT 'syft',
  visitor_id TEXT NOT NULL,
  event_name TEXT NOT NULL,
  path TEXT NOT NULL,
  referrer TEXT,
  data TEXT,
  country TEXT,
  browser TEXT,
  device TEXT,
  is_bot BOOLEAN DEFAULT 0,
  created_at TEXT DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_analytics_project_created ON analytics_events(project_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_analytics_event_name ON analytics_events(project_id, event_name, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_analytics_visitor ON analytics_events(project_id, visitor_id, created_at DESC);
