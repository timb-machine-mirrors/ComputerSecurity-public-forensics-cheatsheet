# Useful live-debug commands

###  Use chkrootkit or unhide to find hidden processes

```bash-console
root# ./chkrootit #Global checks
root# ./chkproc -p 3 -v #Find hidden pids
```
### Use `ftrace` to compare modules loaded and find "hiddenmodule"
```bash-console
root# diff -u <(lsmod|tail -n +2|awk '{print $1}'|sort)  <(cat /sys/kernel/tracing/available_filter_functions |sed -n 's/.*\[\([^]]*\)\].*/\1/p' |sort|uniq)|grep ^+
+++ /dev/fd/62    2024-12-05 03:09:24.532728700 +0530
+hiddenmodule
```

### Use `tracee` to look for hooks
```bash-console
root# timeout 30 ./tracee-ebpf-static --events hooked_proc_fops,hooked_syscall
```

### Check exec syscalls from running process

```bash-console
root# strace -f -e execve -p $PID
```

### Using `ptcpdump` to check what process is doing a particular connection (and even from what container):

```bash-console
root# ./ptcpdump -i any 'host www.google.com' #Who connects to www.google.com?
root# ./ptcpdump -i any --container-name BBBB #What activity container BBBB has?
```

### Using `bpftrace` examples

```bash-console
root# bpftrace -e 'tracepoint:syscalls:sys_enter_execve{
    printf("%s[%d]: file: %s, a[1]:%s a[2]:%s a[3]:%s\n", comm, pid, str(args->filename), str(args->argv[1]), str(args->argv[2]), str(args->argv[3]));
}' #All commands
root# bpftrace -e 'uretprobe:/bin/bash:readline /comm=="bash"/ { time("%H:%M:%S ");printf("%-6d %s\n", pid, str(retval));}' # As typed in bash
root# bpftrace -e 'uretprobe:/bin/bash:readline /pid == 1234/ { time("%H:%M:%S ");printf("%s\n", str(retval));}' #As typed in PID=1234
root# bpftrace -e 'uprobe:libc:getaddrinfo { printf("%s(%d) queried DNS for %s\n", comm, pid, str(arg0));}' #DNS queries through libc
```

### Use `ecapture` to extract clear text data from tls connections


```bash-console
root# ./ecapture tls -m pcap -i eth0 --pcapfile=ecapture.pcapng host www.google.com and tcp port 443 
```
