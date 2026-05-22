const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const path = require('path');

require('dotenv').config({ path: path.join(__dirname, '.env'), quiet: true });

const authRoutes = require('./routes/authRoutes');
const voteRoutes = require('./routes/voteRoutes');
const partyRoutes = require('./routes/partyRoutes');
const adminRoutes = require('./routes/adminRoutes');
const db = require('./config/db');

const app = express();

app.use(cors());
app.use(helmet());
app.use(express.json());

app.use('/api/auth', authRoutes);
app.use('/api/votes', voteRoutes);
app.use('/api/parties', partyRoutes);
app.use('/api/admin', adminRoutes);

app.get('/',(req, res) => {
    res.json({message:'🇮🇳 Voting System API Running'});
});

app.get('/api/health', async (req, res) => {
    try {
        await db.query('SELECT 1');
        res.json({ status: 'ok', database: 'connected' });
    } catch (err) {
        res.status(500).json({ status: 'error', database: 'not connected', error: err.message });
    }
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
