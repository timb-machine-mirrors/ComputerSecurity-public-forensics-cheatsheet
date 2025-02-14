# Disk Image 
## Local capture
```bash-console
host1# dd if=/dev/sdX bs=4M | gzip -c > /tmp/mypath/image.dd.gz
```

## Remote capture:
```bash-console
host1# dd if=/dev/sdX bs=4M | gzip -c > /tmp/mypath/image.dd.gz
host1# dd if=/dev/sdX bs=4M | gzip -c | nc forensics [PORT]
forensics$ nc -v -l -p [PORT] > ~/evidences/image.dd.gz
```

