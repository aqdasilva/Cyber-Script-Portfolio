Cyber-Script-Portfolio

My scripting and data-analysis lab work from the Cybersecurity and Justice master's program at Bridgewater State University.

This repo shows how I'm learning to use scripting languages and databases the way a security analyst does: to automate repetitive tasks, organize evidence, read logs, spot suspicious activity, and back up findings with data. Each lab folder has its own README that explains what I did and how.

What I'm Learning
1. Working across operating systems and shells

Security work happens on Windows and Linux, so I'm learning the main shell for each:

Windows Batch (CMD): automating file setup and pulling a folder path from PowerShell
PowerShell: cmdlets, the pipeline, hashtables, loops and file management on Windows
Bash: Linux system commands and building a quick triage report
2. Automating repetitive tasks

Instead of doing things by hand, I write scripts that do them the same way every time:

Creating folder structures and sorting files by type
Checking that something exists before acting (Test-Path, if), so a script can run again safely
Driving many actions from one list (hashtables and loops) instead of copying lines
3. Log analysis and parsing

Logs are where attacks leave evidence. I'm learning to pull the useful data out of them:

Regular expressions (regex) to find patterns such as user=... failed=...
Reading files line by line and handling malformed records without crashing
Using grep and tail to find recent failed SSH password attempts
4. SQL and databases for investigation

Turning raw events into answers:

SQLite for storing and querying security data
Filtering, grouping and counting (WHERE, GROUP BY, COUNT, HAVING)
Looking for patterns by account, IP address, device and time
Building a timeline to investigate a possible account compromise, where repeated failures are followed by a successful login from an unusual IP
Designing tables with PRIMARY KEY and NOT NULL constraints
5. Secure coding habits
Parameterized SQL queries (? placeholders) to prevent SQL injection
Checking input before using it, and converting data types safely
Making scripts repeatable so results can be checked again
6. Thinking like an analyst
Triage: collecting the basics first (time, disk, users, kernel, auth failures)
Thresholds and alerts: flagging accounts that cross a limit, and testing how changing the limit changes the results
Verifying results: checking that what the script counted matches what is in the database
Evidence, not conclusions: an alert is a reason to review an account, not proof that it was compromised
Labs in This Repo
Lab	Language / tool	What it does	Main skills
File setup script	Windows Batch + PowerShell	Moves the lab's text files into a Desktop folder and prints them	Paths, variables, file commands
Security events investigation	SQL (SQLite)	Investigates failed logins and a possible account compromise	Filtering, grouping, timelines, finding anomalies
Equipment table	SQL (SQLite)	Creates and fills an equipment-tracking table	Table design, constraints, INSERT
PowerShell file organization	PowerShell	Builds a lab folder structure, sorts 12 files by type and checks the results	Cmdlets, hashtables, loops, Test-Path, pipeline
Security log review	Python + SQLite	Parses a login log with regex, flags alerts and stores the results in a database	Regex, file handling, parameterized SQL, testing
System triage report	Bash	Prints a quick health and security snapshot of a Linux system	Linux commands, grep, pipes

Each lab folder also includes my first "getting started" scripts for that language (variables, input, if statements, loops, lists and dictionaries, functions), which the bigger labs build on.

Tools and Technologies
Languages: Python, PowerShell, Bash, Windows Batch, SQL
Database: SQLite
Editor: VS Code
Version control: Git and GitHub
How to Use This Repo
Clone it:
git clone https://github.com/aqdasilva/Cyber-Script-Portfolio.git
Open a lab folder and read its README first. It lists the input files needed and how to run that lab.
AI Use Statement

All code in this repo was written by me. The README files, including this one and the README in each lab folder, were generated with AI (Claude, by Anthropic) from my own code. I gave the AI my scripts, and it wrote the documentation explaining what the code does, how it works and what tools it uses. I reviewed the READMEs for accuracy.

About Me

I'm a Army veteran and software engineer working in the defense industry. I'm moving into cybersecurity, and this repo records the hands-on skills I'm building along the way.
