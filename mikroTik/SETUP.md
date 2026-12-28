# Step-by-Step MikroTik SNMP v3 Configuration

This guide walks through configuring **SNMP v3 (`authPriv`)** on **MikroTik RouterOS v7.x** and connecting the device to **Zabbix 7.0 LTS** using the built-in **`MikroTik by SNMP`** template.

> **Compatibility Note:** RouterOS v7 supports `SHA256` authentication. If you are running **RouterOS v6.x**, replace `SHA256` with `SHA1` in both MikroTik and Zabbix configurations.

---

## 1. Firewall Configuration (Access Rules)

Restrict SNMP traffic (`UDP 161`) and ICMP exclusively to your Zabbix Server / Proxy IP address.

### Via WinBox / WebFig
1. Navigate to **IP → Firewall → Filter Rules → Add (+)**.
2. **Allow SNMP v3:**
   - **Chain:** `input`
   - **Protocol:** `17 (udp)`
   - **Dst. Port:** `161`
   - **Src. Address:** `<YOUR_ZABBIX_SERVER_IP>`
   - **Action:** `accept`
3. **Allow ICMP (optional, for availability checks):**
   - **Chain:** `input`
   - **Protocol:** `1 (icmp)`
   - **Src. Address:** `<YOUR_ZABBIX_SERVER_IP>`
   - **Action:** `accept`
4. **Important:** Move both rules above any default `drop` rules on the `input` chain.

### Via CLI
```routeros
/ip firewall filter
add chain=input protocol=udp dst-port=161 src-address=<YOUR_ZABBIX_SERVER_IP> action=accept comment="Allow SNMPv3 from Zabbix"
add chain=input protocol=icmp src-address=<YOUR_ZABBIX_SERVER_IP> action=accept comment="Allow ICMP from Zabbix"
