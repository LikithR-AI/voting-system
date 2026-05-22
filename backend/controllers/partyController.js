const { getAllParties } = require('../models/partyModel');
const {
    getCandidatesByConstituency,
    getCandidatesByLocation,
    getAllCandidates: fetchAllCandidates,
    getConstituencies: fetchConstituencies
} = require('../models/candidateModel');

const getParties = async (req, res) => {
    try {
        const parties = await getAllParties();
        res.json(parties);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

const getCandidatesForLocation = async (req, res) => {
    try {
        const { state, constituency } = req.params;
        const candidates = await getCandidatesByLocation(state, constituency);
        res.json(candidates);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

const getCandidates = async (req, res) => {
    try {
        const { constituency } = req.params;
        const candidates = await getCandidatesByConstituency(constituency);
        res.json(candidates);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

const getAllCandidates = async (req, res) => {
    try {
        const candidates = await fetchAllCandidates();
        res.json(candidates);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

const getConstituencies = async (req, res) => {
    try {
        const constituencies = await fetchConstituencies();
        res.json(constituencies);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

module.exports = { getParties, getCandidates, getCandidatesForLocation, getAllCandidates, getConstituencies };
