USE voting_system;

-- PARTIES
INSERT IGNORE INTO
    parties (
        name,
        abbreviation,
        symbol_image,
        alliance
    )
VALUES (
        'Bharatiya Janata Party',
        'BJP',
        'bjp.png',
        'NDA'
    ),
    (
        'Indian National Congress',
        'INC',
        'inc.png',
        'INDIA'
    ),
    (
        'Aam Aadmi Party',
        'AAP',
        'aap.png',
        'INDIA'
    ),
    (
        'Samajwadi Party',
        'SP',
        'sp.png',
        'INDIA'
    ),
    (
        'Bahujan Samaj Party',
        'BSP',
        'bsp.png',
        NULL
    ),
    (
        'Shiv Sena',
        'SS',
        'ss.png',
        'NDA'
    ),
    (
        'Trinamool Congress',
        'TMC',
        'tmc.png',
        'INDIA'
    ),
    (
        'Dravida Munnetra Kazhagam',
        'DMK',
        'dmk.png',
        'INDIA'
    ),
    (
        'Communist Party of India (Marxist)',
        'CPI(M)',
        'cpim.png',
        'INDIA'
    ),
    (
        'Nationalist Congress Party',
        'NCP',
        'ncp.png',
        'INDIA'
    ),
    (
        'Rashtriya Janata Dal',
        'RJD',
        'rjd.png',
        'INDIA'
    ),
    (
        'Janata Dal (United)',
        'JDU',
        'jdu.png',
        'NDA'
    ),
    (
        'Bharat Rashtra Samithi',
        'BRS',
        'brs.png',
        NULL
    ),
    (
        'All India Anna Dravida Munnetra Kazhagam',
        'AIADMK',
        'aiadmk.png',
        NULL
    );

-- KARNATAKA
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Rajesh Kumar',
        1,
        'Bangalore South',
        'Karnataka'
    ),
    (
        'Priya Sharma',
        2,
        'Bangalore South',
        'Karnataka'
    ),
    (
        'Arvind Singh',
        3,
        'Bangalore South',
        'Karnataka'
    ),
    (
        'Suresh Gowda',
        4,
        'Bangalore South',
        'Karnataka'
    ),
    (
        'Mohan Raj',
        1,
        'Bangalore North',
        'Karnataka'
    ),
    (
        'Kavitha Reddy',
        2,
        'Bangalore North',
        'Karnataka'
    ),
    (
        'Nandish Kumar',
        3,
        'Bangalore North',
        'Karnataka'
    ),
    (
        'Siddaraju',
        2,
        'Mysore',
        'Karnataka'
    ),
    (
        'Basavaraj',
        1,
        'Mysore',
        'Karnataka'
    ),
    (
        'Umesh Jadhav',
        6,
        'Gulbarga',
        'Karnataka'
    ),
    (
        'Mallikarjun',
        2,
        'Gulbarga',
        'Karnataka'
    );

-- MAHARASHTRA
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Amit Patel',
        1,
        'Mumbai North',
        'Maharashtra'
    ),
    (
        'Sonia Gupta',
        2,
        'Mumbai North',
        'Maharashtra'
    ),
    (
        'Rahul Desai',
        6,
        'Mumbai North',
        'Maharashtra'
    ),
    (
        'Devendra Fadke',
        1,
        'Mumbai South',
        'Maharashtra'
    ),
    (
        'Milind Deora',
        2,
        'Mumbai South',
        'Maharashtra'
    ),
    (
        'Sanjay Raut',
        6,
        'Mumbai South',
        'Maharashtra'
    ),
    (
        'Sharad Mane',
        2,
        'Pune',
        'Maharashtra'
    ),
    (
        'Girish Bapat',
        1,
        'Pune',
        'Maharashtra'
    ),
    (
        'Supriya Sule',
        2,
        'Baramati',
        'Maharashtra'
    ),
    (
        'Sunetra Pawar',
        1,
        'Baramati',
        'Maharashtra'
    );

