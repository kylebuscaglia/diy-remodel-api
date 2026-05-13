--liquibase formatted sql

--changeset diyremodel:006-1
--comment: Remove door subtraction from perimeter strategy - set all PERIMETER coefficients to 0
UPDATE project_material SET coefficient = 0 WHERE calculation_strategy = 'PERIMETER' AND coefficient != 0;
