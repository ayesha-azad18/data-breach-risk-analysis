-- 03_summary.sql: answer the project questions from breaches_clean.

-- 1. How do breaches happen, and which kinds affect the most people? (all years)
--    The median is the "typical" breach. Giant breaches barely move it.
SELECT breach_type,
       COUNT(*) AS reports,
       SUM(people_affected) AS total_people,
       ROUND(AVG(people_affected)) AS average_people,
       ROUND((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY people_affected))::numeric) AS median_people
FROM breaches_clean
GROUP BY breach_type
ORDER BY reports DESC;

-- 2. How has this changed over time? (2009 and 2026 are partial years)
SELECT EXTRACT(YEAR FROM report_date) AS report_year,
       COUNT(*) AS reports,
       COUNT(*) FILTER (WHERE breach_type = 'Hacking/IT Incident') AS hacking_reports,
       COUNT(*) FILTER (WHERE breach_type IN ('Theft', 'Loss')) AS theft_loss_reports,
       SUM(people_affected) AS total_people
FROM breaches_clean
GROUP BY report_year
ORDER BY report_year;

-- 3. How much do a few giant breaches skew the total?
SELECT SUM(people_affected) AS total_people,
       ROUND(100.0 * SUM(people_affected) FILTER (WHERE size_rank = 1)
             / SUM(people_affected), 1) AS pct_from_largest,
       ROUND(100.0 * SUM(people_affected) FILTER (WHERE size_rank <= 10)
             / SUM(people_affected), 1) AS pct_from_top_10
FROM (
    SELECT people_affected,
           ROW_NUMBER() OVER (ORDER BY people_affected DESC NULLS LAST) AS size_rank
    FROM breaches_clean
) AS ranked;

-- 4. Risk score inputs: 2022 onward, because "fix first" should reflect recent risk.
--    risk_score = how often (reports) x how many people (median)
--    Groups with fewer than 30 reports are left out: too few for a stable median.
SELECT breach_type,
       breach_location,
       COUNT(*) AS reports,
       ROUND((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY people_affected))::numeric) AS median_people,
       ROUND(AVG(people_affected)) AS average_people,
       COUNT(*) * ROUND((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY people_affected))::numeric) AS risk_score
FROM breaches_clean
WHERE report_date >= DATE '2022-01-01'
GROUP BY breach_type, breach_location
HAVING COUNT(*) >= 30
ORDER BY risk_score DESC;
