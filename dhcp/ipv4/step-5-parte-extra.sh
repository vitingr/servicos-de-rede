[...]
"subnet4": [
{
[...],
"reservations": [
{
"hw-address": "08:00:27:69:99:14",
"ip-address": "192.168.10.100"
}
]
}
],
[...]

kea-dhcp4 -t /etc/kea/kea-dhcp4.conf
systemctl reload kea-dhcp4
