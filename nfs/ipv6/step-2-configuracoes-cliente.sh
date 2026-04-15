# 1. Set hostname
nmcli general hostname des100.silva.corp.com.br

# 2. Configure IPv6
nmcli connection modify enp0s3 \
  ipv6.method manual \
  ipv6.addresses "2001:db8:0:5::100/64" \
  ipv6.gateway "2001:db8:0:5::254"
nmcli connection up enp0s3

# 3. Install NFS client tools
dnf install -y nfs-utils

# 4. Create mount points
mkdir -p /dados/documentos /dados/imagens /dados/videos

# 5. Mount shares via IPv6 (brackets required in NFS mount path)
mount -t nfs4 [2001:db8:0:5::1]:/dados/documentos /dados/documentos
mount -t nfs4 [2001:db8:0:5::1]:/dados/imagens    /dados/imagens
mount -t nfs4 [2001:db8:0:5::1]:/dados/videos     /dados/videos

# 6. Verify mounts
mount | grep nfs

# 7. Unmount when done
umount /dados/documentos
umount /dados/imagens
umount /dados/videos
