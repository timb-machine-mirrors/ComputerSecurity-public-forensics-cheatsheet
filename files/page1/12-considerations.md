## Considerations
- Live collection of data may tamper evidences such as access times, memory, disk, etc.
- /tmp/mypath is just a reference, it’s recommended to use external mounted FS or forward data directly to a proxy and don’t host evidences on the investigated host.
- Network capture should be done on the interface with internet access.
- Disable log rotation of the central services such as DNS, firewall might be useful in longer investigations.

