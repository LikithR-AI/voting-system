const { castVoteForVoter, getResults } = require('../models/voteModel');

const vote = async (req, res) => {
    try {
        const { voter_id } = req.user;
        const { candidate_id } = req.body;

        if (!candidate_id) {
            return res.status(400).json({ error: 'Please select a candidate' });
        }

        await castVoteForVoter(voter_id, candidate_id);

        res.json({ message: 'Vote cast successfully! 🇮🇳' });
    } catch (err) {
        res.status(err.statusCode || 500).json({ error: err.message });
    }
};

const results = async (req, res) => {
    try {
        const { state, constituency } = req.params;
        const data = await getResults(constituency, state || null);
        res.json(data);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

module.exports = { vote, results };
