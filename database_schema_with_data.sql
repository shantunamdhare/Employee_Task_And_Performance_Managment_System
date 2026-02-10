-- Enhanced Database with More Sample Data for Employee Dashboard Testing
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

-- ============================================
-- INSERT SAMPLE DATA
-- ============================================

-- Insert Users
INSERT INTO users (name, email, password, role, department) VALUES 
('System Admin', 'admin@company.com', 'admin123', 'ADMIN', 'IT'),
('Project Manager', 'manager@company.com', 'manager123', 'MANAGER', 'Development'),
('John Employee', 'john@company.com', 'john123', 'EMPLOYEE', 'Engineering'),
('Sarah Developer', 'sarah@company.com', 'sarah123', 'EMPLOYEE', 'Engineering'),
('Mike Tester', 'mike@company.com', 'mike123', 'EMPLOYEE', 'QA');

-- Insert Tasks with Various Statuses and Priorities
INSERT INTO tasks (title, description, priority, deadline, status, created_by) VALUES 
-- John's Tasks (Employee ID: 3)
('Implement User Authentication', 'Create a secure login system with JWT tokens and password hashing', 'HIGH', '2026-02-10', 'IN_PROGRESS', 2),
('Design Database Schema', 'Design and implement the complete database schema for the application', 'HIGH', '2026-02-05', 'DONE', 2),
('Create REST API Endpoints', 'Develop RESTful API endpoints for all CRUD operations', 'MEDIUM', '2026-02-15', 'TO_DO', 2),
('Write Unit Tests', 'Write comprehensive unit tests for all service layer methods', 'MEDIUM', '2026-02-20', 'TO_DO', 2),
('Setup CI/CD Pipeline', 'Configure Jenkins for continuous integration and deployment', 'HIGH', '2026-02-12', 'IN_PROGRESS', 2),
('Code Review Documentation', 'Review and document all existing codebase for new team members', 'LOW', '2026-02-25', 'TO_DO', 2),
('Performance Optimization', 'Optimize database queries and improve application performance', 'MEDIUM', '2026-02-18', 'IN_PROGRESS', 2),
('Security Audit', 'Conduct security audit and fix vulnerabilities', 'HIGH', '2026-02-08', 'DONE', 2),
('API Documentation', 'Create comprehensive API documentation using Swagger', 'LOW', '2026-02-22', 'TO_DO', 2),
('Bug Fixes - Dashboard', 'Fix reported bugs in the employee dashboard module', 'MEDIUM', '2026-02-14', 'IN_PROGRESS', 2);

-- Assign Tasks to John (Employee ID: 3)
INSERT INTO task_assignments (task_id, employee_id) VALUES 
(1, 3), (2, 3), (3, 3), (4, 3), (5, 3),
(6, 3), (7, 3), (8, 3), (9, 3), (10, 3);

-- Insert Work Logs for John
INSERT INTO task_logs (task_id, employee_id, description, time_spent, blockers, log_date) VALUES 
(1, 3, 'Implemented JWT token generation and validation logic. Created secure password hashing using BCrypt.', 4.5, 'Need to clarify token expiration policy with security team', '2026-01-25'),
(1, 3, 'Added refresh token mechanism and implemented logout functionality. Tested with Postman.', 3.0, '', '2026-01-26'),
(2, 3, 'Designed complete ER diagram with all entities and relationships. Got approval from team lead.', 5.0, '', '2026-01-20'),
(2, 3, 'Created SQL scripts for all tables with proper constraints and indexes. Tested on dev database.', 4.0, '', '2026-01-21'),
(5, 3, 'Set up Jenkins server and configured basic pipeline. Integrated with GitHub repository.', 6.0, 'Jenkins server had memory issues, resolved by increasing heap size', '2026-01-27'),
(7, 3, 'Analyzed slow queries using EXPLAIN. Added indexes on frequently queried columns.', 3.5, '', '2026-01-28'),
(7, 3, 'Implemented database connection pooling. Performance improved by 40%.', 2.5, '', '2026-01-29'),
(8, 3, 'Ran OWASP dependency check. Updated vulnerable libraries to latest versions.', 4.0, '', '2026-01-22'),
(8, 3, 'Implemented input validation and SQL injection prevention. Added CSRF tokens.', 5.5, '', '2026-01-23'),
(10, 3, 'Fixed navigation issue where clicking sidebar links was not showing content.', 2.0, 'JavaScript code was corrupted during auto-formatting', '2026-01-29');

-- Insert Notifications for John
INSERT INTO notifications (user_id, message, is_read) VALUES 
(3, 'New task assigned: Implement User Authentication', TRUE),
(3, 'Task deadline approaching: Setup CI/CD Pipeline (Due: Feb 12)', FALSE),
(3, 'Your work log for "Design Database Schema" has been approved', TRUE),
(3, 'Performance review scheduled for next week', FALSE),
(3, 'Team meeting tomorrow at 10 AM - Sprint Planning', FALSE);

-- Insert some tasks for other employees (for manager dashboard testing)
INSERT INTO tasks (title, description, priority, deadline, status, created_by) VALUES 
('Frontend Development', 'Build responsive UI components using React', 'HIGH', '2026-02-16', 'IN_PROGRESS', 2),
('Integration Testing', 'Perform end-to-end integration testing', 'MEDIUM', '2026-02-19', 'TO_DO', 2);

INSERT INTO task_assignments (task_id, employee_id) VALUES 
(11, 4), (12, 5);

-- Summary of Data:
-- - 1 Admin, 1 Manager, 3 Employees
-- - 10 tasks assigned to John (Employee ID: 3)
--   * 3 DONE tasks
--   * 4 IN_PROGRESS tasks  
--   * 3 TO_DO tasks
--   * 4 HIGH priority
--   * 4 MEDIUM priority
--   * 2 LOW priority
-- - 10 work logs for John showing detailed progress
-- - 5 notifications for John (2 unread)

-- This data will populate all sections of the employee dashboard:
-- ✓ Dashboard: Shows stats (10 total, 3 done, 4 in progress, 4 high priority)
-- ✓ My Tasks: Lists all 10 tasks with full details
-- ✓ Work Logs: Shows 10 work log entries
-- ✓ Performance: Charts will display task distribution and priority breakdown
