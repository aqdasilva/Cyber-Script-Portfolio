@echo off
@REM moves to the desktop, create a folder named cmd_lab, and enters
cd %USERPROFILE%\Desktop
mkdir cmd_lab
cd cmd_lab

@REM displays help menu
help dir
dir /?

@REM list contents of the current folder, then redirect that list to inventory.txt & open the txt file
dir
dir > inventory.txt
type inventory.txt

@REM creates notes.txt, a > creates or replaces a file, >> append another line without replacing the existing content
echo first note > notes.txt
echo second note >> notes.txt
type notes.txt
type notes.txt | more

@REMmakes backup copy of notes.txt into a new folder, then move the copy to another folder and rename it.
mkdir backup
copy notes.txt backup\notes.txt
mkdir archive
move backup\notes.txt archive\
ren archive\notes.txt notes_renamed.txt

@REM how to search for specific words, in this ex: second
find /i "second" notes.txt

@REM Create and delete one temporary file, then try to remove the archive folder
echo temp > junk.tmp
del junk.tmp
rmdir archive

@REM Create a new inventory of the folder after your work. Then append one reflection
sentence to notes.txt.
dir > inventory.txt
echo I learned how to copy and move files >> notes.txt

@REM Open inventory.txt and notes.txt to confirm the results.
type inventory.txt
type notes.txt

