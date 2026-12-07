@REM  REM first lab 9/15/26
@echo off
set "cmd_lab=MyNewFolder"
cd /d "%USERPROFILE%\Desktop"
if not exist "%cmd_lab%" mkdir "%cmd_lab"
cd /d "%cmd_lab%"
echo success created & entered folder:cmd_lab

@REM  REM CMD part 1 = shortcuts
@REM class excerises & lab_1

@REM RED
cd OneDrive - Bridgewater State University
cd Desktop

@REM ORANGE
mkdir cmd_lab

@REM YELLOW
cd cmd_lab

@REM help menu
help
dir /?
dir
dir > inventory.txt
mkdir notes.txt
cd notes.txt
echo Hello World ! > notes.txt
echo Hello World ! >> notes.txt
type notes.txt
mkdir backup
copy notes.txt > backup
cd..
mkdir archive
cd backup
copy notes.txt > archive
find world
mkdir temp.txt
del temp.txt
rmdir backup
route inventory.txt
echo i learned #11 route to update a file > notes.txt
type Good Night
cls

@REM GREEN
mkdir practice2.txt
cd practice2.txt
echo hello world! > practice2.txt

@REM in class activity #2