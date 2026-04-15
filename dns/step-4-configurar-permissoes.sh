chown root:named /var/named/silva.corp.com.br.zone /var/named/5.168.192.in-addr.arpa.zone \
/var/named/5.0.0.0.0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa.zone

chown root:named /var/named/silva.corp.com.br.zone /var/named/5.168.192.in-addr.arpa.zone \
/var/named/5.0.0.0.0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa.zone

named-checkzone silva.corp.com.br /var/named/silva.corp.com.br.zone
named-checkzone 5.168.192.in-addr.arpa /var/named/5.168.192.in-addr.arpa.zone
named-checkzone 5.0.0.0.0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa \
/var/named/5.0.0.0.0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa.zone

systemctl start named
systemctl enable named
systemctl status named

firewall-cmd --permanent --add-service=dns
firewall-cmd --reload