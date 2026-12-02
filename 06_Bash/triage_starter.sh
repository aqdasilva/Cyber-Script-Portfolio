#!/bin/bash
echo "System Triage Report"
echo "Date:"
date
echo "Disk Usage:"
df -h
echo "Logged in users:"
who
echo "Kernal information:"
uname -a

echo "Recent authentification failures (if auth.log is present):"
grep "Failed password" auth.log | tail -n 10
