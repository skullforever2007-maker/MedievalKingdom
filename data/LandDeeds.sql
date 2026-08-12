-- ====================================================
-- FILE: LandDeeds.sql
-- DEPENDENCIES: People, Lands
-- DESCRIPTION: 180 initial ownership records + some inheritance/sale transfers
-- seller_id NULL = original ownership (no prior transaction)
-- consideration_farthings = 1 for initial ownership; transfers use realistic amounts
-- ====================================================

-- ====================================================
-- AI insertions
-- ====================================================

-- ============================================================
-- INITIAL OWNERSHIP (seller_id = NULL, consideration = 0)
-- ============================================================

-- Region 1 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 3, 1, '1252-05-23', 0),
    (NULL, 3, 2, '1259-08-12', 0),
    (NULL, 3, 3, '1256-08-20', 0),
    (NULL, 3, 4, '1281-10-01', 0),
    (NULL, 3, 5, '1282-07-19', 0),
    (NULL, 3, 6, '1273-10-28', 0),
    (NULL, 3, 7, '1285-07-13', 0),
    (NULL, 3, 8, '1261-01-28', 0),
    (NULL, 3, 9, '1256-02-13', 0),
    (NULL, 3, 10, '1259-02-06', 0),
    (NULL, 3, 11, '1282-08-05', 0),
    (NULL, 3, 12, '1274-10-17', 0),
    (NULL, 3, 13, '1267-10-06', 0),
    (NULL, 3, 14, '1274-02-02', 0),
    (NULL, 3, 15, '1287-01-06', 0),
    (NULL, 3, 16, '1253-03-10', 0);

-- Region 2 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 3, 17, '1267-02-17', 0),
    (NULL, 3, 18, '1289-02-28', 0),
    (NULL, 3, 19, '1287-11-21', 0),
    (NULL, 3, 20, '1253-02-28', 0),
    (NULL, 3, 21, '1289-08-26', 0),
    (NULL, 3, 22, '1271-06-17', 0),
    (NULL, 3, 23, '1278-03-05', 0),
    (NULL, 3, 24, '1255-06-02', 0),
    (NULL, 3, 25, '1287-05-12', 0),
    (NULL, 3, 26, '1261-11-20', 0),
    (NULL, 3, 27, '1254-09-22', 0),
    (NULL, 3, 28, '1257-05-16', 0),
    (NULL, 3, 29, '1273-12-14', 0);

-- Region 3 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 4, 30, '1252-08-14', 0),
    (NULL, 4, 31, '1288-02-12', 0),
    (NULL, 4, 32, '1258-11-03', 0),
    (NULL, 4, 33, '1259-10-26', 0),
    (NULL, 4, 34, '1269-02-23', 0),
    (NULL, 4, 35, '1284-07-15', 0),
    (NULL, 4, 36, '1287-01-05', 0),
    (NULL, 4, 37, '1250-02-26', 0),
    (NULL, 4, 38, '1257-03-24', 0),
    (NULL, 4, 39, '1251-06-04', 0),
    (NULL, 4, 40, '1284-08-09', 0),
    (NULL, 4, 41, '1279-06-28', 0),
    (NULL, 4, 42, '1274-02-23', 0),
    (NULL, 4, 43, '1252-02-23', 0),
    (NULL, 4, 44, '1263-11-13', 0),
    (NULL, 4, 45, '1262-11-19', 0),
    (NULL, 4, 46, '1275-05-20', 0),
    (NULL, 4, 47, '1287-07-26', 0);

-- Region 4 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 5, 48, '1270-07-12', 0),
    (NULL, 5, 49, '1253-03-18', 0),
    (NULL, 5, 50, '1261-04-23', 0),
    (NULL, 5, 51, '1253-11-08', 0),
    (NULL, 5, 52, '1269-04-12', 0),
    (NULL, 5, 53, '1262-04-13', 0),
    (NULL, 5, 54, '1274-04-02', 0),
    (NULL, 5, 55, '1279-09-02', 0),
    (NULL, 5, 56, '1256-01-01', 0),
    (NULL, 5, 57, '1284-10-28', 0),
    (NULL, 5, 58, '1282-09-28', 0),
    (NULL, 5, 59, '1282-02-19', 0),
    (NULL, 5, 60, '1272-05-08', 0),
    (NULL, 5, 61, '1258-08-25', 0),
    (NULL, 5, 62, '1275-03-08', 0);

