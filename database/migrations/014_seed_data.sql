INSERT INTO role (role_id, role_name, role_level, description) VALUES
(1, 'RB_ADMIN', 'RB', 'Railway Board administrator with full access'),
(2, 'ZONE_OFFICER', 'ZONAL', 'Zonal user who can view child workshops and create templates'),
(3, 'WORKSHOP_USER', 'WORKSHOP', 'Workshop user who fills assigned forms')
ON CONFLICT (role_id) DO UPDATE SET
    role_name = EXCLUDED.role_name,
    role_level = EXCLUDED.role_level,
    description = EXCLUDED.description;

SELECT setval(pg_get_serial_sequence('role', 'role_id'), (SELECT MAX(role_id) FROM role));

INSERT INTO role_permission (role_id, resource, action) VALUES
(1, 'template', 'CREATE'),
(1, 'template', 'UPDATE'),
(1, 'template', 'DELETE'),
(1, 'report', 'VIEW'),
(1, 'submission', 'APPROVE'),
(1, 'submission', 'REJECT'),
(1, 'audit', 'VIEW'),
(1, 'user', 'VIEW'),
(2, 'template', 'CREATE'),
(2, 'template', 'UPDATE'),
(2, 'report', 'VIEW'),
(2, 'submission', 'APPROVE'),
(3, 'submission', 'SAVE_DRAFT'),
(3, 'submission', 'SUBMIT')
ON CONFLICT (role_id, resource, action) DO NOTHING;

INSERT INTO organization (org_code, org_type, org_desc, parent_org_id, org_level, num_code,
                          latitude, longitude, state, district, address, pincode,
                          aims_au_no, aims_gu_no, hrms_code)
VALUES
('IR', 'RB', 'Indian Railway', NULL, 1, NULL,
 NULL, NULL, NULL, NULL, NULL, NULL,
 NULL, NULL, NULL);

 INSERT INTO organization (org_code, org_type, org_desc, parent_org_id, org_level, num_code,
                          latitude, longitude, state, district, address, pincode,
                          aims_au_no, aims_gu_no, hrms_code)
