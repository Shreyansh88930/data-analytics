/* =========================================================
   FILE: conversion_signals.sql

   PURPOSE:
   - Compare behavior of upgraded vs non-upgraded users
   - Identify early signals correlated with conversion

========================================================= */


-- ---------------------------------------------------------
-- QUERY: USER BEHAVIOR METRICS + UPGRADE LABEL
-- ---------------------------------------------------------
-- Metrics calculated:
-- - Total events per user
-- - Distinct event types
-- - Active days
-- - Active span (first → last event)
-- - Time to first feature usage
-- - Time to upgrade (if applicable)
-- ---------------------------------------------------------

WITH user_behavior AS (
    SELECT
        e.user_id,
        COUNT(*) AS total_events,
        COUNT(DISTINCT e.event_name) AS distinct_events,
        COUNT(DISTINCT DATE(e.event_time)) AS active_days,
        MIN(e.event_time) AS first_event_time,
        MAX(e.event_time) AS last_event_time
    FROM events e
    GROUP BY e.user_id
),

feature_time AS (
    SELECT
        e.user_id,
        MIN(e.event_time) AS first_feature_time
    FROM events e
    WHERE e.event_name = 'viewed_feature'
    GROUP BY e.user_id
)

SELECT
    u.user_id,
    ub.total_events,
    ub.distinct_events,
    ub.active_days,
    (ub.last_event_time - ub.first_event_time) AS active_span,
    (ft.first_feature_time - u.signup_date) AS time_to_first_feature,
    (p.payment_date - u.signup_date) AS time_to_upgrade,
    CASE
        WHEN p.user_id IS NOT NULL THEN 1
        ELSE 0
    END AS upgraded
FROM users u
LEFT JOIN user_behavior ub ON u.user_id = ub.user_id
LEFT JOIN feature_time ft ON u.user_id = ft.user_id
LEFT JOIN payments p ON u.user_id = p.user_id;
