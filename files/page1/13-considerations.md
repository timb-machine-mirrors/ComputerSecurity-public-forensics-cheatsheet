## Considerations
- Live collection of data tampers evidence such as access times, memory, disk, etc.
- /tmp/mypath is a reference: recommended to use external mounted FS or remote copy, don’t host evidence on the investigated host.
- Network capture on the interface with internet access.
- Disable log rotation of the central services such as DNS, firewall (longer investigations).
