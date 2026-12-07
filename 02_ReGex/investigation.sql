-- investigation.sql
-- NOT security_events_working.db used provided security_events.db

---------------------------------------------------------------
-- PART C: Investigating Failed Login Attempts
---------------------------------------------------------------

-- C1. Which accounts experienced failed login attempts?
SELECT DISTINCT username              -- lists each username once
FROM login_events
WHERE result = 'Failed'               -- keep only failed attempts
ORDER BY username;                    -- in alphabet order

-- C2. How many failed attempts are associated with each account?
SELECT username,
       COUNT(*) AS failed_attempts    -- count the rows in each username grp
FROM login_events
WHERE result = 'Failed'               -- only count failures
GROUP BY username                     -- one row per account
ORDER BY failed_attempts DESC;        -- most failures first

-- C3. Which account has the highest number of failed attempts?
SELECT username,
       COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY username
ORDER BY failed_attempts DESC         -- sort highest to lowest
LIMIT 1;                              -- keep only the top account

-- C4a. Are failures concentrated around particular source IP addresses?
SELECT source_ip,
       COUNT(*) AS failed_attempts,
       COUNT(DISTINCT username) AS accounts_targeted  -- how many diff accounts each IP hit
FROM login_events
WHERE result = 'Failed'
GROUP BY source_ip                    -- one row per IP address
ORDER BY failed_attempts DESC;

-- C4b. Are failures concentrated on particular devices?
SELECT device_name,
       COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY device_name                  -- one row per device name
ORDER BY failed_attempts DESC;

-- C4c. Are failures concentrated at particular times ?
SELECT substr(login_time, 1, 13) AS hour_bucket,  -- 'YYYY-MM-DD HH' = date + hour only
       COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY hour_bucket                  -- one row per hour of each day
ORDER BY hour_bucket;                 -- in order

-- C4d. Full detail of every failed attempt, in time order,
SELECT event_id, login_time, username, source_ip, device_name
FROM login_events
WHERE result = 'Failed'
ORDER BY login_time;                  -- in order

---------------------------------------------------------------
-- PART D: Investigating a Possible Account Compromise
---------------------------------------------------------------

-- D1. Accounts that have both failed and successful logins.
SELECT username,
       SUM(result = 'Failed')  AS failed_count,   -- comparison is 1 & 0, so SUM counts matches
       SUM(result = 'Success') AS success_count
FROM login_events
GROUP BY username
HAVING failed_count > 0               -- filter groups
   AND success_count > 0
ORDER BY failed_count DESC;

-- D2. Examine the login events for an account that experienced repeated failures.
--     oldest to newest
SELECT event_id, login_time, result, source_ip, device_name
FROM login_events
WHERE username = 'daniel'             -- focus on one account daniel
ORDER BY login_time;                  -- in order

-- D3. Determine whether a successful login occurred after those failures.
SELECT event_id, login_time, result, source_ip, device_name
FROM login_events
WHERE username = 'daniel'
  AND login_time BETWEEN '2026-10-05 10:00:00' AND '2026-10-05 10:30:00'  -- 30-min window
ORDER BY login_time;

-- D4. Compare daniel's "normal" IP/device usage against the unusual one.
SELECT source_ip,
       device_name,
       result,
       COUNT(*) AS events,
       MIN(login_time) AS first_seen,  -- earliest event for this
       MAX(login_time) AS last_seen    -- latest event for this
FROM login_events
WHERE username = 'daniel'
GROUP BY source_ip, device_name, result  -- one row per IP + device + result
ORDER BY source_ip, device_name, result;

-- D5. Identify any activity that appears unusual or inconsistent.
SELECT event_id, login_time, username, source_ip, result, device_name
FROM login_events
WHERE source_ip NOT LIKE '192.0.2.%'  -- exclude the range used by normal day-to-day logins
ORDER BY login_time;

-- D5b. Timeline for morgan to compare with daniel.
SELECT event_id, login_time, result, source_ip, device_name
FROM login_events
WHERE username = 'morgan'
ORDER BY login_time;