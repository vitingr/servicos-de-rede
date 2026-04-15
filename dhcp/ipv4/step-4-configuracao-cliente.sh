nmcli general hostname des100.exemplo.com.br
nmcli general hostname des100.silva.corp.com.br
nmcli connection modify enp0s3 ipv4.method auto

nmcli connection up enp0s3

ip address show dev enp0s3
