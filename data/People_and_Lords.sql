-- ====================================================
-- FILE: People_and_Lords.sql
-- DEPENDENCIES: None (base tables)
-- DESCRIPTION: Creates People and Lords tables with circular FK resolution
-- ====================================================

-- CURRENT YEAR IS ASSUMED TO BE 1305!

-- ================================= CIRCULAR FK DEPENDENCY B/W People & Lords: INSERTION CONFLICT & REVIEW =================================

-- so there are a few things that might appear to be causing issues with insertion
-- like the circular dependency between PEOPLE and LORDS
-- the insertion must follow the hierarchical order from top to bottom
-- i.e. king is inserted first, is added to lords table too, and then the lords directly under him, and so on

-- in your kingdom, new people (births, immigrants, promoted nobles) always enter under a lord who already exists in the database

-- when a lord dies, don't delete the row in Lords table. Instead, update it to point to the heir
-- it will allow you to not have to edit the lord id in the regions table and the People table 
-- bcz of ON UPDATE CASCADE

-- bcz of the logical soundness of the above two principles, the circular dependency which leads to 
-- a restriction on the order of insertion doesn't appear to be a problem

-- the insertion needs to be done carefully only once when it's being done from scratch
-- new insertions won't cause issues

-- ================================= TRUSTING THE ADMIN =================================

-- we're avoiding adding to many triggers for the sake of not making the db too rigid.
-- when the crown changes, it is the admin's responsibility to update the social_class of the Royal heir to Crown
-- and give his responsibilities to some other Lord, and change the previous Crown to Royal, or DELETE if dead

-- the Crown must be updated in the Lords table first, then we can safely delete or chanage the social_class of the previous 
-- Crown in the PEOPLE table


-- ============================================================================================================================================================
--                                                  SAMPLE DATA FOR MEDIEVAL KINGDOM DATABASE
-- ============================================================================================================================================================

-- ====================================================
-- LEVEL 1: THE CROWN (King)
-- ====================================================

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Alfred', 'Pendragon', '1242-04-23', 'M', 'Christianity', NULL, NULL, 'Crown');  -- p1

INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('King of England', 1, 'Crown', TRUE, 56);  -- lord1

