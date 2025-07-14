# Data Forwarding
```bash-console
host1$ scp -r /tmp/mypath [USER]@forensics:~/evidence
host1$ tar -zv /tmp/mypath | nc forensics [PORT]
```

