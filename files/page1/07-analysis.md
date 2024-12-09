# Storage Analysis

## Backdoors:

`$HOME/.ssh/authorized_keys`
`/etc/sudoers`  `/etc/sudoers.d/`  `/etc/passwd`

## Persisting malware

### Service start-up scripts:
`/etc/systemd/system`
`/usr/lib/systemd/system`
`/etc/init*`

### Scheduled tasks:
`/etc/cron*`
`/var/spool/cron/crontabs`
`/var/spool/cron/atjobs`

## History
`/home/USER/.bash_history` `/root/.bash_history`

## Libraries
`/etc/ld.so.conf` `/etc/ld.so.conf.d`

## Other
- Kernel Modules: `lsmod`, `*.ko`
- Hidden files: `/dev/shm`
- Compare `lsmod` and modules listed in `/sys/kernel/tracing/available_filter_functions`
- Fake kernel threads:
```bash-console
root# ps -U root -u root -o comm=,pid |grep '\['
```

## Network

```bash-console
forensics$ tshark -n -r host1.pcap -Tfields -e ip.src -e tcp.srcport -e ip.dst -e tcp.dstport | sort | uniq -c
forensics$ tshark -r host1.pcap -Y "udp.port == 53" -T fields -e dns.qry.name -e ip.src -e ip.dst | sort | uniq -c
```

## Metadata Timeline with The Sleuth Kit
```bash-console
forensics$ mmls image.dd
forensics$ fls -o 20992 -r -m / image.dd > fls_20992.txt
forensics$ for file in fls_*.txt; do mactime -b $file > “${file/.txt/.timeline}"; done
```

## Unallocated space
```bash-console
forensics$ blkls image.dd > ~/evidences/unallocated.blkls
```

