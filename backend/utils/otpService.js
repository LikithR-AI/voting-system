const db = require('../config/db');

const generateOTP = () => {
    return Math.floor(100000 + Math.random() * 900000).toString();
};

const saveOTP = async (phone, otp) => {
    const expires = new Date(Date.now() + 5 * 60 * 1000);
    await db.query(
        'REPLACE INTO otp_store (phone, otp, expires_at) VALUES (?, ?, ?)',
        [phone, otp, expires]
    );
};

const verifyOTP = async (phone, otp) => {
    const [rows] = await db.query(
        'SELECT * FROM otp_store WHERE phone = ? AND otp = ? AND expires_at > NOW()',
        [phone, otp]
    );
    return rows.length > 0;
};

module.exports = { generateOTP, saveOTP, verifyOTP};