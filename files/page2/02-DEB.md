# Verifying DEB packages

### Verify that a binary (sshd) has not been modified

```bash-console
$ dpkg -S /usr/sbin/sshd
openssh-server: /usr/sbin/sshd
$ dpkg --verify openssh-server #MD5 checksum only 
$ apt info openssh-server 
$ export PACKAGE=$(dpkg-query --show --showformat='${Package}=${Version}'  openssh-server)
```

### Verify hash of file for further investigations

```bash-console
$ grep usr/sbin/sshd /var/lib/dpkg/info/openssh-server.md5sums
$ openssl md5sum /usr/sbin/sshd
# openssl sha256 /usr/sbin/sshd
```

### Verify hash from a non-installed deb (from another clean machine)

```bash-console
$ apt download $PACKAGE
$ dpkg-deb -e FILE.deb metadata
$ grep usr/sbin/sshd metadata/md5sums 
$ dpkg-deb -x FILE.deb contents
$ openssl sha256 contents/usr/sbin/sshd 
```