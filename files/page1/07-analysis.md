# Storage Analysis

### Backdoors:

`$HOME/.ssh/authorized_keys`
`/etc/sudoers`  `/etc/sudoers.d/`  `/etc/passwd`

### Service start-up scripts:
`/etc/systemd/system`
`/usr/lib/systemd/system`
`/etc/init*`

### Scheduled tasks:
`/etc/cron*`
`/var/spool/cron/crontabs`
`/var/spool/cron/atjobs`

### History
`/home/USER/.bash_history` `/root/.bash_history`

### Libraries
`/etc/ld.so.conf` `/etc/ld.so.conf.d`

### Other
- Hidden files: `/dev/shm`
- Fake kernel threads: `find /proc -maxdepth 2 -name 'cmdline' -user root -exec grep -l '^\[' {} \;`

### kernel
- Kernel Modules: `lsmod`, `*.ko`
- Compare `lsmod` and modules listed in `/proc/kallsyms` and `/sys/kernel/tracing/available_filter_functions`
- Check /proc/sys/kernel/tainted (<https://docs.kernel.org/admin-guide/tainted-kernels.html>) (flagbits 12 and 13)
- Check module taint\_flag: `for i in /sys/module/*/taint; do echo $i && cat $i;done` (O: out of tree, E: unsigned module)

### Network

```bash-console
forensics$ tshark -n -r host1.pcap -Tfields -e ip.src -e tcp.srcport -e ip.dst -e tcp.dstport | sort | uniq -c
forensics$ tshark -r host1.pcap -Y "udp.port == 53" -T fields -e dns.qry.name -e ip.src -e ip.dst | sort | uniq -c
```

### Metadata Timeline with The Sleuth Kit
```bash-console
forensics$ mmls image.dd
forensics$ fls -o 20992 -r -m / image.dd > fls_20992.txt
forensics$ for file in fls_*.txt; do mactime -b $file > “${file/.txt/.timeline}"; done
```

### Unallocated space
```bash-console
forensics$ blkls image.dd > ~/evidences/unallocated.blkls
```

