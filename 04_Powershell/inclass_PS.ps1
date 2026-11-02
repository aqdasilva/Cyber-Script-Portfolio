# #part A
# #Q5
# $PSVersionTable.PSVersion
# # Major  Minor  Patch  PreReleaseLabel BuildLabel
# # -----  -----  -----  --------------- ----------
# # 7      6      6  

# #Q6
# # Set-Location ~\Downloads

# #Q7
# Get-Childitem .\Lab_Files_PS
# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 62924
# # Name          : banner.jpg


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 14504
# # Name          : diagram.png


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 12394
# # Name          : finance.xlsx


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 40728
# # Name          : invoice.pdf


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 3575
# # Name          : meeting_notes.txt


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 494
# # Name          : NetworkConnections.csv


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 123
# # Name          : payload1.tmp


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 206
# # Name          : payload2.tmp


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 26903
# # Name          : policy_backup.docx


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 30588
# # Name          : policy.docx


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 120000
# # Name          : setup.exe


# # LastWriteTime : 10/27/2026 7:24:44 PM
# # Length        : 353
# # Name          : suspicious_link.url

# #Q8
# Get-Location
# get-location
# #not case sensitive, both returned same results

# #PART B:
# #Q9
# if (-not (Test-Path ~\Desktop\PowerShell_Lab)) {
#     New-Item -Path ~\Desktop\PowerShell_Lab -ItemType Directory
# }

# #Q10
# Set-Location ~\Desktop\PowerShell_Lab
# New-Item -ItemType Directory -Path Documents, Downloads, Pictures, Temps, Backup, Output

# #Q11
# Get-ChildItem ~\Desktop\PowerShell_Lab -Directory
# (Get-ChildItem ~\Desktop\PowerShell_Lab -Directory).Count

# #PART C
# #Q 12
# $src = "$HOME\Downloads\Lab_Files_PS"
# $lab = "$HOME\Desktop\PowerShell_Lab"

# $moves = @{
#     Documents = "finance.xlsx", "meeting_notes.txt", "policy.docx"
#     Downloads = "invoice.pdf", "setup.exe", "suspicious_link.url", "NetworkConnections.csv"
#     Pictures  = "banner.jpg", "diagram.png"
#     Temps     = "payload1.tmp", "payload2.tmp"
#     Backup    = "policy_backup.docx"
# }

# foreach ($folder in $moves.Keys) {
#     foreach ($file in $moves[$folder]) {
#         if (Test-Path "$src\$file") {
#             Move-Item -Path "$src\$file" -Destination "$lab\$folder"
#         }
#     }
# }

#PART D
#Q13
Get-ChildItem ~\Desktop\PowerShell_Lab -Recurse -File

#Q14
(Get-ChildItem ~\Desktop\PowerShell_Lab -Recurse -File).Count

#Q15
$lab = "$HOME\Desktop\PowerShell_Lab"
Test-Path "$lab\Documents\policy.docx"
"Documents\policy.docx", "Backup\policy_backup.docx", "Documents\policy.txt", "Backup\policy_backup.txt" |
    ForEach-Object { "{0,-30} {1}" -f $_, (Test-Path "$lab\$_") }

#Q16
$lab = "$HOME\Desktop\PowerShell_Lab"
Test-Path "$lab\Downloads\NetworkConnections.csv"     # True
Get-Content "$lab\Downloads\NetworkConnections.csv"   # prints it as plain text
code "$lab\Downloads\NetworkConnections.csv"          # opens in VS Code