VALUES
('CR',   'ZONE', 'Central Railway',           (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '207',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('ECR',  'ZONE', 'East Central Railway',      (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '209',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('ECoR', 'ZONE', 'East Coast Railway',        (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '208',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('ER',   'ZONE', 'Eastern Railway',           (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '210',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('NCR',  'ZONE', 'North Central Railway',     (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '212',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('NER',  'ZONE', 'North Eastern Railway',     (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '213',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('NFR',  'ZONE', 'North East Frontier Rly',   (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '214',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('NR',   'ZONE', 'Northern Railway',          (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '215',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('NWR',  'ZONE', 'North Western Railway',     (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '216',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('KR',   'ZONE', 'Konkan Railway',            (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '211',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('SCR',  'ZONE', 'South Central Railway',     (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '217',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('SCOR', 'ZONE', 'South Coast Railway',       (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, NULL,   NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('SECR', 'ZONE', 'South East Central Rly',    (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '218',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('SER',  'ZONE', 'South Eastern Railway',     (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '219',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('SR',   'ZONE', 'Southern Railway',          (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '220',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('SWR',  'ZONE', 'South Western Railway',     (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '221',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('WCR',  'ZONE', 'West Central Railway',      (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '222',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('WR',   'ZONE', 'Western Railway',           (SELECT org_id FROM organization WHERE org_code = 'IR'), 2, '223',  NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO organization (org_code, org_type, org_desc, parent_org_id, org_level, num_code,
                          latitude, longitude, state, district, address, pincode,
                          aims_au_no, aims_gu_no, hrms_code)
VALUES

-- ECR Workshops
('SPJW', 'WORKSHOP', 'Samastipur Workshop, ECR',
 (SELECT org_id FROM organization WHERE org_code = 'ECR'), 3, '501',
 NULL, NULL, NULL, NULL, NULL, NULL,
 '3010', '30001', NULL),

('HRTW', 'WORKSHOP', 'Harnaut Workshop, ECR',
 (SELECT org_id FROM organization WHERE org_code = 'ECR'), 3, '501',
 25.368318, 85.541815, 'BIHAR', 'NALANDA',
 'Chief Workshop Manager, Carriage Repair Workshop, East Central Railway, Harnaut, District Nalanda, Bihar',
 '803110', '3017', NULL, 'HRTW'),

-- WR Workshops
('MXIW', 'WORKSHOP', 'Mahalaxmi Workshop, WR',
 (SELECT org_id FROM organization WHERE org_code = 'WR'), 3, '122',
 18.991954, 72.826099, 'MAHARASHTRA', 'MAHALAXMI',
 'Chief Workshop Manager, Electric Multiple Unit Workshop, Western Railway, Mahalaxmi, Mumbai, Maharashtra',
 '400013', '0821', '08001', 'MXW'),

('BVCW', 'WORKSHOP', 'Carriage Repair Workshop, Bhavnagar, Gujarat, WR',
 (SELECT org_id FROM organization WHERE org_code = 'WR'), 3, '504',
 21.775709, 72.122703, 'GUJARAT', 'BHAVNAGAR',
 'Deputy Chief Mechanical Engineer, Mechanical Workshop, Western Railway, Bhavnagar, Gujarat',
 '364003', '0827', '08107', 'BVPW'),

('PRTW', 'WORKSHOP', 'Pratap Nagar Workshop, Vadodara, WR',
 (SELECT org_id FROM organization WHERE org_code = 'WR'), 3, '740',
 22.277918, 73.216968, 'GUJARAT', 'VADODARA',
 'C&W Repair Workshop, Opp- Shri Madhavrao Sindhiya Cricket Stadium, Pratapnagar',
 '390004', '0825', '08006', 'PRTNW'),

('DHDW', 'WORKSHOP', 'Dahod Workshop, WR',
 (SELECT org_id FROM organization WHERE org_code = 'WR'), 3, '107',
 22.84193, 74.239164, 'GUJARAT', 'DAHOD',
 'Chief Workshop Manager, Loco, Carriage & Wagon Workshop, Western Railway, Freelandganj, Dahod, Gujarat',
 '389160', '0823', '08005', 'DHDW'),

('LPLW', 'WORKSHOP', 'Lower Parel Workshop, WR',
 (SELECT org_id FROM organization WHERE org_code = 'WR'), 3, '128',
 18.995232, 72.82926, 'MAHARASHTRA', 'MUMBAI CITY',
 'Chief Workshop Manager, Carriage Repair Workshop, N. M. Joshi Marg, Lower Parel, Mumbai, Maharashtra',
 '400012', '0821', '08004', 'LPLW'),

-- NFR Workshops
('DBSW', 'WORKSHOP', 'Dibrugarh Workshop, NFR',
 (SELECT org_id FROM organization WHERE org_code = 'NFR'), 3, '106',
 27.47924, 94.927228, 'ASSAM', 'DIBRUGARH',
 'Chief Workshop Manager, Mechanical Workshop, Northeast Frontier Railway Dibrugarh, Assam',
 '786001', '0511', '05114', 'DBRGW'),

('NBQW', 'WORKSHOP', 'New Bongaigaon Workshop, NFR',
 (SELECT org_id FROM organization WHERE org_code = 'NFR'), 3, '124',
 26.467387, 90.512809, 'ASSAM', 'Bongaigaon',
 'Chief Workshop Manager, Carriage & Wagon Repair Workshop, Northeast Frontier Railway, New Bongaigaon, Assam',
 '783381', '0512', '05126', 'NBQW'),

-- SER Workshops
('KGPW', 'WORKSHOP', 'Kharagpur Workshop, SER',
 (SELECT org_id FROM organization WHERE org_code = 'SER'), 3, '118',
 22.335939, 87.301521, 'WEST BENGAL', 'MEDINIPUR',
 'Chief Workshop Manager, Wagon Workshop, South Eastern Railway, Kharagpur, West Bengal',
 '721301', '0707', '07001', 'KGPW'),

-- SWR Workshops
('UBLW', 'WORKSHOP', 'Carriage and Repair Workshop, Hubli, SWR',
 (SELECT org_id FROM organization WHERE org_code = 'SWR'), 3, '135',
 15.352169, 75.152707, 'KARNATAKA', 'HUBALI',
 'Chief Workshop Manager, Carriage Repair Workshop, South Western Railway, Gadag Road, Hubli, Karnataka',
 '580020', '3511', '35002', 'UBLW'),

('MYSW', 'WORKSHOP', 'Mysore Workshop, SWR',
 (SELECT org_id FROM organization WHERE org_code = 'SWR'), 3, '123',
 28.627, 77.245, 'KARNATAKA', 'MYSORE',
 'Chief Workshop Manager, Central Workshop, South Western Railway, Mysore South, Ashokpuram, Mysore, Karnataka',
 '570008', '3512', '35001', 'MYSW'),

-- NWR Workshops
('JURW', 'WORKSHOP', 'Jodhpur Workshop, NWR',
 (SELECT org_id FROM organization WHERE org_code = 'NWR'), 3, '117',
 26.281375, 73.022886, 'RAJASTHAN', 'JODHPUR',
 'Chief Workshop Manager, Carriage Workshop, North Western Railway Jodhpur, Rajasthan',
 '342001', '3307', '33015', 'JUW'),

('ADLW', 'WORKSHOP', 'Ajmer Diesel Locomotive Workshop, NWR',
 (SELECT org_id FROM organization WHERE org_code = 'NWR'), 3, '502',
 26.443025, 74.641496, 'RAJASTHAN', 'AJMER',
 'Chief Workshop Manager, Diesel, Loco & Wagon Workshop, North Western Railway, Near Lal Phatak, Ajmer, Rajasthan',
 '305001', '3306', '33601', 'AIILW'),

('AICW', 'WORKSHOP', 'Ajmer Coaching Workshop, NWR',
 (SELECT org_id FROM organization WHERE org_code = 'NWR'), 3, '502',
 26.438382, 74.643978, 'RAJASTHAN', 'AJMER',
 'Chief Workshop Manager, Diesel, Loco & Wagon Workshop, North Western Railway, Near Lal Phatak, Ajmer, Rajasthan',
 '305001', '3306', '33822', 'AIICW'),

('BKNW', 'WORKSHOP', 'Bikaner Workshop, NWR',
 (SELECT org_id FROM organization WHERE org_code = 'NWR'), 3, '678',
 28.036912, 73.30383, 'RAJASTHAN', 'BIKANER',
 'Chief Workshop Manager, Carriage & Wagon Workshop, North Western Railway, Lalgarh, Bikaner, Rajasthan',
 '334004', '3308', '33200', 'BKNW'),

-- NCR Workshops
('JHSW', 'WORKSHOP', 'Jhansi Workshop, NCR',
 (SELECT org_id FROM organization WHERE org_code = 'NCR'), 3, '114',
 25.418956, 78.54746, 'UTTAR PRADESH', 'JHANSI',
 'Chief Workshop Manager, Wagon Repair Workshop, North Central Railway, Jhansi, Uttar Pradesh',
 '284003', '3207', '32073', 'JHSW'),

('JCMW', 'WORKSHOP', 'Carriage MLR Workshop, Jhansi, NCR',
 (SELECT org_id FROM organization WHERE org_code = 'NCR'), 3, '741',
 25.429101, 78.546429, 'UTTAR PRADESH', 'JHANSI',
 'Chief Workshop Manager, Coach MLR Workshop, North Central Railway, Nagra, Jhansi, Uttar Pradesh PIN-284003',
 '284003', NULL, NULL, 'MLRW'),

('RCNJW', 'WORKSHOP', 'Rail Coach Naveenikaran Karkhana, Jhansi',
 (SELECT org_id FROM organization WHERE org_code = 'NCR'), 3, '136',
 25.435305, 78.545543, 'UTTAR PRADESH', 'JHANSI',
 'Chief Workshop Manager, RCNK, NCR, Jhansi, Uttar Pradesh',
 '284003', '3207', '32072', 'RCNKW'),

-- NER Workshops
('IZNW', 'WORKSHOP', 'Izzatnagar Workshop, NER',
 (SELECT org_id FROM organization WHERE org_code = 'NER'), 3, '113',
 28.403432, 79.425572, 'UTTAR PRADESH', 'BAREILLY',
 'Chief Workshop Manager, Mechanical Workshop, North Eastern Railway, Izatnagar, Bareilly, Uttar Pradesh',
 '243122', '0405', '04051', 'IZNW'),

('GKPW', 'WORKSHOP', 'Gorakhpur Workshop, NER',
 (SELECT org_id FROM organization WHERE org_code = 'NER'), 3, '108',
 26.763825, 83.381479, 'UTTAR PRADESH', 'GORAKHPUR',
 'Chief Workshop Manager, Mechanical Workshop, North Eastern Railway, Gorakhpur, Uttar Pradesh',
 '273012', '0406', '04061', 'GKPW'),

-- NR Workshops
('JUDW', 'WORKSHOP', 'Jagadhari Workshop, NR',
 (SELECT org_id FROM organization WHERE org_code = 'NR'), 3, '116',
 28.6292482, 77.2461417, 'HARYANA', 'YAMUNANAGAR',
 'Chief Workshop Manager, Carriage & Wagon Workshop, Northern Railway, Jagadhari, Yamunanagar, Haryana',
 '135002', '0313', '03135', 'JUW'),

('RCNKW', 'WORKSHOP', 'Rail Coach Naveenikaran Karkhana, NR',
 (SELECT org_id FROM organization WHERE org_code = 'NR'), 3, '116',
 30.141618, 77.255717, 'HARYANA', 'YAMUNANAGAR',
 'Chief Workshop Manager, Rail Coach Naveenikaran Karkhana, Northern Railway, Sonepat, Haryana',
 '135002', NULL, NULL, 'RCNKW'),

('ASRW', 'WORKSHOP', 'Amritsar Workshop, NR',
 (SELECT org_id FROM organization WHERE org_code = 'NR'), 3, '102',
 31.633612, 74.85181, 'PUNJAB', 'AMRITSAR',
 'Chief Workshop Manager, Mechanical Workshop, Northern Railway, Amritsar, Punjab',
 '143001', '0309', '03090', 'ASRW'),

('CBSW', 'WORKSHOP', 'Locomotive Charbagh, NR',
 (SELECT org_id FROM organization WHERE org_code = 'NR'), 3, '104',
 26.455479, 80.924412, 'UTTAR PRADESH', 'LUCKNOW',
 'Chief Workshop Manager, Locomotive Workshop, Northern Railway, Charbagh, Lucknow, Uttar Pradesh',
 '226005', '0311', '03114', 'LKOW'),

('KLKW', 'WORKSHOP', 'Kalka Workshop, NR',
 (SELECT org_id FROM organization WHERE org_code = 'NR'), 3, '103',
 30.845149, 76.932423, 'HARYANA', 'KALKA',
 'Workshop Manager, Carriage & Wagon Workshop, Northern Railway, Kalka, Haryana',
 '133302', '0313', '03134', NULL),

('AMVW', 'WORKSHOP', 'Alambagh Workshop, NR',
 (SELECT org_id FROM organization WHERE org_code = 'NR'), 3, '101',
 26.829654, 74.643978, 'UTTAR PRADESH', 'LUCKNOW',
 'Chief Workshop Manager, Carriage & Wagon Workshop, Northern Railway, Alambagh, Lucknow, Uttar Pradesh',
 '226005', '0308', '03080', 'AMVW'),

-- ER Workshops
('JMPW', 'WORKSHOP', 'Jamalpur Workshop, ER',
 (SELECT org_id FROM organization WHERE org_code = 'ER'), 3, '115',
 25.322372, 86.489053, 'BIHAR', 'MUNGER',
 'Chief Workshop Manager, Locomotive Workshop, Eastern Railway, Jamalpur, Bihar',
 '811214', '0208', '02081', 'JMPW'),

('KPAW', 'WORKSHOP', 'Kanchrapara Workshop, ER',
 (SELECT org_id FROM organization WHERE org_code = 'ER'), 3, '119',
 22.937298, 88.44497, 'WEST BENGAL', 'NORTH 24 PARGANAS',
 'Chief Workshop Manager, Kanchrapara Workshop, Eastern Railway, Distt. North 24 Parganas, West Bengal',
 '743145', '0207', '02071', 'KPAW'),

('LLHW', 'WORKSHOP', 'Liluah Workshop, ER',
 (SELECT org_id FROM organization WHERE org_code = 'ER'), 3, '127',
 22.627832, 88.342753, 'WEST BENGAL', 'HOWRAH',
 'Chief Workshop Manager, Carriage & Wagon Workshop, Eastern Railway, Liluah, Howrah, West Bengal',
 '711204', '0206', '02061', 'LLHW'),

-- SR Workshops
('GOCW', 'WORKSHOP', 'Golden Rock Workshop, SR',
 (SELECT org_id FROM organization WHERE org_code = 'SR'), 3, '109',
 10.789788, 78.721451, 'TAMIL NADU', 'TIRUCHIRAPALLI',
 'Chief Workshop Manager, Central Workshop, Southern Railway, Golden Rock, Trichy, Tamil Nadu',
 '620004', '0609', '06003', 'GOCW'),

('PWCW', 'WORKSHOP', 'Carriage and Wagon Workshop, Perambur, SR',
 (SELECT org_id FROM organization WHERE org_code = 'SR'), 3, '132',
 13.105079, 80.232545, 'TAMIL NADU', 'CHENNAI',
 'Chief Workshop Manager, Carriage & Wagon Workshop, Southern Railway, Constable Road, Ayanavaram, Chennai, Tamil Nadu',
 '600023', '0608', '06002', 'PEWCW'),

('PWLW', 'WORKSHOP', 'Perambur Loco Workshop, SR',
 (SELECT org_id FROM organization WHERE org_code = 'SR'), 3, '133',
 13.108387, 80.225813, 'TAMIL NADU', 'CHENNAI',
 'Chief Workshop Manager, Loco Works, Southern Railway, Ayanavaram, Chennai, Tamil Nadu',
 '600023', '0608', '06001', 'PEWW'),

-- SECR Workshops
('WRSW', 'WORKSHOP', 'Raipur Workshop, SECR',
 (SELECT org_id FROM organization WHERE org_code = 'SECR'), 3, '136',
 21.289641, 81.660036, 'CHHATTISGARH', 'RAIPUR',
 'Chief Workshop Manager, Wagon Repair Shop Raipur, South East Central Railway, Raipur, Chhattisgarh',
 '492008', '3404', '34041', 'RW'),

('NGPW', 'WORKSHOP', 'Motibagh Workshop, Nagpur, SECR',
 (SELECT org_id FROM organization WHERE org_code = 'SECR'), 3, '503',
 21.165718, 79.089098, 'MAHARASHTRA', 'NAGPUR',
 'Chief Workshop Manager, South East Central Railway, Moti Bagh, Post Office Bezonbagh Nagpur, Maharashtra',
 '440004', '3406', '34161', 'NGPW'),

-- CR Workshops
('PRLW', 'WORKSHOP', 'Parel Workshop, CR',
 (SELECT org_id FROM organization WHERE org_code = 'CR'), 3, '131',
 19.000551, 72.83749, 'MAHARASHTRA', 'PAREL',
 'Chief Workshop Manager, Loco Workshop, Central Railway, Dr. B. R. Ambedkar Road, Parel, Mumbai, Maharashtra',
 '400012', '0113', '01001', 'PRW'),

('KWVW', 'WORKSHOP', 'Kurduvadi Workshop, CR',
 (SELECT org_id FROM organization WHERE org_code = 'CR'), 3, '110',
 18.095496, 75.417883, 'MAHARASHTRA', 'SOLAPUR',
 'Workshop Manager, Narrow Gauge Workshop, Central Railway, Kurduwadi, District Sholapur, Maharashtra',
 '421283', NULL, NULL, NULL),

('MTNW', 'WORKSHOP', 'Matunga Workshop, CR',
 (SELECT org_id FROM organization WHERE org_code = 'CR'), 3, '121',
 19.026658, 72.849457, 'MAHARASHTRA', 'MATUNGA',
 'Chief Workshop Manager, Carriage Workshop, Central Railway, Matunga, Mumbai, Maharashtra',
 '400019', '0112', '01002', 'MTNW'),

('BSLW', 'WORKSHOP', 'Bhusawal Workshop, CR',
 (SELECT org_id FROM organization WHERE org_code = 'CR'), 3, '112',
 21.051676, 75.810101, 'MAHARASHTRA', 'BHUSAWAL',
 'Chief Workshop Manager, Near Limpus Club, ZTC Road, Bhusawal',
 '425201', '0115', '01008', 'BSLW'),

('SNPDW', 'WORKSHOP', 'Sanpada Workshop, CR',
 (SELECT org_id FROM organization WHERE org_code = 'CR'), 3, NULL,
 19.056233, 73.012129, 'MAHARASHTRA', 'Thane',
 'Chief Workshop Manager''s Office, EMU POH Workshop, Sanapada, Navi Mumbai, Maharashtra',
 '400705', '0112', '01009', NULL),

('WRBW', 'WORKSHOP', 'Badnera Wagon Repair Workshop, CR',
 (SELECT org_id FROM organization WHERE org_code = 'CR'), 3, NULL,
 20.856461, 77.711269, 'MAHARASHTRA', 'Amravati',
 'Badnera Wagon Repair Workshop, Amravati, Maharashtra',
 '444701', NULL, NULL, NULL),

-- SCR Workshops
('LGDW', 'WORKSHOP', 'Carriage Workshop Lallaguda, Secunderabad, SCR',
 (SELECT org_id FROM organization WHERE org_code = 'SCR'), 3, '126',
 17.435094, 78.532097, 'TELANGANA', 'HYDERABAD',
 'Chief Workshop Manager, Carriage Workshop, South Central Railway, Lallaguda, Secunderabad, Telangana',
 '500017', '0915', '09001', 'LGDSW'),

-- SCOR Workshops
('RYPW', 'WORKSHOP', 'Rayanpadu Workshop, SCOR',
 (SELECT org_id FROM organization WHERE org_code = 'SCOR'), 3, '134',
 16.595948, 80.550524, 'ANDHRA PRADESH', 'KRISHNA',
 'Chief Workshop Manager, Wagon Workshop, Guntupalli, Vijayawada',
 '521241', '0917', '09005', 'YPSW'),

('TPTW', 'WORKSHOP', 'Carriage Repair Shop Tirupati, SCOR',
 (SELECT org_id FROM organization WHERE org_code = 'SCOR'), 3, '500',
 13.6379639, 79.4817891, 'ANDHRA PRADESH', 'CHITTOR',
 'Chief Workshop Manager, Carriage Repair Shops, Renigunta, Tirupati',
 '517506', '0918', '09004', 'TPTYW'),

('VDPDW', 'WORKSHOP', 'Vadlapudi Workshop, SCOR',
 (SELECT org_id FROM organization WHERE org_code = 'SCOR'), 3, NULL,
 17.70262, 83.1834, 'ANDHRA PRADESH', 'VISAKHAPATNAM',
 'Chief Workshop Manager, Wagon Repair Workshop, Vadlapudi, Visakhapatnam',
 '530012', NULL, NULL, NULL),

-- WCR Workshops
('BPLW', 'WORKSHOP', 'Bhopal Workshop, WCR',
 (SELECT org_id FROM organization WHERE org_code = 'WCR'), 3, '103',
 23.282728, 77.42854, 'MADHYA PRADESH', 'BHOPAL',
 'Chief Workshop Manager, Coach Rehabilitation Workshop, West Central Railway, Nishatpura, Bhopal, Madhya Pradesh',
 '462010', '3605', '36002', 'BPLW'),

('KOTAW', 'WORKSHOP', 'Kota Workshop, WCR',
 (SELECT org_id FROM organization WHERE org_code = 'WCR'), 3, '120',
 25.22874, 75.893116, 'RAJASTHAN', 'NAGAUR',
 'Chief Workshop Manager, Wagon Workshop, Kota',
 '324002', '3606', '36001', 'KOTAW'),

-- ECoR Workshops
('MCSW', 'WORKSHOP', 'Mancheswar Workshop, ECoR',
 (SELECT org_id FROM organization WHERE org_code = 'ECoR'), 3, '129',
 20.320949, 85.838675, 'ODISHA', 'BHUBANESWAR',
 'Chief Workshop Manager, Carriage Repair Workshop Mancheswar, East Coast Railway, Bhubaneswar, Orissa',
 '751017', '3105', '31001', 'MCSW');

-- RB User
INSERT INTO user_account(
    username,
    full_name,
    email,
    password_hash,
    org_id,
    role_id
)
VALUES
(
    'rb_admin',
    'Indian Railway Admin',
    'rb_admin@wise.in',
    '$2b$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
    (SELECT org_id FROM organization WHERE org_code = 'IR'),
    1
);

-- Region Users
INSERT INTO user_account
(username, full_name, email, password_hash, org_id, role_id)
SELECT
    LOWER(org_code) || '_region',
    org_desc || ' Region User',
    LOWER(org_code) || '@wise.in',
    '$2b$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
    org_id,
    2
FROM organization
WHERE org_level = 2;

-- Workshop Users
INSERT INTO user_account
(username, full_name, email, password_hash, org_id, role_id)
SELECT
    LOWER(org_code) || '_workshop',
    org_desc || ' Workshop User',
    LOWER(org_code) || '@wise.in',
    '$2b$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
    org_id,
    3
FROM organization
WHERE org_level = 3;

SELECT setval(pg_get_serial_sequence('organization', 'org_id'), (SELECT MAX(org_id) FROM organization));

SELECT setval(pg_get_serial_sequence('user_account', 'user_id'), (SELECT MAX(user_id) FROM user_account));
