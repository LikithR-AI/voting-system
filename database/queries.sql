USE voting_system;

-- ========================
-- 4.1 CREATE TABLE
-- ========================
-- Already in schema.sql
-- Example syntax:
-- CREATE TABLE table_name (column datatype constraints);

-- ========================
-- 4.2 INSERT
-- ========================
-- Add new voter
INSERT INTO
    voters (
        voter_id,
        full_name,
        dob,
        state,
        constituency,
        phone,
        password_hash
    )
VALUES (
        'UP9876543',
        'Amit Verma',
        '1998-06-15',
        'Uttar Pradesh',
        'Lucknow',
        '9001122334',
        'hashed_pass'
    );

-- Cast a vote
INSERT INTO
    votes (
        candidate_id,
        constituency,
        state
    )
VALUES (
        1,
        'Bangalore South',
        'Karnataka'
    );

-- Add new candidate
INSERT INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'New Candidate',
        1,
        'Bangalore South',
        'Karnataka'
    );

-- ========================
-- 4.3 UPDATE
-- ========================
-- Verify voter after OTP
UPDATE voters SET is_verified = TRUE WHERE phone = '9876543210';

-- Mark voter has voted
UPDATE voters SET has_voted = TRUE WHERE voter_id = 'KAR1234567';

-- Update candidate details
UPDATE candidates
SET
    constituency = 'Bangalore North'
WHERE
    candidate_id = 1;

-- Update party alliance
UPDATE parties SET alliance = 'NDA' WHERE abbreviation = 'BSP';

-- Update admin password
UPDATE admins
SET
    password_hash = 'new_hashed_password'
WHERE
    username = 'admin';

-- ========================
-- 4.4 DELETE
-- ========================
-- Delete expired OTPs
DELETE FROM otp_store WHERE expires_at < NOW();

-- Delete a candidate
DELETE FROM candidates WHERE candidate_id = 10;

-- Delete unverified voters older than 7 days
DELETE FROM voters
WHERE
    is_verified = FALSE
    AND created_at < DATE_SUB(NOW(), INTERVAL 7 DAY);

-- Delete votes of a constituency (reset)
DELETE FROM votes WHERE constituency = 'Bangalore South';

-- ========================
-- 4.5 SELECT
-- ========================
-- All voters
SELECT * FROM voters;

-- Specific voter
SELECT
    voter_id,
    full_name,
    state,
    constituency,
    has_voted
FROM voters
WHERE
    voter_id = 'KAR1234567';

-- All candidates in a constituency
SELECT * FROM candidates WHERE constituency = 'Bangalore South';

-- All parties
SELECT * FROM parties;

-- Check if voter has voted
SELECT has_voted FROM voters WHERE voter_id = 'KAR1234567';

-- Total votes cast
SELECT COUNT(*) AS total_votes FROM votes;

-- All voters who have voted
SELECT voter_id, full_name, state FROM voters WHERE has_voted = TRUE;

-- All voters who have NOT voted
SELECT
    voter_id,
    full_name,
    state,
    constituency
FROM voters
WHERE
    has_voted = FALSE;

-- ========================
-- 4.6 JOIN
-- ========================
-- Candidates with party details
SELECT
    c.candidate_id,
    c.name AS candidate_name,
    c.constituency,
    c.state,
    p.name AS party_name,
    p.abbreviation,
    p.alliance
FROM candidates c
    JOIN parties p ON c.party_id = p.party_id
WHERE
    c.constituency = 'Bangalore South';

-- Votes with candidate and party info
SELECT
    v.vote_id,
    c.name AS candidate_name,
    p.name AS party_name,
    p.abbreviation,
    v.constituency,
    v.state,
    v.cast_at
FROM
    votes v
    JOIN candidates c ON v.candidate_id = c.candidate_id
    JOIN parties p ON c.party_id = p.party_id;

-- All India results with full details
SELECT
    c.name AS candidate_name,
    p.name AS party_name,
    p.abbreviation,
    v.state,
    v.constituency,
    COUNT(v.vote_id) AS total_votes
FROM
    votes v
    JOIN candidates c ON v.candidate_id = c.candidate_id
    JOIN parties p ON c.party_id = p.party_id
GROUP BY
    v.candidate_id,
    v.constituency
ORDER BY total_votes DESC;

-- ========================
-- 4.7 ORDER BY
-- ========================
-- Candidates ordered by name
SELECT * FROM candidates ORDER BY name ASC;

-- Voters ordered by registration (newest first)
SELECT
    voter_id,
    full_name,
    state,
    created_at
FROM voters
ORDER BY created_at DESC;

-- Results ordered by winner first
SELECT
    c.name AS candidate_name,
    p.name AS party_name,
    COUNT(v.vote_id) AS total_votes
FROM
    votes v
    JOIN candidates c ON v.candidate_id = c.candidate_id
    JOIN parties p ON c.party_id = p.party_id
WHERE
    v.constituency = 'Bangalore South'
GROUP BY
    v.candidate_id
ORDER BY total_votes DESC;

-- Parties ordered alphabetically
SELECT * FROM parties ORDER BY name ASC;

-- ========================
-- 4.8 GROUP BY
-- ========================
-- Total votes per candidate
SELECT candidate_id, COUNT(*) AS total_votes
FROM votes
GROUP BY
    candidate_id;

-- Total votes per party (All India)
SELECT p.name AS party_name, p.abbreviation, COUNT(v.vote_id) AS total_votes
FROM
    votes v
    JOIN candidates c ON v.candidate_id = c.candidate_id
    JOIN parties p ON c.party_id = p.party_id
GROUP BY
    p.party_id
ORDER BY total_votes DESC;

-- Total votes per constituency
SELECT
    constituency,
    state,
    COUNT(*) AS total_votes
FROM votes
GROUP BY
    constituency,
    state
ORDER BY total_votes DESC;

-- Voter turnout per state
SELECT
    state,
    COUNT(*) AS total_registered,
    SUM(has_voted) AS total_voted,
    ROUND(
        (SUM(has_voted) / COUNT(*)) * 100,
        2
    ) AS turnout_percent
FROM voters
GROUP BY
    state
ORDER BY turnout_percent DESC;

-- Seats won per party (highest votes per constituency)
SELECT p.name AS party_name, p.abbreviation, COUNT(*) AS seats_leading
FROM (
        SELECT v.constituency, c.party_id, COUNT(v.vote_id) AS votes, RANK() OVER (
                PARTITION BY
                    v.constituency
                ORDER BY COUNT(v.vote_id) DESC
            ) AS rnk
        FROM votes v
            JOIN candidates c ON v.candidate_id = c.candidate_id
        GROUP BY
            v.constituency, c.party_id
    ) ranked
    JOIN parties p ON ranked.party_id = p.party_id
WHERE
    ranked.rnk = 1
GROUP BY
    p.party_id
ORDER BY seats_leading DESC;