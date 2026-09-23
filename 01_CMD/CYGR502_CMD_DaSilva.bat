@echo off
cd %USERPROFILE%\Desktop
mkdir cmd_lab
cd cmd_lab

help dir
dir /?

dir
dir > inventory.txt
type inventory.txt

echo first note > notes.txt
echo second note >> notes.txt
type notes.txt
type notes.txt | more

mkdir backup
copy notes.txt backup\notes.txt
mkdir archive
move backup\notes.txt archive\
ren archive\notes.txt notes_renamed.txt

find /i "second" notes.txt

echo temp > junk.tmp
del junk.tmp
rmdir archive

dir > inventory.txt
echo I learned how to copy and move files >> notes.txt

type inventory.txt
type notes.txt

