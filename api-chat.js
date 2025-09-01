// Simple AI Chat API for Research Presentations
// Run with: node api-chat.js

const express = require('express');
const cors = require('cors');
const OpenAI = require('openai');

const app = express();
const port = 3001;

// Middleware
app.use(cors());
app.use(express.json());

// AI Chat endpoint
app.post('/api/chat', async (req, res) => {
    try {
        const { message, context } = req.body;
        
        if (!message) {
            return res.status(400).json({ error: 'Message is required' });
        }

        // Initialize OpenAI client
        const openai = new OpenAI({
            apiKey: process.env.OPENAI_API_KEY || 'your-api-key-here'
        });

        // Create AI response using OpenAI
        const result = await openai.chat.completions.create({
            model: 'gpt-4',
            messages: [
                {
                    role: 'system',
                    content: `You are an AI research assistant helping users understand research presentations. 
                    Context: ${context || 'Research presentation with audio analysis and statistical data'}
                    
                    Provide helpful, accurate responses about research findings, data analysis, and insights.
                    Keep responses concise but informative.`
                },
                {
                    role: 'user',
                    content: message
                }
            ],
            max_tokens: 500
        });

        const response = result.choices[0].message.content;
        
        res.json({ 
            response,
            timestamp: new Date().toISOString()
        });

    } catch (error) {
        console.error('AI Chat Error:', error);
        res.status(500).json({ 
            error: 'Failed to get AI response',
            fallback: 'Please try again or contact support.'
        });
    }
});

// Health check
app.get('/api/health', (req, res) => {
    res.json({ status: 'OK', timestamp: new Date().toISOString() });
});

// Start server
app.listen(port, () => {
    console.log(`🤖 AI Chat API running on http://localhost:${port}`);
    console.log(`📝 Chat endpoint: POST http://localhost:${port}/api/chat`);
    console.log(`💚 Health check: GET http://localhost:${port}/api/health`);
});

module.exports = app;
