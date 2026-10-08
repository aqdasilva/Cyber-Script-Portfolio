# Cyber-Script-Portfolio
Intro to Cyber Scripting 502
9/22/26: 

Cmd_lab01 

Read.me: 

In this lab, I used common bash commands to change directories, create, and write files to specific folders. I automated this within a small number of steps. 

9/29/26:
REGEX: learned how you can advance filter search through a file to find certain characters, digits or other symbols more efficiently.

findstr /r "^cat" animals.txt 
cat 

findstr /r "dog$" animals.txt
dog 
hotdog 
bulldog 
Bernesemountaindog 
Americaneskimodog 
Newfoundlanddog 

findstr /r "cat$" animals.txt 
cat 
wildcat 
bobcat 
Persiancat 
sphynxcat 
Siamesecat 
Norwegianforestcat 
munchkincat 
Himalayancat

findstr /r "\<cat\>" animals.txt 
cat 

findstr /r "[0-9]" codes.txt 
abc123 
xyz789 
def456 
cat999 
dog001 
bat202 
rat303 
zebra777 
lion321 
tiger654 
wolf000 
hawk111 
eagle222 
owl333 
shark444 
fish555 
whale666 
snake777 
lizard888 
spider999 
code101 
test202 
lab303 
run404 
play505 
jump606 
quiz707 
exam808 
task909 
Final000

findstr /r "^[abcd]" codes.txt 
abc123 
def456 
cat999 
dog001 
bat202 
Code101 

findstr /r "000$" codes.txt 
Wolf000 

findstr /r "[^0-9][0-9][0-9][0-9]$" codes.txt 

abc123 

xyz789 

def456 

cat999 

dog001 

bat202 

rat303 

zebra777 

lion321 

tiger654 

wolf000 

hawk111 

eagle222 

owl333 

shark444 

fish555 

whale666 

snake777 

lizard888 

spider999 

code101 

test202 

lab303 

run404 

play505 

jump606 

quiz707 

exam808 

Task909 

findstr /r "\<dog\> \<cat\>" animals.txt 

cat 

Dog 

 


findstr /r "ha" jokes.txt 

ha 

haha 

hahaha 

hahahaha 

Elephant 

 

findstr /r "ing$" jokes.txt  

laughing 


10/6/26:
How regex is used in different logs

web.txt
2025-09-21 10:01:11 GET /index.html 200 192.168.1.10
2025-09-21 10:01:15 POST /login 401 user=alice src=10.0.0.23
2025-09-21 10:01:22 GET /images/logo.png 200 172.16.5.4
2025-09-21 10:01:35 POST /login 200 user=bob src=192.168.1.11
2025-09-21 10:01:50 GET /download/setup.exe 200 203.0.113.11
2025-09-21 10:02:03 GET /admin 403 198.51.100.77
2025-09-21 10:02:15 GET /profile 200 172.16.5.4
2025-09-21 10:02:29 POST /login 401 user=carol src=203.0.113.11
2025-09-21 10:02:45 GET /download/tools/agent.exe 200 198.51.100.77
2025-09-21 10:03:01 GET /contact 200 10.0.0.23







- 2025-09-21 10:01:15 POST /login 401 user=alice src=10.0.0.23
2025-09-21 10:02:29 POST /login 401 user=carol src=203.0.113.11

-users=alice, bob,carol

-ipv4 = 192.168.1.10
10.0.0.23
172.16.5.4
192.168.1.11
203.0.113.11
198.51.100.77
172.16.5.4
203.0.113.11
198.51.100.77
10.0.0.23

-downloads: /download/setup.exe
/download/tools/agent.exe

1)401 means unauthorized
2)alice and carol got 401, bob is good
3)ipv4 to see if that ip address is in your domain directory as machine under your company
4)could indicate malicious code trying to execute on your network
5)rename it to something that your company may be familiar with so they wont second guess it.


mail.txt
2025-09-21 11:10:01 from=<alice@example.com> to=<bob@example.org> status=sent
2025-09-21 11:10:12 from=<carol@abc.com> to=<dave@example.org> status=deferred
2025-09-21 11:10:25 from=<test@xyz.org> to=<support@example.net> status=sent
2025-09-21 11:10:36 from=<hr@career.cn> to=<jobs@example.org> status=sent
2025-09-21 11:10:49 from=<security@phish.ru> to=<randomuser@example.com> status=sent
2025-09-21 11:11:03 from=<alerts@blue-team.example> to=<soc@example.org> status=sent

1.
bob@example.org
dave@example.org
support@example.net
jobs@example.org
randomuser@example.com
soc@example.org
<alice@example.com
carol@abc.com
test@xyz.org
hr@career.cn
security@phish.
alerts@blue-team.example

2.
security@phish.ru
hr@career.cn

3.
@example.org
@example.org
@example.net
@example.org
@example.com
@example.org
@phish.ru
@career.cn


Questions:
Senders and Recipients
Russia and China, known for cyber attacks
Can see if email is real or not, look up the domain to see if it is a known malicious domain, determine if a department is being targeted,
Different characters and languages
The domain is being flagged as suspicious or blocked