-- UTTAR PRADESH
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Yogi Prasad',
        1,
        'Lucknow',
        'Uttar Pradesh'
    ),
    (
        'Ravidas Mehrotra',
        2,
        'Lucknow',
        'Uttar Pradesh'
    ),
    (
        'Akhilesh Yadav',
        4,
        'Kannauj',
        'Uttar Pradesh'
    ),
    (
        'Subrat Pathak',
        1,
        'Kannauj',
        'Uttar Pradesh'
    ),
    (
        'Smriti Singh',
        1,
        'Amethi',
        'Uttar Pradesh'
    ),
    (
        'Kishori Lal',
        2,
        'Amethi',
        'Uttar Pradesh'
    ),
    (
        'Dimple Yadav',
        4,
        'Mainpuri',
        'Uttar Pradesh'
    ),
    (
        'Jai Prakash',
        1,
        'Mainpuri',
        'Uttar Pradesh'
    ),
    (
        'Mayawati Devi',
        5,
        'Varanasi',
        'Uttar Pradesh'
    ),
    (
        'Ajay Rai',
        2,
        'Varanasi',
        'Uttar Pradesh'
    ),
    (
        'Narendra Das',
        1,
        'Varanasi',
        'Uttar Pradesh'
    );

-- TAMIL NADU
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Meera Iyer',
        8,
        'Chennai Central',
        'Tamil Nadu'
    ),
    (
        'Kumar Swamy',
        2,
        'Chennai Central',
        'Tamil Nadu'
    ),
    (
        'Ravi Shankar',
        1,
        'Chennai Central',
        'Tamil Nadu'
    ),
    (
        'Dayanidhi Maran',
        8,
        'Chennai South',
        'Tamil Nadu'
    ),
    (
        'Tamilmagan Hussain',
        2,
        'Chennai South',
        'Tamil Nadu'
    ),
    (
        'Stalin Kumar',
        8,
        'Coimbatore',
        'Tamil Nadu'
    ),
    (
        'Annamalai K',
        1,
        'Coimbatore',
        'Tamil Nadu'
    ),
    (
        'Kanimozhi',
        8,
        'Thoothukudi',
        'Tamil Nadu'
    ),
    (
        'Shanmugam',
        1,
        'Thoothukudi',
        'Tamil Nadu'
    );

-- DELHI
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Arvind Kejri',
        3,
        'New Delhi',
        'Delhi'
    ),
    (
        'Bansuri Swaraj',
        1,
        'New Delhi',
        'Delhi'
    ),
    (
        'Somnath Bharti',
        3,
        'New Delhi',
        'Delhi'
    ),
    (
        'Manoj Tiwari',
        1,
        'North East Delhi',
        'Delhi'
    ),
    (
        'Kanhaiya Kumar',
        2,
        'North East Delhi',
        'Delhi'
    ),
    (
        'Dilip Pandey',
        3,
        'North East Delhi',
        'Delhi'
    ),
    (
        'Raghav Chadha',
        3,
        'West Delhi',
        'Delhi'
    ),
    (
        'Parvesh Verma',
        1,
        'West Delhi',
        'Delhi'
    ),
    (
        'Mahabal Mishra',
        2,
        'West Delhi',
        'Delhi'
    );

-- WEST BENGAL
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Abhishek Banerjee',
        7,
        'Diamond Harbour',
        'West Bengal'
    ),
    (
        'Dipak Adhikari',
        7,
        'Ghatal',
        'West Bengal'
    ),
    (
        'Dilip Ghosh',
        1,
        'Medinipur',
        'West Bengal'
    ),
    (
        'Mimi Chakraborty',
        7,
        'Jadavpur',
        'West Bengal'
    ),
    (
        'Anupam Hazra',
        1,
        'Jadavpur',
        'West Bengal'
    ),
    (
        'Sudip Bandyopadhyay',
        7,
        'Kolkata North',
        'West Bengal'
    ),
    (
        'Rahul Sinha',
        1,
        'Kolkata North',
        'West Bengal'
    );

