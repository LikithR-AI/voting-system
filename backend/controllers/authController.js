const { hashPassword, comparePassword } = require('../utils/hashHelper');
const { generateToken } = require('../utils/jwtHelper');
const { generateOTP, saveOTP, verifyOTP } = require('../utils/otpService');
const { findVoterById, findVoterByPhone, createVoter, markVoterVerified } = require('../models/userModel');
const { isValidConstituency } = require('../models/candidateModel');

const register = async (req, res) => {
    try {
        const voter_id = String(req.body.voter_id || '').trim().toUpperCase();
        const full_name = String(req.body.full_name || '').trim();
        const dob = String(req.body.dob || '').trim();
        const state = String(req.body.state || '').trim();
        const constituency = String(req.body.constituency || '').trim();
        const phone = String(req.body.phone || '').trim();
        const password = String(req.body.password || '');

        if (!voter_id || !full_name || !dob || !state || !constituency || !phone || !password) {
            return res.status(400).json({ error: 'All fields are required' });
        }

        if (!/^[A-Z0-9]{6,20}$/.test(voter_id)) {
            return res.status(400).json({ error: 'Voter ID must be 6-20 letters or numbers' });
        }

        if (!/^[0-9]{10}$/.test(phone)) {
            return res.status(400).json({ error: 'Phone number must be 10 digits' });
        }

        if (password.length < 8) {
            return res.status(400).json({ error: 'Password must be at least 8 characters' });
        }

        const birthDate = new Date(`${dob}T00:00:00`);
        if (Number.isNaN(birthDate.getTime())) {
            return res.status(400).json({ error: 'Invalid date of birth' });
        }

        const today = new Date();
        let age = today.getFullYear() - birthDate.getFullYear();
        const hadBirthdayThisYear =
            today.getMonth() > birthDate.getMonth() ||
            (today.getMonth() === birthDate.getMonth() && today.getDate() >= birthDate.getDate());
        if (!hadBirthdayThisYear) age -= 1;

        if (age < 18) {
            return res.status(400).json({ error: 'Voter must be at least 18 years old' });
        }

        const validLocation = await isValidConstituency(state, constituency);
        if (!validLocation) {
            return res.status(400).json({ error: 'Invalid state or constituency selected' });
        }

        const existing = await findVoterById(voter_id);
        if (existing) return res.status(400).json({ error: 'Voter ID already registered' });

        const existingPhone = await findVoterByPhone(phone);
        if (existingPhone) return res.status(400).json({ error: 'Phone number already registered' });

        const password_hash = await hashPassword(password);
        await createVoter({ voter_id, full_name, dob, state, constituency, phone, password_hash });
        const otp = generateOTP();
        await saveOTP(phone, otp);
        console.log(`OTP for ${phone}: ${otp}`);
        
        res.json({ message: 'Registered! OTP sent to phone', phone, dev_otp: otp });
    } catch (err) {
        res.status(500).json({error: err.message });
    }
};

const resendOTPHandler = async (req, res) => {
    try {
        const { phone } = req.body;
        if (!phone) return res.status(400).json({ error: 'Phone number is required' });

        const voter = await findVoterByPhone(phone);
        if (!voter) return res.status(404).json({ error: 'Phone number is not registered' });
        if (voter.is_verified) return res.status(400).json({ error: 'Phone is already verified' });

        const otp = generateOTP();
        await saveOTP(phone, otp);
        console.log(`OTP for ${phone}: ${otp}`);

        res.json({ message: 'OTP resent', phone, dev_otp: otp });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

const verifyOTPHandler = async (req,res) => {
    try{
        const { phone, otp } = req.body;
        const valid = await verifyOTP(phone, otp);
        if (!valid) return res.status(400).json({ error: 'Invalid or expired OTP' });

        await markVoterVerified(phone);
        res.json({ message: 'Phone verified successfully' });
    }catch(err){
        res.status(500).json({ error: err.message });
    }
};

const login = async (req, res) => {
    try {
        const { voter_id, password } = req.body;
        const voter = await findVoterById(voter_id);
        if(!voter) return res.status(404).json({ error: 'Voter not found' });
        if(!voter.is_verified) return res.status(403).json({ error: 'Phone not verified' });

        const match = await comparePassword(password, voter.password_hash);
        if(!match) return res.status(401).json({ error: 'Wrong Password' });

        const token = generateToken({ voter_id: voter.voter_id, role: 'voter' , constituency: voter.constituency });
        res.json({
            token,
            voter_id: voter.voter_id,
            full_name: voter.full_name,
            state: voter.state,
            constituency: voter.constituency,
            has_voted: voter.has_voted
        });
    } catch(err) {
        res.status(500).json({ error: err.message });
    }
};

module.exports = { register, verifyOTPHandler, resendOTPHandler, login };
