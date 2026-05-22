const db = require('../config/db');

const getCandidatesByConstituency = async (constituency) => {
    const [rows] = await db.query(
        `SELECT c.*, p.name as party_name, p.abbreviation, p.symbol_image, p.alliance
        FROM candidates c
        JOIN parties p ON c.party_id = p.party_id
        WHERE c.constituency = ?`,
        [constituency]
    );
    return rows;
};

const getCandidatesByLocation = async (state, constituency) => {
    const [rows] = await db.query(
        `SELECT c.*, p.name as party_name, p.abbreviation, p.symbol_image, p.alliance
        FROM candidates c
        JOIN parties p ON c.party_id = p.party_id
        WHERE c.state = ? AND c.constituency = ?
        ORDER BY c.name`,
        [state, constituency]
    );
    return rows;
};

const getAllCandidates = async () => {
    const [rows] = await db.query(
        `SELECT c.*, p.name as party_name, p.abbreviation, p.symbol_image, p.alliance
        FROM candidates c
        JOIN parties p ON c.party_id = p.party_id
        ORDER BY c.state, c.constituency, c.name`
    );
    return rows;
};

const getConstituencies = async () => {
    const [rows] = await db.query(
        `SELECT DISTINCT state, constituency
        FROM candidates
        ORDER BY state, constituency`
    );
    return rows;
};

const isValidConstituency = async (state, constituency) => {
    const [rows] = await db.query(
        `SELECT 1
        FROM candidates
        WHERE state = ? AND constituency = ?
        LIMIT 1`,
        [state, constituency]
    );
    return Boolean(rows[0]);
};

module.exports = {
    getCandidatesByConstituency,
    getCandidatesByLocation,
    getAllCandidates,
    getConstituencies,
    isValidConstituency
};
