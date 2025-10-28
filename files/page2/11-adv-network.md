# Advanced Network


### `ptcpdump`: connections from process/container

```bash-console
host1# ./ptcpdump -i any 'host www.google.com' #Who connects to www.google.com?
host1# ./ptcpdump -i any --container-name BBBB #What activity container BBBB has?
```


### `ecapture`: extract clear text from tls


```bash-console
host1# ./ecapture tls -m pcap -i eth0 --pcapfile=ecapture.pcapng host www.google.com and tcp port 443 
```

