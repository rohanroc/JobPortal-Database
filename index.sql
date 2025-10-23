CREATE DATABASE job_portal;
USE job_portal;

-- Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    role ENUM('candidate', 'employer') DEFAULT 'candidate',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Companies Table
CREATE TABLE companies (
    company_id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    location VARCHAR(100),
    description TEXT,
    created_by INT,
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);

-- Jobs Table
CREATE TABLE jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    company_id INT,
    title VARCHAR(150),
    description TEXT,
    location VARCHAR(100),
    salary DECIMAL(10,2),
    job_type ENUM('full-time', 'part-time', 'internship', 'remote'),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

-- Resumes Table
CREATE TABLE resumes (
    resume_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    resume_link VARCHAR(255),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Applications Table
CREATE TABLE applications (
    application_id INT AUTO_INCREMENT PRIMARY KEY,
    job_id INT,
    user_id INT,
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('applied', 'reviewed', 'shortlisted', 'rejected', 'hired') DEFAULT 'applied',
    FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- Insert Users
INSERT INTO users (name, email, password, role) VALUES
('Arijit Saha', 'arijit@gmail.com', '12345', 'candidate'),
('Tech HR', 'hr@techcorp.com', 'securepass', 'employer');

-- Insert Company
INSERT INTO companies (company_name, location, description, created_by) VALUES
('OCI Pvt Ltd', 'Kolkata', 'A software development company', 2);

-- Insert Jobs
INSERT INTO jobs (company_id, title, description, location, salary, job_type) VALUES
(1, 'Frontend Developer', 'React Developer with 1+ year experience', 'Remote', 450000.00, 'full-time'),
(1, 'Backend Developer', 'Node.js Developer with MySQL knowledge', 'Kolkata', 500000.00, 'full-time');

-- Insert Resume
INSERT INTO resumes (user_id, resume_link) VALUES
(1, 'https://drive.google.com/resume/arijit');

-- Insert Application
INSERT INTO applications (job_id, user_id, status) VALUES
(1, 1, 'applied');

