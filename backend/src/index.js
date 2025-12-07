require('dotenv').config();
const express = require('express');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

const exploreRoutes = require('./explore/exploreRoutes');

app.get('/', (req, res) => {
  res.send('GramPulse Backend is running!');
});

app.use('/api/explore', exploreRoutes);

app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});
