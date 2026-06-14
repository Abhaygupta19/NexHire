const express = require('express');
const router = express.Router();
const { getDashboardStats, updateBranding } = require('../controllers/adminController');
const { protect, admin } = require('../middlewares/authMiddleware');

router.get('/stats', protect, admin, getDashboardStats);
router.post('/branding', protect, admin, updateBranding);

module.exports = router;
