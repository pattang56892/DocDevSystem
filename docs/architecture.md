# Architecture Overview

## System Architecture

DocDevSystem follows a client-server architecture with an Electron wrapper for desktop deployment.

### Components

```
┌─────────────────────────────────────────────┐
│           Electron App (Desktop)            │
├─────────────────────────────────────────────┤
│                                             │
│  ┌────────────┐         ┌────────────┐     │
│  │  Renderer  │◄───────►│    Main    │     │
│  │  (React)   │         │  Process   │     │
│  └────────────┘         └────────────┘     │
│       │                       │             │
└───────┼───────────────────────┼─────────────┘
        │                       │
        ▼                       ▼
┌────────────────┐    ┌──────────────────┐
│  Express API   │    │  File System     │
│   (Backend)    │    │  Integration     │
└────────────────┘    └──────────────────┘
        │
        ▼
┌────────────────┐
│  PostgreSQL    │
│   Database     │
└────────────────┘
```

### Data Flow

1. **Session Capture**: User interactions → React UI → Express API → PostgreSQL
2. **Search**: Search query → PostgreSQL FTS → Results → React UI
3. **File Import**: File selection → Parser → Database insertion
4. **Quick Capture**: Hotkey → Electron → Express API → Database

### Technology Choices

- **Electron**: Cross-platform desktop deployment
- **React**: Modern, component-based UI
- **Express**: Lightweight, flexible backend
- **PostgreSQL**: Full-text search, JSON support, reliability

## Security Considerations

- API keys stored in environment variables
- Database credentials in .env (not committed)
- User data encrypted at rest (future enhancement)

## Scalability

- Database indexes for performance
- Pagination for large result sets
- Lazy loading for UI components
