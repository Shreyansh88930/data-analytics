/* =========================================================
   FILE: retention.sql

   PURPOSE:
   - Calculate weekly retention of users after signup
   - Measure how many users are active in Week 0, 1, 2, 3...

========================================================= */


-- ---------------------------------------------------------
-- QUERY: WEEKLY RETENTION COHORT ANALYSIS
-- ---------------------------------------------------------
-- Logic:
-- 1. Calculate week number since signup for each event
-- 2. Count distinct active users per week
-- 3. Divide by total signed-up users to get retention %
-- ---------------------------------------------------------

WITH activity AS (
    SELECT
        u.user_id,
        FLOOR(EXTRACT(EPOCH FROM (e.event_time - u.signup_date)) / 604800) AS week_number
    FROM users u
    JOIN events e ON u.user_id = e.user_id
),

cohort_size AS (
    SELECT COUNT(DISTINCT user_id) AS total_users
    FROM users
)

SELECT
    week_number,
    COUNT(DISTINCT user_id) AS active_users,
    COUNT(DISTINCT user_id) * 1.0 /
        (SELECT total_users FROM cohort_size) AS retention_rate
FROM activity
WHERE week_number >= 0
GROUP BY week_number
ORDER BY week_number;
