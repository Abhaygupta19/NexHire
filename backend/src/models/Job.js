const mongoose = require('mongoose');

const jobSchema = new mongoose.Schema({
  title: { type: String, required: true },
  description: { type: String, required: true },
  company: { type: mongoose.Schema.Types.ObjectId, ref: 'Company', required: true },
  location: { type: String, required: true },
  type: {
    type: String,
    enum: ['Full-time', 'Part-time', 'Remote', 'Contract', 'Internship'],
    default: 'Full-time'
  },
  salaryRange: { type: String },
  requirements: [{ type: String }],
  responsibilities: [{ type: String }],
  category: { type: String },
  tags: [{ type: String }],
  isFeatured: { type: Boolean, default: false },
  status: { type: String, enum: ['open', 'closed'], default: 'open' },
  applicants: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }]
}, { timestamps: true });

jobSchema.index({ title: 'text', description: 'text', tags: 'text' });

module.exports = mongoose.model('Job', jobSchema);
