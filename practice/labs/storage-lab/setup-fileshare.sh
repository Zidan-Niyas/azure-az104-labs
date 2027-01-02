#!/bin/bash
set -e
ACC=storageaccountlab2027
SHARE=shared
KEY='redacted'
USER_NAME=linuxadmin

apt-get update && apt-get install -y cifs-utils
mkdir -p /mnt/$SHARE /etc/smbcredentials
printf 'username=%s\npassword=%s\n' "$ACC" "$KEY" > /etc/smbcredentials/$ACC.cred
chmod 600 /etc/smbcredentials/$ACC.cred

sed -i "\| /mnt/$SHARE |d" /etc/fstab
echo "//$ACC.file.core.windows.net/$SHARE /mnt/$SHARE cifs nofail,credentials=/etc/smbcredentials/$ACC.cred,serverino,nosharesock,actimeo=30,dir_mode=0770,file_mode=0660,uid=$(id -u $USER_NAME),gid=$(id -g $USER_NAME) 0 0" >> /etc/fstab

systemctl daemon-reload
mountpoint -q /mnt/$SHARE || mount /mnt/$SHARE