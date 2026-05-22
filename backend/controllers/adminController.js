const db = require('../config/db');
const { generateToken } = require('../utils/jwtHelper');
const { comparePassword } = require('../utils/hashHelper');

const adminLogin = async (req, res) => {
    try {
        const { username, password } =  req.body;
        const [rows] = await db.query('SELECT * FROM admins WHERE username = ?', [username]);
        if (!rows[0]) return res.status(404).json({ error: 'Admin not found' });

        const match = await comparePassword(password, rows[0].password_hash);
        if (!match) return res.status(401).json({error: 'Wrong password' });

        const token = generateToken({ username, role: rows[0].role });
        res.json({ token });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

const getAllVoters  = async (req, res) => {
    try{
        const [rows] = await db.query('SELECT voter_id, full_name, constituency, state, has_voted, is_verified FROM voters');
        res.json(rows);
    }catch(err){
        res.status(500).json({ error: err.message });
    }
};

const getFullResults = async (req, res) => {
    try {
        const [rows] = await db.query(
            `SELECT c.name, p.name as party, p.abbreviation, c.constituency, c.state, COUNT(v.vote_id) as total_votes
            FROM candidates c
            JOIN parties p ON c.party_id = p.party_id
            LEFT JOIN votes v ON v.candidate_id = c.candidate_id
            GROUP BY c.candidate_id, c.name, p.name, p.abbreviation, c.constituency, c.state
            ORDER BY total_votes DESC, c.state, c.constituency`
        );
        const [notaRows] = await db.query(
            `SELECT constituency, state, COUNT(vote_id) as total_votes
            FROM votes
            WHERE candidate_id IS NULL
            GROUP BY constituency, state`
        );

        const notaResults = notaRows.map(row => ({
            name: 'NOTA',
            party: 'None of the Above',
            abbreviation: 'NOTA',
            constituency: row.constituency,
            state: row.state,
            total_votes: row.total_votes
        }));

        res.json([...rows, ...notaResults]);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

module.exports = { adminLogin, getAllVoters, getFullResults };