-- Region 5 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 17, 63, '1250-02-23', 0),
    (NULL, 17, 64, '1264-02-19', 0),
    (NULL, 17, 65, '1289-07-07', 0),
    (NULL, 17, 66, '1274-07-04', 0),
    (NULL, 17, 67, '1250-03-13', 0),
    (NULL, 17, 68, '1257-06-11', 0),
    (NULL, 18, 69, '1284-03-18', 0),
    (NULL, 19, 70, '1259-12-08', 0),
    (NULL, 17, 71, '1265-01-03', 0),
    (NULL, 18, 72, '1280-12-09', 0);

-- Region 6 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 20, 73, '1254-08-23', 0),
    (NULL, 20, 74, '1271-03-11', 0),
    (NULL, 20, 75, '1264-01-24', 0),
    (NULL, 20, 76, '1263-08-21', 0),
    (NULL, 20, 77, '1259-05-19', 0),
    (NULL, 20, 78, '1278-05-24', 0),
    (NULL, 20, 79, '1280-08-10', 0),
    (NULL, 20, 80, '1285-10-14', 0),
    (NULL, 20, 81, '1283-10-03', 0),
    (NULL, 20, 82, '1289-12-21', 0),
    (NULL, 20, 83, '1288-12-01', 0),
    (NULL, 20, 84, '1290-12-03', 0);

-- Region 7 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 21, 85, '1264-04-07', 0),
    (NULL, 21, 86, '1289-12-26', 0),
    (NULL, 21, 87, '1283-01-09', 0),
    (NULL, 21, 88, '1260-08-15', 0),
    (NULL, 22, 89, '1269-02-11', 0),
    (NULL, 22, 90, '1278-12-09', 0),
    (NULL, 22, 91, '1258-02-26', 0),
    (NULL, 22, 92, '1272-06-12', 0);

-- Region 8 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 25, 93, '1256-07-23', 0),
    (NULL, 25, 94, '1278-06-10', 0),
    (NULL, 25, 95, '1263-04-26', 0),
    (NULL, 25, 96, '1279-03-12', 0),
    (NULL, 25, 97, '1269-07-08', 0),
    (NULL, 25, 98, '1287-05-17', 0),
    (NULL, 25, 99, '1290-01-06', 0),
    (NULL, 26, 100, '1258-03-07', 0),
    (NULL, 25, 101, '1261-12-21', 0),
    (NULL, 29, 102, '1282-12-23', 0),
    (NULL, 25, 103, '1266-08-13', 0),
    (NULL, 29, 104, '1261-05-27', 0);

-- Region 9 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 31, 105, '1256-12-17', 0),
    (NULL, 31, 106, '1273-03-04', 0),
    (NULL, 31, 107, '1277-05-17', 0),
    (NULL, 31, 108, '1266-02-05', 0),
    (NULL, 54, 109, '1283-07-02', 0),
    (NULL, 53, 110, '1286-08-21', 0),
    (NULL, 53, 111, '1285-08-18', 0),
    (NULL, 31, 112, '1250-11-23', 0);

-- Region 10 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 34, 113, '1281-08-27', 0),
    (NULL, 34, 114, '1254-05-04', 0),
    (NULL, 34, 115, '1263-08-23', 0),
    (NULL, 34, 116, '1255-11-22', 0),
    (NULL, 34, 117, '1284-07-16', 0),
    (NULL, 36, 118, '1261-06-01', 0),
    (NULL, 34, 119, '1266-06-02', 0),
    (NULL, 34, 120, '1285-06-06', 0),
    (NULL, 34, 121, '1290-06-07', 0);

-- Region 11 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 39, 122, '1270-02-14', 0),
    (NULL, 39, 123, '1279-01-01', 0),
    (NULL, 39, 124, '1290-12-03', 0),
    (NULL, 39, 125, '1264-02-07', 0),
    (NULL, 40, 126, '1265-01-25', 0),
    (NULL, 49, 127, '1252-02-04', 0),
    (NULL, 41, 128, '1251-02-20', 0);

-- Region 12 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 60, 129, '1282-11-28', 0),
    (NULL, 60, 130, '1264-05-09', 0),
    (NULL, 60, 131, '1275-10-06', 0),
    (NULL, 60, 132, '1260-11-23', 0),
    (NULL, 61, 133, '1281-10-14', 0),
    (NULL, 63, 134, '1276-11-11', 0),
    (NULL, 61, 135, '1273-10-24', 0),
    (NULL, 60, 136, '1278-07-21', 0);

