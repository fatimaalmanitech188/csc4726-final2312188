#!/bin/bash
if [ $# -eq 0 ]; then
 echo "Usage: sudo ./setup.sh N"
 exit 1
fi
N="$1"
for g in "sales$N" "hr$N"; do
 if getent group "$g" > /dev/null; then
 echo "group $g already exists"
 else
 groupadd "$g"
 echo "created group $g"
 fi
done
for u in "ali$N" "sara$N" "omar$N" "zara$N"; do
 if id "$u" > /dev/null 2>&1; then
 echo "user $u already exists"
 else
 useradd -m "$u"
 echo "created user $u"
 fi
done
usermod -aG "sales$N" "ali$N"
usermod -aG "sales$N" "sara$N"
usermod -aG "hr$N" "omar$N"
usermod -aG "hr$N" "zara$N"
for t in "sales$N" "hr$N"; do
 if [ -d "/srv/$t" ]; then
 echo "folder /srv/$t already exists"
 else
 mkdir "/srv/$t"
 echo "created folder /srv/$t"
 fi
 chown "root:$t" "/srv/$t"
 chmod 2770 "/srv/$t"
done
if [ -d /srv/backups ]; then
 echo "folder /srv/backups already exists"
else
 mkdir /srv/backups
 echo "created folder /srv/backups"
fi
chown root:root /srv/backups
chmod 700 /srv/backups

