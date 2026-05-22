const express = require('express');
const router = express.Router();
const authMiddleware = require('../middleware/authMiddleware');
const { adminLogin, getAllVoters, getFullResults } = require('../controllers/adminController');
const roleMiddleware = require('../middleware/roleMiddleware');

router.post('/login', adminLogin);
router.get('/voters', authMiddleware, roleMiddleware('superadmin'), getAllVoters);
router.get('/results', authMiddleware, roleMiddleware('superadmin'), getFullResults);

module.exports = router;