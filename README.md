# csc4726-final2312188
CSC4726 Final Project

1. What are your name, registration number, section and N?

Name : Fatima Rida Almani 
RID : 2312188
SECTION : C
N : 188


2. What does setup.sh do, and what exact command runs it?

The setup.sh script automatically creates users, groups, department directories, and assigns the required permissions. I run it using the command sudo ./setup.sh 188. ./setup 188 give me the permissions of sudo as well as administrative privleges the program

3. What does backup.sh do, and what exact command runs it?

The backup.sh script creates backups of important project files so that 
I can recover them if the original files are lost or damaged. 
The backup command depends on how the script is configured.

4. What are your two cron lines, and when do they run in plain words?
Cron is used to schedule tasks automatically in Linux. 
My two cron jobs automatically execute scheduled commands at 
specific times without requiring me to run them manually.


5. What would you change on a real office server? Think about the 3-2-1 rule: 3 copies, on
2 kinds of storage, with 1 off-site. Where are your backups now, and what happens if
that disk fails?

On a real office server, I would follow the 3-2-1 backup rule, which means keeping three copies of data on two different types of storage, with one copy stored off-site. Currently, my backups are stored in /srv/backups. If the same physical disk fails, I could lose both my original data and backups, so I would also use external storage and cloud backups.


