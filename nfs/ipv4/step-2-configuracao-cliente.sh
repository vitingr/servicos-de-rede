nmcli general hostname des100.silva.corp.com.br
nmcli connection modify enp0s3 ipv4.method manual ipv4.addresses 192.168.5.100/24
nmcli connection up enp0s3

dnf install nfs-utils

mkdir -p /dados/documentos /dados/imagens /dados/videos
mount 192.168.5.1:/dados/documentos /dados/documentos
mount 192.168.5.1:/dados/imagens /dados/imagens
mount 192.168.5.1:/dados/videos /dados/videos

# Para listar os diretórios compartilhados pelo servidor NFS montados no host cliente (e outras
# montagens), pode-se utilizar o comando “mount” sem opções/parâmetros:
mount

# Com os diretórios compartilhados pelo servidor NFS montados no host cliente, o acesso a
# eles é realizado assim como para qualquer outro diretório no sistema. Como exemplo, para o
# diretório “/dados/documentos” compartilhado pelo servidor NFS e montado no diretório
# “/dados/documentos” do host cliente, ao criar um arquivo em “/dados/documentos”, o cliente estará
# criando esse arquivo no servidor NFS, especificamente, no diretório “/dados/documentos”
# compartilhado pelo servidor NFS.
# Para desmontar um ou mais diretórios compartilhados pelo servidor NFS montados no host
# cliente, pode-se utilizar o comando “umount”. Como exemplo, para desmontar os diretórios
# “/dados/documentos”, “/dados/imagens” e “/dados/videos”, utilizados na montagem dos diretórios
# compartilhados pelo servidor NFS, os seguintes comandos podem ser utilizados:
umount /dados/documentos
umount /dados/imagens
umount /dados/videos
