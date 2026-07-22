const express = require('express');
const bodyParser = require('body-parser');
const axios = require('axios');
const path = require('path');

const app = express();
const PORT = 3000;

// Middleware
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, 'public')));

// Serve HTML page
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'views', 'index.html'));
});

// Handle form submission and forward to Flask backend
app.post('/submit', async (req, res) => {
  try {
    // ✅ Use backend service name + internal port
    // const response = await axios.post('http://backend:7000/api/data', req.body);
    const response = await axios.post('http://127.0.0.1:7000/api/data', req.body);
    res.send(`<h2>Response from Flask:</h2><p>${response.data.message}</p>`);
  } catch (error) {
    console.error('❌ Error connecting to Flask backend:', error.message);
    res.send('<p>Error connecting to Flask backend.</p>');
  }
});

// Start server
app.listen(PORT, () => {
  console.log(`Frontend running on http://localhost:${PORT}`);
});
