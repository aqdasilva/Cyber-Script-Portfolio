import re
import sqlite3  # Part C

THRESHOLD = 3  # Part D: change to 5 for the second test

# Step 2: pattern for lines like "user=Charlie failed=3"
pattern = re.compile(r"user=(\w+)\s+failed=(\d+)")

valid_count = 0  # Part B: number of valid records
alert_count = 0  # Part B: number of alerts
skipped_count = 0  # Part D: number of malformed records

# Part C: connect to (or create) the database and set up the table
conn = sqlite3.connect("login_review.db")
cursor = conn.cursor()
cursor.execute("DROP TABLE IF EXISTS login_results")  # recreate each run for repeatable testing
cursor.execute("""
    CREATE TABLE login_results (
        username TEXT,
        failed_attempts INTEGER,
        status TEXT
    )
""")

# Step 1: open the log and read it one line at a time
with open("security_log.txt", "r") as log:
    for line in log:
        line = line.strip()
        match = pattern.search(line)
        if match:
            username = match.group(1)
            failed_attempts = int(match.group(2))  # Step 3: convert count to integer
            valid_count += 1

            if failed_attempts >= THRESHOLD:  # Part B rule, threshold now a variable
                result = "ALERT"
                alert_count += 1
            else:
                result = "NO ALERT"

            print(f"User: {username}, Failed attempts: {failed_attempts}, Result: {result}")  # Step 5 + Part B

            cursor.execute(
                "INSERT INTO login_results (username, failed_attempts, status) VALUES (?, ?, ?)",
                (username, failed_attempts, result),
            )  # Part C: parameterized insert, valid records only
        else:
            print("Skipped malformed record")  # Step 4
            skipped_count += 1

conn.commit()  # Part C: save the inserts

# Part D: query and verify
print()
print(f"--- ALERT rows (threshold >= {THRESHOLD}) ---")
cursor.execute(
    "SELECT username, failed_attempts, status FROM login_results WHERE status = ?",
    ("ALERT",),
)
alert_rows = cursor.fetchall()
for row in alert_rows:
    print(f"{row[0]}: {row[1]} failed attempts -> {row[2]}")

cursor.execute("SELECT COUNT(*) FROM login_results")
db_row_count = cursor.fetchone()[0]

conn.close()  # Part C: close the connection

print()
print(f"Valid records parsed: {valid_count}")
print(f"Malformed records skipped: {skipped_count}")
print(f"Rows in database: {db_row_count}")
print(f"Alerts: {alert_count} (from query: {len(alert_rows)})")
print("Note: an ALERT is a review flag only; it does not prove an account was compromised.")

# Part D test log
# Test 1 - THRESHOLD = 3
#   Expected: 7 valid rows, 1 skipped, 4 ALERTs (Charlie, Mary, David, Eve)
#   Observed: <fill in after running>
# Test 2 - THRESHOLD = 5
#   Expected: 7 valid rows, 1 skipped, 2 ALERTs (Mary, David)
#   Observed: <fill in after running>