# EduTrack Data Audit — Analysis Report

## Database setup

The provided SQL setup script was run in Supabase. The initial `enrollments` count was 17. Q6 was inserted and verified, making 18 rows before the Q8 test-account deletion. The audit works only on `enrollments`; `students` and `courses` were not modified.

## Q1 — Enrollments in 'Intro to Python'

Result: 5 enrollments.

- Emily Watson — emily.watson@student.edutrack.com — 85%
- Klaus Weber — klaus.weber@student.edutrack.com — 92%
- Marco Rossi — marco.rossi@student.edutrack.com — 88%
- James Miller — james.miller@test.com — 30%
- Priya Sharma — priya.sharma@student.edutrack.com — 55%

These are the five Q1 rows returned in Supabase and shared in chat.

## Q2 — Potential dropouts (completion below 10%)

Expected result from the supplied source data: 2 enrollments.

- ID 5 — Lucia Fernandes — Web Design Basics — 5%
- ID 6 — Lucia Fernandes — Digital Marketing 101 — 3%

The condition is strictly less than 10%; a 10% completion is not included.

## Q3 — Enrollments with NULL instructor

Expected result before Q7: 2 rows.

- ID 10 — Yuki Nakamura — UI/UX Fundamentals
- ID 11 — Pierre Dubois — UI/UX Fundamentals

## Q4 — Five highest completion percentages among enrollments not yet passed

Expected result: the five highest completion values among unpassed enrollments, ordered highest to lowest.

- Priya Sharma — Intro to Python — 55%
- Yuki Nakamura — Data Analysis with SQL — 45%
- Emily Watson — Advanced Python — 40%
- James Miller — Intro to Python — 30%
- Pierre Dubois — Data Analysis with SQL — 20%

## Q5 — Enrollments on or after 2024-07-01

Expected result before making corrections: 9 enrollments, newest first.

- 2025-03-05 — Emily Watson — Advanced Python (ID 17)
- 2025-02-20 — Pierre Dubois — Data Analysis with SQL (ID 16)
- 2025-01-10 — Priya Sharma — Intro to Python (ID 15)
- 2024-12-01 — Priya Sharma — Digital Marketing 101 (ID 12)
- 2024-11-05 — Pierre Dubois — UI/UX Fundamentals (ID 11)
- 2024-10-11 — Yuki Nakamura — UI/UX Fundamentals (ID 10)
- 2024-09-03 — Yuki Nakamura — Data Analysis with SQL (ID 9)
- 2024-08-09 — Marco Rossi — Intro to Python (ID 8)
- 2024-07-01 — Lucia Fernandes — Digital Marketing 101 (ID 6)

## Q6 — Add the missing enrollment

Result: Successfully inserted and verified enrollment ID 18: Lucia Fernandes, Advanced Python, enrollment date 2025-04-01, completion 0%, not passed, monthly fee 69.99, instructor Carlos Vega.

## Q7 — Fill missing instructors

Result: 2 rows (IDs 10 and 11) had NULL instructors. The Q7 UPDATE ran successfully and assigned `pending assignment` to those rows.

## Q8 — Remove test-account enrollments

Expected preview before deletion: 2 enrollments match the `@test.com` condition.

- ID 13 — James Miller — Intro to Python — james.miller@test.com
- ID 14 — Alex Chen — Web Design Basics — alex.chen@test.com

Result: The DELETE targeting test accounts ID 13 and ID 14 ran successfully. The follow-up query returned only Yuki Nakamura (ID 10) and Pierre Dubois (ID 11) among IDs 10, 11, 13, and 14, confirming the two test-account rows are gone. Confirm the instructor column for IDs 10 and 11 shows `pending assignment`.

## Q9 — Enrollment count by category

Result from Supabase after Q6–Q8:

- Data: 3
- Design: 4
- Marketing: 2
- Programming: 7

Total: 16 enrollments.

## Q10 — Average completion by course

Result from Supabase after Q6–Q8, rounded to two decimal places, lowest first:

- UI/UX Fundamentals: 0.00%
- Web Design Basics: 32.50%
- Digital Marketing 101: 36.50%
- Advanced Python: 45.00%
- Data Analysis with SQL: 47.67%
- Intro to Python: 80.00%

These are the averages returned by Supabase.

## Q11 — Courses with more than 3 enrollments

Result from Supabase after Q6–Q8:

- Intro to Python: 4 enrollments

Only Intro to Python qualifies for `HAVING COUNT(*) > 3`.

## Q12 — Total revenue by category

Result from Supabase after Q6–Q8, rounded to cents, highest first:

- Programming: $409.93
- Data: $179.97
- Design: $169.96
- Marketing: $59.98

These are the totals returned by Supabase.

## Summary

The source data has two enrollments below 10% progress, both belonging to Lucia Fernandes. Two UI/UX enrollments have missing instructors; those should be labeled `pending assignment`. Two imported `@test.com` enrollments should be removed. The missing Lucia Fernandes enrollment was inserted and verified. After Q7 and Q8 are run, the expected remaining enrollment count is 16. Programming has the highest collected revenue ($409.93). UI/UX Fundamentals has the lowest average completion (0%), though its two enrollments are a small sample.