-- GUJARAT
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Amit Shah',
        1,
        'Gandhinagar',
        'Gujarat'
    ),
    (
        'Bharatsinh Solanki',
        2,
        'Gandhinagar',
        'Gujarat'
    ),
    (
        'Mansukh Mandaviya',
        1,
        'Porbandar',
        'Gujarat'
    ),
    (
        'Lalit Kagathara',
        2,
        'Porbandar',
        'Gujarat'
    ),
    (
        'CR Patil',
        1,
        'Navsari',
        'Gujarat'
    ),
    (
        'Anant Patel',
        2,
        'Navsari',
        'Gujarat'
    );

-- RAJASTHAN
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Gajendra Shekhawat',
        1,
        'Jodhpur',
        'Rajasthan'
    ),
    (
        'Karanveer Singh',
        2,
        'Jodhpur',
        'Rajasthan'
    ),
    (
        'Vasundhara Raje',
        1,
        'Jaipur',
        'Rajasthan'
    ),
    (
        'Pramod Tiwari',
        2,
        'Jaipur',
        'Rajasthan'
    ),
    (
        'Sachin Pilot',
        2,
        'Tonk',
        'Rajasthan'
    ),
    (
        'Sukhbir Singh',
        1,
        'Tonk',
        'Rajasthan'
    );

-- BIHAR
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Nitish Kumar',
        1,
        'Nalanda',
        'Bihar'
    ),
    (
        'Ashok Kumar',
        2,
        'Nalanda',
        'Bihar'
    ),
    (
        'Tejashwi Yadav',
        4,
        'Raghopur',
        'Bihar'
    ),
    (
        'Satish Kumar',
        1,
        'Raghopur',
        'Bihar'
    ),
    (
        'Chirag Paswan',
        1,
        'Hajipur',
        'Bihar'
    ),
    (
        'Shyam Kumar',
        2,
        'Hajipur',
        'Bihar'
    );

-- PUNJAB
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Bhagwant Mann',
        3,
        'Sangrur',
        'Punjab'
    ),
    (
        'Kewal Dhillon',
        1,
        'Sangrur',
        'Punjab'
    ),
    (
        'Amarinder Singh',
        2,
        'Patiala',
        'Punjab'
    ),
    (
        'Preneet Kaur',
        2,
        'Patiala',
        'Punjab'
    ),
    (
        'Ravneet Bittu',
        2,
        'Ludhiana',
        'Punjab'
    ),
    (
        'Simarjeet Bains',
        3,
        'Ludhiana',
        'Punjab'
    );

-- TELANGANA
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Asaduddin Owaisi',
        2,
        'Hyderabad',
        'Telangana'
    ),
    (
        'Madhavi Latha',
        1,
        'Hyderabad',
        'Telangana'
    ),
    (
        'Uttam Kumar',
        2,
        'Nalgonda',
        'Telangana'
    ),
    (
        'Raghunandan Rao',
        1,
        'Nalgonda',
        'Telangana'
    );

-- KERALA
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Shashi Tharoor',
        2,
        'Thiruvananthapuram',
        'Kerala'
    ),
    (
        'Rajeev Chandrasekhar',
        1,
        'Thiruvananthapuram',
        'Kerala'
    ),
    (
        'KC Venugopal',
        2,
        'Alappuzha',
        'Kerala'
    ),
    (
        'Sobha Surendran',
        1,
        'Alappuzha',
        'Kerala'
    );

-- ADDITIONAL REALISTIC BALLOT DATA
-- These are demo candidates/parties for testing a richer ballot.
INSERT IGNORE INTO
    candidates (
        name,
        party_id,
        constituency,
        state
    )
