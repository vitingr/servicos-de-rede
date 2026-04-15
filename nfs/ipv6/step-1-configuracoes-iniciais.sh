# 1. Set hostname
nmcli general hostname servidor.silva.corp.com.br

# 2. Configure IPv6
nmcli connection modify enp0s3 \
  ipv6.method manual \
  ipv6.addresses "2001:db8:0:5::1/64" \
  ipv6.gateway "2001:db8:0:5::254"
nmcli connection up enp0s3

# 3. Install NFS
dnf install -y nfs-utils

# 4. Backup default configs
cp /etc/nfs.conf /etc/nfs.conf.default
cp /etc/exports /etc/exports.default

# Edit /etc/nfs.conf — in the [nfsd] section, disable NFSv3 and ensure NFSv4 is active:
[nfsd]
vers3=n
vers4=y
vers4.1=y
vers4.2=y

/dados/documentos [2001:db8:0:5::]/64(rw,sync,no_subtree_check)
/dados/imagens    [2001:db8:0:5::]/64(rw,sync,no_subtree_check)
/dados/videos     [2001:db8:0:5::]/64(rw,sync,no_subtree_check)

# 5. Create shared directories
mkdir -p /dados/documentos /dados/imagens /dados/videos
chmod o+w /dados/*

# 6. Apply exports
exportfs -arv

# 7. Start and enable NFS server
systemctl enable --now nfs-server
systemctl status nfs-server

# 8. Firewall — NFSv4 only needs port 2049
firewall-cmd --permanent --add-service=nfs
firewall-cmd --reload

# 9. Verify exports
exportfs -v