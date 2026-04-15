mkdir -p /dados/documentos /dados/imagens /dados/videos
chmod o+w /dados/*
semanage fcontext -a -t samba_share_t "/dados(/.*)?"
restorecon -Rv /dados

useradd -M -s /sbin/nologin vitor.silva
smbpasswd -a vitor.silva

systemctl start smb
systemctl enable smb
systemctl status smb

firewall-cmd --permanent --add-service=samba
firewall-cmd --reload