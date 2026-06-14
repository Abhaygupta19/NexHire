const fetch = require('node-fetch'); // For older node, or use global fetch in Node 18+

const GROQ_API_URL = 'https://api.groq.com/openai/v1/chat/completions';

const getGroqCompletion = async (messages) => {
  try {
    const response = await fetch(GROQ_API_URL, {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${process.env.GROQ_API_KEY}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model: 'mixtral-8x7b-32768', // High performance model
        messages: messages,
        temperature: 0.7,
        max_tokens: 1024,
      }),
    });

    const data = await response.json();
    if (data.error) {
      throw new Error(data.error.message);
    }
    return data.choices[0].message.content;
  } catch (error) {
    console.error('Groq AI Error:', error);
    throw error;
  }
};

module.exports = { getGroqCompletion };
