# csc4726-final2312188
CSC4726 Final Project

1. What are your name, registration number, section and N?

Name : Fatima Rida Almani 
RID : 2312188
SECTION : C
N : 188


2. What does setup.sh do, and what exact command runs it?

The script is creating groups for sales188 and hr188, the four users for (ali,sara,omar,zara) with home folders, the two team folders(sales and hr), and /srv/backups.
The script then protects so that that team (and root) can open its folder, and new files take the team's group (2770) and then it safely runs again because: it checks whether each group, user and folder exists before creating it
Command: sudo ./setup.sh 188


3. What does backup.sh do, and what exact command runs it?

The script finds the team's folder, such as /srv/sales188 after that
compresses file into  a .tar.gz file in /srv/backups after that it includes 
the file so the team name and today's date is shown (year,month,date).
If the team doesn't exist: it prints 
/srv/<team> does not exist and exits with status 1
Command: sudo ./backup.sh sales188

4. What are your two cron lines, and when do they run in plain words?

30 2 * * * /home/wali/csc4726-final-2312188/backup.sh sales188
30 2 * * * /home/wali/csc4726-final-2312188/backup.sh hr188 
Both of these will runnong everynight at 2:30 
according to minute,hour,day of month,month,day of week 
then we run pwd in the repository folder and use of that path, 
for find it is working inside crontab.txt.

5. What would you change on a real office server? Think about the 3-2-1 rule: 3 copies, on
2 kinds of storage, with 1 off-site. Where are your backups now, and what happens if
that disk fails?



