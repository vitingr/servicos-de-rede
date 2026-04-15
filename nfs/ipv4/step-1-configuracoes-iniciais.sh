nmcli general hostname servidor.silva.corp.com.br
nmcli connection modify enp0s3 ipv4.method manual ipv4.addresses 192.168.5.1/24
nmcli connection up enp0s3

dnf install nfs-utils

cp /etc/nfs.conf /etc/nfs.conf.default
cp /etc/exports /etc/exports.default

# Na sequência, edite o arquivo “/etc/nfs.conf” e, na seção “[nfsd]”, remova o comentário
# (“#”) do parâmetro “vers3” e configure-o conforme descrito a seguir. Mantenha as demais
# configurações conforme a definição padrão.
[...]
vers3=n
[...]

# Em seguida, edite o arquivo “/etc/exports” e defina os diretórios que serão compartilhados
# pelo servidor NFS. Para o cenário de referência, adicione as seguintes linhas de configuração nesse
# arquivo:
/dados/documentos 192.168.5.0/24(rw)
/dados/imagens 192.168.5.0/24(rw)
/dados/videos 192.168.5.0/24(rw)

mkdir -p /dados/documentos /dados/imagens /dados/videos
chmod o+w /dados/*

systemctl start nfs-server
systemctl enable nfs-server
systemctl status nfs-server

firewall-cmd --permanent --add-service=nfs
firewall-cmd --reload
