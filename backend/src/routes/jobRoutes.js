const express = require('express');
const router = express.Router();
const { createJob, getJobs, getJobById } = require('../controllers/jobController');
const { protect, admin } = require('../middlewares/authMiddleware');

router.route('/').get(getJobs).post(protect, admin, createJob);
router.route('/:id').get(getJobById);

module.exports = router;
