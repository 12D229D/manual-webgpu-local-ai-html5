-- Esquema SQLite para manual-webgpu-local-ai-html5
-- Persistencia de marcadores, notas de estudio y configuraciones de VRAM

CREATE TABLE IF NOT EXISTS reading_progress (
  chapter_id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  completed INTEGER DEFAULT 0,
  last_read_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  notes TEXT DEFAULT ''
);

CREATE TABLE IF NOT EXISTS saved_vram_configs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  model_name TEXT NOT NULL,
  param_size_b REAL NOT NULL,
  quant_format TEXT NOT NULL,
  context_tokens INTEGER NOT NULL,
  kv_cache_type TEXT NOT NULL,
  vram_weights_gb REAL NOT NULL,
  vram_kv_gb REAL NOT NULL,
  vram_total_gb REAL NOT NULL,
  fits_hardware INTEGER DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS quiz_results (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  score INTEGER NOT NULL,
  total INTEGER NOT NULL,
  percentage REAL NOT NULL,
  completed_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
