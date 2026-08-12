-- ====================================================
-- FILE: Lands.sql
-- DEPENDENCIES: Regions (region_id 1-17)
-- DESCRIPTION: 180 land parcels across all 17 regions
-- fertility_level: 0=barren, 1=poor, 2=fair, 3=good, 4=fertile, 5=exceptional
-- ====================================================

-- ====================================================
-- AI insertions
-- ====================================================

-- Region 1: Cornwall (16 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (4, 1, 3186.76),
    (4, 1, 3920.13),
    (2, 1, 3313.13),
    (2, 1, 5719.61),
    (4, 1, 3077.49),
    (3, 1, 2830.39),
    (2, 1, 3667.50),
    (4, 1, 5385.04),
    (4, 1, 3578.79),
    (4, 1, 5829.94),
    (3, 1, 3675.57),
    (4, 1, 3934.29),
    (2, 1, 6087.46),
    (2, 1, 5815.66),
    (3, 1, 3932.86),
    (2, 1, 6976.31);

-- Region 2: Thornwick (13 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 2, 2247.07),
    (3, 2, 2229.49),
    (3, 2, 3851.92),
    (2, 2, 4255.14),
    (4, 2, 2319.44),
    (3, 2, 2172.16),
    (3, 2, 4574.09),
    (4, 2, 4753.45),
    (3, 2, 3767.53),
    (4, 2, 2142.58),
    (4, 2, 2649.27),
    (3, 2, 5072.71),
    (2, 2, 4692.75);

-- Region 3: Mereside (18 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (4, 3, 15452.34),
    (5, 3, 25240.34),
    (3, 3, 17075.19),
    (3, 3, 22355.08),
    (5, 3, 27045.12),
    (5, 3, 11816.68),
    (5, 3, 13572.04),
    (5, 3, 14868.67),
    (4, 3, 17238.42),
    (5, 3, 22671.65),
    (3, 3, 22609.21),
    (3, 3, 14591.25),
    (3, 3, 24728.81),
    (4, 3, 15272.24),
    (3, 3, 26631.20),
    (5, 3, 25984.07),
    (4, 3, 14302.23),
    (4, 3, 17523.12);

-- Region 4: Aldwood (15 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (4, 4, 10164.98),
    (3, 4, 7100.45),
    (4, 4, 11149.13),
    (3, 4, 12931.33),
    (3, 4, 14379.10),
    (3, 4, 9235.17),
    (2, 4, 10651.45),
    (2, 4, 13015.51),
    (2, 4, 7227.28),
    (2, 4, 13363.96),
    (3, 4, 11485.53),
    (3, 4, 9423.55),
    (3, 4, 10839.50),
    (4, 4, 14023.49),
    (2, 4, 12290.72);

-- Region 5: Vane (10 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (0, 5, 1488.53),
    (3, 5, 942.54),
    (1, 5, 1056.38),
    (3, 5, 865.56),
    (1, 5, 1110.47),
    (0, 5, 1228.39),
    (3, 5, 1212.02),
    (1, 5, 1142.25),
    (3, 5, 1522.32),
    (2, 5, 621.04);

-- Region 6: Yorkshire (12 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 6, 4906.65),
    (3, 6, 2785.45),
    (2, 6, 4904.29),
    (2, 6, 2275.11),
    (3, 6, 4698.61),
    (4, 6, 4532.07),
    (2, 6, 4180.07),
    (4, 6, 2538.82),
    (4, 6, 4885.78),
    (3, 6, 5190.82),
    (4, 6, 4497.00),
    (4, 6, 2658.36);

-- Region 7: Blackwood (8 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 7, 364.94),
    (3, 7, 307.01),
    (1, 7, 273.90),
    (1, 7, 347.00),
    (0, 7, 381.86),
    (0, 7, 194.87),
    (0, 7, 271.67),
    (2, 7, 370.52);

-- Region 8: Sere (12 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (2, 8, 2551.45),
    (4, 8, 3438.97),
    (4, 8, 2634.27),
    (2, 8, 3101.02),
    (3, 8, 1770.22),
    (2, 8, 2819.64),
    (3, 8, 2292.43),
    (3, 8, 3278.44),
    (2, 8, 2851.85),
    (4, 8, 1564.19),
    (3, 8, 2974.69),
    (2, 8, 1900.67);

-- Region 9: Riverford (8 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (2, 9, 212.35),
    (2, 9, 243.80),
    (2, 9, 403.95),
    (1, 9, 186.65),
    (1, 9, 450.13),
    (1, 9, 219.85),
    (1, 9, 420.19),
    (1, 9, 280.86);

-- Region 10: Sunne (9 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 10, 298.17),
    (3, 10, 305.07),
    (4, 10, 536.68),
    (4, 10, 434.87),
    (3, 10, 260.12),
    (3, 10, 281.80),
    (2, 10, 406.37),
    (4, 10, 227.78),
    (3, 10, 226.47);

-- Region 11: Blackleaf (7 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 11, 361.28),
    (1, 11, 371.12),
    (0, 11, 186.85),
    (3, 11, 347.59),
    (3, 11, 201.21),
    (3, 11, 162.16),
    (3, 11, 266.98);

-- Region 12: Dunmere (8 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (1, 12, 198.08),
    (2, 12, 155.34),
    (2, 12, 164.93),
    (1, 12, 95.05),
    (3, 12, 248.99),
    (0, 12, 126.85),
    (2, 12, 231.01),
    (2, 12, 138.06);

-- Region 13: Ashfeld (8 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 13, 185.75),
    (3, 13, 160.87),
    (3, 13, 128.16),
    (1, 13, 123.19),
    (3, 13, 164.33),
    (3, 13, 115.51),
    (3, 13, 175.88),
    (2, 13, 121.28);

-- Region 14: Coldfen (7 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (1, 14, 85.85),
    (2, 14, 79.87),
    (1, 14, 153.40),
    (2, 14, 142.81),
    (1, 14, 88.27),
    (1, 14, 142.05),
    (1, 14, 127.69);

-- Region 15: Greymoor (8 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (0, 15, 159.65),
    (1, 15, 248.07),
    (1, 15, 209.68),
    (3, 15, 245.62),
    (3, 15, 223.34),
    (1, 15, 242.39),
    (1, 15, 245.17),
    (0, 15, 221.20);

-- Region 16: Ironholt (9 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 16, 205.28),
    (3, 16, 208.23),
    (4, 16, 209.50),
    (3, 16, 112.74),
    (4, 16, 105.15),
    (2, 16, 216.60),
    (2, 16, 118.74),
    (3, 16, 141.02),
    (2, 16, 122.20);

-- Region 17: Halwick (12 plots)
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (4, 17, 207.80),
    (3, 17, 230.19),
    (2, 17, 410.52),
    (3, 17, 249.20),
    (4, 17, 261.92),
    (4, 17, 243.96),
    (2, 17, 187.42),
    (3, 17, 203.98),
    (3, 17, 167.22),
    (4, 17, 271.06),
    (4, 17, 363.24),
    (3, 17, 316.03);

-- ============================================================
-- SECTION 1: LANDS
-- ============================================================
 
-- Region 1 (Cornwall): 5 parcels — owners: p1, p1, p2, p6, p7
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 1, 455.77),
    (4, 1, 210.00),
    (2, 1, 491.89),
    (4, 1, 249.93),
    (3, 1, 231.52);
 
-- Region 2 (Thornwick): 2 parcels — owners: p1, p1
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 2, 282.51),
    (4, 2, 266.96);
 
-- Region 3 (Mereside): 2 parcels — owners: p1, p1
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (5, 3, 1604.71),
    (4, 3, 1515.05);
 
-- Region 4 (Aldwood): 2 parcels — owners: p1, p1
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (4, 4, 1381.40),
    (3, 4, 495.63);
 
-- Region 5 (Vane): 2 parcels — owners: p1, p18
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 5, 113.29),
    (2, 5, 174.41);
 
-- Region 6 (Yorkshire): 2 parcels — owners: p1, p1
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (4, 6, 211.92),
    (3, 6, 287.46);
 
-- Region 7 (Blackwood): 2 parcels — owners: p1, p23
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (2, 7, 65.37),
    (3, 7, 91.98);
 
-- Region 8 (Sere): 4 parcels — owners: p1, p1, p26, p30
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (4, 8, 159.29),
    (3, 8, 219.59),
    (3, 8, 352.07),
    (4, 8, 174.34);
 
-- Region 9 (Riverford): 5 parcels — owners: p1, p32, p53, p54, p55
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (2, 9, 75.49),
    (1, 9, 84.11),
    (1, 9, 46.03),
    (1, 9, 86.35),
    (2, 9, 48.74);
 
-- Region 10 (Sunne): 15 parcels — owners: p1, p1, p35, p36, p37, p43, p45, p46, p47, p48, p50, p51, p52, p56, p57
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 10, 68.15),
    (4, 10, 45.43),
    (2, 10, 89.87),
    (2, 10, 56.61),
    (3, 10, 74.50),
    (3, 10, 44.67),
    (3, 10, 79.13),
    (4, 10, 75.36),
    (4, 10, 74.45),
    (4, 10, 81.04),
    (3, 10, 99.27),
    (4, 10, 78.17),
    (2, 10, 77.92),
    (2, 10, 93.92),
    (4, 10, 91.35);
 
-- Region 11 (Blackleaf): 3 parcels — owners: p1, p40, p49
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 11, 71.25),
    (2, 11, 41.39),
    (1, 11, 62.36);
 
-- Region 12 (Dunmere): 8 parcels — owners: p1, p1, p62, p63, p64, p67, p68, p69
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (2, 12, 70.47),
    (2, 12, 30.32),
    (2, 12, 40.63),
    (2, 12, 49.78),
    (2, 12, 37.14),
    (1, 12, 42.33),
    (2, 12, 67.35),
    (2, 12, 74.89);
 
-- Region 13 (Ashfeld): 9 parcels — owners: p1, p1, p71, p72, p73, p74, p77, p78, p79
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 13, 70.29),
    (3, 13, 64.91),
    (3, 13, 48.10),
    (2, 13, 55.48),
    (2, 13, 67.79),
    (2, 13, 37.64),
    (2, 13, 69.60),
    (3, 13, 59.82),
    (3, 13, 49.08);
 
-- Region 14 (Coldfen): 9 parcels — owners: p1, p1, p81, p82, p83, p84, p87, p88, p89
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (2, 14, 47.01),
    (2, 14, 37.77),
    (2, 14, 56.46),
    (1, 14, 64.01),
    (1, 14, 64.09),
    (2, 14, 68.43),
    (2, 14, 35.58),
    (2, 14, 37.91),
    (1, 14, 77.69);
 
-- Region 15 (Greymoor): 8 parcels — owners: p1, p91, p92, p93, p94, p97, p98, p99
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 15, 77.86),
    (3, 15, 43.17),
    (3, 15, 68.10),
    (3, 15, 75.63),
    (3, 15, 44.92),
    (3, 15, 55.38),
    (1, 15, 37.64),
    (1, 15, 56.97);
 
-- Region 16 (Ironholt): 9 parcels — owners: p1, p1, p101, p102, p103, p104, p107, p108, p109
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 16, 46.83),
    (4, 16, 34.64),
    (4, 16, 75.92),
    (4, 16, 46.21),
    (2, 16, 35.59),
    (3, 16, 73.94),
    (3, 16, 41.97),
    (2, 16, 73.90),
    (2, 16, 34.28);
 
-- Region 17 (Halwick): 4 parcels — owners: p1, p1, p1, p111
INSERT INTO Lands (fertility_level, region_id, area_in_acres) VALUES
    (3, 17, 36.77),
    (4, 17, 89.32),
    (4, 17, 72.26),
    (3, 17, 87.12);
 
