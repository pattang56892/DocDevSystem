/**
 * Shared Constants
 * Used across frontend, backend, and Electron processes
 */

// Highlight categories
const HIGHLIGHT_CATEGORIES = {
  CRITICAL_BUG: 'critical_bug',
  LEARNING_MOMENT: 'learning_moment',
  BEST_PRACTICE: 'best_practice',
  ARCHITECTURAL_DECISION: 'architectural_decision',
  PATTERN_DISCOVERY: 'pattern_discovery',
  REFERENCE: 'reference'
};

// Session statuses
const SESSION_STATUSES = {
  ACTIVE: 'active',
  PAUSED: 'paused',
  COMPLETED: 'completed',
  ARCHIVED: 'archived'
};

// Entry types
const ENTRY_TYPES = {
  THOUGHT: 'thought',
  QUESTION: 'question',
  ANSWER: 'answer',
  CODE: 'code',
  ERROR: 'error',
  SOLUTION: 'solution'
};

module.exports = {
  HIGHLIGHT_CATEGORIES,
  SESSION_STATUSES,
  ENTRY_TYPES
};
