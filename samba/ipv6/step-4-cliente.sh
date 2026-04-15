nmcli general hostname des100.silva.corp.com.br
nmcli connection modify enp0s3 ipv4.method manual ipv4.addresses 192.168.5.100/24
nmcli connection up enp0s3

mkdir -p /dados/documentos /dados/imagens /dados/videos
mount -t cifs //192.168.5.1/documentos /dados/documentos -o username=vitor.silva,password=vitor123*
mount -t cifs //192.168.5.1/imagens /dados/imagens -o username=vitor.silva,password=vitor123*
mount -t cifs //192.168.5.1/videos /dados/videos -o username=vitor.silva,password=vitor123*

mount

