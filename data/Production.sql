-- ====================================================
-- FILE: Production.sql
-- DEPENDENCIES: Crops (crop_id 1-22), Lands (land_id 181-271)
-- DESCRIPTION: 349 crop production records (1303-1305)
-- Covers all 91 non-barren land parcels from LandDeeds section
-- acres_planted never exceeds land area per (land, year)
-- Crop selection respects fertility: poor soil → hardy crops only
-- Yield formula: fertility_level × acres_planted × ratio (12-18 bushels/acre)
-- ====================================================


-- ============================================================
-- Region 1: Cornwall
-- ============================================================

-- land_id=181 | good soil (fertility=3) | 455.77 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (1, 181, 1303, 421.20, 15792.87), -- Wheat
    (3, 181, 1304, 206.87, 9949.25), -- Oats
    (18, 181, 1304, 196.52, 8058.87), -- Plums
    (14, 181, 1305, 397.45, 19670.24); -- Parsnips

-- land_id=182 | fertile soil (fertility=4) | 210.00 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (6, 182, 1303, 84.53, 4354.20), -- Beans
    (14, 182, 1303, 110.28, 5935.10), -- Parsnips
    (2, 182, 1304, 193.82, 12914.06), -- Barley
    (10, 182, 1305, 94.77, 4399.96), -- Turnips
    (18, 182, 1305, 102.36, 6590.68); -- Plums

-- land_id=183 | fair soil (fertility=2) | 491.89 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 183, 1303, 237.33, 7526.86), -- Rye
    (10, 183, 1303, 211.84, 6191.06), -- Turnips
    (4, 183, 1304, 448.07, 12208.82), -- Rye
    (11, 183, 1305, 205.37, 6470.55), -- Cabbage
    (15, 183, 1305, 251.21, 8647.75); -- Carrots

-- land_id=184 | fertile soil (fertility=4) | 249.93 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (11, 184, 1303, 98.67, 6559.01), -- Cabbage
    (13, 184, 1303, 133.68, 8341.66), -- Garlic
    (15, 184, 1304, 216.01, 11635.86), -- Carrots
    (19, 184, 1305, 223.15, 13454.48); -- Cherries

-- land_id=185 | good soil (fertility=3) | 231.52 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (5, 185, 1303, 208.59, 7139.49), -- Peas
    (6, 185, 1304, 98.60, 4911.58), -- Beans
    (21, 185, 1304, 109.76, 5172.20), -- Vetch
    (1, 185, 1305, 212.54, 8712.25); -- Wheat

-- ============================================================
-- Region 2: Thornwick
-- ============================================================

-- land_id=186 | good soil (fertility=3) | 282.51 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (21, 186, 1303, 249.74, 9605.14), -- Vetch
    (9, 186, 1304, 133.76, 6752.81), -- Hemp
    (17, 186, 1304, 121.92, 5171.83), -- Pears
    (6, 186, 1305, 146.32, 6829.40), -- Beans
    (18, 186, 1305, 123.09, 4550.87); -- Plums

-- land_id=187 | fertile soil (fertility=4) | 266.96 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (10, 187, 1303, 233.31, 12716.66), -- Turnips
    (3, 187, 1304, 107.71, 5627.92), -- Oats
    (16, 187, 1304, 134.65, 9363.41), -- Apples
    (7, 187, 1305, 251.71, 17276.72); -- Lentils

-- ============================================================
-- Region 3: Mereside
-- ============================================================

-- land_id=188 | exceptional soil (fertility=5) | 1604.71 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (13, 188, 1303, 1523.70, 119629.01), -- Garlic
    (4, 188, 1304, 1403.79, 78597.07), -- Rye
    (19, 188, 1305, 1399.34, 89220.34); -- Cherries

-- land_id=189 | fertile soil (fertility=4) | 1515.05 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (2, 189, 1303, 559.31, 27536.94), -- Barley
    (11, 189, 1303, 833.56, 59560.67), -- Cabbage
    (16, 189, 1304, 1410.13, 68154.38), -- Apples
    (14, 189, 1305, 1350.08, 84519.78); -- Parsnips

