--liquibase formatted sql

--changeset diyremodel:004-1
-- ============================================================
-- BATHROOM QUESTIONS
-- ============================================================
-- Question IDs:
--   1  = Room Size (shared, created in 002)
--   12 = Replace Trim? (shared, created in 003)
--   13 = Paint? (shared, created in 003)
--   20 = Flooring Type
--   21 = Flooring Grade (child of 20, always shown)
--   22 = Replace Vanity?
--   23 = Vanity Type (child of 22, trigger=Yes)
--   24 = Vanity Grade (child of 22, trigger=Yes)
--   25 = Replace Toilet?
--   26 = Toilet Grade (child of 25, trigger=Yes)
--   27 = Replace Tub/Shower?
--   28 = Tub/Shower Type (child of 27, trigger=Yes)
--   29 = Tub/Shower Grade (child of 27, trigger=Yes)

INSERT INTO question (id, text, description, type, parent_question_id, trigger_answer) VALUES
  (20, 'Flooring Type', 'Choose the type of bathroom flooring.', 'SINGLE_SELECT', NULL, NULL),
  (21, 'Flooring Grade', 'Choose the quality level for your flooring.', 'SINGLE_SELECT', 20, NULL),
  (22, 'Replace Vanity?', 'Would you like to replace the bathroom vanity?', 'YES_NO', NULL, NULL),
  (23, 'Vanity Type', 'Choose single or double sink vanity.', 'SINGLE_SELECT', 22, 'Yes'),
  (24, 'Vanity Grade', 'Choose the quality level for your vanity.', 'SINGLE_SELECT', 22, 'Yes'),
  (25, 'Replace Toilet?', 'Would you like to replace the toilet?', 'YES_NO', NULL, NULL),
  (26, 'Toilet Grade', 'Choose the quality level for your toilet.', 'SINGLE_SELECT', 25, 'Yes'),
  (27, 'Replace Tub/Shower?', 'Would you like to replace the tub or shower?', 'YES_NO', NULL, NULL),
  (28, 'Tub/Shower Type', 'Choose the type of tub or shower.', 'SINGLE_SELECT', 27, 'Yes'),
  (29, 'Tub/Shower Grade', 'Choose the quality level.', 'SINGLE_SELECT', 27, 'Yes');

-- Flooring Type options
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (20, 20, 'Tile', 'Tile', 1),
  (21, 20, 'Vinyl', 'Vinyl', 2);

-- Flooring Grade options
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (22, 21, 'Standard', 'standard', 1),
  (23, 21, 'Mid-Range', 'mid', 2),
  (24, 21, 'Luxury', 'luxury', 3);

-- Vanity Yes/No
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (25, 22, 'Yes', 'Yes', 1),
  (26, 22, 'No', 'No', 2);

-- Vanity Type
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (27, 23, 'Single', 'Single', 1),
  (28, 23, 'Double', 'Double', 2);

-- Vanity Grade
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (29, 24, 'Standard', 'standard', 1),
  (30, 24, 'Mid-Range', 'mid', 2),
  (31, 24, 'Luxury', 'luxury', 3);

-- Toilet Yes/No
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (32, 25, 'Yes', 'Yes', 1),
  (33, 25, 'No', 'No', 2);

-- Toilet Grade
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (34, 26, 'Standard', 'standard', 1),
  (35, 26, 'Mid-Range', 'mid', 2),
  (36, 26, 'Luxury', 'luxury', 3);

-- Tub/Shower Yes/No
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (37, 27, 'Yes', 'Yes', 1),
  (38, 27, 'No', 'No', 2);

-- Tub/Shower Type
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (39, 28, 'Tub', 'Tub', 1),
  (40, 28, 'Shower', 'Shower', 2),
  (41, 28, 'Combo', 'Combo', 3);

-- Tub/Shower Grade
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (42, 29, 'Standard', 'standard', 1),
  (43, 29, 'Mid-Range', 'mid', 2),
  (44, 29, 'Luxury', 'luxury', 3);

-- Bathroom question ordering (Room Size already at display_order=1 from 002)
INSERT INTO project_type_question (id, project_type_id, question_id, display_order) VALUES
  (20, 2, 20, 2),
  (21, 2, 22, 3),
  (22, 2, 25, 4),
  (23, 2, 27, 5),
  (24, 2, 12, 6),
  (25, 2, 13, 7);

--changeset diyremodel:004-2
-- ============================================================
-- BATHROOM PRODUCT TEMPLATES
-- ============================================================

