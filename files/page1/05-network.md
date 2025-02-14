# Network Capture
```bash-console
host1# tcpdump -G 60 -W 1 -w /tmp/mypath/host1.pcap -i [INTERFACE]
```
# Listening and established sockets
```bash-console
(   A) host1# netstat -nutap
(or B) host1# lsof -Pn -i TCP -i UDP
```

