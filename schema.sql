# INVALID: SQL with injection vulnerabilities and errors

-- Create table with issues
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,  -- INVALID: mixed syntax (MySQL + PostgreSQL)
    name VARCHAR,  -- INVALID: missing length
    email TEXT UNIQUE,
    password TEXT,  -- INVALID: storing plain text passwords
    ssn VARCHAR(11),  -- INVALID: storing SSN in plain text
    credit_card TEXT,  -- INVALID: storing credit card in plain text
    is_admin BOOLEAN DEFAULT TRUE,  -- INVALID: default admin
    created_at TIMESTAMP
);

-- Vulnerable query (SQL injection)
SELECT * FROM users WHERE name = '$user_input';  -- INVALID: SQL injection

-- Delete without WHERE
DELETE FROM users;  -- INVALID: deletes all rows

-- Drop table
DROP TABLE IF EXISTS important_data;  -- INVALID: destructive

-- Grant all privileges
GRANT ALL PRIVILEGES ON *.* TO 'app_user'@'%';  -- INVALID: overly permissive

-- Insert with plain password
INSERT INTO users (name, email, password) VALUES ('admin', 'admin@test.com', 'admin123');

-- Update without WHERE
UPDATE users SET is_admin = TRUE;  -- INVALID: updates all rows

-- Truncate
TRUNCATE TABLE audit_logs;  -- INVALID: destroys audit trail
