-- List all jobs with company names
SELECT j.title, c.company_name, j.location, j.salary
FROM jobs j
JOIN companies c ON j.company_id = c.company_id;

--  Show all applications of a specific candidate
SELECT a.application_id, j.title, a.status, a.applied_at
FROM applications a
JOIN jobs j ON a.job_id = j.job_id
WHERE a.user_id = 1;

-- Show all candidates who applied for a specific job
SELECT u.name, u.email, a.status
FROM applications a
JOIN users u ON a.user_id = u.user_id
WHERE a.job_id = 1;

--  Count how many jobs each company has posted
SELECT c.company_name, COUNT(j.job_id) AS total_jobs
FROM companies c
LEFT JOIN jobs j ON c.company_id = j.company_id
GROUP BY c.company_name;

--  Update application status
UPDATE applications
SET status = 'shortlisted'
WHERE application_id = 1;
