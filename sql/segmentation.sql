/* =========================================================
   FILE: segmentation.sql

   PURPOSE:
   - Analyze funnel performance across user segments
   - Compare conversion rates by country, device, source

========================================================= */


-- ---------------------------------------------------------
-- QUERY: FUNNEL SEGMENTATION BY COUNTRY, DEVICE, SOURCE
-- ---------------------------------------------------------
-- Logic:
-- 1. Join users with events and payments
-- 2. Build funnel metrics per segment
-- 3. Compute signup → upgrade conversion rate
-- ---------------------------------------------------------

SELECT
    u.country,
    u.device,
    u.source,

    COUNT(DISTINCT u.user_id) AS signed_up,
    COUNT(DISTINCT vf.user_id) AS viewed_feature,
    COUNT(DISTINCT r.user_id) AS returned_7_days,
    COUNT(DISTINCT p.user_id) AS upgraded,

    COUNT(DISTINCT p.user_id) * 1.0 /
        COUNT(DISTINCT u.user_id) AS signup_to_upgrade_rate
FROM users u
LEFT JOIN (
    SELECT DISTINCT user_id
    FROM events
    WHERE event_name = 'viewed_feature'
) vf ON u.user_id = vf.user_id
LEFT JOIN (
    SELECT DISTINCT e.user_id
    FROM events e
    JOIN users u2 ON e.user_id = u2.user_id
    WHERE e.event_time <= u2.signup_date + INTERVAL '7 days'
) r ON u.user_id = r.user_id
LEFT JOIN payments p ON u.user_id = p.user_id
GROUP BY u.country, u.device, u.source
ORDER BY signup_to_upgrade_rate DESC;
