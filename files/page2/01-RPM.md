# Verifying RPM packages

### Verify packages / owned by package

```bash-console
host1$ rpm -Va --noconfig #all
host1$ find /lib -type f -exec sh -c "rpm -qf {}>/dev/null||echo {}" \;
```

### Verify that a binary (sshd) has not been modified

```bash-console
host1$ rpm -qV $(rpm -qf /usr/sbin/sshd)
host1$ PACKAGE=$(rpm -qf /usr/sbin/sshd)
```

### Verify hash of file for further investigations

```bash-console
host1$ rpm -q --dump $PACKAGE | grep ^/usr/sbin/sshd
host1$ openssl sha256 /usr/sbin/sshd
```

### Verify hash from a non-installed RPM (downloaded)

```bash-console
host1$ yum download $PACKAGE
host1$ rpm -q --dump -p ${PACKAGE}.rpm | grep ^/usr/sbin/sshd
```

### Verify internal database vs downloaded RPM
```bash-console
host1$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' ${PACKAGE}
host1$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' -p ./${PACKAGE}.rpm
```
