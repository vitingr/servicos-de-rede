systemctl start kea-dhcp4
systemctl enable kea-dhcp4

systemctl status kea-dhcp4

firewall-cmd --permanent --add-service=dhcp
firewall-cmd --reload