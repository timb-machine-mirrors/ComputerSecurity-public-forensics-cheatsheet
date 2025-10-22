# Advanced Network


### Using `ptcpdump` to check what process is doing a particular connection (and even from what container):

```bash-console
host1# ./ptcpdump -i any 'host www.google.com' #Who connects to www.google.com?
host1# ./ptcpdump -i any --container-name BBBB #What activity container BBBB has?
```


### Use `ecapture` to extract clear text data from tls connections


```bash-console
host1# ./ecapture tls -m pcap -i eth0 --pcapfile=ecapture.pcapng host www.google.com and tcp port 443 
```

