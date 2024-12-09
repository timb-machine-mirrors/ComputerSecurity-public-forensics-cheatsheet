# Verifying DEB packages

Verify that a binary (sshd) has not been modified
```bash-console
# dpkg -S /usr/sbin/sshd
openssh-server: /usr/sbin/sshd
# dpkg --verify openssh-server 
   # Package info
# dpkg-query --show --showformat='${Installed-Size} ${Package} ${Version} ${Architecture} ${Status}\n'  openssh-server
# apt info openssh-server
```

Verify hash of file for further investigations

```bash-console
$ grep usr/sbin/sshd /var/lib/dpkg/info/openssh-server.md5sums
103bf863c699599af45dbdabd96d101a  usr/sbin/sshd
$ openssl md5sum /usr/sbin/sshd
MD5(/usr/sbin/sshd)= 103bf863c699599af45dbdabd96d101a
```

Verify hash from a non-installed RPM (downloaded)

```bash-console
$ apt download $(dpkg-query --show --showformat='${Package}=${Version}'  openssh-server)
$ ....
```

Verify basic data from internal database vs donwloaded RPM
```bash-console
$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' ${PACKAGE}
$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' -p ./${PACKAGE}.rpm
```
