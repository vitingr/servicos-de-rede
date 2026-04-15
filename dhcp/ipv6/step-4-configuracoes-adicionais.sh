[...]
  "subnet6": [
    {
      [...],
        "reservations": [
        {
          "hw-address": "08:00:27:69:99:14",
          "ip-addresses": [ "2001:db8:0:10::100" ]
        }
      ]
    }
  ],
[...]

kea-dhcp6 -t /etc/kea/kea-dhcp6.conf

systemctl reload kea-dhcp6
