--liquibase formatted sql

--changeset diyremodel:001-1
CREATE TABLE question (
    id BIGSERIAL PRIMARY KEY,
    text VARCHAR(500) NOT NULL,
    description VARCHAR(1000),
    type VARCHAR(50) NOT NULL,
    parent_question_id BIGINT,
    trigger_answer VARCHAR(255),
    CONSTRAINT fk_question_parent FOREIGN KEY (parent_question_id) REFERENCES question(id)
);

--changeset diyremodel:001-2
CREATE TABLE answer_option (
    id BIGSERIAL PRIMARY KEY,
    question_id BIGINT NOT NULL,
    label VARCHAR(255) NOT NULL,
    value VARCHAR(255) NOT NULL,
    display_order INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_answer_option_question FOREIGN KEY (question_id) REFERENCES question(id)
);

CREATE INDEX idx_answer_option_question ON answer_option(question_id);

--changeset diyremodel:001-3
CREATE TABLE project_type (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(1000),
    icon VARCHAR(100),
    status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    display_order INT NOT NULL DEFAULT 0,
    dimension_question_id BIGINT,
    CONSTRAINT fk_project_type_dimension_question FOREIGN KEY (dimension_question_id) REFERENCES question(id)
);

--changeset diyremodel:001-4
CREATE TABLE project_type_question (
    id BIGSERIAL PRIMARY KEY,
    project_type_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    display_order INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_ptq_project_type FOREIGN KEY (project_type_id) REFERENCES project_type(id),
    CONSTRAINT fk_ptq_question FOREIGN KEY (question_id) REFERENCES question(id)
);

CREATE INDEX idx_ptq_project_type ON project_type_question(project_type_id);

--changeset diyremodel:001-5
CREATE TABLE product_template (
    id BIGSERIAL PRIMARY KEY,
    project_type_id BIGINT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    unit VARCHAR(50) NOT NULL,
    calculation_strategy VARCHAR(50) NOT NULL,
    coefficient DECIMAL(10, 4),
    hd_unit_cost DECIMAL(10, 2) NOT NULL,
    hd_url VARCHAR(500),
    lowes_unit_cost DECIMAL(10, 2) NOT NULL,
    lowes_url VARCHAR(500),
    CONSTRAINT fk_pt_project_type FOREIGN KEY (project_type_id) REFERENCES project_type(id)
);

CREATE INDEX idx_product_template_project_type ON product_template(project_type_id);

--changeset diyremodel:001-6
CREATE TABLE product_template_condition (
    id BIGSERIAL PRIMARY KEY,
    product_template_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    answer_value VARCHAR(255) NOT NULL,
    CONSTRAINT fk_ptc_product_template FOREIGN KEY (product_template_id) REFERENCES product_template(id),
    CONSTRAINT fk_ptc_question FOREIGN KEY (question_id) REFERENCES question(id)
);

CREATE INDEX idx_ptc_product_template ON product_template_condition(product_template_id);
