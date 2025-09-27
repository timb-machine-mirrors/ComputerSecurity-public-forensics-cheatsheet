# Verifying RPM packages

### Verify packages

```bash-console
# All
$ rpm -Va --noconfig #all
# Verify that all files in /lib are owned by a package
$ find /lib -type f -exec sh -c "rpm -qf {}>/dev/null||echo {}" \;
```

### Verify that a binary (sshd) has not been modified

```bash-console
$ rpm -vqV $(rpm -qf /usr/sbin/sshd)
$ rpm -qV $(rpm -qf /usr/sbin/sshd) #Silent mode
$ PACKAGE=$(rpm -qf /usr/sbin/sshd)
```

### Verify hash of file for further investigations

```bash-console
$ rpm -q --dump $PACKAGE | grep ^/usr/sbin/sshd
$ openssl sha256 /usr/sbin/sshd
```

### Verify hash from a non-installed RPM (downloaded)

```bash-console
$ yum download $PACKAGE
$ rpm -q --dump -p ${PACKAGE}.rpm | grep ^/usr/sbin/sshd
```

### Verify basic data from internal database vs downloaded RPM
```bash-console
$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' ${PACKAGE}
$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' -p ./${PACKAGE}.rpm
```