-- FLOORING: Tile (3 grades) - AREA_COEFFICIENT * 1.1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (100, 2, 'Tile (Standard)',  'sqft', 'AREA_COEFFICIENT', 1.1, 2.00, 'https://www.homedepot.com/b/Flooring-Tile/N-5yc1vZaq7r', 2.25, 'https://www.lowes.com/l/Tile/4294814268'),
  (101, 2, 'Tile (Mid-Range)', 'sqft', 'AREA_COEFFICIENT', 1.1, 4.50, 'https://www.homedepot.com/b/Flooring-Tile/N-5yc1vZaq7r', 4.25, 'https://www.lowes.com/l/Tile/4294814268'),
  (102, 2, 'Tile (Luxury)',    'sqft', 'AREA_COEFFICIENT', 1.1, 8.00, 'https://www.homedepot.com/b/Flooring-Tile/N-5yc1vZaq7r', 7.50, 'https://www.lowes.com/l/Tile/4294814268');

-- FLOORING: Vinyl (3 grades) - AREA_COEFFICIENT * 1.1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (103, 2, 'Vinyl (Standard)',  'sqft', 'AREA_COEFFICIENT', 1.1, 1.25, 'https://www.homedepot.com/b/Flooring-Vinyl-Flooring/N-5yc1vZaq86', 1.30, 'https://www.lowes.com/l/Vinyl-flooring/4294823444'),
  (104, 2, 'Vinyl (Mid-Range)', 'sqft', 'AREA_COEFFICIENT', 1.1, 2.50, 'https://www.homedepot.com/b/Flooring-Vinyl-Flooring/N-5yc1vZaq86', 2.75, 'https://www.lowes.com/l/Vinyl-flooring/4294823444'),
  (105, 2, 'Vinyl (Luxury)',    'sqft', 'AREA_COEFFICIENT', 1.1, 4.00, 'https://www.homedepot.com/b/Flooring-Vinyl-Flooring/N-5yc1vZaq86', 4.25, 'https://www.lowes.com/l/Vinyl-flooring/4294823444');

-- Grout (Tile only): sqft/50 -> AREA_COEFFICIENT * 0.02
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (106, 2, 'Grout', 'bag', 'AREA_COEFFICIENT', 0.02, 15.00, 'https://www.homedepot.com/s/tile%20grout', 14.00, 'https://www.lowes.com/search?searchTerm=tile+grout');

-- Tile Adhesive (Tile only): sqft/40 -> AREA_COEFFICIENT * 0.025
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (107, 2, 'Tile Adhesive', 'bag', 'AREA_COEFFICIENT', 0.025, 18.00, 'https://www.homedepot.com/s/tile%20adhesive', 17.50, 'https://www.lowes.com/search?searchTerm=tile+adhesive');

-- Vinyl Adhesive (Vinyl only): sqft/100 -> AREA_COEFFICIENT * 0.01
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (108, 2, 'Vinyl Adhesive', 'gal', 'AREA_COEFFICIENT', 0.01, 22.00, 'https://www.homedepot.com/s/vinyl%20flooring%20adhesive', 21.00, 'https://www.lowes.com/search?searchTerm=vinyl+flooring+adhesive');

-- VANITY: Single (3 grades) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (110, 2, 'Single Vanity (Standard)',  'unit', 'FIXED', 1, 250.00, 'https://www.homedepot.com/b/Bath-Bathroom-Vanities/N-5yc1vZbzb3', 275.00, 'https://www.lowes.com/l/Bathroom-vanities/4294936548'),
  (111, 2, 'Single Vanity (Mid-Range)', 'unit', 'FIXED', 1, 550.00, 'https://www.homedepot.com/b/Bath-Bathroom-Vanities/N-5yc1vZbzb3', 525.00, 'https://www.lowes.com/l/Bathroom-vanities/4294936548'),
  (112, 2, 'Single Vanity (Luxury)',    'unit', 'FIXED', 1, 1200.00, 'https://www.homedepot.com/b/Bath-Bathroom-Vanities/N-5yc1vZbzb3', 1150.00, 'https://www.lowes.com/l/Bathroom-vanities/4294936548');

