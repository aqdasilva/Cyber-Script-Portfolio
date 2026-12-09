Notes and scripts for CMD Labs
CMD Lab 1: Windows Command Prompt Basics

First lab: 9/15/26

This was my first lab in the program. I used the Windows Command Prompt (CMD) to move between folders, create and delete files and folders, write text to files, copy them and search them. It also has a short batch script that creates a working folder on the Desktop automatically.

Tools Used
Windows Command Prompt (CMD): the built-in Windows command-line shell
Batch scripting (.bat): to save commands in a file and run them together
Part 1: Setup Script

The top of the file is a small batch script:

Line	What it does
@echo off	Hides the commands themselves so only the output shows
set "cmd_lab=MyNewFolder"	Stores the folder name in a variable
cd /d "%USERPROFILE%\Desktop"	Goes to the Desktop. %USERPROFILE% is the user's home folder, and /d also switches drives if needed
if not exist ... mkdir ...	Creates the folder only if it isn't already there
cd /d "%cmd_lab%"	Moves into the new folder
echo ...	Prints a confirmation message
Part 2: Class Exercises

The exercises are grouped by color-coded steps from class.

Red: navigating
cd "OneDrive - Bridgewater State University" then cd Desktop: getting to the Desktop when OneDrive has moved it
Orange and yellow: making and entering a folder
mkdir cmd_lab: creates a folder
cd cmd_lab: moves into it
Commands practiced
Command	What it does
help	Lists the built-in CMD commands
dir /?	Shows help for one command. /? works with almost any command
dir	Lists the files and folders in the current folder
dir > inventory.txt	Saves the listing to a file instead of the screen (redirection)
echo text > file	Writes text to a file and overwrites what was there
echo text >> file	Adds text to the end of a file
type file	Prints a file's contents
mkdir / rmdir	Creates / removes a folder
copy	Copies a file
del	Deletes a file
find	Searches for text inside a file
cd ..	Goes up one folder
cls	Clears the screen
route	Shows or changes the computer's network routing table
Green: practice
Made a practice folder, moved into it, and wrote hello world! to a file.
What I Learned
Navigating with cd, cd .. and cd /d
Redirection: > overwrites a file and >> appends to it
Variables in batch files: set to create one, %name% to use it
Checking before acting with if not exist, so a script can run more than once safely
Getting help with help and /?
The difference between files and folders: mkdir always makes a folder, even if the name ends in .txt
Mistakes I Learned From

This was a first lab, so some commands didn't do what I expected. Here's what happened and the correct version:

What I typed	What actually happened	Correct version
mkdir "%cmd_lab"	Missing the closing %, so the variable wasn't used	mkdir "%cmd_lab%"
echo success created & entered folder:cmd_lab	& runs a second command, so CMD tried to run "entered" as a command. cmd_lab without % prints the word, not the folder name	echo success - created and entered folder: %cmd_lab%
mkdir notes.txt	Made a folder named notes.txt, not a file	echo Hello > notes.txt creates the file
copy notes.txt > backup	> sent the copy message into a file named backup instead of copying	copy notes.txt backup
find world	find needs quotes and a file to search	find "World" notes.txt
rmdir backup	Fails if the folder isn't empty	rmdir /s backup (asks before deleting everything inside)
route inventory.txt	route is a networking command, not a way to update a file	echo text >> inventory.txt to add to a file
type Good Night	type reads a file, so it looked for a file named "Good"	echo Good Night to print text
How to Run

Run the commands one at a time in Command Prompt, or save the setup lines as a .bat file and double-click it.
