# API Reference

## Base URL
```
http://localhost:3000/api
```

## Endpoints (Planned)

### Sessions

#### GET /api/sessions
Get all sessions with optional filtering.

**Query Parameters:**
- `project_id` (UUID): Filter by project
- `status` (string): Filter by status
- `tags` (string[]): Filter by tags
- `limit` (number): Results per page
- `offset` (number): Pagination offset

**Response:**
```json
{
  "sessions": [...],
  "total": 42,
  "limit": 20,
  "offset": 0
}
```

#### POST /api/sessions
Create a new session.

**Body:**
```json
{
  "title": "Debug Analytics Bug",
  "project_id": "uuid",
  "tags": ["debugging", "backend"]
}
```

### Search

#### GET /api/search
Full-text search across all sessions.

**Query Parameters:**
- `q` (string): Search query
- `filters` (object): Additional filters

**Response:**
```json
{
  "results": [...],
  "total": 15,
  "query": "async await"
}
```

### Quick Captures

#### POST /api/captures
Create quick capture.

**Body:**
```json
{
  "content": "Need to add cache leak detection",
  "capture_type": "idea",
  "priority": "high"
}
```

## Status Codes

- `200 OK`: Success
- `201 Created`: Resource created
- `400 Bad Request`: Invalid input
- `404 Not Found`: Resource not found
- `500 Internal Server Error`: Server error

## Authentication

Authentication to be implemented in Phase 5 (Team Collaboration).
