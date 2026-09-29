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

 

 