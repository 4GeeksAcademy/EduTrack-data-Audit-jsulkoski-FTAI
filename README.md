# EduTrack Data Audit

This project audits the `enrollments` table with 12 SQL tasks. See [`queries.sql`](queries.sql) for the queries and [`analysis_report.md`](analysis_report.md) for the Supabase results and findings.

## Run order

1. Run Q1–Q5 against the original imported dataset. These are baseline checks and should run before changing data.
2. Review the preview SELECTs, then run Q6–Q8 in order. These statements insert, update, and delete enrollment rows. Save the `RETURNING` output and verification SELECT results.
3. Run Q9–Q12 after the changes.

The completed audit was run in Supabase. The report distinguishes baseline results (Q1–Q5) from post-correction results (Q9–Q12). If Q6–Q8 have already been applied, rerunning Q1–Q5 on the current table will not reproduce the original baseline; use a pre-change snapshot to do so.

**Caution:** the supplied `edutrack.sql` setup script begins by dropping `enrollments`, `students`, and `courses`. Do not rerun it on a database with data you need to keep; use a fresh/test project or back up first.
