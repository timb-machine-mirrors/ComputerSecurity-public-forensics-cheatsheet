## Network Capture
```bash-console
host1# tcpdump -G 60 -W 1 -w /tmp/mypath/host1.pcap -i [INTERFACE]
```

## Listening and established sockets
```bash-console
(   A) host1# ss -putan
(or B) host1# netstat -putan
(or C) host1# lsof -Pn -i TCP -i UDP
```
