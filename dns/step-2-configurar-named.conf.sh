# =========================================================
# ETAPA 2 — Bloco options do BIND (/etc/named.conf)
# =========================================================

# Edite o arquivo /etc/named.conf e ajuste o bloco options:

options {
    # Escuta IPv4 no localhost + IP do servidor
    listen-on port 53 { 127.0.0.1; 192.168.5.1; };

    # Escuta IPv6 no loopback + IP do servidor
    listen-on-v6 port 53 { ::1; 2001:db8:0:5::1; };

    # Quem pode consultar: localhost + rede IPv4 + rede IPv6
    allow-query { localhost; 192.168.5.0/24; 2001:db8:0:5::/64; };

    recursion yes;

    # Quem pode usar recursão: mesmas redes acima
    allow-recursion { localhost; 192.168.5.0/24; 2001:db8:0:5::/64; };
};

# =========================================================
# ETAPA 3 — Declaração de zonas (/etc/named.conf)
# =========================================================

# Zona DIRETA (nome → IP)
zone "silva.corp.com.br" {
    type master;
    file "silva.corp.com.br.zone";
    allow-query { any; };
    allow-transfer { none; };
};

# Zona REVERSA IPv4 (192.168.5.x → nome)
# 192.168.5.0/24 invertido = 5.168.192.in-addr.arpa
zone "5.168.192.in-addr.arpa" {
    type master;
    file "5.168.192.in-addr.arpa.zone";
    allow-query { any; };
    allow-transfer { none; };
};

# Zona REVERSA IPv6 (2001:db8:0:5::/64 → nome)
# 2001:db8:0:5:: expandido e invertido, pegando os primeiros 64 bits:
# 2001:0db8:0000:0005 → 5.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa
zone "5.0.0.0.0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa" {
    type master;
    file "5.0.0.0.0.0.0.0.8.b.d.0.1.0.0.2.ip6.arpa.zone";
    allow-query { any; };
    allow-transfer { none; };
};
