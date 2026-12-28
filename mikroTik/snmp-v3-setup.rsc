# MikroTik RouterOS v7.x SNMP v3 Configuration
# Security Level: private (authPriv - SHA256 auth, AES encryption)

/snmp
set enabled=yes contact="admin@company.local" location="Datacenter-01" trap-version=3

/snmp community
set [ find default=yes ] disabled=yes
add name="zabbix_secure_user" addresses=<YOUR_ZABBIX_SERVER_IP>/32 \
    security=private \
    authentication-protocol=SHA256 authentication-password="<AUTH_PASS>" \
    encryption-protocol=AES encryption-password="<PRIV_PASS>" \
    read-access=yes write-access=no