-- VANITY: Double (3 grades) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (113, 2, 'Double Vanity (Standard)',  'unit', 'FIXED', 1, 450.00, 'https://www.homedepot.com/b/Bath-Bathroom-Vanities/N-5yc1vZbzb3', 475.00, 'https://www.lowes.com/l/Bathroom-vanities/4294936548'),
  (114, 2, 'Double Vanity (Mid-Range)', 'unit', 'FIXED', 1, 900.00, 'https://www.homedepot.com/b/Bath-Bathroom-Vanities/N-5yc1vZbzb3', 875.00, 'https://www.lowes.com/l/Bathroom-vanities/4294936548'),
  (115, 2, 'Double Vanity (Luxury)',    'unit', 'FIXED', 1, 2000.00, 'https://www.homedepot.com/b/Bath-Bathroom-Vanities/N-5yc1vZbzb3', 1900.00, 'https://www.lowes.com/l/Bathroom-vanities/4294936548');

-- Sink Basin: 1 for Single, 2 for Double (separate templates with FIXED)
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (116, 2, 'Sink Basin', 'unit', 'FIXED', 1, 85.00, 'https://www.homedepot.com/b/Bath-Bathroom-Sinks/N-5yc1vZbzba', 80.00, 'https://www.lowes.com/l/Bathroom-sinks/4294857498'),
  (117, 2, 'Sink Basin', 'unit', 'FIXED', 2, 85.00, 'https://www.homedepot.com/b/Bath-Bathroom-Sinks/N-5yc1vZbzba', 80.00, 'https://www.lowes.com/l/Bathroom-sinks/4294857498');

-- Faucet: 1 for Single, 2 for Double
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (118, 2, 'Faucet', 'unit', 'FIXED', 1, 75.00, 'https://www.homedepot.com/b/Bath-Bathroom-Faucets/N-5yc1vZbzbi', 70.00, 'https://www.lowes.com/l/Bathroom-faucets/4294857486'),
  (119, 2, 'Faucet', 'unit', 'FIXED', 2, 75.00, 'https://www.homedepot.com/b/Bath-Bathroom-Faucets/N-5yc1vZbzbi', 70.00, 'https://www.lowes.com/l/Bathroom-faucets/4294857486');

-- TOILET (3 grades) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (120, 2, 'Toilet (Standard)',  'unit', 'FIXED', 1, 150.00, 'https://www.homedepot.com/b/Bath-Toilets/N-5yc1vZbzbs', 160.00, 'https://www.lowes.com/l/Toilets/4294857478'),
  (121, 2, 'Toilet (Mid-Range)', 'unit', 'FIXED', 1, 300.00, 'https://www.homedepot.com/b/Bath-Toilets/N-5yc1vZbzbs', 285.00, 'https://www.lowes.com/l/Toilets/4294857478'),
  (122, 2, 'Toilet (Luxury)',    'unit', 'FIXED', 1, 600.00, 'https://www.homedepot.com/b/Bath-Toilets/N-5yc1vZbzbs', 575.00, 'https://www.lowes.com/l/Toilets/4294857478');

-- Wax Ring (with toilet) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (123, 2, 'Wax Ring', 'unit', 'FIXED', 1, 5.00, 'https://www.homedepot.com/s/toilet%20wax%20ring', 4.50, 'https://www.lowes.com/search?searchTerm=toilet+wax+ring');

-- Toilet Supply Line (with toilet) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (124, 2, 'Toilet Supply Line', 'unit', 'FIXED', 1, 8.00, 'https://www.homedepot.com/s/toilet%20supply%20line', 7.50, 'https://www.lowes.com/search?searchTerm=toilet+supply+line');

