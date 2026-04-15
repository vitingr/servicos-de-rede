$TTL 8h
@         IN  SOA servidor.silva.corp.com.br. hostmaster.silva.corp.com.br. (
              2025110701
              1d
              3h
              3d
              3h )

          IN  NS    servidor.silva.corp.com.br.
          IN  MX 10 mail.silva.corp.com.br.

servidor  IN  A     192.168.5.1
          IN  AAAA  2001:db8:0:5::1

mail      IN  A     192.168.5.15
          IN  AAAA  2001:db8:0:5::15

www       IN  A     192.168.5.20
          IN  AAAA  2001:db8:0:5::20

api       IN  A     192.168.5.25
          IN  AAAA  2001:db8:0:5::25

auth      IN  A     192.168.5.30
          IN  AAAA  2001:db8:0:5::30

db        IN  A     192.168.5.40
          IN  AAAA  2001:db8:0:5::40

des100    IN  A     192.168.5.100
          IN  AAAA  2001:db8:0:5::100

portal    IN  CNAME www.silva.corp.com.br.
login     IN  CNAME auth.silva.corp.com.br.
bd        IN  CNAME db.silva.corp.com.br.

# -----------------------------------------------------------

$TTL 8h
@       IN  SOA servidor.silva.corp.com.br. hostmaster.silva.corp.com.br. (
            2025110701
            1d
            3h
            3d
            3h )

        IN  NS    servidor.silva.corp.com.br.

1       IN  PTR   servidor.silva.corp.com.br.
15      IN  PTR   mail.silva.corp.com.br.
20      IN  PTR   www.silva.corp.com.br.
25      IN  PTR   api.silva.corp.com.br.
30      IN  PTR   auth.silva.corp.com.br.
40      IN  PTR   db.silva.corp.com.br.
100     IN  PTR   des100.silva.corp.com.br.

# -----------------------------------------------------------

$TTL 8h
@       IN  SOA servidor.silva.corp.com.br. hostmaster.silva.corp.com.br. (
            2025110701
            1d
            3h
            3d
            3h )

        IN  NS    servidor.silva.corp.com.br.

1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0 IN PTR servidor.silva.corp.com.br.
5.1.0.0.0.0.0.0.0.0.0.0.0.0.0.0 IN PTR mail.silva.corp.com.br.
0.2.0.0.0.0.0.0.0.0.0.0.0.0.0.0 IN PTR www.silva.corp.com.br.
5.2.0.0.0.0.0.0.0.0.0.0.0.0.0.0 IN PTR api.silva.corp.com.br.
0.3.0.0.0.0.0.0.0.0.0.0.0.0.0.0 IN PTR auth.silva.corp.com.br.
0.4.0.0.0.0.0.0.0.0.0.0.0.0.0.0 IN PTR db.silva.corp.com.br.
0.0.1.0.0.0.0.0.0.0.0.0.0.0.0.0 IN PTR des100.silva.corp.com.br.