nmcli general hostname servidor.silva.corp.com.br
nmcli connection modify enp0s3 ipv4.method manual ipv4.addresses 192.168.5.1/24
nmcli connection up enp0s3

dnf install kea

cp /etc/kea/kea-dhcp4.conf /etc/kea/kea-dhcp4.conf.default

