--liquibase formatted sql

--changeset diyremodel:002-1
-- Project Types
INSERT INTO question (id, text, description, type) VALUES
  (1, 'Room Size', 'Enter the total square footage (including closet).', 'NUMERIC_INPUT');

INSERT INTO project_type (id, name, description, icon, status, display_order, dimension_question_id) VALUES
  (1, 'Bedroom', 'Remodel your bedroom with new flooring, trim, and paint.', 'bed', 'ACTIVE', 1, 1),
  (2, 'Bathroom', 'Full bathroom remodel including fixtures, flooring, and more.', 'bath', 'ACTIVE', 2, 1),
  (3, 'Kitchen', 'Complete kitchen renovation from cabinets to countertops.', 'kitchen', 'COMING_SOON', 3, NULL);

-- Room Size question is shared across Bedroom and Bathroom
INSERT INTO project_type_question (id, project_type_id, question_id, display_order) VALUES
  (1, 1, 1, 1),
  (2, 2, 1, 1);

SELECT setval('question_id_seq', (SELECT MAX(id) FROM question));
SELECT setval('project_type_id_seq', (SELECT MAX(id) FROM project_type));
SELECT setval('project_type_question_id_seq', (SELECT MAX(id) FROM project_type_question));
