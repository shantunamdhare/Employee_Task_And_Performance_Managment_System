-- Clean Start: Drop and Create to ensure no errors
DROP DATABASE IF EXISTS employee_task_mgmt;
CREATE DATABASE employee_task_mgmt;
USE employee_task_mgmt;

-- Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('ADMIN', 'MANAGER', 'EMPLOYEE') NOT NULL,
    department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tasks Table
CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority ENUM('LOW', 'MEDIUM', 'HIGH') DEFAULT 'MEDIUM',
    deadline DATE,
    status ENUM('TO_DO', 'IN_PROGRESS', 'DONE') DEFAULT 'TO_DO',
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP NULL,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Task Assignments
CREATE TABLE task_assignments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    task_id INT NOT NULL,
    employee_id INT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Work Logs
CREATE TABLE task_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    task_id INT NOT NULL,
    employee_id INT NOT NULL,
    description TEXT NOT NULL,
    time_spent DECIMAL(5,2) NOT NULL,
    blockers TEXT,
    log_date DATE DEFAULT (CURRENT_DATE),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Notifications
CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Insert Verified Employee Data (John Doe)
INSERT INTO users (name, email, password, role, department) VALUES 
('System Admin', 'admin@company.com', 'admin123', 'ADMIN', 'IT'),
('Project Manager', 'manager@company.com', 'manager123', 'MANAGER', 'Development'),
('John Employee', 'john@company.com', 'john123', 'EMPLOYEE', 'Engineering');

-- Sample Task for John
INSERT INTO tasks (title, description, priority, deadline, status, created_by) VALUES 
('Finish Login Logic', 'Complete the robust login system for the team', 'HIGH', '2026-02-10', 'TO_DO', 2);

-- Assign Task to John (ID 3)
INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 3);

-- Sample Progress Logs for John
INSERT INTO task_logs (task_id, employee_id, description, time_spent, blockers) VALUES 
(1, 3, 'Implemented the basic login UI with validation checks.', 4.5, 'API endpoints not yet ready'),
(1, 3, 'Refactored database connection pooling for better performance.', 3.0, ''),
(1, 3, 'Created session management logic and protected routes.', 2.5, 'Temporary issue with session persistence');
