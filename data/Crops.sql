-- ====================================================
-- FILE: Crops.sql
-- DEPENDENCIES: None
-- DESCRIPTION: Crops table with sample data
-- ====================================================

-- ====================================================
-- SAMPLE DATA
-- ====================================================

INSERT INTO Crops (crop_name, farthings_per_bushel) VALUES
('Wheat', 4),           -- 1 penny per bushel (most valuable, used for fine bread)
('Barley', 3),          -- 3 farthings (used for bread, beer, and animal feed)
('Oats', 2),            -- 2 farthings (animal feed, cheap bread for peasants)
('Rye', 3),             -- 3 farthings (hardier than wheat, grows in poor soil)
('Peas', 2),            -- 2 farthings (protein source, eaten dried or fresh)
('Beans', 2),           -- 2 farthings (similar to peas, protein for peasants)
('Lentils', 2),         -- 2 farthings (soup and stews, fast-growing)
('Flax', 5),            -- 5 farthings (used for linen cloth and linseed oil)
('Hemp', 4),            -- 4 farthings (rope, sails, and coarse fabric)
('Turnips', 1),         -- 1 farthing (root vegetable, animal feed, poor man's food)
('Cabbage', 1),         -- 1 farthing (staple vegetable for peasants)
('Onions', 2),          -- 2 farthings (flavoring and medicinal use)
('Garlic', 3),          -- 3 farthings (medicinal and flavoring, highly valued)
('Parsnips', 1),        -- 1 farthing (root vegetable, sweet when roasted)
('Carrots', 1),         -- 1 farthing (less common, used in stews)
('Apples', 3),          -- 3 farthings (orchards, used for cider and eating)
('Pears', 3),           -- 3 farthings (less common than apples)
('Plums', 2),           -- 2 farthings (dried as prunes for winter)
('Cherries', 4),        -- 4 farthings (luxury fruit for nobles)
('Grapes', 5),          -- 5 farthings (wine production, luxury crop)
('Vetch', 1),           -- 1 farthing (legume for animal feed and green manure)
('Millet', 2);          -- 2 farthings (grain for porridge and animal feed)