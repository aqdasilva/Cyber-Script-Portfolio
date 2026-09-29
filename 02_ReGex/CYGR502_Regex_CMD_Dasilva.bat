@echo off
for /f "usebackq delims=" %%D in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"`) do set "DESK=%%D"

cd /d "%DESK%"
mkdir regex

move "%USERPROFILE%\Downloads\animals.txt" "%DESK%\regex"
move "%USERPROFILE%\Downloads\codes.txt" "%DESK%\regex"
move "%USERPROFILE%\Downloads\jokes.txt" "%DESK%\regex"

dir "%DESK%\regex"

type "%DESK%\regex\animals.txt"
type "%DESK%\regex\codes.txt"
type "%DESK%\regex\jokes.txt"