-- ============================================================
-- Region 4: Aldwood
-- ============================================================

-- land_id=190 | fertile soil (fertility=4) | 1381.40 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (21, 190, 1303, 1187.79, 66290.15), -- Vetch
    (8, 190, 1304, 1200.66, 67825.73), -- Flax
    (8, 190, 1305, 611.79, 39257.45), -- Flax
    (15, 190, 1305, 650.14, 40979.03); -- Carrots

-- land_id=191 | good soil (fertility=3) | 495.63 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (3, 191, 1303, 193.53, 7625.79), -- Oats
    (8, 191, 1303, 255.69, 12011.77), -- Flax
    (10, 191, 1304, 255.20, 9495.83), -- Turnips
    (15, 191, 1304, 219.73, 10549.97), -- Carrots
    (19, 191, 1305, 457.75, 16348.21); -- Cherries

-- ============================================================
-- Region 5: Vane
-- ============================================================

-- land_id=192 | good soil (fertility=3) | 113.29 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (16, 192, 1303, 56.22, 2716.15), -- Apples
    (17, 192, 1303, 46.31, 1575.29), -- Pears
    (13, 192, 1304, 97.65, 4822.40), -- Garlic
    (20, 192, 1305, 97.23, 4711.45); -- Grapes

-- land_id=193 | fair soil (fertility=2) | 174.41 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (8, 193, 1303, 78.52, 2513.96), -- Flax
    (11, 193, 1303, 79.00, 2078.86), -- Cabbage
    (2, 193, 1304, 156.24, 6179.53), -- Barley
    (8, 193, 1305, 66.49, 1713.67), -- Flax
    (11, 193, 1305, 89.60, 2644.20); -- Cabbage

-- ============================================================
-- Region 6: Yorkshire
-- ============================================================

-- land_id=194 | fertile soil (fertility=4) | 211.92 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (17, 194, 1303, 114.71, 5423.86), -- Pears
    (21, 194, 1303, 80.37, 5588.35), -- Vetch
    (5, 194, 1304, 111.08, 6021.76), -- Peas
    (18, 194, 1304, 86.73, 4709.98), -- Plums
    (2, 194, 1305, 182.09, 10118.36); -- Barley

-- land_id=195 | good soil (fertility=3) | 287.46 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (5, 195, 1303, 140.40, 6921.06), -- Peas
    (21, 195, 1303, 119.20, 4934.56), -- Vetch
    (5, 195, 1304, 260.02, 13485.85), -- Peas
    (2, 195, 1305, 150.22, 5676.60), -- Barley
    (5, 195, 1305, 122.11, 6789.44); -- Peas

-- ============================================================
-- Region 7: Blackwood
-- ============================================================

-- land_id=196 | fair soil (fertility=2) | 65.37 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (6, 196, 1303, 26.92, 729.29), -- Beans
    (17, 196, 1303, 31.67, 995.34), -- Pears
    (17, 196, 1304, 60.81, 2219.86), -- Pears
    (5, 196, 1305, 32.92, 1103.83), -- Peas
    (15, 196, 1305, 27.54, 806.82); -- Carrots

-- land_id=197 | good soil (fertility=3) | 91.98 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (1, 197, 1303, 35.76, 1825.36), -- Wheat
    (22, 197, 1303, 49.85, 2322.65), -- Millet
    (18, 197, 1304, 81.23, 3188.19), -- Plums
    (9, 197, 1305, 49.61, 2460.01), -- Hemp
    (19, 197, 1305, 34.62, 1714.30); -- Cherries

-- ============================================================
-- Region 8: Sere
-- ============================================================

-- land_id=198 | fertile soil (fertility=4) | 159.29 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (7, 198, 1303, 139.45, 8162.25), -- Lentils
    (18, 198, 1304, 146.34, 10816.24), -- Plums
    (3, 198, 1305, 67.79, 4724.98), -- Oats
    (14, 198, 1305, 82.38, 4870.50); -- Parsnips

