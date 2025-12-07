const express = require('express');
const router = express.Router();
const { startScraping, stopScraping, getPosts } = require('./exploreController');

router.post('/start', startScraping);
router.post('/stop', stopScraping);
router.get('/posts', getPosts);

module.exports = router;
