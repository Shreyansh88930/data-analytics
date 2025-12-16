/* =========================================================
   FILE: funnel.sql

   PURPOSE:
   - Build the 4-step product funnel
   - Calculate user counts at each step
   - Calculate conversion rates between steps
   - Identify where the biggest drop-offs occur

========================================================= */


-- ---------------------------------------------------------
-- QUERY 1: USER COUNT AT EACH FUNNEL STEP
-- ---------------------------------------------------------
-- Step 1: Signed up users (all users)
-- Step 2: Users who viewed a feature
-- Step 3: Users who returned within 7 days of signup
-- Step 4: Users who upgraded to paid
-- ---------------------------------------------------------

WITH
signed_up AS (
    SELECT COUNT(DISTINCT user_id) AS users
    FROM users
),

viewed_feature AS (
    SELECT COUNT(DISTINCT user_id) AS users
    FROM events
    WHERE event_name = 'viewed_feature'
),

returned_7_days AS (
    SELECT COUNT(DISTINCT e.user_id) AS users
    FROM events e
    JOIN users u ON e.user_id = u.user_id
    WHERE e.event_time <= u.signup_date + INTERVAL '7 days'
),

upgraded AS (
    SELECT COUNT(DISTINCT user_id) AS users
    FROM payments
)

SELECT
    s.users AS signed_up,
    v.users AS viewed_feature,
    r.users AS returned_within_7_days,
    u.users AS upgraded
FROM signed_up s
CROSS JOIN viewed_feature v
CROSS JOIN returned_7_days r
CROSS JOIN upgraded u;


-- ---------------------------------------------------------
-- QUERY 2: CONVERSION RATES + DROP-OFFS BETWEEN STEPS
-- ---------------------------------------------------------
-- Calculates:
-- - Conversion rate between each funnel step
-- - Absolute drop-off count at each stage
-- ---------------------------------------------------------

WITH funnel AS (
    SELECT
        (SELECT COUNT(DISTINCT user_id) FROM users) AS signed_up,
        (SELECT COUNT(DISTINCT user_id)
         FROM events WHERE event_name = 'viewed_feature') AS viewed_feature,
        (SELECT COUNT(DISTINCT e.user_id)
         FROM events e
         JOIN users u ON e.user_id = u.user_id
         WHERE e.event_time <= u.signup_date + INTERVAL '7 days') AS returned_7_days,
        (SELECT COUNT(DISTINCT user_id) FROM payments) AS upgraded
)

SELECT
    signed_up,
    viewed_feature,
    returned_7_days,
    upgraded,

    -- Conversion rates
    viewed_feature * 1.0 / signed_up AS signup_to_feature_rate,
    returned_7_days * 1.0 / viewed_feature AS feature_to_return_rate,
    upgraded * 1.0 / returned_7_days AS return_to_upgrade_rate,

    -- Drop-offs (absolute numbers)
    signed_up - viewed_feature AS drop_after_signup,
    viewed_feature - returned_7_days AS drop_after_feature,
    returned_7_days - upgraded AS drop_before_upgrade
FROM funnel;