-- land_id=199 | good soil (fertility=3) | 219.59 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (11, 199, 1303, 195.49, 7475.84), -- Cabbage
    (13, 199, 1304, 201.52, 10772.78), -- Garlic
    (1, 199, 1305, 114.79, 5222.48), -- Wheat
    (18, 199, 1305, 87.75, 3970.85); -- Plums

-- land_id=200 | good soil (fertility=3) | 352.07 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (6, 200, 1303, 322.46, 13690.14), -- Beans
    (3, 200, 1304, 328.07, 16807.64), -- Oats
    (5, 200, 1305, 192.74, 8593.86), -- Peas
    (7, 200, 1305, 127.85, 5997.81); -- Lentils

-- land_id=201 | fertile soil (fertility=4) | 174.34 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (13, 201, 1303, 71.51, 5322.38), -- Garlic
    (16, 201, 1303, 88.03, 6435.64), -- Apples
    (15, 201, 1304, 97.91, 6880.04), -- Carrots
    (17, 201, 1304, 63.94, 3996.83), -- Pears
    (15, 201, 1305, 158.87, 10378.17); -- Carrots

-- ============================================================
-- Region 9: Riverford
-- ============================================================

-- land_id=202 | fair soil (fertility=2) | 75.49 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (18, 202, 1303, 70.94, 2323.79), -- Plums
    (10, 202, 1304, 35.82, 895.09), -- Turnips
    (11, 202, 1304, 34.06, 891.57), -- Cabbage
    (4, 202, 1305, 29.05, 758.64), -- Rye
    (6, 202, 1305, 38.89, 1080.36); -- Beans

-- land_id=203 | poor soil (fertility=1) | 84.11 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (14, 203, 1303, 41.76, 753.80), -- Parsnips
    (22, 203, 1303, 36.54, 470.30), -- Millet
    (14, 203, 1304, 37.96, 658.45), -- Parsnips
    (22, 203, 1304, 41.23, 560.66), -- Millet
    (6, 203, 1305, 38.21, 613.59), -- Beans
    (14, 203, 1305, 42.19, 693.70); -- Parsnips

-- land_id=204 | poor soil (fertility=1) | 46.03 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 204, 1303, 42.08, 535.09), -- Rye
    (3, 204, 1304, 40.32, 557.93), -- Oats
    (11, 204, 1305, 42.63, 639.20); -- Cabbage

-- land_id=205 | poor soil (fertility=1) | 86.35 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (10, 205, 1303, 80.61, 1254.29), -- Turnips
    (7, 205, 1304, 40.44, 482.46), -- Lentils
    (11, 205, 1304, 40.49, 729.28), -- Cabbage
    (6, 205, 1305, 39.98, 682.11), -- Beans
    (15, 205, 1305, 38.71, 514.29); -- Carrots

-- land_id=206 | fair soil (fertility=2) | 48.74 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (5, 206, 1303, 45.22, 1129.77), -- Peas
    (2, 206, 1304, 45.96, 1536.53), -- Barley
    (15, 206, 1305, 43.36, 1292.88); -- Carrots

-- ============================================================
-- Region 10: Sunne
-- ============================================================

-- land_id=207 | good soil (fertility=3) | 68.15 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (21, 207, 1303, 59.58, 2777.79), -- Vetch
    (4, 207, 1304, 63.35, 2657.37), -- Rye
    (22, 207, 1305, 60.45, 2640.15); -- Millet

-- land_id=208 | fertile soil (fertility=4) | 45.43 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (14, 208, 1303, 42.35, 2337.29), -- Parsnips
    (21, 208, 1304, 42.67, 2344.15), -- Vetch
    (6, 208, 1305, 41.95, 2848.35); -- Beans

-- land_id=209 | fair soil (fertility=2) | 89.87 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (21, 209, 1303, 80.57, 2782.56), -- Vetch
    (4, 209, 1304, 47.15, 1320.43), -- Rye
    (10, 209, 1304, 36.38, 1159.63), -- Turnips
    (8, 209, 1305, 44.34, 1364.41), -- Flax
    (21, 209, 1305, 36.69, 1229.93); -- Vetch