-- ====================================================
-- LEVEL 2: THE ROYAL FAMILY
-- ====================================================

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Margery', 'Pendragon', '1251-11-19', 'F', 'Christianity', NULL, 1, 'Royal'),  -- p2 (Queen)
('Edgar', 'Pendragon', '1255-09-03', 'M', 'Christianity', NULL, 1, 'Royal');  -- p3 (King's Brother)

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Eldred', 'Pendragon', '1277-04-29', 'M', 'Christianity', 1, 1, 'Royal'),  -- p4
('Edmund', 'Pendragon', '1284-02-25', 'M', 'Christianity', 1, 1, 'Royal'),  -- p5
('Agnes', 'Pendragon', '1286-01-01', 'F', 'Christianity', 1, 1, 'Royal'),  -- p6 (Princess)
('Oswald', 'Pendragon', '1280-02-25', 'M', 'Christianity', 1, 1, 'Royal');  -- p7

--  LORDS 

INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Prince of Cornwall', 3, 'Prince', TRUE, 38),  -- lord2
('Duke of Thornwick', 7, 'Duke', TRUE, 38),  -- lord3
('Prince of Mereside', 4, 'Prince', TRUE, 29),  -- lord4
('Prince of Aldwood', 5, 'Prince', TRUE, 25);  -- lord5

-- SLAVES
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Cofe', NULL, '1223-06-21', 'M', 'Christianity', NULL, 1, 'Slave'),  -- p8
('Hunta', NULL, '1243-02-15', 'M', 'Christianity', NULL, 1, 'Slave'),  -- p9
('Ceola', NULL, '1274-12-03', 'F', 'Christianity', NULL, 1, 'Slave'),  -- p10
('Snortha', NULL, '1285-07-04', 'F', 'Christianity', NULL, 2, 'Slave'),  -- p11
('Leofric', NULL, '1279-04-13', 'M', 'Christianity', NULL, 2, 'Slave'), -- p12
('Wulf', NULL, '1277-03-10', 'M', 'Christianity', NULL, 3, 'Slave'),      -- p13
('Wynne', NULL, '1287-02-05', 'F', 'Paganism', NULL, 4, 'Slave'),    -- p14
('Kael', NULL, '1277-04-28', 'M', 'Christianity', NULL, 4, 'Slave'), -- p15
('Torin', NULL, '1279-03-17', 'M', 'Christianity', NULL, 5, 'Slave');     -- p16

-- ====================================================
-- LEVEL 3: OTHER PEOPLE
-- ====================================================

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Willem', 'Thatcher', '1238-03-23', 'M', 'Christianity', NULL, 4, 'Noble');  -- p17      (Duke)

-- lords
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Duke of Vane', 17, 'Duke', TRUE, 14); -- lord6

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Milena', 'Thatcher', '1243-04-15', 'F', 'Christianity', NULL, 6, 'Noble'),  -- p18
('Erwin', 'Thatcher', '1267-10-07', 'M', 'Christianity', 17, 6, 'Noble'),     -- p19      
('Keith', 'Thatcher', '1270-08-24', 'M', 'Christianity', 17, 1, 'Noble'),     -- p20      (Duke)
('Stephen',  'Chandler', '1272-07-11', 'M', 'Christianity', NULL, 6, 'Noble');    -- p21 (Earl married to lord 6's daughter)

-- lords
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Duke of Yorkshire', 20, 'Duke', TRUE, 17), -- lord7
('Earl of Blackwood', 21, 'Earl', TRUE, 15);  -- lord8

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Seleth', 'Chandler', '1276-01-04', 'F', 'Christianity', 17, 8, 'Noble'),    -- p22 (Earl's wife & Duke's daughter)
('Charlie', 'Chandler', '1291-04-24', 'M', 'Christianity', 21, 8, 'Noble'),   -- p23
('Henry', NULL, '1263-11-26', 'M', 'Christianity', NULL, 8, 'Slave');         -- p24

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Cedric', 'Montgomery', '1257-08-13', 'M', 'Christianity', NULL, 7, 'Noble');    -- p25 (Earl)

INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Earl of Sere', 25, 'Earl', TRUE, 13); -- lord9

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Wienna', 'Montgomery', '1258-12-30', 'F', 'Christianity', NULL, 9, 'Noble'),    -- p26
('Gary', NULL, '1243-03-24', 'M', 'Christianity', NULL, 9, 'Slave'),              -- p27
('Kris', NULL, '1290-02-12', 'M', 'Christianity', NULL, 7, 'Slave'),              -- p28
('William', 'Montgomery', '1279-10-07', 'M', 'Christianity', 25, 9, 'Noble'),     -- p29
('Liam', 'Montgomery', '1285-06-08', 'M', 'Christianity', 25, 9, 'Noble');        -- p30

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Richard', 'Beaumont', '1230-05-21', 'M', 'Christianity', NULL, 9, 'Noble');          -- p31 (Viscount)

INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Viscount of Riverford', 31, 'Viscount', TRUE, 14); -- lord10

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Meredith', 'Beaumont', '1236-12-11', 'F', 'Christianity', NULL, 10, 'Noble'),        -- p32 (Viscount's wife)
('Rodrigo', 'Beaumont', '1270-11-24', 'M', 'Christianity', NULL, 10, 'Noble'),         -- p33 
('Heath', 'Crawford', '1246-08-22', 'M', 'Christianity', NULL, 8, 'Noble');            -- p34 (Viscount)

INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Viscount of Sunne', 34, 'Viscount', TRUE, 12); -- lord11

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Samuel', 'Perr', '1220-06-24', 'M', 'Christianity', NULL, 11, 'Commoner'),           -- p35
('Katherine', 'Crawford', '1255-12-03', 'F', 'Christianity', 35, 11, 'Noble'),         -- p36 (Viscount's wife)
('Julian', 'Crawford', '1280-04-28', 'M', 'Christianity', 34, 11, 'Noble'),            -- p37
('Kai', NULL, '1263-10-25', 'M', 'Christianity', NULL, 10, 'Slave');                       -- p38

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Gildroy', 'Gifford', '1260-03-27', 'M', 'Christianity', NULL, 11, 'Noble');          -- p39 (Baron)

INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Baron of Blackleaf', 39, 'Baron', TRUE, 8); -- lord12

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Roseline', 'Gifford', '1220-06-24', 'M', 'Christianity', 31, 12, 'Noble'),      -- p40 (Baron's wife)
('Max', 'Gifford', '1290-07-17', 'M', 'Christianity', 39, 12, 'Noble'),           -- p41
('Troy', NULL, '1278-10-16', 'M', 'Christianity', NULL, 12, 'Slave');             -- p42

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Conrad', 'Hoffman', '1218-06-09', 'M', 'Christianity', NULL, 11, 'Commoner'),   -- p43
('Hart', NULL, '1241-11-10', 'M', 'Christianity', NULL, 11, 'Slave'),             -- p44
('Freidrich', 'Hoffman', '1244-04-12', 'M', 'Christianity', 43, 11, 'Commoner'),  -- p45
('Lienna', 'Hoffman', '1253-05-14', 'F', 'Christianity', NULL, 11, 'Commoner'),   -- p46
('Luther', 'Hoffman', '1241-11-17', 'M', 'Christianity', 43, 11, 'Commoner');     -- p47

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Ragnar', 'Hoffman', '1267-03-18', 'M', 'Christianity', 47, 11, 'Noble'),        -- p48 (Knight)
('Harold', 'Clark', '1226-04-20', 'M', 'Chrisitianity', NULL, 12, 'Commoner');    -- p49

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Mason', 'Clark', '1271-05-22', 'M', 'Christianity', 49, 11, 'Noble'),           -- p50 (Knight)
('Michelle', 'Hoffman', '1251-06-23', 'F', 'Christianity', 49, 11, 'Commoner'),   -- p51
('Clarice', 'Hoffman', '1282-07-26', 'F', 'Christianity', 47, 11, 'Commoner'),    -- p52
('Hugh', 'Baker', '1274-09-27', 'M', 'Christianity', NULL, 10, 'Commoner'),       -- p53
('Judith', 'Baker', '1277-10-31', 'F', 'Christianity', 45, 10, 'Commoner'),       -- p54
('Flora', 'Baker', '1296-11-06', 'F', 'Christianity', 53, 10, 'Commoner'),        -- p55
('Anne', 'Hoffman', '1279-12-27', 'F', 'Christianity', NULL, 11, 'Commoner'),     -- p56
('Alan', 'Hoffman', '1295-05-29', 'M', 'Christianity', 50, 11, 'Commoner');       -- p57

INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Sir Ragnar', 48, 'Knight', FALSE, 13), -- lord13
('Sir Mason', 50, 'Knight', FALSE, 14);  -- lord14

INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Ren', NULL, '1265-07-24', 'M', 'Christianity', NULL, 13, 'Slave'),            -- p58
('Sheila', NULL, '1285-03-11', 'F', 'Christianity', NULL, 14, 'Slave');         -- p59

-- ====================================================
-- AI insertions
-- ====================================================
 
-- ====================================================
-- BARON 1: Sir Aldous Vickers — Baron of Dunmere
-- reports to Earl of Blackwood (lord8)
-- unmarried, no children
-- ====================================================
 
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Aldous', 'Vickers', '1268-03-14', 'M', 'Christianity', NULL, 8, 'Noble');   -- p60
 
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Baron of Dunmere', 60, 'Baron', TRUE, 6);  -- lord15
 
-- commoners & slaves under Baron of Dunmere (lord15)
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Osric',   'Webb',    '1240-05-10', 'M', 'Christianity', NULL, 15, 'Commoner'),  -- p61
('Edith',   'Webb',    '1245-08-22', 'F', 'Christianity', NULL, 15, 'Commoner'),  -- p62
('Godwin',  'Webb',    '1269-11-03', 'M', 'Christianity', 61,   15, 'Commoner'),  -- p63
('Mabel',   'Webb',    '1271-04-17', 'F', 'Christianity', 61,   15, 'Commoner'),  -- p64
('Cnut',    NULL,      '1260-07-08', 'M', 'Paganism',     NULL, 15, 'Slave'),     -- p65
('Brid',    NULL,      '1275-09-30', 'F', 'Christianity', NULL, 15, 'Slave'),     -- p66
('Aldric',  'Marsh',   '1250-02-19', 'M', 'Christianity', NULL, 15, 'Commoner'),  -- p67
('Gunhild', 'Marsh',   '1253-06-11', 'F', 'Christianity', NULL, 15, 'Commoner'),  -- p68
('Sewale',  'Marsh',   '1278-10-25', 'M', 'Christianity', 67,   15, 'Commoner');  -- p69
 
 
-- ====================================================
-- BARON 2: Sir Bertram Ashford — Baron of Ashfeld
-- reports to Earl of Sere (lord9)
-- unmarried, no children
-- ====================================================
 
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Bertram', 'Ashford', '1271-07-22', 'M', 'Christianity', NULL, 9, 'Noble');   -- p70
 
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Baron of Ashfeld', 70, 'Baron', TRUE, 5);  -- lord16
 
-- commoners & slaves under Baron of Ashfeld (lord16)
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Lewin',   'Tanner',  '1235-01-14', 'M', 'Christianity', NULL, 16, 'Commoner'),  -- p71
('Eda',     'Tanner',  '1239-03-27', 'F', 'Christianity', NULL, 16, 'Commoner'),  -- p72
('Warin',   'Tanner',  '1262-09-05', 'M', 'Christianity', 71,   16, 'Commoner'),  -- p73
('Sibyl',   'Tanner',  '1265-12-18', 'F', 'Christianity', 71,   16, 'Commoner'),  -- p74
('Orm',     NULL,      '1258-04-02', 'M', 'Paganism',     NULL, 16, 'Slave'),     -- p75
('Wren',    NULL,      '1280-11-14', 'F', 'Christianity', NULL, 16, 'Slave'),     -- p76
('Hamo',    'Fletcher','1244-06-29', 'M', 'Christianity', NULL, 16, 'Commoner'),  -- p77
('Alice',   'Fletcher','1249-08-07', 'F', 'Christianity', NULL, 16, 'Commoner'),  -- p78
('Robin',   'Fletcher','1273-03-23', 'M', 'Christianity', 77,   16, 'Commoner');  -- p79
 
 
-- ====================================================
-- BARON 3: Sir Eustace Crane — Baron of Coldfen
-- reports to Viscount of Riverford (lord10)
-- unmarried, no children
-- ====================================================
 
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Eustace', 'Crane', '1265-09-18', 'M', 'Christianity', NULL, 10, 'Noble');   -- p80
 
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Baron of Coldfen', 80, 'Baron', TRUE, 4);  -- lord17
 
-- commoners & slaves under Baron of Coldfen (lord17)
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Fulk',    'Mercer',  '1228-02-05', 'M', 'Christianity', NULL, 17, 'Commoner'),  -- p81
('Avice',   'Mercer',  '1232-05-17', 'F', 'Christianity', NULL, 17, 'Commoner'),  -- p82
('Jordan',  'Mercer',  '1255-08-30', 'M', 'Christianity', 81,   17, 'Commoner'),  -- p83
('Petronilla','Mercer','1257-10-12', 'F', 'Christianity', 81,   17, 'Commoner'),  -- p84
('Brun',    NULL,      '1261-01-07', 'M', 'Paganism',     NULL, 17, 'Slave'),     -- p85
('Maud',    NULL,      '1283-07-21', 'F', 'Christianity', NULL, 17, 'Slave'),     -- p86
('Serle',   'Cooper',  '1246-11-14', 'M', 'Christianity', NULL, 17, 'Commoner'),  -- p87
('Hawise',  'Cooper',  '1250-04-09', 'F', 'Christianity', NULL, 17, 'Commoner'),  -- p88
('Drogo',   'Cooper',  '1275-06-03', 'M', 'Christianity', 87,   17, 'Commoner');  -- p89
 
 
-- ====================================================
-- BARON 4: Sir Piers Garland — Baron of Greymoor
-- reports to Viscount of Sunne (lord11)
-- unmarried, no children
-- ====================================================
 
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Piers', 'Garland', '1273-12-01', 'M', 'Christianity', NULL, 11, 'Noble');   -- p90
 
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Baron of Greymoor', 90, 'Baron', TRUE, 5);  -- lord18
 
-- commoners & slaves under Baron of Greymoor (lord18)
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Ulf',     'Smith',   '1232-03-16', 'M', 'Christianity', NULL, 18, 'Commoner'),  -- p91
('Agnes',   'Smith',   '1236-07-04', 'F', 'Christianity', NULL, 18, 'Commoner'),  -- p92  (not same as p6)
('Brand',   'Smith',   '1259-09-19', 'M', 'Christianity', 91,   18, 'Commoner'),  -- p93
('Constance','Smith',  '1263-11-08', 'F', 'Christianity', 91,   18, 'Commoner'),  -- p94
('Stig',    NULL,      '1269-05-26', 'M', 'Paganism',     NULL, 18, 'Slave'),     -- p95
('Goda',    NULL,      '1281-02-13', 'F', 'Christianity', NULL, 18, 'Slave'),     -- p96
('Reginald','Wright',  '1241-08-22', 'M', 'Christianity', NULL, 18, 'Commoner'),  -- p97
('Matilda', 'Wright',  '1245-10-31', 'F', 'Christianity', NULL, 18, 'Commoner'),  -- p98
('Edwin',   'Wright',  '1270-04-15', 'M', 'Christianity', 97,   18, 'Commoner');  -- p99
 
 
-- ====================================================
-- BARON 5: Sir Godfrey Neville — Baron of Ironholt
-- reports to Viscount of Sunne (lord11)
-- unmarried, no children
-- ====================================================
 
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Godfrey', 'Neville', '1269-05-07', 'M', 'Christianity', NULL, 11, 'Noble');   -- p100
 
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Baron of Ironholt', 100, 'Baron', TRUE, 7);  -- lord19
 
-- commoners & slaves under Baron of Ironholt (lord19)
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Aelric',  'Dyer',    '1237-01-28', 'M', 'Christianity', NULL, 19, 'Commoner'),  -- p101
('Elfgifu', 'Dyer',    '1241-06-14', 'F', 'Christianity', NULL, 19, 'Commoner'),  -- p102
('Osbert',  'Dyer',    '1264-09-27', 'M', 'Christianity', 101,  19, 'Commoner'),  -- p103
('Isolde',  'Dyer',    '1268-12-09', 'F', 'Christianity', 101,  19, 'Commoner'),  -- p104
('Thorkel', NULL,      '1255-08-11', 'M', 'Paganism',     NULL, 19, 'Slave'),     -- p105
('Ymme',    NULL,      '1279-03-06', 'F', 'Christianity', NULL, 19, 'Slave'),     -- p106
('Hereward','Miller',  '1243-05-20', 'M', 'Christianity', NULL, 19, 'Commoner'),  -- p107
('Sunniva', 'Miller',  '1247-09-03', 'F', 'Christianity', NULL, 19, 'Commoner'), -- p108
('Colbert', 'Miller',  '1272-07-18', 'M', 'Christianity', 107,  19, 'Commoner');  -- p109
 
 
-- ====================================================
-- VISCOUNT: Sir Roland Fairfax — Viscount of Halwick
-- reports to Earl of Sere (lord9)
-- married to Cecily Fairfax — NO CHILDREN
-- ====================================================
 
-- NOTE: Roland is p110 but we only have p60-p109 in the 50 count above (50 people).
-- Roland + Cecily = 2 more people → total 52 people inserts.
-- We adjust production/obligations count by -2 to keep grand total = 1000.
 
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Roland', 'Fairfax', '1262-11-15', 'M', 'Christianity', NULL, 9, 'Noble');   -- p110
 
INSERT INTO Lords (title, person_id, rank_, is_hereditary, manors_owned) VALUES
('Viscount of Halwick', 110, 'Viscount', TRUE, 10);  -- lord20
 
INSERT INTO People (first_name, last_name, dob, gender, religion, father_id, lord_id, social_class) VALUES
('Cecily', 'Fairfax', '1267-04-28', 'F', 'Christianity', NULL, 20, 'Noble');   -- p111 (Viscount's wife, no children)
