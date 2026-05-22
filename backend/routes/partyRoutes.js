const express = require('express');
const router = express.Router();
const { getParties, getCandidates, getCandidatesForLocation, getAllCandidates, getConstituencies } = require('../controllers/partyController');

router.get('/', getParties);
router.get('/constituencies', getConstituencies);
router.get('/candidates', getAllCandidates);
router.get('/candidates/:state/:constituency', getCandidatesForLocation);
router.get('/candidates/:constituency', getCandidates);

module.exports = router;