-- land_id=210 | fair soil (fertility=2) | 56.61 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (10, 210, 1303, 25.20, 798.65), -- Turnips
    (17, 210, 1303, 27.89, 858.66), -- Pears
    (10, 210, 1304, 25.72, 795.23), -- Turnips
    (12, 210, 1304, 26.18, 777.48), -- Onions
    (12, 210, 1305, 49.54, 1183.18); -- Onions

-- land_id=211 | good soil (fertility=3) | 74.50 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (6, 211, 1303, 38.39, 1966.88), -- Beans
    (18, 211, 1303, 29.99, 1470.66), -- Plums
    (10, 211, 1304, 65.02, 2302.88), -- Turnips
    (9, 211, 1305, 63.66, 2256.37); -- Hemp

-- land_id=212 | good soil (fertility=3) | 44.67 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (5, 212, 1303, 40.82, 1861.88), -- Peas
    (1, 212, 1304, 40.53, 1780.07), -- Wheat
    (6, 212, 1305, 42.28, 1838.24); -- Beans

-- land_id=213 | good soil (fertility=3) | 79.13 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (3, 213, 1303, 34.72, 1428.42), -- Oats
    (13, 213, 1303, 38.93, 1895.12), -- Garlic
    (14, 213, 1304, 36.17, 1704.92), -- Parsnips
    (18, 213, 1304, 36.64, 1647.22), -- Plums
    (10, 213, 1305, 71.76, 2906.04); -- Turnips

-- land_id=214 | fertile soil (fertility=4) | 75.36 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (7, 214, 1303, 30.34, 1448.36), -- Lentils
    (21, 214, 1303, 38.23, 1819.31), -- Vetch
    (10, 214, 1304, 64.30, 3377.56), -- Turnips
    (3, 214, 1305, 69.24, 5138.54); -- Oats

-- land_id=215 | fertile soil (fertility=4) | 74.45 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (22, 215, 1303, 69.27, 3372.32), -- Millet
    (5, 215, 1304, 34.55, 2008.75), -- Peas
    (9, 215, 1304, 31.66, 1869.65), -- Hemp
    (10, 215, 1305, 37.08, 1681.04), -- Turnips
    (13, 215, 1305, 31.39, 1767.08); -- Garlic

-- land_id=216 | fertile soil (fertility=4) | 81.04 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (3, 216, 1303, 41.77, 3253.66), -- Oats
    (8, 216, 1303, 34.20, 2092.30), -- Flax
    (6, 216, 1304, 35.45, 2517.11), -- Beans
    (16, 216, 1304, 38.18, 2820.66), -- Apples
    (14, 216, 1305, 71.59, 4915.95); -- Parsnips

-- land_id=217 | good soil (fertility=3) | 99.27 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (10, 217, 1303, 46.76, 1750.17), -- Turnips
    (16, 217, 1303, 45.21, 1520.87), -- Apples
    (17, 217, 1304, 92.57, 3580.76), -- Pears
    (2, 217, 1305, 86.24, 3854.27); -- Barley

-- land_id=218 | fertile soil (fertility=4) | 78.17 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (2, 218, 1303, 68.04, 4518.83), -- Barley
    (16, 218, 1304, 67.39, 4913.35), -- Apples
    (6, 218, 1305, 34.87, 2710.97), -- Beans
    (10, 218, 1305, 35.89, 1957.98); -- Turnips

-- land_id=219 | fair soil (fertility=2) | 77.92 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (21, 219, 1303, 73.50, 2104.47), -- Vetch
    (21, 219, 1304, 73.87, 2009.33), -- Vetch
    (6, 219, 1305, 34.57, 1107.00), -- Beans
    (22, 219, 1305, 37.23, 1172.60); -- Millet

-- land_id=220 | fair soil (fertility=2) | 93.92 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (12, 220, 1303, 45.56, 1342.23), -- Onions
    (21, 220, 1303, 40.57, 1257.51), -- Vetch
    (10, 220, 1304, 85.20, 2409.44), -- Turnips
    (15, 220, 1305, 48.15, 1177.53), -- Carrots
    (21, 220, 1305, 40.13, 1434.10); -- Vetch