-- Region 13 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 70, 137, '1281-01-17', 0),
    (NULL, 70, 138, '1259-08-02', 0),
    (NULL, 70, 139, '1287-03-25', 0),
    (NULL, 70, 140, '1257-02-15', 0),
    (NULL, 70, 141, '1279-02-04', 0),
    (NULL, 70, 142, '1290-05-23', 0),
    (NULL, 77, 143, '1264-08-25', 0),
    (NULL, 70, 144, '1265-06-12', 0);

-- Region 14 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 80, 145, '1256-07-03', 0),
    (NULL, 80, 146, '1258-01-17', 0),
    (NULL, 80, 147, '1288-02-21', 0),
    (NULL, 80, 148, '1257-07-02', 0),
    (NULL, 80, 149, '1262-12-22', 0),
    (NULL, 80, 150, '1285-09-14', 0),
    (NULL, 80, 151, '1272-12-19', 0);

-- Region 15 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 90, 152, '1270-06-10', 0),
    (NULL, 90, 153, '1277-09-01', 0),
    (NULL, 90, 154, '1278-12-24', 0),
    (NULL, 90, 155, '1255-01-20', 0),
    (NULL, 90, 156, '1253-01-14', 0),
    (NULL, 93, 157, '1266-09-10', 0),
    (NULL, 90, 158, '1272-08-10', 0),
    (NULL, 90, 159, '1257-11-13', 0);

-- Region 16 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 100, 160, '1269-05-25', 0),
    (NULL, 100, 161, '1270-02-12', 0),
    (NULL, 100, 162, '1252-12-07', 0),
    (NULL, 100, 163, '1284-02-14', 0),
    (NULL, 100, 164, '1271-06-19', 0),
    (NULL, 107, 165, '1268-02-16', 0),
    (NULL, 103, 166, '1282-03-04', 0),
    (NULL, 107, 167, '1277-07-16', 0),
    (NULL, 101, 168, '1264-11-20', 0);

-- Region 17 initial ownership
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 110, 169, '1267-05-16', 0),
    (NULL, 110, 170, '1290-07-04', 0),
    (NULL, 110, 171, '1270-06-10', 0),
    (NULL, 110, 172, '1256-10-17', 0),
    (NULL, 110, 173, '1282-12-15', 0),
    (NULL, 110, 174, '1285-08-24', 0),
    (NULL, 110, 175, '1266-11-26', 0),
    (NULL, 111, 176, '1275-01-01', 0),
    (NULL, 110, 177, '1260-05-07', 0),
    (NULL, 111, 178, '1289-11-11', 0),
    (NULL, 110, 179, '1283-10-17', 0),
    (NULL, 111, 180, '1276-10-01', 0);


-- ============================================================
-- SALES & TRASNFERS (transfer fee: 1 farthing)
-- ============================================================

INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (31, 33, 105, '1303-02-14', 1),  -- Inheritance: Beaumont estate to son Rodrigo,
    (31, 33, 106, '1303-02-14', 1),  -- Inheritance: Beaumont estate to son Rodrigo,
    (31, 33, 107, '1303-02-14', 1),  -- Inheritance: Beaumont estate to son Rodrigo,
    (25, 29, 93, '1302-06-10', 1),  -- Grant in tail: Montgomery land to son William,
    (25, 29, 94, '1302-06-10', 1),  -- Grant in tail: Montgomery land to son William,
    (39, 41, 122, '1304-03-18', 1),  -- Inheritance: Gifford barony land to son Max,
    (39, 41, 123, '1304-03-18', 1),  -- Inheritance: Gifford barony land to son Max,
    (17, 19, 63, '1299-11-05', 1),  -- Inheritance: Thatcher estate land to son Erwin,
    (17, 19, 64, '1299-11-05', 1),  -- Inheritance: Thatcher estate land to son Erwin,
    (110, 25, 169, '1304-08-22', 4800),  -- Sale: Fairfax plot to Earl of Sere,
    (110, 34, 170, '1304-09-03', 3600),  -- Sale: Fairfax plot to Viscount Crawford,
    (20, 25, 73, '1300-05-17', 5200),  -- Sale: Yorkshire plot sold to Earl of Sere,
    (22, 21, 89, '1297-04-02', 1),  -- Dowry reconsolidation: Seleth to husband Stephen,
    (36, 34, 118, '1295-07-14', 1),  -- Transfer: Katherine Crawford to husband Heath,
    (53, 31, 110, '1301-11-29', 960),  -- Sale: Baker plots to Viscount Beaumont,
    (53, 31, 111, '1301-11-29', 960),  -- Sale: Baker plots to Viscount Beaumont,
    (54, 33, 109, '1302-04-05', 720),  -- Sale: Judith Baker plot to Rodrigo Beaumont,
    (26, 25, 100, '1303-09-21', 1440),  -- Sale: Wienna Montgomery plot to Earl Cedric,
    (40, 60, 126, '1304-01-08', 2800),  -- Sale: Gifford plot purchased by Baron of Dunmere,
    (49, 39, 127, '1298-07-30', 1200),  -- Sale: Clark plot sold to Baron of Blackleaf,
    (61, 60, 133, '1303-05-12', 840),  -- Sale: Webb plot sold to Baron Vickers,
    (77, 70, 143, '1304-06-25', 1100),  -- Sale: Fletcher plot sold to Baron of Ashfeld,
    (93, 90, 157, '1305-01-10', 900),  -- Sale: Smith plot sold to Baron of Greymoor,
    (107, 100, 165, '1304-10-14', 780),  -- Sale: Miller plot sold to Baron of Ironholt,
    (107, 100, 167, '1304-10-14', 780),  -- Sale: Miller plot sold to Baron of Ironholt,
    (103, 100, 166, '1305-02-28', 850),  -- Sale: Dyer plot sold to Baron of Ironholt,
    (4, 17, 30, '1295-03-11', 9600),  -- Royal sale: Mereside land to Duke of Vane,
    (4, 17, 31, '1295-03-11', 9600),  -- Royal sale: Mereside land to Duke of Vane,
    (5, 20, 48, '1296-08-19', 8400),  -- Royal sale: Aldwood land to Duke of Yorkshire,
    (21, 60, 85, '1302-12-03', 3200),  -- Sale: Blackwood plot to Baron of Dunmere,
    (34, 90, 113, '1303-07-07', 4100),  -- Sale: Crawford moorland to Baron of Greymoor,
    (71, 70, 143, '1305-03-01', 950),  -- Sale: Tanner plot to Baron Ashford,
    (101, 110, 168, '1303-11-15', 660),  -- Sale: Dyer plot to Viscount Fairfax,
    (111, 110, 176, '1304-07-20', 1200),  -- Sale: Cecily Fairfax plots to husband Roland,
    (111, 110, 178, '1304-07-20', 1200),  -- Sale: Cecily Fairfax plots to husband Roland,
    (111, 110, 180, '1304-07-20', 1200),  -- Sale: Cecily Fairfax plots to husband Roland,
    (18, 17, 69, '1301-04-16', 2600),  -- Sale: Milena Thatcher plot to Willem,
    (18, 17, 72, '1301-04-16', 2600),  -- Sale: Milena Thatcher plot to Willem,
    (63, 60, 134, '1305-01-25', 760);  -- Sale: Webb plot to Baron of Dunmere;

-- ============================================================
-- SECTION 2: LAND DEEDS (initial ownership — seller_id = NULL, consideration = 0)
-- ============================================================
 
-- King Alfred Pendragon (person_id 1) — 30 parcels across all 17 regions
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 1, 181, '1250-03-15', 0),
    (NULL, 1, 182, '1255-06-10', 0),
    (NULL, 1, 183, '1260-08-22', 0),
    (NULL, 1, 184, '1265-04-17', 0),
    (NULL, 1, 185, '1270-09-05', 0),
    (NULL, 1, 186, '1248-11-20', 0),
    (NULL, 1, 187, '1253-02-14', 0),
    (NULL, 1, 188, '1258-07-03', 0),
    (NULL, 1, 189, '1263-10-18', 0),
    (NULL, 1, 190, '1245-01-25', 0),
    (NULL, 1, 191, '1268-05-07', 0),
    (NULL, 1, 192, '1252-12-01', 0),
    (NULL, 1, 193, '1257-03-28', 0),
    (NULL, 1, 194, '1272-07-14', 0),
    (NULL, 1, 195, '1280-09-21', 0),
    (NULL, 1, 196, '1285-11-04', 0),
    (NULL, 1, 197, '1247-06-17', 0),
    (NULL, 1, 198, '1290-01-09', 0),
    (NULL, 1, 199, '1243-08-30', 0),
    (NULL, 1, 200, '1295-04-22', 0),
    (NULL, 1, 201, '1240-02-12', 0),
    (NULL, 1, 202, '1298-10-08', 0),
    (NULL, 1, 203, '1275-06-25', 0),
    (NULL, 1, 204, '1246-03-07', 0),
    (NULL, 1, 205, '1278-08-19', 0),
    (NULL, 1, 206, '1282-11-30', 0),
    (NULL, 1, 207, '1287-04-13', 0),
    (NULL, 1, 208, '1293-07-26', 0),
    (NULL, 1, 209, '1262-09-14', 0),
    (NULL, 1, 210, '1300-05-31', 0);
 
