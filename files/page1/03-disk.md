# Disk Image 

```bash-console
for1# ssh root@host1 'dd if=/dev/vda1 bs=4M status=progress | gzip -c' > image.dd.gz
( OR local) host1# dd if=/dev/sdX bs=4M status=progress | gzip -c > /tmp/mypath/image.dd.gz
```