-- land_id=221 | fertile soil (fertility=4) | 91.35 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 221, 1303, 85.63, 5041.15), -- Rye
    (5, 221, 1304, 81.39, 4827.26), -- Peas
    (9, 221, 1305, 80.74, 5374.18); -- Hemp

-- ============================================================
-- Region 11: Blackleaf
-- ============================================================

-- land_id=222 | good soil (fertility=3) | 71.25 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (22, 222, 1303, 66.69, 2752.25), -- Millet
    (16, 222, 1304, 66.78, 2236.00), -- Apples
    (10, 222, 1305, 67.67, 3301.54); -- Turnips

-- land_id=223 | fair soil (fertility=2) | 41.39 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (5, 223, 1303, 38.33, 1144.31), -- Peas
    (7, 223, 1304, 38.05, 1205.33), -- Lentils
    (3, 223, 1305, 36.40, 963.80); -- Oats

-- land_id=224 | poor soil (fertility=1) | 62.36 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (22, 224, 1303, 57.26, 700.31), -- Millet
    (14, 224, 1304, 56.87, 827.75), -- Parsnips
    (10, 224, 1305, 31.52, 440.57), -- Turnips
    (15, 224, 1305, 27.29, 386.52); -- Carrots

-- ============================================================
-- Region 12: Dunmere
-- ============================================================

-- land_id=225 | fair soil (fertility=2) | 70.47 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (12, 225, 1303, 64.40, 1779.87), -- Onions
    (8, 225, 1304, 66.94, 2111.72), -- Flax
    (12, 225, 1305, 30.46, 972.75), -- Onions
    (14, 225, 1305, 34.95, 1064.58); -- Parsnips

-- land_id=226 | fair soil (fertility=2) | 30.32 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (3, 226, 1303, 28.53, 1002.40), -- Oats
    (12, 226, 1304, 28.12, 797.97), -- Onions
    (10, 226, 1305, 27.70, 902.16); -- Turnips

-- land_id=227 | fair soil (fertility=2) | 40.63 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (6, 227, 1303, 37.09, 1330.07), -- Beans
    (12, 227, 1304, 37.74, 895.98), -- Onions
    (6, 227, 1305, 34.90, 1008.77); -- Beans

-- land_id=228 | fair soil (fertility=2) | 49.78 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (7, 228, 1303, 43.31, 1557.24), -- Lentils
    (14, 228, 1304, 44.96, 1675.78), -- Parsnips
    (11, 228, 1305, 46.86, 1810.33); -- Cabbage

-- land_id=229 | fair soil (fertility=2) | 37.14 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (12, 229, 1303, 34.34, 889.56), -- Onions
    (4, 229, 1304, 32.09, 1224.62), -- Rye
    (15, 229, 1305, 35.16, 1151.55); -- Carrots

-- land_id=230 | poor soil (fertility=1) | 42.33 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (14, 230, 1303, 36.04, 543.55), -- Parsnips
    (10, 230, 1304, 38.45, 708.47), -- Turnips
    (4, 230, 1305, 38.84, 589.72); -- Rye

-- land_id=231 | fair soil (fertility=2) | 67.35 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (13, 231, 1303, 63.41, 1542.63), -- Garlic
    (12, 231, 1304, 61.62, 1422.83), -- Onions
    (5, 231, 1305, 35.12, 1259.18), -- Peas
    (21, 231, 1305, 26.55, 808.39); -- Vetch

-- land_id=232 | fair soil (fertility=2) | 74.89 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (6, 232, 1303, 70.29, 2388.83), -- Beans
    (11, 232, 1304, 63.90, 1797.14), -- Cabbage
    (14, 232, 1305, 64.40, 2093.95); -- Parsnips

-- ============================================================
-- Region 13: Ashfeld
-- ============================================================

-- land_id=233 | good soil (fertility=3) | 70.29 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (12, 233, 1303, 60.17, 2695.73), -- Onions
    (15, 233, 1304, 60.39, 2471.69), -- Carrots
    (2, 233, 1305, 65.28, 2439.05); -- Barley

