
student@EC2AMAZ-AI14V0E MINGW64 ~/Desktop/Cyber-Script-Portfolio (main)
$ cd 06_Bash

student@EC2AMAZ-AI14V0E MINGW64 ~/Desktop/Cyber-Script-Portfolio/06_Bash (main)
$ cat auth.log
Jan 10 09:15:23 system sshd[1201]: Accepted password for alice from 192.168.1.10
Jan 10 09:16:01 system sshd[1205]: Failed password for root from 203.0.113.5
Jan 10 09:17:44 system sshd[1208]: Failed password for admin from 203.0.113.5
Jan 10 09:18:22 system sshd[1210]: Accepted password for bob from 192.168.1.22
Jan 10 09:20:12 system sshd[1215]: Failed password for unknown from 203.0.113.5

student@EC2AMAZ-AI14V0E MINGW64 ~/Desktop/Cyber-Script-Portfolio/06_Bash (main)
$ grep Failed auth.log
Jan 10 09:16:01 system sshd[1205]: Failed password for root from 203.0.113.5
Jan 10 09:17:44 system sshd[1208]: Failed password for admin from 203.0.113.5
Jan 10 09:20:12 system sshd[1215]: Failed password for unknown from 203.0.113.5

student@EC2AMAZ-AI14V0E MINGW64 ~/Desktop/Cyber-Script-Portfolio/06_Bash (main)
$ grep Failed auth.log | wc -l
3