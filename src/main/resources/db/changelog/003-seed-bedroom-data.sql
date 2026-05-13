--liquibase formatted sql

--changeset diyremodel:003-1
-- ============================================================
-- BEDROOM QUESTIONS
-- ============================================================
-- Question IDs:
--   1 = Room Size (created in 002)
--   10 = Carpet Grade
--   11 = Pad Grade
--   12 = Replace Trim? (shared, also used by Bathroom)
--   13 = Paint? (shared, also used by Bathroom)

INSERT INTO question (id, text, description, type) VALUES
  (10, 'Carpet Grade', 'Choose the quality level for your carpet.', 'SINGLE_SELECT'),
  (11, 'Pad Grade', 'Choose the quality level for your carpet pad.', 'SINGLE_SELECT'),
  (12, 'Replace Trim?', 'Would you like to replace the baseboards and trim?', 'YES_NO'),
  (13, 'Paint?', 'Would you like to paint the room?', 'YES_NO');

-- Answer options for Carpet Grade
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (10, 10, 'Standard', 'standard', 1),
  (11, 10, 'Mid-Range', 'mid', 2),
  (12, 10, 'Luxury', 'luxury', 3);

-- Answer options for Pad Grade
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (13, 11, 'Standard', 'standard', 1),
  (14, 11, 'Mid-Range', 'mid', 2),
  (15, 11, 'Luxury', 'luxury', 3);

-- Answer options for Replace Trim
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (16, 12, 'Yes', 'Yes', 1),
  (17, 12, 'No', 'No', 2);

-- Answer options for Paint
INSERT INTO answer_option (id, question_id, label, value, display_order) VALUES
  (18, 13, 'Yes', 'Yes', 1),
  (19, 13, 'No', 'No', 2);

-- Bedroom question ordering (Room Size already added in 002 at display_order=1)
INSERT INTO project_type_question (id, project_type_id, question_id, display_order) VALUES
  (10, 1, 10, 2),
  (11, 1, 11, 3),
  (12, 1, 12, 4),
  (13, 1, 13, 5);

--changeset diyremodel:003-2
-- ============================================================
-- BEDROOM PRODUCT TEMPLATES
-- ============================================================
-- Carpet: 3 grades, AREA_COEFFICIENT * 1.1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (1,  1, 'Carpet (Standard)',  'sqft', 'AREA_COEFFICIENT', 1.1,    1.50, 'https://www.homedepot.com/b/Flooring-Carpet/N-5yc1vZare1',                1.40, 'https://www.lowes.com/l/Carpet/4294816702'),
  (2,  1, 'Carpet (Mid-Range)', 'sqft', 'AREA_COEFFICIENT', 1.1,    3.00, 'https://www.homedepot.com/b/Flooring-Carpet/N-5yc1vZare1',                3.25, 'https://www.lowes.com/l/Carpet/4294816702'),
  (3,  1, 'Carpet (Luxury)',    'sqft', 'AREA_COEFFICIENT', 1.1,    5.50, 'https://www.homedepot.com/b/Flooring-Carpet/N-5yc1vZare1',                5.75, 'https://www.lowes.com/l/Carpet/4294816702');

-- Carpet Pad: 3 grades, AREA_COEFFICIENT * 1.1
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (4,  1, 'Carpet Pad (Standard)',  'sqft', 'AREA_COEFFICIENT', 1.1, 0.50, 'https://www.homedepot.com/b/Flooring-Carpet-Carpet-Padding/N-5yc1vZbzc3', 0.55, 'https://www.lowes.com/l/Carpet-padding/4294816700'),
  (5,  1, 'Carpet Pad (Mid-Range)', 'sqft', 'AREA_COEFFICIENT', 1.1, 1.00, 'https://www.homedepot.com/b/Flooring-Carpet-Carpet-Padding/N-5yc1vZbzc3', 0.90, 'https://www.lowes.com/l/Carpet-padding/4294816700'),
  (6,  1, 'Carpet Pad (Luxury)',    'sqft', 'AREA_COEFFICIENT', 1.1, 1.75, 'https://www.homedepot.com/b/Flooring-Carpet-Carpet-Padding/N-5yc1vZbzc3', 1.60, 'https://www.lowes.com/l/Carpet-padding/4294816700');

-- Tack Strips: PERIMETER, no door subtraction (coefficient=0)
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (7,  1, 'Tack Strips', 'lft', 'PERIMETER', 0, 0.75, 'https://www.homedepot.com/s/carpet%20tack%20strips', 0.80, 'https://www.lowes.com/search?searchTerm=carpet+tack+strips');

