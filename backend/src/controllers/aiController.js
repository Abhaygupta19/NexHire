const { getGroqCompletion } = require('../services/aiService');

exports.analyzeResume = async (req, res) => {
  try {
    const { resumeText } = req.body; // Assuming text is extracted and sent from frontend

    if (!resumeText) {
      return res.status(400).json({ success: false, message: 'Resume text is required' });
    }

    const prompt = [
      {
        role: 'system',
        content: 'You are an expert HR and Career Coach. Analyze the provided resume text. Return a JSON object with: score (out of 100), summary (short), strengths (array), weaknesses (array), and suggestions (array).'
      },
      {
        role: 'user',
        content: resumeText
      }
    ];

    const aiResult = await getGroqCompletion(prompt);

    // Attempt to parse JSON if AI returned a JSON string
    let parsedResult;
    try {
      parsedResult = JSON.parse(aiResult);
    } catch (e) {
      parsedResult = { rawText: aiResult };
    }

    res.json({ success: true, data: parsedResult });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

exports.generateChatResponse = async (req, res) => {
  try {
    const { message, history } = req.body;

    const messages = [
      {
        role: 'system',
        content: 'You are NexHire AI Career Coach. You help users with job searching, resume tips, interview prep, and career growth. Be encouraging and professional.'
      },
      ...(history || []),
      { role: 'user', content: message }
    ];

    const aiResponse = await getGroqCompletion(messages);
    res.json({ success: true, data: aiResponse });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};
