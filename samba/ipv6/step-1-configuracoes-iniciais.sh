# 1. Set hostname
nmcli general hostname servidor.silva.corp.com.br

# 2. Configure IPv6 on the interface (disable IPv4 or keep as needed)
nmcli connection modify enp0s3 \
  ipv6.method manual \
  ipv6.addresses "2001:db8:0:5::1/64" \
  ipv6.gateway "2001:db8:0:5::254"     # adjust to your gateway
nmcli connection up enp0s3

# 3. Install Samba
dnf install -y samba samba-client policycoreutils-python-utils

# 4. Backup default config
cp /etc/samba/smb.conf /etc/samba/smb.conf.default

# In /etc/samba/smb.conf, configure the global section to listen on IPv6:
ini[global]
  workgroup = SILVA
  netbios name = SERVIDOR
  server string = Samba Server %v
  interfaces = lo enp0s3
  bind interfaces only = yes
  # IPv6 socket options
  socket address = ::
  # Disable NetBIOS (not needed for pure IPv6)
  disable netbios = yes
  smb ports = 445

[documentos]
  path = /srv/samba/documentos
  valid users = vitor.silva
  writable = yes
  browseable = yes

[imagens]
  path = /srv/samba/imagens
  valid users = vitor.silva
  writable = yes
  browseable = yes

[videos]
  path = /srv/samba/videos
  valid users = vitor.silva
  writable = yes
  browseable = yes

# 5. Create share directories and set permissions
mkdir -p /srv/samba/{documentos,imagens,videos}
chown -R vitor.silva:vitor.silva /srv/samba/
chmod -R 0770 /srv/samba/

# 6. Add Samba user
smbpasswd -a vitor.silva   # set password: vitor123*

# 7. SELinux context
semanage fcontext -a -t samba_share_t "/srv/samba(/.*)?"
restorecon -Rv /srv/samba/

# 8. Firewall
firewall-cmd --permanent --add-service=samba
firewall-cmd --reload

# 9. Enable and start Samba
systemctl enable --now smb nmb


# ----------------- CLIENTE
# 1. Set hostname
nmcli general hostname des100.silva.corp.com.br

# 2. Configure IPv6 on the interface
nmcli connection modify enp0s3 \
  ipv6.method manual \
  ipv6.addresses "2001:db8:0:5::100/64" \
  ipv6.gateway "2001:db8:0:5::254"     # same gateway as server
nmcli connection up enp0s3

# 3. Create mount points
mkdir -p /dados/documentos /dados/imagens /dados/videos

# 4. Mount shares via IPv6 (brackets required for IPv6 in UNC path)
mount -t cifs //[2001:db8:0:5::1]/documentos /dados/documentos \
  -o username=vitor.silva,password=vitor123*,vers=3.0

mount -t cifs //[2001:db8:0:5::1]/imagens /dados/imagens \
  -o username=vitor.silva,password=vitor123*,vers=3.0

mount -t cifs //[2001:db8:0:5::1]/videos /dados/videos \
  -o username=vitor.silva,password=vitor123*,vers=3.0

# 5. Verify
mount | grep cifs