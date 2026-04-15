{
  "Dhcp6": {
    "valid-lifetime": 3600,
    "interfaces-config": {
      "interfaces": [ "enp0s3" ]
    },
    "lease-database": {
      "type": "memfile",
      "persist": true,
      "name": "kea-leases6.csv"
    },
    "subnet6": [
      {
        "id": 1,
        "subnet": "2001:db8:0:5::/64",
        "pools": [
          {
            "pool": "2001:db8:0:5::150 - 2001:db8:0:5::199"
          }
        ],
        "interface": "enp0s3",
        "option-data": [
          {
            "name": "dns-servers",
            "data": "2001:db8:0:5::1"
          },
          {
            "name": "domain-search",
            "data": "silva.corp.com.br"
          }
        ]
      }
    ],
    "loggers": [
      {
        "name": "kea-dhcp6",
        "output_options": [
          {
            "output": "kea-dhcp6.log"
          }
        ],
        "severity": "INFO"
      }
    ]
  }
}
