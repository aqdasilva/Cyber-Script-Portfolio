Notes and scripts for ReGex Labs
Security Events Investigation Lab

This lab has two parts:

Setup script (.bat): a Windows batch file that collects the lab's text files into one folder on the Desktop and prints what is in them.
investigation.sql: SQL queries run against security_events.db to look into failed logins and a possible account compromise.
Tools Used
Windows Command Prompt / batch scripting: to automate the file setup
PowerShell: called from the batch file to find the correct Desktop path
SQLite: the database engine for security_events.db
SQL: to filter, group, count and sort the login_events table
Part 1: File Setup Script
What it does
Finds the Desktop path. It runs a short PowerShell command ([Environment]::GetFolderPath('Desktop')) and saves the result in the variable DESK. This finds the real Desktop even when OneDrive has moved it, which a hard-coded path like C:\Users\<name>\Desktop would miss.
Creates a regex folder on the Desktop.
Moves three files from the Downloads folder into regex:
animals.txt
codes.txt
jokes.txt
Lists the folder with dir to confirm the files arrived.
Prints each file to the screen with type so the contents can be checked.
How to run
Download animals.txt, codes.txt and jokes.txt into your Downloads folder.
Double-click the .bat file, or run it from Command Prompt.
Commands used
Command	Purpose
@echo off	Hides the commands themselves so only the output shows
for /f ... powershell ...	Runs PowerShell and stores its output in a variable
cd /d	Changes to the Desktop, switching drives if needed
mkdir	Creates the regex folder
move	Moves each file from Downloads into the new folder
dir	Lists the folder's contents
type	Prints a text file to the screen
Part 2: SQL Investigation (investigation.sql)

Database: security_events.db (the original database provided for the lab, not security_events_working.db)
Table: login_events, with columns event_id, login_time, username, source_ip, device_name and result ('Success' or 'Failed')

Part C: Investigating Failed Login Attempts
Query	Question answered	How
C1	Which accounts had failed logins?	SELECT DISTINCT with WHERE result = 'Failed'
C2	How many failures per account?	COUNT(*) with GROUP BY username
C3	Which account failed the most?	Same as C2, with ORDER BY ... DESC LIMIT 1
C4a	Do failures come from particular IPs?	Groups by source_ip. COUNT(DISTINCT username) shows how many accounts each IP targeted
C4b	Do failures cluster on particular devices?	Groups by device_name
C4c	Do failures cluster at particular times?	substr(login_time, 1, 13) trims timestamps to the hour (YYYY-MM-DD HH) and groups by that
C4d	What does every failure look like in order?	All failed events sorted by login_time
Part D: Investigating a Possible Account Compromise
Query	Question answered	How
D1	Which accounts have both failed and successful logins?	SUM(result = 'Failed'): in SQLite a comparison returns 1 or 0, so summing it counts the matches. HAVING keeps accounts with both
D2	What is the full login history for daniel?	All of daniel's events, oldest first
D3	Did a success follow daniel's failures?	Narrows to a 30-minute window (2026-10-05 10:00 to 10:30) with BETWEEN
D4	How does daniel's normal activity compare with the unusual activity?	Groups by IP, device and result, with MIN/MAX(login_time) showing first and last seen
D5	What activity looks unusual?	Lists all logins from outside the normal 192.0.2.% range using NOT LIKE
D5b	Does morgan show a similar pattern?	morgan's full timeline, to compare against daniel's
SQL techniques used
WHERE to filter rows (failed logins, one user, a time window, an IP range)
GROUP BY with COUNT(*) and COUNT(DISTINCT ...) to total events
HAVING to filter the grouped results
ORDER BY / LIMIT to rank results and pick the top one
substr() to bucket timestamps by hour
SUM(condition) as a SQLite shortcut for counting matches
BETWEEN for time ranges and LIKE / NOT LIKE for IP pattern matching
MIN() / MAX() to find when an IP or device was first and last seen
How to run

Using the SQLite command line:

sqlite3 security_events.db < investigation.sql

Or open security_events.db in DB Browser for SQLite and run the queries one at a time.

Approach

The investigation goes from broad to narrow. First it finds which accounts are failing and how often (C1–C3). Then it looks for patterns in the failures by IP, device and time (C4). Next it identifies accounts where failures were followed by a success (D1), which is the classic sign of a password-guessing attack that worked. Last, it digs into the suspect account (daniel) and compares his normal logins with logins from outside the usual 192.0.2.x network (D2–D5), then checks morgan for the same pattern (D5b).
