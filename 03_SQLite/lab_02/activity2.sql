---------------------------------------------------------------
-- PART B: Writing and Executing Your First Investigation Script
---------------------------------------------------------------
SELECT * -- Displays the first five records returned
FROM login_events
LIMIT 5;

SELECT COUNT(*) AS total_events --Counts the total number of login events

FROM login_events;
SELECT result, COUNT(*) AS total
FROM login_events

GROUP BY result; --Counts successful and failed login attempts separately