-- All other landless subjects (61 people, 1 parcel each)
INSERT INTO LandDeeds (seller_id, buyer_id, land_id, transfer_date, consideration_farthings) VALUES
    (NULL, 2, 211, '1270-03-10', 0),
    (NULL, 6, 212, '1275-05-20', 0),
    (NULL, 7, 213, '1280-08-15', 0),
    (NULL, 18, 214, '1265-11-07', 0),
    (NULL, 23, 215, '1285-02-25', 0),
    (NULL, 26, 216, '1272-06-14', 0),
    (NULL, 30, 217, '1278-09-03', 0),
    (NULL, 32, 218, '1268-04-28', 0),
    (NULL, 35, 219, '1283-12-11', 0),
    (NULL, 36, 220, '1290-07-19', 0),
    (NULL, 37, 221, '1260-01-06', 0),
    (NULL, 40, 222, '1255-10-22', 0),
    (NULL, 43, 223, '1288-03-17', 0),
    (NULL, 45, 224, '1263-08-09', 0),
    (NULL, 46, 225, '1293-05-30', 0),
    (NULL, 47, 226, '1266-02-16', 0),
    (NULL, 48, 227, '1281-11-23', 0),
    (NULL, 49, 228, '1258-07-04', 0),
    (NULL, 50, 229, '1271-04-30', 0),
    (NULL, 51, 230, '1287-09-12', 0),
    (NULL, 52, 231, '1275-12-05', 0),
    (NULL, 53, 232, '1269-06-21', 0),
    (NULL, 54, 233, '1282-03-27', 0),
    (NULL, 55, 234, '1256-10-14', 0),
    (NULL, 56, 235, '1295-01-08', 0),
    (NULL, 57, 236, '1273-07-02', 0),
    (NULL, 62, 237, '1279-11-18', 0),
    (NULL, 63, 238, '1264-05-24', 0),
    (NULL, 64, 239, '1289-02-10', 0),
    (NULL, 67, 240, '1261-08-31', 0),
    (NULL, 68, 241, '1277-04-06', 0),
    (NULL, 69, 242, '1286-10-26', 0),
    (NULL, 71, 243, '1302-01-15', 0),
    (NULL, 72, 244, '1299-06-08', 0),
    (NULL, 73, 245, '1296-09-20', 0),
    (NULL, 74, 246, '1303-04-11', 0),
    (NULL, 77, 247, '1300-11-27', 0),
    (NULL, 78, 248, '1304-07-05', 0),
    (NULL, 79, 249, '1297-02-18', 0),
    (NULL, 81, 250, '1301-09-24', 0),
    (NULL, 82, 251, '1303-12-03', 0),
    (NULL, 83, 252, '1298-05-16', 0),
    (NULL, 84, 253, '1295-08-29', 0),
    (NULL, 87, 254, '1302-07-12', 0),
    (NULL, 88, 255, '1299-02-25', 0),
    (NULL, 89, 256, '1300-10-07', 0),
    (NULL, 91, 257, '1303-05-20', 0),
    (NULL, 92, 258, '1301-03-13', 0),
    (NULL, 93, 259, '1297-11-06', 0),
    (NULL, 94, 260, '1298-08-19', 0),
    (NULL, 97, 261, '1302-04-27', 0),
    (NULL, 98, 262, '1299-12-10', 0),
    (NULL, 99, 263, '1296-06-23', 0),
    (NULL, 101, 264, '1301-07-16', 0),
    (NULL, 102, 265, '1303-01-29', 0),
    (NULL, 103, 266, '1304-10-12', 0),
    (NULL, 104, 267, '1298-03-05', 0),
    (NULL, 107, 268, '1300-06-18', 0),
    (NULL, 108, 269, '1296-01-31', 0),
    (NULL, 109, 270, '1299-04-14', 0),
    (NULL, 111, 271, '1301-11-01', 0);
 
     