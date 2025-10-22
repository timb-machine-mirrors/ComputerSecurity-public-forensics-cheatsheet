## Processes

###  Use chkrootkit or unhide to find hidden processes

```bash-console
host1# ./chkrootkit #Global checks
host1# ./chkproc -p 3 -v #Find hidden pids
host1# ./unhide-linux procall
```

### Fake kernel threads

```bash-console
host1# find /proc -maxdepth 2 -name cmdline -user root -exec grep -l '^\[' {} \;`
```

### Check exec syscalls from running process

```bash-console
host1# strace -f -e execve -p $PID
```
