# EduTrack Data Audit — Analysis Report

## Scope and run status

The complete Q1–Q12 audit was run in Supabase. The results below are from that completed run. Q1–Q5 describe the original imported data before corrections; Q6–Q8 record the changes; Q9–Q12 were run after those changes. The setup SQL provided in the project instructions creates and seeds all three tables with 10 students, 7 courses, and 17 initial enrollments. The SQL text was supplied in the conversation, although the separate `edutrack.sql` file is not in the workspace.

**Setup caution:** the supplied setup SQL starts with `DROP TABLE IF EXISTS` for `enrollments`, `students`, and `courses`, then recreates and repopulates them. Running it against a project with existing data will delete those tables and their data. Use a fresh/test project or take a backup first. The audit corrections themselves were limited to `enrollments`.

## Q1 — Enrollments in 'Intro to Python'

Baseline Supabase result: **5 enrollments**.

- Emily Watson — emily.watson@student.edutrack.com — 85%
- Klaus Weber — klaus.weber@student.edutrack.com — 92%
- Marco Rossi — marco.rossi@student.edutrack.com — 88%
- James Miller — james.miller@test.com — 30%
- Priya Sharma — priya.sharma@student.edutrack.com — 55%

A later Q1 query shared in conversation returned 4 rows: Emily (85%), Klaus (92%), Marco (88%), and Priya (55%). James's row is absent because that output was from the post-Q8 state, after his test-account enrollment was removed. Thus, 5 is the baseline result; 4 is the later result.

## Q2 — Potential dropouts (completion below 10%)

Supabase result: **2 enrollments**. The condition is strictly less than 10%.

- ID 5 — Lucia Fernandes — Web Design Basics — 5%
- ID 6 — Lucia Fernandes — Digital Marketing 101 — 3%

These are potential dropout indicators, not confirmation that the students dropped out.

## Q3 — Enrollments with NULL instructor

Supabase result before Q7: **2 enrollments**.

- ID 10 — Yuki Nakamura — UI/UX Fundamentals
- ID 11 — Pierre Dubois — UI/UX Fundamentals

## Q4 — Five highest completion percentages among enrollments not yet passed

Supabase result: **5 rows**, ordered by completion percentage, highest first.

- Priya Sharma — Intro to Python — 55%
- Yuki Nakamura — Data Analysis with SQL — 45%
- Emily Watson — Advanced Python — 40%
- James Miller — Intro to Python — 30%
- Pierre Dubois — Data Analysis with SQL — 20%

## Q5 — Enrollments on or after 2024-07-01

Supabase result before corrections: **9 enrollments**, newest first.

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

The Q6 values match the missing-record instructions in the supplied setup SQL. Supabase result: **1 enrollment inserted and verified**.

- ID 18 — Lucia Fernandes — Advanced Python
- Email: lucia.fernandes@student.edutrack.com
- Enrollment date: 2025-04-01
- Completion: 0%; passed: false
- Monthly fee: $69.99
- Instructor: Carlos Vega

## Q7 — Fill missing instructors

Supabase result: **2 rows updated**. IDs 10 and 11 had NULL instructors; both were assigned `pending assignment`. This is a placeholder, not a named instructor assignment.

## Q8 — Remove test-account enrollments

Supabase preview and DELETE result: **2 test-account enrollments removed**.

- ID 13 — James Miller — Intro to Python — james.miller@test.com
- ID 14 — Alex Chen — Web Design Basics — alex.chen@test.com

The deletion targeted enrollments with `@test.com` email addresses. These were the two matching rows in the audited data.

## Q9 — Enrollment count by category

Supabase result after Q6–Q8:

- Data: 3
- Design: 4
- Marketing: 2
- Programming: 7
- **Total: 16 enrollments**

## Q10 — Average completion by course

Supabase result after Q6–Q8, rounded to two decimal places, lowest first:

- UI/UX Fundamentals: 0.00%
- Web Design Basics: 32.50%
- Digital Marketing 101: 36.50%
- Advanced Python: 45.00%
- Data Analysis with SQL: 47.67%
- Intro to Python: 80.00%

The lowest average is UI/UX Fundamentals. This is a course-level measure (not a category-level average) and is based on two enrollments.

## Q11 — Courses with more than 3 enrollments

Supabase result after Q6–Q8:

- Intro to Python: 4 enrollments

Only Intro to Python qualifies for the `HAVING COUNT(*) > 3` condition.

## Q12 — Total revenue by category

Supabase result after Q6–Q8, rounded to cents, highest first:

- Programming: $409.93
- Data: $179.97
- Design: $169.96
- Marketing: $59.98

Programming had the highest total revenue.

## Overall findings

The audit identified two low-progress enrollments, corrected two missing instructor values with a placeholder, removed two imported test-account enrollments, and added one missing Lucia Fernandes enrollment. After the changes, 16 enrollments remained. Programming led category revenue at $409.93. UI/UX Fundamentals had the lowest course-level average completion at 0%, based on two enrollments.
