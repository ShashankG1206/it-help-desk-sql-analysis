-- Active: 1794335224343@@127.0.0.1@3306@mysql
DROP DATABASE IF EXISTS it_help_desk;
CREATE DATABASE it_help_desk;
USE it_help_desk;

-- PART 1: TABLES

CREATE TABLE departments (
    department_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name          VARCHAR(50)  NOT NULL,
    PRIMARY KEY (department_id)
);

CREATE TABLE users (
    user_id       INT UNSIGNED NOT NULL AUTO_INCREMENT,
    department_id INT UNSIGNED NOT NULL,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL,
    phone         VARCHAR(20)  NULL,
    PRIMARY KEY (user_id),
    FOREIGN KEY (department_id) REFERENCES departments (department_id)
);

CREATE TABLE categories (
    category_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name        VARCHAR(50)  NOT NULL,
    description VARCHAR(255) NULL,
    PRIMARY KEY (category_id)
);

CREATE TABLE service_expectations (
    service_expectation_id    INT UNSIGNED NOT NULL AUTO_INCREMENT,
    category_id               INT UNSIGNED NOT NULL,
    target_response_minutes   INT UNSIGNED NOT NULL,
    target_resolution_minutes INT UNSIGNED NOT NULL,
    effective_from            DATETIME     NOT NULL,
    effective_to              DATETIME     NULL,
    PRIMARY KEY (service_expectation_id),
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE teams (
    team_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name    VARCHAR(50)  NOT NULL,
    PRIMARY KEY (team_id)
);

CREATE TABLE team_categories (
    team_id     INT UNSIGNED NOT NULL,
    category_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (team_id, category_id),
    FOREIGN KEY (team_id)     REFERENCES teams (team_id),
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE technicians (
    technician_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    team_id       INT UNSIGNED NOT NULL,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL,
    phone         VARCHAR(20)  NULL,
    is_active     BIT(1)       NOT NULL DEFAULT 1,
    PRIMARY KEY (technician_id),
    FOREIGN KEY (team_id) REFERENCES teams (team_id)
);

CREATE TABLE statuses (
    status_id  INT UNSIGNED     NOT NULL AUTO_INCREMENT,
    name       VARCHAR(30)      NOT NULL,
    sort_order TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (status_id)
);

CREATE TABLE tickets (
    ticket_id         INT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id           INT UNSIGNED NOT NULL,
    category_id       INT UNSIGNED NOT NULL,
    title             VARCHAR(100) NOT NULL,
    description       TEXT         NOT NULL,
    created_at        DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    first_response_at DATETIME     NULL,
    resolved_at       DATETIME     NULL,
    closed_at         DATETIME     NULL,
    PRIMARY KEY (ticket_id),
    FOREIGN KEY (user_id)     REFERENCES users (user_id),
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE ticket_status_changes (
    ticket_status_change_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ticket_id               INT UNSIGNED NOT NULL,
    status_id               INT UNSIGNED NOT NULL,
    changed_at              DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ticket_status_change_id),
    FOREIGN KEY (ticket_id) REFERENCES tickets (ticket_id),
    FOREIGN KEY (status_id) REFERENCES statuses (status_id)
);

CREATE TABLE ticket_assignments (
    ticket_assignment_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ticket_id            INT UNSIGNED NOT NULL,
    technician_id        INT UNSIGNED NOT NULL,
    assigned_at          DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ticket_assignment_id),
    FOREIGN KEY (ticket_id)     REFERENCES tickets (ticket_id),
    FOREIGN KEY (technician_id) REFERENCES technicians (technician_id)
);

CREATE TABLE ticket_escalations (
    ticket_escalation_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ticket_assignment_id INT UNSIGNED NOT NULL,
    team_id              INT UNSIGNED NOT NULL,
    escalated_at         DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ticket_escalation_id),
    FOREIGN KEY (ticket_assignment_id) REFERENCES ticket_assignments (ticket_assignment_id),
    FOREIGN KEY (team_id)              REFERENCES teams (team_id)
);

CREATE TABLE communication_logs (
    communication_logs_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ticket_id             INT UNSIGNED NOT NULL,
    user_id               INT UNSIGNED NULL,
    technician_id         INT UNSIGNED NULL,
    sent_by               VARCHAR(10)  NOT NULL,
    sent_at               DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    body                  TEXT         NOT NULL,
    PRIMARY KEY (communication_logs_id),
    FOREIGN KEY (ticket_id)     REFERENCES tickets (ticket_id),
    FOREIGN KEY (user_id)       REFERENCES users (user_id),
    FOREIGN KEY (technician_id) REFERENCES technicians (technician_id),
    CHECK (sent_by IN ('user', 'technician'))
);

CREATE TABLE ticket_category_changes (
    ticket_category_change_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ticket_id                 INT UNSIGNED NOT NULL,
    old_category_id           INT UNSIGNED NOT NULL,
    new_category_id           INT UNSIGNED NOT NULL,
    changed_at                DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ticket_category_change_id),
    FOREIGN KEY (ticket_id)       REFERENCES tickets (ticket_id),
    FOREIGN KEY (old_category_id) REFERENCES categories (category_id),
    FOREIGN KEY (new_category_id) REFERENCES categories (category_id)
);
