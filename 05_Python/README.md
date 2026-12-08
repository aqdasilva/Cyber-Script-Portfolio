Notes and scripts for CMD Labs
Python Lab: Security Log Review

In this lab I wrote a Python script that reads a security log one line at a time. It uses a regular expression to pull out each username and failed-login count, and flags any account at or over a threshold as an ALERT. It saves the results to a SQLite database, then queries the database to check that the results match. The repo also has my first Python script from class, which covers the basics the lab builds on.

Tools Used
Python 3.14: the scripting language
re module: regular expressions, to find and pull data out of each log line
sqlite3 module: Python's built-in SQLite library, to store and query the results
SQLite: the database file, login_review.db
Input

The script reads security_log.txt. Valid lines look like this:

user=Charlie failed=3

Any line that doesn't match this format counts as malformed. The script skips it and doesn't crash.

How It Works
Part A: Reading and parsing the log
Step 1: Opens security_log.txt with a with block, which closes the file automatically, and reads it one line at a time. .strip() removes extra spaces and newlines.
Step 2: Matches each line against a regex pattern:
python
r"user=(\w+)\s+failed=(\d+)"
Piece	Meaning
user= / failed=	The literal text in the log
(\w+)	Group 1: the username (letters, numbers, underscore)
\s+	One or more spaces between the two fields
(\d+)	Group 2: the failed-attempt count (digits only)
Step 3: Converts the count from text to an integer with int() so it can be compared with a number.
Step 4: Prints Skipped malformed record for any line that doesn't match.
Step 5: Prints each valid record with its result.
Part B: Alert rule and counters
If failed_attempts >= THRESHOLD, the record is marked ALERT. Otherwise it's NO ALERT.
Counters keep track of valid records and alerts, and Part D adds skipped records.
Part C: Saving to SQLite
Connects to login_review.db, creating it if it doesn't exist.
Drops and recreates the login_results table on every run, so each test starts clean and gives the same results:
Column	Type
username	TEXT
failed_attempts	INTEGER
status	TEXT (ALERT or NO ALERT)
Inserts only valid records, using a parameterized query (? placeholders). The values are passed separately from the SQL, which protects against SQL injection. The script never builds a query by pasting text into it.
conn.commit() saves the inserts, and conn.close() closes the connection when the script is done.
Part D: Querying, verifying and testing
Queries the database for all ALERT rows (again with a parameterized query) and prints them.
Counts every row in the table with SELECT COUNT(*).
Prints a summary that compares the script's own counters with what's actually in the database:
Valid records parsed and rows in the database should match.
Alerts counted while parsing and alerts returned by the query should match.
THRESHOLD is a variable at the top of the script, so the alert rule can be changed in one place.
Ends with a reminder: an ALERT is a review flag, not proof that an account was compromised.
Test plan
Test	THRESHOLD	Expected result
1	3	7 valid rows, 1 skipped, 4 ALERTs (Charlie, Mary, David, Eve)
2	5	7 valid rows, 1 skipped, 2 ALERTs (Mary, David)

The observed results are recorded in the comments at the bottom of the script after each run.

First Script (Class Activities)

My first Python script covers the basics used in the lab:

Topic	What it shows
print() and sys.version	Output, and checking that the interpreter works
Math	print(2 + 2)
Variables and type()	Storing a string and an integer, and checking their types
input()	User input always comes in as a str, even if it's a number
int()	Converting input to a number so it can be compared
if / else	The >= 3 alert rule, the same logic as Part B of the lab
Indentation	Code inside the if runs only when the condition is true. Code after it runs every time
Lists	Making a list of users and accessing items by index (users[0])
for loops	Going through each user in a list
Dictionaries	Storing a record as {"username": ..., "failed_attempts": ...}
A list of dictionaries	Looping over several records, the same shape as the lab's log data
Functions	def check_account(username), a reusable block of code
datetime	Printing today's date
Python Concepts Used
Regular expressions: re.compile(), .search() and capture groups with .group()
File handling: with open(...) and reading line by line
Type conversion: text to integer with int()
Conditionals and counters: the if / else alert rule and += 1
f-strings: formatted output like f"User: {username}"
SQLite from Python: connect, cursor, execute, fetchall, fetchone, commit and close
Parameterized queries: ? placeholders to prevent SQL injection
Constants: THRESHOLD set once at the top of the script
How to Run
Put security_log.txt in the same folder as the script.
Run:
python your_script_name.py
To run Test 2, change THRESHOLD = 3 to THRESHOLD = 5 and run it again.
To check the database yourself:
sqlite3 login_review.db "SELECT * FROM login_results;"

The first script asks for typed input with input(), so run it in a terminal and enter values when it asks for them.
