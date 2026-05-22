USE voting_system;

CREATE TABLE IF NOT EXISTS voters (
    voter_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    state VARCHAR(50),
    constituency VARCHAR(100),
    phone VARCHAR(10) UNIQUE,
    password_hash VARCHAR(255),
    has_voted BOOLEAN DEFAULT FALSE,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS parties (
    party_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    abbreviation VARCHAR(10),
    symbol_image VARCHAR(255),
    alliance VARCHAR(50),
    UNIQUE KEY unique_party_name (name),
    UNIQUE KEY unique_party_abbreviation (abbreviation)
);

CREATE TABLE IF NOT EXISTS candidates (
    candidate_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    party_id INT,
    constituency VARCHAR(100),
    state VARCHAR(50),
    FOREIGN KEY (party_id) REFERENCES parties (party_id),
    UNIQUE KEY unique_candidate_contest (
        name,
        party_id,
        constituency,
        state
    ),
    INDEX idx_candidates_location (state, constituency)
);

CREATE TABLE IF NOT EXISTS votes (
    vote_id INT AUTO_INCREMENT PRIMARY KEY,
    candidate_id INT,
    constituency VARCHAR(100),
    state VARCHAR(50),
    cast_at TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (candidate_id) REFERENCES candidates (candidate_id),
    INDEX idx_votes_location (state, constituency),
    INDEX idx_votes_candidate (candidate_id)
);

CREATE TABLE IF NOT EXISTS admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    password_hash VARCHAR(255),
    role ENUM(
        'superadmin',
        'state_admin',
        'booth_admin'
    )
);

CREATE TABLE IF NOT EXISTS otp_store (
    phone VARCHAR(10) PRIMARY KEY,
    otp VARCHAR(6),
    expires_at TIMESTAMP
);
