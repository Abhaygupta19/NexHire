const express = require('express');
const router = express.Router();
const Branding = require('../models/Branding');

router.get('/branding', async (req, res) => {
  try {
    let branding = await Branding.findOne({ isActive: true });
    if (!branding) {
      branding = await Branding.create({ appName: 'NexHire' });
    }
    res.json({ success: true, data: branding });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

router.post('/branding', async (req, res) => {
  try {
    const branding = await Branding.findOneAndUpdate({ isActive: true }, req.body, { new: true, upsert: true });
    res.json({ success: true, data: branding });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});

module.exports = router;
