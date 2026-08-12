-- ====================================================
-- FILE: Regions.sql
-- DEPENDENCIES: Lords (lord_id references Lords.lord_id)
-- DESCRIPTION: Regions table with sample data
-- ====================================================

-- ====================================================
-- SAMPLE DATA
-- ====================================================

INSERT INTO Regions (region_name, lord_id, region_type, area_in_acres) VALUES
('Cornwall', 2, 'Province', 896000),     -- PROVINCE OF CORNWALL
('Thornwick', 3, 'Duchy', 640000),       -- DUCHY OF THORNWICK
('Mereside', 4, 'Province', 3520000),    -- PROVINCE OF MERESIDE
('Aldwood', 5, 'Province', 1920000),     -- PROVINCE OF ALDWOOD
('Vane', 6, 'Duchy', 200504),            -- DUCHY OF VANE
('Yorkshire', 7, 'Duchy', 663634),       -- DUCHY OF YORKSHIRE
('Blackwood', 8, 'County', 58395);       -- COUNTY OF BLACKWOOD

INSERT INTO Regions (region_name, lord_id, region_type, area_in_acres) VALUES
('Sere', 9, 'County', 447923),           -- COUNTY OF SERE
('Riverford', 10, 'Viscounty', 57379),   -- VISCOUNTY OF RIVERFORD
('Sunne', 11, 'Viscounty', 68923),       -- VISCOUNTY OF SUNNE
('Blackleaf', 12, 'Barony', 47557);      -- BARONY OF BLACKLEAF

-- ====================================================
-- AI insertions
-- ====================================================

INSERT INTO Regions (region_name, lord_id, region_type, area_in_acres) VALUES
('Dunmere',  15, 'Barony',    31200),   -- BARONY OF DUNMERE    (lord15 Aldous Vickers)
('Ashfeld',  16, 'Barony',    28500),   -- BARONY OF ASHFELD    (lord16 Bertram Ashford)
('Coldfen',  17, 'Barony',    24800),   -- BARONY OF COLDFEN    (lord17 Eustace Crane)
('Greymoor', 18, 'Barony',    33100),   -- BARONY OF GREYMOOR   (lord18 Piers Garland)
('Ironholt', 19, 'Barony',    29700),   -- BARONY OF IRONHOLT   (lord19 Godfrey Neville)
('Halwick',  20, 'Viscounty', 52400);   -- VISCOUNTY OF HALWICK (lord20 Roland Fairfax)
 