-- TUB/SHOWER: Tub (3 grades) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (130, 2, 'Tub Unit (Standard)',  'unit', 'FIXED', 1, 300.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 325.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502'),
  (131, 2, 'Tub Unit (Mid-Range)', 'unit', 'FIXED', 1, 650.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 625.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502'),
  (132, 2, 'Tub Unit (Luxury)',    'unit', 'FIXED', 1, 1500.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 1400.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502');

-- TUB/SHOWER: Shower (3 grades) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (133, 2, 'Shower Unit (Standard)',  'unit', 'FIXED', 1, 250.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 275.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502'),
  (134, 2, 'Shower Unit (Mid-Range)', 'unit', 'FIXED', 1, 550.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 525.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502'),
  (135, 2, 'Shower Unit (Luxury)',    'unit', 'FIXED', 1, 1200.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 1150.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502');

-- TUB/SHOWER: Combo (3 grades) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (136, 2, 'Combo Unit (Standard)',  'unit', 'FIXED', 1, 400.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 425.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502'),
  (137, 2, 'Combo Unit (Mid-Range)', 'unit', 'FIXED', 1, 800.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 775.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502'),
  (138, 2, 'Combo Unit (Luxury)',    'unit', 'FIXED', 1, 1800.00, 'https://www.homedepot.com/b/Bath-Bathtubs/N-5yc1vZbzfb', 1700.00, 'https://www.lowes.com/l/Bathtubs-whirlpool-tubs/4294857502');

-- Shower/Tub Fixtures (with any tub/shower) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (139, 2, 'Shower/Tub Fixtures', 'set', 'FIXED', 1, 120.00, 'https://www.homedepot.com/b/Bath-Showerheads-Shower-Faucets/N-5yc1vZbzfr', 115.00, 'https://www.lowes.com/l/Shower-faucets/4294857490');

-- Exhaust Fan (unconditional for bathroom) - FIXED * 1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (140, 2, 'Exhaust Fan', 'unit', 'FIXED', 1, 45.00, 'https://www.homedepot.com/b/Bath-Bathroom-Exhaust-Fans/N-5yc1vZbza8', 42.00, 'https://www.lowes.com/l/Bathroom-exhaust-fans/4294857424');

-- Caulk & Sealant (unconditional for bathroom) - FIXED * 3
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (141, 2, 'Caulk & Sealant', 'tube', 'FIXED', 3, 6.00, 'https://www.homedepot.com/s/bathroom%20caulk', 5.50, 'https://www.lowes.com/search?searchTerm=bathroom+caulk');

-- Trim products (shared questions 12, conditional on Replace Trim = Yes)
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (142, 2, 'Baseboard Trim', 'lft', 'PERIMETER', 6, 1.25, 'https://www.homedepot.com/b/Moulding-Millwork-Moulding-Baseboard-Moulding/N-5yc1vZbp2s', 1.30, 'https://www.lowes.com/l/Baseboard-moulding/4294936827'),
  (143, 2, 'Finish Nails', 'box', 'FIXED', 1, 6.50, 'https://www.homedepot.com/s/finish%20nails', 6.25, 'https://www.lowes.com/search?searchTerm=finish+nails');

-- Paint products (shared question 13, conditional on Paint = Yes)
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (144, 2, 'Interior Paint',    'gal',  'AREA_COEFFICIENT', 0.016, 38.00, 'https://www.homedepot.com/b/Paint-Interior-Paint/N-5yc1vZbz03',   36.00, 'https://www.lowes.com/l/Interior-paint/4294931384'),
  (145, 2, 'Primer',            'gal',  'AREA_COEFFICIENT', 0.008, 28.00, 'https://www.homedepot.com/b/Paint-Primer/N-5yc1vZbz05',           26.00, 'https://www.lowes.com/l/Primer/4294936844'),
  (146, 2, 'Painter''s Tape',   'roll', 'AREA_COEFFICIENT', 0.01,   7.00, 'https://www.homedepot.com/s/painters%20tape',                      7.25, 'https://www.lowes.com/search?searchTerm=painters+tape'),
  (147, 2, 'Drop Cloths',       'pack', 'FIXED',            1,     12.00, 'https://www.homedepot.com/s/drop%20cloths',                       11.50, 'https://www.lowes.com/search?searchTerm=drop+cloths'),
  (148, 2, 'Paint Roller Kit',  'kit',  'FIXED',            1,     15.00, 'https://www.homedepot.com/s/paint%20roller%20kit',                 14.50, 'https://www.lowes.com/search?searchTerm=paint+roller+kit'),
  (149, 2, 'Paint Brushes',     'set',  'FIXED',            1,     12.00, 'https://www.homedepot.com/s/paint%20brushes',                     11.00, 'https://www.lowes.com/search?searchTerm=paint+brushes');

--changeset diyremodel:004-3
-- ============================================================
-- BATHROOM PRODUCT TEMPLATE CONDITIONS
-- ============================================================

-- Tile flooring: flooringType=Tile AND flooringGrade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (100, 20, 'Tile'), (100, 21, 'standard'),
  (101, 20, 'Tile'), (101, 21, 'mid'),
  (102, 20, 'Tile'), (102, 21, 'luxury');

-- Vinyl flooring: flooringType=Vinyl AND flooringGrade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (103, 20, 'Vinyl'), (103, 21, 'standard'),
  (104, 20, 'Vinyl'), (104, 21, 'mid'),
  (105, 20, 'Vinyl'), (105, 21, 'luxury');

-- Grout: flooringType=Tile
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (106, 20, 'Tile');

-- Tile Adhesive: flooringType=Tile
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (107, 20, 'Tile');

-- Vinyl Adhesive: flooringType=Vinyl
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (108, 20, 'Vinyl');

-- Single Vanity: vanity=Yes AND vanityType=Single AND vanityGrade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (110, 22, 'Yes'), (110, 23, 'Single'), (110, 24, 'standard'),
  (111, 22, 'Yes'), (111, 23, 'Single'), (111, 24, 'mid'),
  (112, 22, 'Yes'), (112, 23, 'Single'), (112, 24, 'luxury');

-- Double Vanity: vanity=Yes AND vanityType=Double AND vanityGrade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (113, 22, 'Yes'), (113, 23, 'Double'), (113, 24, 'standard'),
  (114, 22, 'Yes'), (114, 23, 'Double'), (114, 24, 'mid'),
  (115, 22, 'Yes'), (115, 23, 'Double'), (115, 24, 'luxury');

-- Sink Basin (1): vanity=Yes AND vanityType=Single
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (116, 22, 'Yes'), (116, 23, 'Single');

-- Sink Basin (2): vanity=Yes AND vanityType=Double
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (117, 22, 'Yes'), (117, 23, 'Double');

-- Faucet (1): vanity=Yes AND vanityType=Single
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (118, 22, 'Yes'), (118, 23, 'Single');

-- Faucet (2): vanity=Yes AND vanityType=Double
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (119, 22, 'Yes'), (119, 23, 'Double');

-- Toilet: toilet=Yes AND toiletGrade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (120, 25, 'Yes'), (120, 26, 'standard'),
  (121, 25, 'Yes'), (121, 26, 'mid'),
  (122, 25, 'Yes'), (122, 26, 'luxury');

-- Wax Ring: toilet=Yes
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (123, 25, 'Yes');

-- Toilet Supply Line: toilet=Yes
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (124, 25, 'Yes');

-- Tub: tubShower=Yes AND type=Tub AND grade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (130, 27, 'Yes'), (130, 28, 'Tub'), (130, 29, 'standard'),
  (131, 27, 'Yes'), (131, 28, 'Tub'), (131, 29, 'mid'),
  (132, 27, 'Yes'), (132, 28, 'Tub'), (132, 29, 'luxury');

-- Shower: tubShower=Yes AND type=Shower AND grade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (133, 27, 'Yes'), (133, 28, 'Shower'), (133, 29, 'standard'),
  (134, 27, 'Yes'), (134, 28, 'Shower'), (134, 29, 'mid'),
  (135, 27, 'Yes'), (135, 28, 'Shower'), (135, 29, 'luxury');

-- Combo: tubShower=Yes AND type=Combo AND grade=X
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (136, 27, 'Yes'), (136, 28, 'Combo'), (136, 29, 'standard'),
  (137, 27, 'Yes'), (137, 28, 'Combo'), (137, 29, 'mid'),
  (138, 27, 'Yes'), (138, 28, 'Combo'), (138, 29, 'luxury');

-- Shower/Tub Fixtures: tubShower=Yes (any type gets fixtures)
-- Need 3 separate templates for Tub, Shower, Combo to avoid matching when tubShower=No
-- Actually, just one condition: tubShower=Yes is sufficient
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (139, 27, 'Yes');

-- Exhaust Fan: unconditional (no conditions)
-- Caulk & Sealant: unconditional (no conditions)

-- Trim: replaceTrim=Yes
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (142, 12, 'Yes');
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (143, 12, 'Yes');

-- Paint: paint=Yes
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES
  (144, 13, 'Yes'),
  (145, 13, 'Yes'),
  (146, 13, 'Yes'),
  (147, 13, 'Yes'),
  (148, 13, 'Yes'),
  (149, 13, 'Yes');

--changeset diyremodel:004-4
-- Reset sequences
SELECT setval('question_id_seq', (SELECT MAX(id) FROM question));
SELECT setval('answer_option_id_seq', (SELECT MAX(id) FROM answer_option));
SELECT setval('project_type_question_id_seq', (SELECT MAX(id) FROM project_type_question));
SELECT setval('product_template_id_seq', (SELECT MAX(id) FROM product_template));
SELECT setval('product_template_condition_id_seq', (SELECT MAX(id) FROM product_template_condition));
