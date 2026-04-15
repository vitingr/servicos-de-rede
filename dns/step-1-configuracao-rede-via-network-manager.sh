# =========================================================
# ETAPA 1 — Configuração de rede via NetworkManager (nmcli)
# =========================================================

# Define o hostname da máquina.
# Isso é o "nome" que o servidor usa para se identificar na rede.
# Formato: nmcli general hostname <nome-desejado>
nmcli general hostname servidor.silva.corp.com.br

# Configura a interface de rede com IP estático.
# Um servidor DNS PRECISA ter IP fixo — se o IP mudar, os clientes perdem a referência.
#
#   ipv4.method manual     → não usa DHCP, o IP é definido manualmente
#   ipv4.addresses         → o IP do servidor + a máscara (/24 = 255.255.255.0)
#   ipv4.dns 127.0.0.1     → o próprio servidor resolve as consultas DNS dele mesmo
#   ipv4.dns-search        → domínio padrão de busca (permite usar "servidor" ao invés
#                            de "servidor.silva.corp.com.br" nos clientes)
nmcli connection modify enp0s3 \
  ipv4.method manual \
  ipv4.addresses 192.168.5.1/24 \
  ipv4.dns 127.0.0.1 \
  ipv4.dns-search silva.corp.com.br \
  ipv6.method manual \
  ipv6.addresses 2001:db8:0:5::1/64 \
  ipv6.dns ::1 \
  ipv6.dns-search silva.corp.com.br

# Ativa as mudanças na interface.
# Sem isso, as configurações acima ficam salvas mas não entram em vigor.
nmcli connection up enp0s3

# Em seguida, para instalar o BIND e os utilitários para realizar consultas ao servidor DNS, o
# seguinte comando pode ser utilizado:
dnf install bind bind-utils

# Depois de instalado, o BIND pode ser configurado por meio do arquivo “/etc/named.conf”.
# Recomenda-se realizar uma cópia desse arquivo, como backup, antes de iniciar as configurações.
# Para tal, o seguinte comando pode ser utilizado:
cp /etc/named.conf /etc/named.conf.default
