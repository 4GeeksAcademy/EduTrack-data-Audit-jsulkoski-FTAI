-- EduTrack Data Audit
-- Run Q1-Q5 against the imported data, then Q6, Q7, and Q8 in order.
-- Q6-Q8 change data. Q6 is safe to rerun; review rows before Q7/Q8.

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
ON CONFLICT (id) DO NOTHING;

-- Verify Q6 (read-only).
SELECT id, student_name, course_title, enrollment_date
FROM enrollments
WHERE id = 18;

-- Q7: Preview the exact rows to be updated.
SELECT id, student_name, course_title, instructor
FROM enrollments
WHERE instructor IS NULL
ORDER BY id;

-- Q7: Assign the requested default to the identified NULL-instructor rows.
-- This only changes the two NULL-instructor rows identified in the preview.
UPDATE enrollments
SET instructor = 'pending assignment'
WHERE instructor IS NULL
    AND id IN (10, 11);

-- Verify Q7 (read-only).
SELECT id, student_name, course_title, instructor
FROM enrollments
WHERE instructor = 'pending assignment'
ORDER BY id;

-- Q8: Preview the test-account enrollments before deleting them.
SELECT id, student_name, student_email, course_title
FROM enrollments
WHERE student_email LIKE '%@test.com'
    AND id IN (13, 14)
ORDER BY id;

-- Q8: Delete only the two test-account enrollments identified in the preview.
-- Re-running after success is safe; no other enrollments match these IDs.
DELETE FROM enrollments
WHERE student_email LIKE '%@test.com'
    AND id IN (13, 14);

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
