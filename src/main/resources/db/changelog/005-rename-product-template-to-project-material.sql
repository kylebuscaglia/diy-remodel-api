--liquibase formatted sql

--changeset diyremodel:005-1
--comment: Rename product_template -> project_material, product_template_condition -> project_material_inclusion_condition
ALTER TABLE product_template_condition DROP CONSTRAINT fk_ptc_product_template;
DROP INDEX idx_ptc_product_template;
DROP INDEX idx_product_template_project_type;
ALTER TABLE product_template_condition RENAME TO project_material_inclusion_condition;
ALTER TABLE product_template RENAME TO project_material;

--changeset diyremodel:005-2
--comment: Rename FK column and recreate constraints/indexes
ALTER TABLE project_material_inclusion_condition RENAME COLUMN product_template_id TO project_material_id;
ALTER TABLE project_material_inclusion_condition
    ADD CONSTRAINT fk_pmic_project_material FOREIGN KEY (project_material_id) REFERENCES project_material(id);
ALTER TABLE project_material RENAME CONSTRAINT fk_pt_project_type TO fk_pm_project_type;
ALTER TABLE project_material_inclusion_condition RENAME CONSTRAINT fk_ptc_question TO fk_pmic_question;
CREATE INDEX idx_project_material_project_type ON project_material(project_type_id);
CREATE INDEX idx_pmic_project_material ON project_material_inclusion_condition(project_material_id);