VALUES (
        'Tejasvi Surya',
        1,
        'Bangalore South',
        'Karnataka'
    ),
    (
        'Sowmya Reddy',
        2,
        'Bangalore South',
        'Karnataka'
    ),
    (
        'H D Kumaraswamy',
        1,
        'Bangalore North',
        'Karnataka'
    ),
    (
        'Pratap Simha',
        1,
        'Mysore',
        'Karnataka'
    ),
    (
        'Shashi Kumar',
        2,
        'Gulbarga',
        'Karnataka'
    ),
    (
        'Piyush Goyal',
        1,
        'Mumbai North',
        'Maharashtra'
    ),
    (
        'Varsha Gaikwad',
        2,
        'Mumbai North',
        'Maharashtra'
    ),
    (
        'Arvind Sawant',
        6,
        'Mumbai South',
        'Maharashtra'
    ),
    (
        'Medha Kulkarni',
        1,
        'Pune',
        'Maharashtra'
    ),
    (
        'Sunil Tatkare',
        10,
        'Baramati',
        'Maharashtra'
    ),
    (
        'Rajnath Singh',
        1,
        'Lucknow',
        'Uttar Pradesh'
    ),
    (
        'Poonam Sinha',
        4,
        'Lucknow',
        'Uttar Pradesh'
    ),
    (
        'Priyanka Gandhi',
        2,
        'Amethi',
        'Uttar Pradesh'
    ),
    (
        'Nirahua Yadav',
        1,
        'Mainpuri',
        'Uttar Pradesh'
    ),
    (
        'Suheldev Patel',
        5,
        'Varanasi',
        'Uttar Pradesh'
    ),
    (
        'T R Baalu',
        8,
        'Chennai South',
        'Tamil Nadu'
    ),
    (
        'Tamilisai Soundararajan',
        1,
        'Chennai South',
        'Tamil Nadu'
    ),
    (
        'Kamalakannan',
        14,
        'Coimbatore',
        'Tamil Nadu'
    ),
    (
        'A Raja',
        8,
        'Chennai Central',
        'Tamil Nadu'
    ),
    (
        'Atishi Marlena',
        3,
        'New Delhi',
        'Delhi'
    ),
    (
        'Meenakshi Lekhi',
        1,
        'New Delhi',
        'Delhi'
    ),
    (
        'Harsh Malhotra',
        1,
        'West Delhi',
        'Delhi'
    ),
    (
        'Saugata Roy',
        7,
        'Kolkata North',
        'West Bengal'
    ),
    (
        'Adhir Ranjan Chowdhury',
        2,
        'Jadavpur',
        'West Bengal'
    ),
    (
        'Mohammed Salim',
        9,
        'Medinipur',
        'West Bengal'
    ),
    (
        'Paresh Rawal',
        1,
        'Gandhinagar',
        'Gujarat'
    ),
    (
        'Shaktisinh Gohil',
        2,
        'Porbandar',
        'Gujarat'
    ),
    (
        'Bhupendra Patel',
        1,
        'Navsari',
        'Gujarat'
    ),
    (
        'Ashok Gehlot',
        2,
        'Jodhpur',
        'Rajasthan'
    ),
    (
        'Diya Kumari',
        1,
        'Jaipur',
        'Rajasthan'
    ),
    (
        'Hanuman Beniwal',
        5,
        'Tonk',
        'Rajasthan'
    ),
    (
        'Lalu Prasad',
        11,
        'Raghopur',
        'Bihar'
    ),
    (
        'Lalan Singh',
        12,
        'Nalanda',
        'Bihar'
    ),
    (
        'Misa Bharti',
        11,
        'Hajipur',
        'Bihar'
    ),
    (
        'Gurmeet Meet Hayer',
        3,
        'Sangrur',
        'Punjab'
    ),
    (
        'Navjot Singh Sidhu',
        2,
        'Patiala',
        'Punjab'
    ),
    (
        'Hardeep Puri',
        1,
        'Ludhiana',
        'Punjab'
    ),
    (
        'K Chandrashekar Rao',
        13,
        'Hyderabad',
        'Telangana'
    ),
    (
        'Revanth Reddy',
        2,
        'Nalgonda',
        'Telangana'
    ),
    (
        'K T Rama Rao',
        13,
        'Hyderabad',
        'Telangana'
    ),
    (
        'Pinarayi Vijayan',
        9,
        'Thiruvananthapuram',
        'Kerala'
    ),
    (
        'K Muraleedharan',
        2,
        'Thiruvananthapuram',
        'Kerala'
    ),
    (
        'A M Ariff',
        9,
        'Alappuzha',
        'Kerala'
    );

