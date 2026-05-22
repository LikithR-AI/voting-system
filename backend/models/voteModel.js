const db = require('../config/db');

const castVoteForVoter = async (voter_id, candidate_id) => {
    const connection = await db.getConnection();

    try {
        await connection.beginTransaction();

        const [voters] = await connection.query(
            'SELECT * FROM voters WHERE voter_id = ? FOR UPDATE',
            [voter_id]
        );
        const voter = voters[0];

        if (!voter) {
            const err = new Error('Voter not found');
            err.statusCode = 404;
            throw err;
        }

        if (!voter.is_verified) {
            const err = new Error('Phone not verified');
            err.statusCode = 403;
            throw err;
        }

        if (voter.has_voted) {
            const err = new Error('You have already voted');
            err.statusCode = 400;
            throw err;
        }

        let selectedCandidateId = null;
        if (candidate_id !== 'NOTA') {
            const [candidates] = await connection.query(
                `SELECT candidate_id
                FROM candidates
                WHERE candidate_id = ? AND constituency = ? AND state = ?`,
                [candidate_id, voter.constituency, voter.state]
            );

            if (!candidates[0]) {
                const err = new Error('Invalid candidate for your constituency');
                err.statusCode = 400;
                throw err;
            }

            selectedCandidateId = candidate_id;
        }

        await connection.query(
            'INSERT INTO votes (candidate_id, constituency, state) VALUES (?, ?, ?)',
            [selectedCandidateId, voter.constituency, voter.state]
        );
        await connection.query('UPDATE voters SET has_voted = 1 WHERE voter_id = ?', [voter_id]);

        await connection.commit();
        return voter;
    } catch (err) {
        await connection.rollback();
        throw err;
    } finally {
        connection.release();
    }
};

const getResults = async (constituency, state = null) => {
    const locationFilter = state ? 'c.constituency = ? AND c.state = ?' : 'c.constituency = ?';
    const voteLocationFilter = state ? 'constituency = ? AND state = ?' : 'constituency = ?';
    const locationParams = state ? [constituency, state] : [constituency];

    const [rows] = await db.query(
        `SELECT c.candidate_id, c.name, p.name as party, p.abbreviation, COUNT(v.vote_id) as total_votes
        FROM candidates c
        JOIN parties p ON c.party_id = p.party_id
        LEFT JOIN votes v ON v.candidate_id = c.candidate_id
        WHERE ${locationFilter}
        GROUP BY c.candidate_id, c.name, p.name, p.abbreviation
        ORDER BY total_votes DESC`,
        locationParams
    );
    const [notaRows] = await db.query(
        `SELECT COUNT(vote_id) as total_votes
        FROM votes
        WHERE ${voteLocationFilter} AND candidate_id IS NULL`,
        locationParams
    );

    if (Number(notaRows[0]?.total_votes || 0) > 0) {
        rows.push({
            candidate_id: null,
            name: 'NOTA',
            party: 'None of the Above',
            abbreviation: 'NOTA',
            total_votes: notaRows[0].total_votes
        });
    }

    return rows;
};

module.exports = { castVoteForVoter, getResults };
