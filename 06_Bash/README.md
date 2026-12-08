Notes and scripts for bash Labs
Bash Lab: System Triage Report

A Bash script that prints a quick system triage report on a Linux machine. Triage is the first look an analyst takes at a system: when the check ran, how full the disks are, who is logged in, what kernel is running, and whether there have been recent failed login attempts.

Tools Used
Bash: the shell and scripting language
Linux built-in commands: date, df, who, uname, grep and tail
What the Script Does

The first line, #!/bin/bash (the "shebang"), tells the system to run the file with Bash. After that, each section prints a heading with echo and then runs a command:

Section	Command	What it shows	Why it matters for security
Date	date	The current date and time	Timestamps the report so the findings can be tied to a moment in time
Disk usage	df -h	Used and free space on each drive. -h shows it in readable units (G, M)	A full disk can stop logging or crash services, and a sudden jump in usage can point to dumped data
Logged-in users	who	Who is logged in right now, from where, and since when	Spots unexpected users or sessions
Kernel information	uname -a	Kernel version, hostname and system architecture	Shows whether the system is running an old or vulnerable kernel
Recent auth failures	grep "Failed password" auth.log | tail -n 10	The last 10 failed SSH password attempts	Brute-force attempts show up here as repeated failures
How the last command works
grep "Failed password" auth.log finds every line in auth.log that contains Failed password.
The pipe | sends those lines to the next command.
tail -n 10 keeps only the last 10, which are the most recent attempts.
Bash Concepts Used
Shebang (#!/bin/bash): chooses the interpreter that runs the script
echo: prints labels so the output is easy to read
Command options (flags): -h for readable sizes, -a for all information, -n 10 for 10 lines
The pipe (|): sends one command's output into another
grep: searches text for a pattern
tail: shows the end of the output
How to Run
Make the script executable:
bash
chmod +x triage.sh
Run it:
bash
./triage.sh
To save the report to a file:
bash
./triage.sh > triage_report.txt
About auth.log

The script looks for auth.log in the current folder. On Ubuntu and Debian systems, the real log is at /var/log/auth.log and needs admin rights to read. To check it there, change the last line to:

bash
sudo grep "Failed password" /var/log/auth.log | tail -n 10

If there's no auth.log, that section prints a "No such file" error and the rest of the report still runs.
