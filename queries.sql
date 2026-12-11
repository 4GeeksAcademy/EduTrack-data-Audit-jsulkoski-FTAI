-- EduTrack Data Audit
-- This audit was already run in Supabase. Q1-Q5 were run against the original
-- imported data before changes; Q6-Q8 changed enrollments; Q9-Q12 were run
-- after those changes. Re-running Q1-Q5 on the current table will not reproduce
-- the baseline. Q6-Q8 are mutations; review previews before executing them.

-- Q1: Enrollments in Intro to Python.
SELECT student_name, student_email, completion_percentage
FROM enrollments
WHERE course_title = 'Intro to Python'
ORDER BY id;

-- Q2: Potential dropouts (completion below 10%).
SELECT id, student_name, course_title, completion_percentage
FROM enrollments
WHERE completion_percentage < 10
ORDER BY id;

-- Q3: Enrollments with no instructor assigned.
SELECT id, student_name, course_title, instructor
FROM enrollments
WHERE instructor IS NULL
ORDER BY id;

-- Q4: Five unpassed enrollments with the highest completion percentages.
SELECT student_name, course_title, completion_percentage
FROM enrollments
WHERE passed = FALSE
ORDER BY completion_percentage DESC, id
LIMIT 5;

-- Q5: Enrollments on or after 2024-07-01, newest first.
SELECT id, student_name, course_title, enrollment_date
FROM enrollments
WHERE enrollment_date >= '2024-07-01'
ORDER BY enrollment_date DESC;

-- Q6: Add the missing enrollment for Lucia Fernandes in Advanced Python.
-- This INSERT is safe to rerun: an existing ID 18 is left unchanged.
-- RETURNING shows whether this execution inserted a row; verify ID 18 below
-- even when a rerun returns no inserted row.
INSERT INTO enrollments (
    id, student_id, student_name, student_email, course_id,
    course_title, category, enrollment_date, completion_percentage,
    passed, monthly_fee_paid, instructor
) VALUES (
    18, 3, 'Lucia Fernandes',
    'lucia.fernandes@student.edutrack.com',
    5, 'Advanced Python', 'Programming', '2025-04-01',
    0, FALSE, 69.99, 'Carlos Vega'
)
ON CONFLICT (id) DO NOTHING
RETURNING id, student_name, course_title;

-- Verify Q6 (read-only).
SELECT id, student_name, course_title, enrollment_date
FROM enrollments
WHERE id = 18;

-- Q7: Preview the exact rows to be updated.
SELECT id, student_name, course_title, instructor
FROM enrollments
WHERE instructor IS NULL
ORDER BY id;

-- Q7: Assign the requested default to every enrollment with a NULL instructor.
UPDATE enrollments
SET instructor = 'pending assignment'
WHERE instructor IS NULL
RETURNING id, student_name, course_title, instructor;

-- Verify Q7 (read-only).
SELECT id, student_name, course_title, instructor
FROM enrollments
WHERE instructor = 'pending assignment'
ORDER BY id;

-- Q8: Preview all test-account enrollments before deleting them.
SELECT id, student_name, student_email, course_title
FROM enrollments
WHERE student_email LIKE '%@test.com'
ORDER BY id;

-- Q8: Delete all enrollments tied to the imported @test.com accounts.
-- Review the preview above before running this DELETE.
DELETE FROM enrollments
WHERE student_email LIKE '%@test.com'
RETURNING id, student_name, student_email, course_title;

-- Q9: Enrollment count by category (run after Q6-Q8).
SELECT category, COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY category
ORDER BY category;

-- Q10: Average completion by course, lowest first (run after Q6-Q8).
SELECT course_title, ROUND(AVG(completion_percentage), 2) AS average_completion
FROM enrollments
GROUP BY course_title
ORDER BY average_completion ASC, course_title;

-- Q11: Courses with more than three enrollments (run after Q6-Q8).
SELECT course_title, COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY course_title
HAVING COUNT(*) > 3
ORDER BY enrollment_count DESC, course_title;

-- Q12: Total revenue by category, highest first (run after Q6-Q8).
SELECT category, ROUND(SUM(monthly_fee_paid), 2) AS total_revenue
FROM enrollments
GROUP BY category
ORDER BY total_revenue DESC, category;
