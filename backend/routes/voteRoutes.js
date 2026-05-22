const express = require('express');
const router = express.Router();
const authMiddleware = require('../middleware/authMiddleware');
const { vote, results } = require('../controllers/voteController');

router.post('/cast', authMiddleware, vote);
router.get('/results/:state/:constituency', results);
router.get('/results/:constituency', results);

module.exports = router;
