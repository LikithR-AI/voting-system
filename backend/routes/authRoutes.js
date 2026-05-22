const express = require('express');
const router = express.Router();
const { register, verifyOTPHandler, resendOTPHandler, login } = require('../controllers/authController');
const limiter = require('../middleware/rateLimiter');

router.post('/register', limiter, register);
router.post('/verify-otp', limiter, verifyOTPHandler);
router.post('/resend-otp', limiter, resendOTPHandler);
router.post('/login', limiter, login);

module.exports = router;
