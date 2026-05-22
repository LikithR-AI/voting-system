const db = require('../config/db');

const getAllParties = async () => {
    const [rows] = await db.query('SELECT * FROM parties');
    return rows;
};

module.exports = { getAllParties };