-- land_id=234 | good soil (fertility=3) | 64.91 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (3, 234, 1303, 60.56, 2832.39), -- Oats
    (8, 234, 1304, 57.31, 2392.84), -- Flax
    (5, 234, 1305, 25.39, 835.99), -- Peas
    (18, 234, 1305, 34.06, 1620.83); -- Plums

-- land_id=235 | good soil (fertility=3) | 48.10 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (11, 235, 1303, 40.96, 1545.53), -- Cabbage
    (14, 235, 1304, 43.42, 2135.71), -- Parsnips
    (12, 235, 1305, 43.35, 1646.96); -- Onions

-- land_id=236 | fair soil (fertility=2) | 55.48 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (3, 236, 1303, 51.19, 1843.57), -- Oats
    (2, 236, 1304, 28.91, 762.36), -- Barley
    (3, 236, 1304, 22.83, 722.90), -- Oats
    (4, 236, 1305, 29.88, 893.12), -- Rye
    (6, 236, 1305, 21.61, 686.56); -- Beans

-- land_id=237 | fair soil (fertility=2) | 67.79 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (17, 237, 1303, 58.29, 2023.19), -- Pears
    (8, 237, 1304, 60.54, 2061.97), -- Flax
    (15, 237, 1305, 60.44, 1497.27); -- Carrots

-- land_id=238 | fair soil (fertility=2) | 37.64 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (11, 238, 1303, 33.40, 935.77), -- Cabbage
    (4, 238, 1304, 32.34, 798.26), -- Rye
    (14, 238, 1305, 35.05, 1093.80); -- Parsnips

-- land_id=239 | fair soil (fertility=2) | 69.60 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (13, 239, 1303, 63.82, 1984.25), -- Garlic
    (17, 239, 1304, 65.20, 2328.40), -- Pears
    (14, 239, 1305, 59.88, 1677.31); -- Parsnips

-- land_id=240 | good soil (fertility=3) | 59.82 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 240, 1303, 52.94, 2248.30), -- Rye
    (8, 240, 1304, 30.19, 1460.80), -- Flax
    (14, 240, 1304, 26.76, 1059.76), -- Parsnips
    (9, 240, 1305, 51.02, 2197.25); -- Hemp

-- land_id=241 | good soil (fertility=3) | 49.08 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (11, 241, 1303, 43.44, 1583.98), -- Cabbage
    (22, 241, 1304, 43.69, 1729.28), -- Millet
    (1, 241, 1305, 42.17, 1873.23); -- Wheat

-- ============================================================
-- Region 14: Coldfen
-- ============================================================

-- land_id=242 | fair soil (fertility=2) | 47.01 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (18, 242, 1303, 41.56, 1234.38), -- Plums
    (4, 242, 1304, 44.11, 1199.05), -- Rye
    (3, 242, 1305, 43.13, 1214.04); -- Oats

-- land_id=243 | fair soil (fertility=2) | 37.77 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (21, 243, 1303, 34.40, 939.88), -- Vetch
    (22, 243, 1304, 32.53, 907.42), -- Millet
    (21, 243, 1305, 34.09, 891.54); -- Vetch

-- land_id=244 | fair soil (fertility=2) | 56.46 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (3, 244, 1303, 48.03, 1249.84), -- Oats
    (11, 244, 1304, 22.34, 569.29), -- Cabbage
    (12, 244, 1304, 29.22, 948.07), -- Onions
    (14, 244, 1305, 48.40, 1509.96); -- Parsnips

-- land_id=245 | poor soil (fertility=1) | 64.01 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 245, 1303, 28.82, 385.89), -- Rye
    (11, 245, 1303, 30.80, 360.37), -- Cabbage
    (22, 245, 1304, 57.35, 899.92), -- Millet
    (4, 245, 1305, 55.97, 873.56); -- Rye

-- land_id=246 | poor soil (fertility=1) | 64.09 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (10, 246, 1303, 26.16, 415.84), -- Turnips
    (11, 246, 1303, 32.19, 447.14), -- Cabbage
    (6, 246, 1304, 23.97, 325.67), -- Beans
    (7, 246, 1304, 33.49, 454.66), -- Lentils
    (15, 246, 1305, 59.31, 972.09); -- Carrots

