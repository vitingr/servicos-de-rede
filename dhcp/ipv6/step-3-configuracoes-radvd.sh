interface enp0s3
{
  AdvSendAdvert on;
  AdvManagedFlag on;
  AdvOtherConfigFlag on;
  prefix 2001:db8:0:5::/64
  {
    AdvOnLink on;
    AdvAutonomous off;
  };
};

echo "net.ipv6.conf.all.forwarding=1" >> /etc/sysctl.conf
sysctl -p

systemctl start kea-dhcp6
systemctl enable kea-dhcp6
systemctl start radvd
systemctl enable radvd

systemctl status kea-dhcp6
systemctl status radvd

firewall-cmd --permanent --add-service=dhcpv6
firewall-cmd --reload