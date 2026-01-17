/**
 * Express Backend Server
 * Handles API endpoints, database operations, and business logic
 */

const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(express.json());

// API Routes - to be implemented
app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', message: 'DocDevSystem API is running' });
});

// Placeholder for additional routes
// app.use('/api/sessions', require('./routes/sessions'));
// app.use('/api/highlights', require('./routes/highlights'));
// app.use('/api/search', require('./routes/search'));

app.listen(PORT, () => {
  console.log(`DocDevSystem server running on port ${PORT}`);
});

module.exports = app;
