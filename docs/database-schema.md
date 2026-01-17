# Database Schema

## Overview

DocDevSystem uses PostgreSQL for data storage with full-text search capabilities.

## Core Tables

### projects
Stores information about software projects being tracked.

| Column | Type | Description |
|--------|------|-------------|
| id | UUID | Primary key |
| name | VARCHAR(255) | Project name |
| description | TEXT | Project description |
| tech_stack | TEXT[] | Technologies used |
| status | VARCHAR(20) | active/archived |
| created_at | TIMESTAMP | Creation timestamp |
| updated_at | TIMESTAMP | Last update timestamp |

### sessions
Individual development/debugging sessions.

| Column | Type | Description |
|--------|------|-------------|
| id | UUID | Primary key |
| project_id | UUID | Foreign key to projects |
| title | TEXT | Session title |
| description | TEXT | Session description |
| session_date | TIMESTAMP | When session occurred |
| duration_minutes | INTEGER | Session duration |
| status | VARCHAR(20) | active/completed/archived |
| tags | TEXT[] | Categorization tags |

### session_entries
Individual captures within a session (thoughts, code, Q&A).

| Column | Type | Description |
|--------|------|-------------|
| id | UUID | Primary key |
| session_id | UUID | Foreign key to sessions |
| entry_type | VARCHAR(20) | thought/code/error/solution |
| content | TEXT | Entry content |
| timestamp | TIMESTAMP | Entry timestamp |
| is_highlighted | BOOLEAN | Highlight flag |
| highlight_category | VARCHAR(50) | Category if highlighted |

### quick_captures
Quick notes/ideas captured during development.

| Column | Type | Description |
|--------|------|-------------|
| id | UUID | Primary key |
| content | TEXT | Capture content |
| capture_type | VARCHAR(20) | idea/todo/bug/question |
| priority | VARCHAR(10) | low/medium/high/urgent |
| status | VARCHAR(20) | inbox/processed/archived |
| session_id | UUID | Optional link to session |
| project_id | UUID | Optional link to project |

## Indexes

- Full-text search on `session_entries.content`
- GIN index on array columns (tags)
- Date indexes for temporal queries
- Status indexes for filtering

## Future Enhancements

- Relationship tables for knowledge graph
- Team annotation tables
- Learning path tables
- Export history tracking