-- land_id=247 | fair soil (fertility=2) | 68.43 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (13, 247, 1303, 64.08, 1879.20), -- Garlic
    (12, 247, 1304, 29.86, 710.95), -- Onions
    (18, 247, 1304, 32.96, 814.11), -- Plums
    (4, 247, 1305, 29.69, 1021.37), -- Rye
    (15, 247, 1305, 34.25, 1189.90); -- Carrots

-- land_id=248 | fair soil (fertility=2) | 35.58 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (13, 248, 1303, 32.40, 1061.56), -- Garlic
    (18, 248, 1304, 30.61, 1031.56), -- Plums
    (4, 248, 1305, 32.04, 793.16); -- Rye

-- land_id=249 | fair soil (fertility=2) | 37.91 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (18, 249, 1303, 35.98, 1113.72), -- Plums
    (14, 249, 1304, 33.64, 904.74), -- Parsnips
    (13, 249, 1305, 34.80, 879.50); -- Garlic

-- land_id=250 | poor soil (fertility=1) | 77.69 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 250, 1303, 36.11, 524.47), -- Rye
    (11, 250, 1303, 34.23, 640.05), -- Cabbage
    (6, 250, 1304, 32.35, 430.49), -- Beans
    (11, 250, 1304, 40.12, 507.75), -- Cabbage
    (11, 250, 1305, 72.35, 1235.36); -- Cabbage

-- ============================================================
-- Region 15: Greymoor
-- ============================================================

-- land_id=251 | good soil (fertility=3) | 77.86 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (22, 251, 1303, 73.29, 2855.88), -- Millet
    (1, 251, 1304, 69.00, 2553.10), -- Wheat
    (16, 251, 1305, 67.68, 3402.48); -- Apples

-- land_id=252 | good soil (fertility=3) | 43.17 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (10, 252, 1303, 40.34, 1608.33), -- Turnips
    (17, 252, 1304, 36.86, 1632.97), -- Pears
    (5, 252, 1305, 39.27, 1425.56); -- Peas

-- land_id=253 | good soil (fertility=3) | 68.10 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (20, 253, 1303, 63.39, 2440.12), -- Grapes
    (22, 253, 1304, 62.79, 3430.53), -- Millet
    (15, 253, 1305, 59.48, 2620.58); -- Carrots

-- land_id=254 | good soil (fertility=3) | 75.63 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (7, 254, 1303, 67.07, 3902.68), -- Lentils
    (10, 254, 1304, 70.17, 3109.89), -- Turnips
    (7, 254, 1305, 28.64, 1497.83), -- Lentils
    (20, 254, 1305, 40.80, 1650.96); -- Grapes

-- land_id=255 | good soil (fertility=3) | 44.92 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 255, 1303, 39.46, 1873.40), -- Rye
    (17, 255, 1304, 38.84, 1856.23), -- Pears
    (8, 255, 1305, 41.85, 2360.07); -- Flax

-- land_id=256 | good soil (fertility=3) | 55.38 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (13, 256, 1303, 49.85, 2204.58), -- Garlic
    (1, 256, 1304, 28.30, 1318.87), -- Wheat
    (11, 256, 1304, 23.76, 1042.56), -- Cabbage
    (5, 256, 1305, 51.28, 2331.67); -- Peas

-- land_id=257 | poor soil (fertility=1) | 37.64 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 257, 1303, 32.07, 396.45), -- Rye
    (22, 257, 1304, 33.98, 412.19), -- Millet
    (10, 257, 1305, 32.45, 447.94); -- Turnips

-- land_id=258 | poor soil (fertility=1) | 56.97 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 258, 1303, 49.06, 871.70), -- Rye
    (7, 258, 1304, 24.68, 334.79), -- Lentils
    (21, 258, 1304, 26.13, 374.09), -- Vetch
    (11, 258, 1305, 48.81, 740.87); -- Cabbage

-- ============================================================
-- Region 16: Ironholt
-- ============================================================

