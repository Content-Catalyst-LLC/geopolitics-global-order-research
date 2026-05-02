PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS regions (
    region_key TEXT PRIMARY KEY,
    region_name TEXT NOT NULL,
    region_type TEXT NOT NULL,
    parent_region TEXT,
    description TEXT,
    priority INTEGER DEFAULT 3,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS actors (
    actor_key TEXT PRIMARY KEY,
    actor_name TEXT NOT NULL,
    actor_type TEXT NOT NULL,
    primary_region TEXT,
    description TEXT,
    priority INTEGER DEFAULT 3,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (primary_region) REFERENCES regions(region_key)
);

CREATE TABLE IF NOT EXISTS institutions (
    institution_key TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    type TEXT NOT NULL,
    region_key TEXT,
    official_url TEXT,
    notes TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (region_key) REFERENCES regions(region_key)
);

CREATE TABLE IF NOT EXISTS alliances (
    alliance_key TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    alliance_type TEXT NOT NULL,
    region_key TEXT,
    formation_year INTEGER,
    official_url TEXT,
    notes TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (region_key) REFERENCES regions(region_key)
);

CREATE TABLE IF NOT EXISTS conflicts (
    conflict_key TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    region_key TEXT,
    start_year INTEGER,
    end_year INTEGER,
    status TEXT NOT NULL,
    primary_actors TEXT,
    source_focus TEXT,
    notes TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (region_key) REFERENCES regions(region_key)
);

CREATE TABLE IF NOT EXISTS strategic_concepts (
    concept_key TEXT PRIMARY KEY,
    concept_name TEXT NOT NULL,
    concept_family TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 3,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS planned_articles (
    slug TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('planned', 'drafting', 'published', 'archived')),
    domain_key TEXT NOT NULL,
    priority INTEGER DEFAULT 3,
    article_type TEXT,
    source_focus TEXT,
    notes TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS source_register (
    source_key TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    institution_or_author TEXT NOT NULL,
    year TEXT,
    source_type TEXT NOT NULL,
    official_url TEXT,
    notes TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS source_hierarchy (
    source_tier INTEGER NOT NULL,
    source_type TEXT PRIMARY KEY,
    description TEXT NOT NULL,
    preferred_use TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_regions_parent ON regions(parent_region);
CREATE INDEX IF NOT EXISTS idx_actors_region ON actors(primary_region);
CREATE INDEX IF NOT EXISTS idx_institutions_region ON institutions(region_key);
CREATE INDEX IF NOT EXISTS idx_alliances_region ON alliances(region_key);
CREATE INDEX IF NOT EXISTS idx_conflicts_region ON conflicts(region_key);
CREATE INDEX IF NOT EXISTS idx_conflicts_status ON conflicts(status);
CREATE INDEX IF NOT EXISTS idx_conflicts_start_year ON conflicts(start_year);
CREATE INDEX IF NOT EXISTS idx_concepts_family ON strategic_concepts(concept_family);
CREATE INDEX IF NOT EXISTS idx_planned_articles_domain ON planned_articles(domain_key);
CREATE INDEX IF NOT EXISTS idx_planned_articles_status ON planned_articles(status);
CREATE INDEX IF NOT EXISTS idx_source_register_type ON source_register(source_type);
