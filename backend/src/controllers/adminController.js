const Branding = require('../models/Branding');
const User = require('../models/User');
const Job = require('../models/Job');
const AuditLog = require('../models/AuditLog');

exports.getDashboardStats = async (req, res) => {
  try {
    const totalUsers = await User.countDocuments();
    const totalJobs = await Job.countDocuments();
    const recentLogs = await AuditLog.find().sort({ timestamp: -1 }).limit(10);

    res.json({
      success: true,
      data: {
        totalUsers,
        totalJobs,
        recentLogs,
        revenue: 12500 // Mock data
      }
    });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.updateBranding = async (req, res) => {
  try {
    const branding = await Branding.findOneAndUpdate({}, req.body, { upsert: true, new: true });

    // Log the action
    await AuditLog.create({
      action: 'UPDATE_BRANDING',
      user: req.user._id,
      details: req.body
    });

    res.json({ success: true, data: branding });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};
