{
  "Dhcp4": {
    "valid-lifetime": 3600,
    "interfaces-config": {
      "interfaces": [ "enp0s3" ]
    },
    "lease-database": {
      "type": "memfile",
      "persist": true,
      "name": "kea-leases4.csv"
    },
    "subnet4": [
      {
        "id": 1,
        "subnet": "192.168.5.0/24",
        "pools": [
          {
            "pool": "192.168.5.100 - 192.168.5.199"
          }
        ],
        "option-data": [
          {
            "name": "routers",
            "data": "192.168.5.1"
          },
          {
            "name": "domain-name-servers",
            "data": "192.168.5.1"
          },
          {
            "name": "domain-name",
            "data": "silva.corp.com.br"
          }
        ]
      }
    ],
    "loggers": [
      {
        "name": "kea-dhcp4",
        "output_options": [
          {
            "output": "kea-dhcp4.log"
          }
        ],
        "severity": "INFO"
      }
    ]
  }
}