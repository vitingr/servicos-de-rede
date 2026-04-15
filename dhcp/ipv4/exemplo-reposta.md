
[root@des100 ~]# ip address show dev enp0s3
2: enp0s3: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 08:00:27:c7:0b:93 brd ff:ff:ff:ff:ff:ff
    altname enx080027c70b93
    inet 192.168.5.100/24 brd 192.168.5.255 scope global dynamic noprefixroute enp0s3
       valid_lft 2840sec preferred_lft 2840sec
    inet6 2001:db8:0:5::150/128 scope global dynamic noprefixroute
       valid_lft 2553sec preferred_lft 1203sec
    inet6 fe80::a00:27ff:fec7:b93/64 scope link noprefixroute
       valid_lft forever preferred_lft forever

