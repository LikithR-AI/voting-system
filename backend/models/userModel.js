const db = require('../config/db');

const findVoterById = async (voter_id) => {
    const [rows] = await db.query('SELECT * FROM voters WHERE voter_id = ?', [voter_id]);
    return rows[0];
};

const findVoterByPhone = async (phone) => {
    const [rows] = await db.query('SELECT * FROM voters WHERE phone=?', [phone]);
    return rows[0];
};

const createVoter = async (voter) => {
    const { voter_id, full_name, dob, state, constituency, phone, password_hash } = voter;
    await db.query(
        'INSERT INTO voters (voter_id, full_name, dob, state, constituency, phone, password_hash) VALUES (?, ?, ?, ?, ?, ?, ?)',
        [voter_id, full_name, dob, state, constituency, phone, password_hash]
    );
};

const markVoterVerified = async (phone) => {
    await db.query('UPDATE voters SET is_verified = 1 WHERE phone = ?', [phone]);
};

const markHasVoted = async (voter_id) => {
    await db.query('UPDATE voters SET has_voted = 1 WHERE voter_id = ?', [voter_id]);
};

module.exports = { findVoterById, findVoterByPhone, createVoter, markVoterVerified, markHasVoted };