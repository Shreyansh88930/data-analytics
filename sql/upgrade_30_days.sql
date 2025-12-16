/* =========================================================
   FILE: upgrade_30_days.sql

   PURPOSE:
   - Calculate how many users upgraded within 30 days of signup
   - Compute upgrade rate within 30 days

========================================================= */


-- ---------------------------------------------------------
-- QUERY: UPGRADE WITHIN 30 DAYS OF SIGNUP
-- ---------------------------------------------------------
-- Logic:
-- 1. Compute days between signup and payment
-- 2. Filter upgrades within 30 days
-- 3. Divide by total signed-up users
-- ---------------------------------------------------------

WITH upgrade_timing AS (
    SELECT
        p.user_id,
        (p.payment_date - u.signup_date) AS days_to_upgrade
    FROM payments p
    JOIN users u ON p.user_id = u.user_id
),

upgraded_30_days AS (
    SELECT COUNT(DISTINCT user_id) AS users
    FROM upgrade_timing
    WHERE days_to_upgrade <= 30
),

total_users AS (
    SELECT COUNT(DISTINCT user_id) AS users
    FROM users
)

SELECT
    u.users AS upgraded_within_30_days,
    t.users AS total_users,
    u.users * 1.0 / t.users AS upgrade_rate_30_days
FROM upgraded_30_days u
CROSS JOIN total_users t;