-- ADMIN
INSERT IGNORE INTO
    admins (username, password_hash, role)
VALUES (
        'admin',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
        'superadmin'
    );

-- SAMPLE VOTERS
INSERT IGNORE INTO
    voters (
        voter_id,
        full_name,
        dob,
        state,
        constituency,
        phone,
        password_hash,
        is_verified
    )
VALUES (
        'KAR1234567',
        'Likith Kumar',
        '2004-05-10',
        'Karnataka',
        'Bangalore South',
        '9876543210',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
        TRUE
    ),
    (
        'MH1234567',
        'Tejas V',
        '2003-08-15',
        'Maharashtra',
        'Mumbai North',
        '9123456780',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
        TRUE
    ),
    (
        'DL1234567',
        'Rahul Gupta',
        '2001-01-20',
        'Delhi',
        'New Delhi',
        '9988776655',
        '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
        TRUE
    );

-- SAMPLE RESULTS
-- Adds demo votes only when the votes table is empty.
INSERT INTO
    votes (candidate_id, constituency, state)
SELECT
    c.candidate_id,
    c.constituency,
    c.state
FROM
    candidates c
    JOIN (
        SELECT 'Rajesh Kumar' AS name UNION ALL
        SELECT 'Rajesh Kumar' UNION ALL
        SELECT 'Rajesh Kumar' UNION ALL
        SELECT 'Rajesh Kumar' UNION ALL
        SELECT 'Rajesh Kumar' UNION ALL
        SELECT 'Priya Sharma' UNION ALL
        SELECT 'Priya Sharma' UNION ALL
        SELECT 'Priya Sharma' UNION ALL
        SELECT 'Arvind Singh' UNION ALL
        SELECT 'Suresh Gowda' UNION ALL
        SELECT 'Mohan Raj' UNION ALL
        SELECT 'Mohan Raj' UNION ALL
        SELECT 'Mohan Raj' UNION ALL
        SELECT 'Kavitha Reddy' UNION ALL
        SELECT 'Nandish Kumar' UNION ALL
        SELECT 'Siddaraju' UNION ALL
        SELECT 'Siddaraju' UNION ALL
        SELECT 'Basavaraj' UNION ALL
        SELECT 'Amit Patel' UNION ALL
        SELECT 'Amit Patel' UNION ALL
        SELECT 'Amit Patel' UNION ALL
        SELECT 'Sonia Gupta' UNION ALL
        SELECT 'Milind Deora' UNION ALL
        SELECT 'Milind Deora' UNION ALL
        SELECT 'Devendra Fadke' UNION ALL
        SELECT 'Supriya Sule' UNION ALL
        SELECT 'Supriya Sule' UNION ALL
        SELECT 'Girish Bapat' UNION ALL
        SELECT 'Yogi Prasad' UNION ALL
        SELECT 'Yogi Prasad' UNION ALL
        SELECT 'Ravidas Mehrotra' UNION ALL
        SELECT 'Narendra Das' UNION ALL
        SELECT 'Narendra Das' UNION ALL
        SELECT 'Narendra Das' UNION ALL
        SELECT 'Ajay Rai' UNION ALL
        SELECT 'Akhilesh Yadav' UNION ALL
        SELECT 'Akhilesh Yadav' UNION ALL
        SELECT 'Subrat Pathak' UNION ALL
        SELECT 'Dayanidhi Maran' UNION ALL
        SELECT 'Dayanidhi Maran' UNION ALL
        SELECT 'Tamilmagan Hussain' UNION ALL
        SELECT 'Kanimozhi' UNION ALL
        SELECT 'Kanimozhi' UNION ALL
        SELECT 'Shanmugam' UNION ALL
        SELECT 'Annamalai K' UNION ALL
        SELECT 'Annamalai K' UNION ALL
        SELECT 'Stalin Kumar' UNION ALL
        SELECT 'Bansuri Swaraj' UNION ALL
        SELECT 'Bansuri Swaraj' UNION ALL
        SELECT 'Arvind Kejri' UNION ALL
        SELECT 'Manoj Tiwari' UNION ALL
        SELECT 'Manoj Tiwari' UNION ALL
        SELECT 'Kanhaiya Kumar' UNION ALL
        SELECT 'Parvesh Verma' UNION ALL
        SELECT 'Parvesh Verma' UNION ALL
        SELECT 'Mahabal Mishra' UNION ALL
        SELECT 'Sudip Bandyopadhyay' UNION ALL
        SELECT 'Sudip Bandyopadhyay' UNION ALL
        SELECT 'Tapas Roy' UNION ALL
        SELECT 'Mimi Chakraborty' UNION ALL
        SELECT 'Mimi Chakraborty' UNION ALL
        SELECT 'Anupam Hazra' UNION ALL
        SELECT 'Amit Shah' UNION ALL
        SELECT 'Amit Shah' UNION ALL
        SELECT 'Amit Shah' UNION ALL
        SELECT 'Bharatsinh Solanki' UNION ALL
        SELECT 'CR Patil' UNION ALL
        SELECT 'CR Patil' UNION ALL
        SELECT 'Anant Patel' UNION ALL
        SELECT 'Gajendra Shekhawat' UNION ALL
        SELECT 'Gajendra Shekhawat' UNION ALL
        SELECT 'Karanveer Singh' UNION ALL
        SELECT 'Vasundhara Raje' UNION ALL
        SELECT 'Vasundhara Raje' UNION ALL
        SELECT 'Pramod Tiwari' UNION ALL
        SELECT 'Nitish Kumar' UNION ALL
        SELECT 'Nitish Kumar' UNION ALL
        SELECT 'Ashok Kumar' UNION ALL
        SELECT 'Chirag Paswan' UNION ALL
        SELECT 'Chirag Paswan' UNION ALL
        SELECT 'Shyam Kumar' UNION ALL
        SELECT 'Bhagwant Mann' UNION ALL
        SELECT 'Bhagwant Mann' UNION ALL
        SELECT 'Kewal Dhillon' UNION ALL
        SELECT 'Ravneet Bittu' UNION ALL
        SELECT 'Ravneet Bittu' UNION ALL
        SELECT 'Simarjeet Bains' UNION ALL
        SELECT 'Asaduddin Owaisi' UNION ALL
        SELECT 'Asaduddin Owaisi' UNION ALL
        SELECT 'Madhavi Latha' UNION ALL
        SELECT 'Uttam Kumar' UNION ALL
        SELECT 'Raghunandan Rao' UNION ALL
        SELECT 'Shashi Tharoor' UNION ALL
        SELECT 'Shashi Tharoor' UNION ALL
        SELECT 'Rajeev Chandrasekhar' UNION ALL
        SELECT 'KC Venugopal' UNION ALL
        SELECT 'Sobha Surendran'
    ) demo ON demo.name = c.name
WHERE
    NOT EXISTS (SELECT 1 FROM votes LIMIT 1);
