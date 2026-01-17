-- ============================================
-- DocDevSystem Database Schema
-- Generic schema for development session tracking
-- ============================================

-- Projects table
CREATE TABLE IF NOT EXISTS projects (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    tech_stack TEXT[],
    status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Sessions table
CREATE TABLE IF NOT EXISTS sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id UUID REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    session_date TIMESTAMP DEFAULT NOW(),
    duration_minutes INTEGER,
    status VARCHAR(20) DEFAULT 'active',
    tags TEXT[],
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_sessions_project ON sessions(project_id);
CREATE INDEX idx_sessions_date ON sessions(session_date DESC);
CREATE INDEX idx_sessions_tags ON sessions USING GIN(tags);

-- Session entries table
CREATE TABLE IF NOT EXISTS session_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID REFERENCES sessions(id) ON DELETE CASCADE,
    entry_type VARCHAR(20) NOT NULL,
    content TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT NOW(),
    is_highlighted BOOLEAN DEFAULT FALSE,
    highlight_category VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_entries_session ON session_entries(session_id);
CREATE INDEX idx_entries_highlighted ON session_entries(is_highlighted) WHERE is_highlighted = TRUE;
CREATE INDEX idx_entries_content_fts ON session_entries USING GIN(to_tsvector('english', content));

-- Quick captures table
CREATE TABLE IF NOT EXISTS quick_captures (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    content TEXT NOT NULL,
    capture_type VARCHAR(20) DEFAULT 'idea',
    priority VARCHAR(10) DEFAULT 'medium',
    status VARCHAR(20) DEFAULT 'inbox',
    session_id UUID REFERENCES sessions(id),
    project_id UUID REFERENCES projects(id),
    tags TEXT[],
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_quick_captures_status ON quick_captures(status);
