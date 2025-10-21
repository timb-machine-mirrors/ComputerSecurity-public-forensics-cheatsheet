# Data Forwarding
```bash-console
for1$ scp -r root@host1:/tmp/mypath ~/evidence
( OR nc) host1$ tar -zv /tmp/mypath | nc for1 [PORT]
```

