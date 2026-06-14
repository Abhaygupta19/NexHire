const mongoose = require('mongoose');

const brandingSchema = new mongoose.Schema({
  appName: { type: String, default: 'NexHire' },
  logoUrl: { type: String, default: 'https://placeholder.com/logo.png' },
  faviconUrl: { type: String },
  splashImageUrl: { type: String },
  primaryColor: { type: String, default: '#2196F3' },
  secondaryColor: { type: String, default: '#FFC107' },
  backgroundColor: { type: String, default: '#FFFFFF' },
  fontFamily: { type: String, default: 'Roboto' },
  homepageBanners: [{
    imageUrl: String,
    actionUrl: String,
    title: String
  }],
  aiPrompts: {
    careerCoach: String,
    resumeAnalyzer: String
  },
  isActive: { type: Boolean, default: true }
}, { timestamps: true });

module.exports = mongoose.model('Branding', brandingSchema);
