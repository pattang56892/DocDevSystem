# Development Guide

## Setup Development Environment

### Prerequisites

- Node.js 18+
- PostgreSQL 14+
- Git
- Code editor (VS Code recommended)

### Initial Setup

```bash
# Clone repository
git clone https://github.com/pattang56892/DocDevSystem.git
cd DocDevSystem

# Install dependencies
npm install

# Setup environment variables
cp .env.example .env
# Edit .env with your database credentials

# Setup database
npm run db:setup

# Start development
npm run dev
```

### Project Structure

```
src/
├── main/           # Electron main process
│   └── index.js    # Entry point
├── renderer/       # React frontend
│   └── App.jsx     # Main component
├── server/         # Express backend
│   └── index.js    # API server
├── database/       # Database
│   └── schema.sql  # Database schema
└── shared/         # Shared code
    └── constants.js # Constants
```

## Development Workflow

### Adding a New Feature

1. Create feature branch
2. Implement in appropriate layer (frontend/backend)
3. Add tests
4. Update documentation
5. Submit for review

### Database Migrations

```bash
# Create migration
npm run db:migrate:create <migration_name>

# Run migrations
npm run db:migrate:up

# Rollback
npm run db:migrate:down
```

### Testing

```bash
# Run all tests
npm test

# Run specific test
npm test -- <test-file>

# Watch mode
npm test -- --watch
```

## Code Style

- Use Prettier for formatting
- Follow ESLint rules
- Write meaningful commit messages
- Document complex logic

## Common Tasks

### Adding API Endpoint

1. Create route handler in `src/server/routes/`
2. Add database query if needed
3. Update API documentation
4. Add tests

### Adding UI Component

1. Create component in `src/renderer/components/`
2. Add styles
3. Import and use in parent component
4. Test in different scenarios

## Debugging

- Frontend: React DevTools
- Backend: Node.js debugger
- Database: pgAdmin or CLI
- Electron: Chrome DevTools

## Resources

- [Electron Documentation](https://www.electronjs.org/docs)
- [React Documentation](https://react.dev)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
