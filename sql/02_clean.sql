-- 02_clean.sql: combine both raw tables into one clean table.
-- Company names are left out on purpose: this project is about patterns.
CREATE TABLE breaches_clean AS
SELECT
    report_status,
    COALESCE(NULLIF(state, ''), 'Unknown')       AS state,
    COALESCE(NULLIF(entity_type, ''), 'Unknown') AS entity_type,
    NULLIF(individuals_affected, '')::integer    AS people_affected,
    TO_DATE(submission_date, 'MM/DD/YYYY')       AS report_date,
    CASE
        WHEN breach_type LIKE '%,%' THEN 'Multiple types'
        ELSE COALESCE(NULLIF(breach_type, ''), 'Unknown')
    END AS breach_type,
    CASE
        WHEN breach_location LIKE '%,%' THEN 'Multiple locations'
        ELSE COALESCE(NULLIF(breach_location, ''), 'Unknown')
    END AS breach_location
FROM (
    SELECT 'Current' AS report_status, * FROM raw_current
    UNION ALL
    SELECT 'Archived' AS report_status, * FROM raw_archive
) AS all_reports;
