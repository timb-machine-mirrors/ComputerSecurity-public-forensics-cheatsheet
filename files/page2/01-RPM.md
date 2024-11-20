# Verifying RPM packages

Verify that a binary (sshd) has not been modified
```bash-console
$ rpm -vqV $(rpm -qf /usr/sbin/sshd)
    # Silent mode:
$ rpm -qV $(rpm -qf /usr/bin/sshd)
    # Get the package name for further investigations:
$ PACKAGE=$(rpm -qf /usr/sbin/sshd)
$ echo $PACKAGE
openssh-server-8.7p1-43.el9.x86_64
```

Verify hash of file for further investigations

```bash-console
$ rpm -q --dump $PACKAGE | grep ^/usr/sbin/sshd
/usr/sbin/sshd 968936 1720538617 d95084e46ab3177a2a638d61cfcf69128aabf6a1635180421fd89f7688a5c496 0100755 root root 0 0 0 X
$ openssl sha256 /usr/sbin/sshd
SHA2-256(/usr/sbin/sshd)= d95084e46ab3177a2a638d61cfcf69128aabf6a1635180421fd89f7688a5c496
```

Verify hash from a non-installed RPM (downloaded)

```bash-console
$ yum download $PACKAGE
$ rpm -q --dump -p ${PACKAGE}.rpm | grep ^/usr/sbin/sshd
```

Verify basic data from internal database vs donwloaded RPM
```bash-console
$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' ${PACKAGE}
$ rpm -q --qf '%{NAME}-%{VERSION}-%{RELEASE} %{SIGPGP:pgpsig} %{SIGGPG:pgpsig}\n' -p ./${PACKAGE}.rpm
```
