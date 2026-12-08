Notes and scripts for CMD Labs

PowerShell Lab: File Organization

In this lab I used PowerShell to check my environment and build a folder structure on the Desktop. I sorted the 12 lab files into those folders by type, then checked the results. The repo also has a short first script from class that covers variables, the pipeline, filtering processes and exporting to CSV.

Tools Used
PowerShell 7.6.6: the shell and scripting language
VS Code: to write the script, and to open the CSV at the end (code command)
Part A: Getting Oriented
Question	Command	Result
Q5	$PSVersionTable.PSVersion	PowerShell version 7.6.6
Q6	Set-Location ~\Downloads	Moved into the Downloads folder
Q7	Get-ChildItem .\Lab_Files_PS	Listed the 12 lab files with their sizes and dates
Q8	Get-Location / get-location	Both returned the same path, which shows PowerShell commands are not case-sensitive

The 12 lab files:

Type	Files
Documents	finance.xlsx, meeting_notes.txt, policy.docx
Downloads / web	invoice.pdf, setup.exe, suspicious_link.url, NetworkConnections.csv
Images	banner.jpg, diagram.png
Temp files	payload1.tmp, payload2.tmp
Backup	policy_backup.docx
Part B: Building the Folder Structure
Q9: Created PowerShell_Lab on the Desktop. Test-Path checks first, so running the script again doesn't throw an "already exists" error.
Q10: Moved into PowerShell_Lab and made six subfolders with a single New-Item command by passing a list of names: Documents, Downloads, Pictures, Temps, Backup, Output.
Q11: Listed only the folders with Get-ChildItem -Directory, and counted them with .Count (6).
Part C: Sorting the Files

Q12: Instead of writing a separate Move-Item line for each file, I used a hashtable ($moves). Each key is a folder name, and its value is the list of files that belong in that folder. Two nested foreach loops then go through every folder and every file and move each one into place. Test-Path checks that a file exists before moving it, so the script doesn't error if it runs twice.

The Output folder is left empty here, ready for results.

Part D: Verifying the Results
Question	What it checks	How
Q13	Every file in the lab folder	Get-ChildItem -Recurse -File looks through all the subfolders
Q14	That all 12 files arrived	.Count on the same command
Q15	That the right files exist, and that wrong versions don't	Test-Path on the .docx files (should be True) and on .txt versions with the same names (should be False). The results print as a lined-up table using the -f format operator
Q16	NetworkConnections.csv is in place and readable	Test-Path confirms it's there, Get-Content prints it as text, and code opens it in VS Code

Parts A–C are commented out in the script (#) so that running it now only does the Part D checks and doesn't try to rebuild folders or move files again.

First Script (Class Activities)
Activity	What it does
Hello world	Write-Output prints a message and Get-Date shows the current date and time
Activity 1: variables	Saves the computer name ($env:COMPUTERNAME) and the time into variables, then puts them into one message: "Checking $computer at $checkedAt"
Activity 2: filtering	Pipes Get-Process into Where-Object to keep only processes that used more than 10 seconds of CPU, then Select-Object shows just the name, ID and CPU
Export	Sends the same process info to process.csv with Export-Csv. -NoTypeInformation leaves out the extra type header line
PowerShell Concepts Used
Cmdlets (Verb-Noun commands): Get-ChildItem, Set-Location, New-Item, Move-Item, Test-Path, Get-Content, Get-Process
Variables: $src, $lab, $computer, plus built-ins like $HOME, $env:COMPUTERNAME and $PSVersionTable
~: shorthand for the home folder
if and Test-Path: to check before acting, so the script can run more than once safely
Hashtables and nested foreach loops: to drive the file moves from a single list
The pipeline (|): to pass output from one cmdlet to the next
Where-Object / Select-Object: to filter rows and choose columns
-Recurse, -File, -Directory: to control what Get-ChildItem returns
.Count: to count results
-f format operator: to line up output in columns
Export-Csv: to save output to a file
How to Run
Put the Lab_Files_PS folder in your Downloads folder.
Open PowerShell 7 or the VS Code terminal.
To rebuild from scratch, uncomment Parts A–C. Then run the script:
powershell
.\your_script_name.ps1

If Windows blocks the script, allow local scripts for your user with:

powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
