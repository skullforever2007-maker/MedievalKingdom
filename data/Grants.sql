-- ====================================================
-- FILE: Grants.sql
-- DEPENDENCIES: People (granter_id, grantee_id)
-- DESCRIPTION: Grants table with sample data (rewards and recognition)
-- ====================================================

-- ====================================================
-- SAMPLE DATA
-- ====================================================

INSERT INTO Grants (granter_id, grantee_id, grant_, date_granted) VALUES
(1, 20, 'Grant of Dukedom: Yorkshire', '1298-04-23'),   -- Crown rewarding Dukedom
(4, 48, 'Patent of Knighthood', '1295-12-02'),
(3, 50, 'Patent of Knighthood', '1298-03-25');

-- ====================================================
-- AI insertions
-- ====================================================

INSERT INTO Grants (granter_id, grantee_id, grant_, date_granted) VALUES
    (1, 3, "Patent of Princeship: Cornwall", '1270-03-15'),
    (1, 4, "Patent of Princeship: Mereside", '1280-06-20'),
    (1, 5, "Patent of Princeship: Aldwood", '1286-09-10'),
    (1, 17, "Grant of Dukedom: Vane", '1275-11-28'),
    (1, 25, "Grant of Earldom: Sere", '1288-04-05'),
    (1, 21, "Grant of Earldom: Blackwood", '1290-07-14'),
    (1, 31, "Grant of Viscounty: Riverford", '1285-02-19'),
    (1, 34, "Grant of Viscounty: Sunne", '1287-08-30'),
    (1, 39, "Grant of Barony: Blackleaf", '1292-05-17'),
    (1, 60, "Grant of Barony: Dunmere", '1293-03-08'),
    (1, 70, "Grant of Barony: Ashfeld", '1295-10-22'),
    (1, 80, "Grant of Barony: Coldfen", '1291-12-01'),
    (1, 90, "Grant of Barony: Greymoor", '1300-06-14'),
    (1, 100, "Grant of Barony: Ironholt", '1296-09-29'),
    (1, 110, "Grant of Viscounty: Halwick", '1295-03-18'),
    (1, 29, "Royal pardon and remission of outstanding fines: 480 farthings", '1302-04-10'),
    (1, 48, "Royal reward for distinguished service at tournament", '1303-07-03'),
    (1, 50, "Royal reward for loyal service in border patrol", '1304-01-20'),
    (4, 50, "Grant of knighthood recognition and manor rights in Mereside", '1303-09-05'),
    (5, 48, "Grant of additional manor in Aldwood for military service", '1302-11-18'),
    (21, 60, "Grant of demesne land in Blackwood for loyal service", '1293-06-20'),
    (25, 70, "Grant of pasture rights in Sere for loyal service", '1295-11-05'),
    (31, 80, "Grant of mill rights in Riverford for military service", '1292-01-14'),
    (34, 90, "Grant of hunting rights in Sunne forest", '1300-07-22'),
    (34, 100, "Grant of fishing rights in Sunne river", '1296-10-08'),
    (25, 110, "Grant of market toll rights in Halwick", '1295-05-30'),
    (17, 19, "Relief from debt: 960 farthings waived after drought year", '1299-10-14'),
    (20, 29, "Monetary gift for betrothal of William to noble family: 1200 farthings", '1303-03-25'),
    (25, 29, "Monetary grant for equipping son for knighthood: 2400 farthings", '1304-06-12'),
    (17, 18, "Grant of trading rights at Vane market for one year", '1300-08-01'),
    (1, 35, "Remission of labour dues in recognition of long church service", '1298-12-25'),
    (31, 33, "Monetary grant to younger son: 1440 farthings for apprenticeship in law", '1295-04-28'),
    (39, 41, "Monetary grant to son for purchase of horse and arms: 960 farthings", '1305-01-15'),
    (60, 63, "Grant of reduced mill dues for two years in recognition of harvest service", '1303-09-10'),
    (70, 73, "Grant of reduced pasture fees for one year", '1304-05-14'),
    (80, 83, "Grant of remission of heriot upon father's death: 240 farthings", '1302-07-19'),
    (90, 93, "Grant of right to hold a weekly stall at Greymoor market", '1304-11-30'),
    (100, 103, "Grant of right to use lord's timber for house repairs", '1305-02-08'),
    (1, 110, "Royal wedding gift upon marriage to Cecily: 4800 farthings", '1294-06-14'),
    (1, 111, "Royal recognition of Lady Fairfax: grant of court privilege", '1294-06-14'),
    (4, 14, "Release from bondage: freedom granted for loyal service to Prince of Mereside", '1303-08-20'),
    (1, 22, "Royal letter of commendation for noble character", '1304-10-05');