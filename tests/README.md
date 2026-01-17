# Tests

## Test Structure

```
tests/
├── unit/           # Unit tests
├── integration/    # Integration tests
└── e2e/            # End-to-end tests
```

## Running Tests

```bash
# All tests
npm test

# Unit tests only
npm run test:unit

# Integration tests
npm run test:integration

# E2E tests
npm run test:e2e
```

## Writing Tests

### Unit Tests

Test individual functions/components in isolation.

### Integration Tests

Test API endpoints and database operations.

### E2E Tests

Test complete user workflows.

## Test Coverage

Aim for:
- 80%+ code coverage
- All critical paths tested
- Edge cases covered
