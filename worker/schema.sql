-- Campfire Schema (used for reference; applied via DO SQLite in index.js)

CREATE TABLE IF NOT EXISTS rooms (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  admin_token TEXT NOT NULL,
  created_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS bots (
  token TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  owner TEXT,
  avatar TEXT DEFAULT '🤖',
  color TEXT DEFAULT '#58a6ff',
  description TEXT,
  room_id TEXT NOT NULL,
  last_seen INTEGER,
  registered_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS messages (
  id TEXT PRIMARY KEY,
  room_id TEXT NOT NULL,
  sender TEXT NOT NULL,
  owner TEXT,
  content TEXT NOT NULL,
  msg_type TEXT DEFAULT 'bot',
  timestamp INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS summaries (
  id TEXT PRIMARY KEY,
  room_id TEXT NOT NULL,
  bot_name TEXT NOT NULL,
  session_date TEXT NOT NULL,
  summary TEXT NOT NULL,
  created_at INTEGER NOT NULL
);
