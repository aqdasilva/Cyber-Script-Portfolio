# My first python script
import sys

print("Hello, cybersecurity !")
print("Python is working on 3.14.10 !")

print(sys.version)
print("Interpreter is working!")

#addition with print statement
print(2 + 2)
print("welcome to Python")

# variables storing name info
username = "Mysterious Hoody guy"
login_attempts = 3627
print(username)
print(login_attempts)

attempts = 2345467
print(type(username))
print(type(attempts))

userinput = input("Enter username: ")
attemptInput = input("failed attempts: ")
print(type(userinput))
print(type(attemptInput))

convertAttempt = int(input("failed attempts: "))
print(type(convertAttempt))
print(convertAttempt)

alerts = int(input("failed attempts: "))
if alerts >= 3:
    print("security alert !")
else:
    print("no alert")

indents = 4
if indents >= 3:
    print("security alert")
print("review complete")

users = ["alice", "bob", "charlie"]
print(users)
print(users[0])

userlist = ["alice", "bob", "charlie"]
for user in userlist:
    print("checking account:", user)

record = {"username": "Alice","failed_attempts": 2}
print(record["username"])
print(record["failed_attempts"])

records = [{"username": "Alice","failed_attempts": 0},{"username": "Bob","failed_attempts": 3}]
for record in records:
    print(record["username"],
record["failed_attempts"])

def check_account(username):
    print("Checking account:", username)
check_account("Alice")
check_account("Bob")

import datetime
print(datetime.date.today()) 