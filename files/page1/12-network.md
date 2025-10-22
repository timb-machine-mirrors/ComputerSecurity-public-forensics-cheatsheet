###  Network Analysis

```bash-console
for1$ tshark -n -r host1.pcap -Tfields -e ip.src -e tcp.srcport -e ip.dst -e tcp.dstport | sort | uniq -c
for1$ tshark -r host1.pcap -Y "udp.port == 53" -T fields -e dns.qry.name -e ip.src -e ip.dst | sort | uniq -c
```
