nmcli general hostname servidor.silva.corp.com.br
nmcli connection modify enp0s3 ipv6.method manual ipv6.addresses 2001:db8:0:5::1/64
nmcli connection up enp0s3

dnf install kea radvd

cp /etc/kea/kea-dhcp6.conf /etc/kea/kea-dhcp6.conf.default