-- Carpet Seaming Tape: AREA_COEFFICIENT * 0.005 (1/200)
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (8,  1, 'Carpet Seaming Tape', 'roll', 'AREA_COEFFICIENT', 0.005, 8.00, 'https://www.homedepot.com/s/carpet%20seaming%20tape', 7.50, 'https://www.lowes.com/search?searchTerm=carpet+seaming+tape');

-- Trim products (conditional on Replace Trim = Yes)
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (9,  1, 'Baseboard Trim', 'lft', 'PERIMETER', 6, 1.25, 'https://www.homedepot.com/b/Moulding-Millwork-Moulding-Baseboard-Moulding/N-5yc1vZbp2s', 1.30, 'https://www.lowes.com/l/Baseboard-moulding/4294936827'),
  (10, 1, 'Finish Nails', 'box', 'FIXED', 1, 6.50, 'https://www.homedepot.com/s/finish%20nails', 6.25, 'https://www.lowes.com/search?searchTerm=finish+nails');

-- Paint products (conditional on Paint = Yes)
INSERT INTO product_template (id, project_type_id, product_name, unit, calculation_strategy, coefficient, hd_unit_cost, hd_url, lowes_unit_cost, lowes_url) VALUES
  (11, 1, 'Interior Paint',   'gal',  'AREA_COEFFICIENT', 0.016, 38.00, 'https://www.homedepot.com/b/Paint-Interior-Paint/N-5yc1vZbz03',   36.00, 'https://www.lowes.com/l/Interior-paint/4294931384'),
  (12, 1, 'Primer',           'gal',  'AREA_COEFFICIENT', 0.008, 28.00, 'https://www.homedepot.com/b/Paint-Primer/N-5yc1vZbz05',           26.00, 'https://www.lowes.com/l/Primer/4294936844'),
  (13, 1, 'Painter''s Tape',  'roll', 'AREA_COEFFICIENT', 0.01,   7.00, 'https://www.homedepot.com/s/painters%20tape',                      7.25, 'https://www.lowes.com/search?searchTerm=painters+tape'),
  (14, 1, 'Drop Cloths',      'pack', 'FIXED',            1,     12.00, 'https://www.homedepot.com/s/drop%20cloths',                       11.50, 'https://www.lowes.com/search?searchTerm=drop+cloths'),
  (15, 1, 'Paint Roller Kit',  'kit',  'FIXED',            1,     15.00, 'https://www.homedepot.com/s/paint%20roller%20kit',                 14.50, 'https://www.lowes.com/search?searchTerm=paint+roller+kit'),
  (16, 1, 'Paint Brushes',     'set',  'FIXED',            1,     12.00, 'https://www.homedepot.com/s/paint%20brushes',                     11.00, 'https://www.lowes.com/search?searchTerm=paint+brushes');

--changeset diyremodel:003-3
-- ============================================================
-- BEDROOM PRODUCT TEMPLATE CONDITIONS
-- ============================================================
-- Carpet Standard: carpetGrade=standard
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (1, 10, 'standard');
-- Carpet Mid-Range: carpetGrade=mid
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (2, 10, 'mid');
-- Carpet Luxury: carpetGrade=luxury
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (3, 10, 'luxury');

-- Carpet Pad Standard: padGrade=standard
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (4, 11, 'standard');
-- Carpet Pad Mid-Range: padGrade=mid
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (5, 11, 'mid');
-- Carpet Pad Luxury: padGrade=luxury
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (6, 11, 'luxury');

-- Tack Strips: unconditional (always included with carpet, no conditions needed since carpet is always included for bedroom)
-- Carpet Seaming Tape: unconditional (same reason)

-- Trim products: replaceTrim=Yes
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (9,  12, 'Yes');
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (10, 12, 'Yes');

-- Paint products: paint=Yes
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (11, 13, 'Yes');
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (12, 13, 'Yes');
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (13, 13, 'Yes');
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (14, 13, 'Yes');
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (15, 13, 'Yes');
INSERT INTO product_template_condition (product_template_id, question_id, answer_value) VALUES (16, 13, 'Yes');

--changeset diyremodel:003-4
-- Reset sequences
SELECT setval('question_id_seq', (SELECT MAX(id) FROM question));
SELECT setval('answer_option_id_seq', (SELECT MAX(id) FROM answer_option));
SELECT setval('project_type_question_id_seq', (SELECT MAX(id) FROM project_type_question));
SELECT setval('product_template_id_seq', (SELECT MAX(id) FROM product_template));
SELECT setval('product_template_condition_id_seq', (SELECT MAX(id) FROM product_template_condition));
