const express = require('express');
const router = express.Router();
const User = require('../models/User');

router.get('/profile', async (req, res) => {
  // Logic to get profile from token
  res.json({ success: true, message: 'Profile endpoint' });
});

module.exports = router;
