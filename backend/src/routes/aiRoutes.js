const express = require('express');
const router = express.Router();
const { analyzeResume, generateChatResponse } = require('../controllers/aiController');

router.post('/analyze-resume', analyzeResume);
router.post('/chat', generateChatResponse);

module.exports = router;