-- land_id=259 | good soil (fertility=3) | 46.83 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (17, 259, 1303, 42.40, 1813.50), -- Pears
    (21, 259, 1304, 41.62, 1865.93), -- Vetch
    (12, 259, 1305, 43.50, 1921.52); -- Onions

-- land_id=260 | fertile soil (fertility=4) | 34.64 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (21, 260, 1303, 29.80, 1941.37), -- Vetch
    (5, 260, 1304, 29.60, 1922.10), -- Peas
    (6, 260, 1305, 32.32, 2282.71); -- Beans

-- land_id=261 | fertile soil (fertility=4) | 75.92 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (6, 261, 1303, 70.69, 3693.52), -- Beans
    (10, 261, 1304, 66.06, 4766.57), -- Turnips
    (10, 261, 1305, 32.99, 1659.89), -- Turnips
    (17, 261, 1305, 37.65, 2215.35); -- Pears

-- land_id=262 | fertile soil (fertility=4) | 46.21 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (2, 262, 1303, 43.28, 2240.30), -- Barley
    (12, 262, 1304, 41.30, 2350.23), -- Onions
    (13, 262, 1305, 40.85, 2226.31); -- Garlic

-- land_id=263 | fair soil (fertility=2) | 35.59 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (14, 263, 1303, 33.54, 1075.03), -- Parsnips
    (17, 263, 1304, 30.53, 1014.90), -- Pears
    (12, 263, 1305, 31.39, 808.74); -- Onions

-- land_id=264 | good soil (fertility=3) | 73.94 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (14, 264, 1303, 38.93, 1808.49), -- Parsnips
    (20, 264, 1303, 28.77, 1528.35), -- Grapes
    (2, 264, 1304, 63.40, 2927.64), -- Barley
    (22, 264, 1305, 64.03, 2504.22); -- Millet

-- land_id=265 | good soil (fertility=3) | 41.97 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (22, 265, 1303, 38.95, 1303.12), -- Millet
    (21, 265, 1304, 37.21, 1617.45), -- Vetch
    (20, 265, 1305, 36.32, 1560.33); -- Grapes

-- land_id=266 | fair soil (fertility=2) | 73.90 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (4, 266, 1303, 67.06, 1994.00), -- Rye
    (10, 266, 1304, 69.91, 1592.86), -- Turnips
    (5, 266, 1305, 64.75, 1737.37); -- Peas

-- land_id=267 | fair soil (fertility=2) | 34.28 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (12, 267, 1303, 31.52, 1066.19), -- Onions
    (6, 267, 1304, 32.06, 1018.57), -- Beans
    (18, 267, 1305, 32.56, 1200.81); -- Plums

-- ============================================================
-- Region 17: Halwick
-- ============================================================

-- land_id=268 | good soil (fertility=3) | 36.77 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (11, 268, 1303, 33.71, 1660.53), -- Cabbage
    (10, 268, 1304, 34.53, 1847.31), -- Turnips
    (21, 268, 1305, 31.89, 1280.78); -- Vetch

-- land_id=269 | fertile soil (fertility=4) | 89.32 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (5, 269, 1303, 78.04, 4541.25), -- Peas
    (15, 269, 1304, 83.10, 5202.95), -- Carrots
    (10, 269, 1305, 46.05, 3258.40), -- Turnips
    (13, 269, 1305, 37.07, 2019.28); -- Garlic

-- land_id=270 | fertile soil (fertility=4) | 72.26 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (15, 270, 1303, 64.79, 3623.43), -- Carrots
    (18, 270, 1304, 66.04, 3780.82), -- Plums
    (2, 270, 1305, 67.43, 3915.45); -- Barley

-- land_id=271 | good soil (fertility=3) | 87.12 acres
INSERT INTO Production (crop_id, land_id, year, acres_planted, crop_qtt_bushels) VALUES
    (8, 271, 1303, 43.52, 1529.58), -- Flax
    (12, 271, 1303, 36.01, 1829.81), -- Onions
    (20, 271, 1304, 78.70, 3310.20), -- Grapes
    (5, 271, 1305, 75.54, 3855.47); -- Peas