# Verifying DEB packages

### Verify that a binary (sshd) has not been modified

```bash-console
host1$ dpkg -S /usr/sbin/sshd
openssh-server: /usr/sbin/sshd
host1$ dpkg --verify openssh-server #MD5 checksum only 
host1$ apt info openssh-server 
host1$ export PACKAGE=$(dpkg-query --show --showformat='${Package}=${Version}'  openssh-server)
```

### Verify hash of file for further investigations

```bash-console
host1$ grep usr/sbin/sshd /var/lib/dpkg/info/openssh-server.md5sums
host1$ openssl md5sum /usr/sbin/sshd
host1$ openssl sha256 /usr/sbin/sshd
```

### Verify hash from another clean machine

```bash-console
cleanhost$ apt download $PACKAGE
cleanhost$ dpkg-deb -e FILE.deb metadata
cleanhost$ grep usr/sbin/sshd metadata/md5sums 
cleanhost$ dpkg-deb -x FILE.deb contents
cleanhost$ openssl sha256 contents/usr/sbin/sshd 
```