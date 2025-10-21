# Useful live-debug commands

###  Use chkrootkit or unhide to find hidden processes

```bash-console
host1# ./chkrootkit #Global checks
host1# ./chkproc -p 3 -v #Find hidden pids
host1# ./unhide-linux quick
```
### Use `ftrace` (loaded modules vs functions/modules ) 
```bash-console
host1# diff -u <(lsmod|tail -n +2|awk '{print $1}'|sort)  <(cat /sys/kernel/tracing/available_filter_functions |sed -n 's/.*\[\([^]]*\)\].*/\1/p' |sort|uniq)|tail -n +3|grep '^+'
```

### Use `tracee` to look for hooks
```bash-console
host1# timeout 30 ./tracee-ebpf-static --events hooked_proc_fops,hooked_syscall,hidden_kernel_module
```

### Check exec syscalls from running process

```bash-console
host1# strace -f -e execve -p $PID
```

### Using `ptcpdump` to check what process is doing a particular connection (and even from what container):

```bash-console
host1# ./ptcpdump -i any 'host www.google.com' #Who connects to www.google.com?
host1# ./ptcpdump -i any --container-name BBBB #What activity container BBBB has?
```

### Using `bpftrace` examples

```bash-console
host1# ./bpftrace -e 'tracepoint:syscalls:sys_enter_execve{
    printf("%s[%d]: file: %s, a[1]:%s a[2]:%s a[3]:%s\n", comm, pid, str(args->filename), str(args->argv[1]), str(args->argv[2]), str(args->argv[3]));
}' #All commands
host1# ./bpftrace -e 'uretprobe:/bin/bash:readline /comm=="bash"/ { time("%H:%M:%S ");printf("%-6d %s\n", pid, str(retval));}' # As typed in bash
host1# ./bpftrace -e 'uretprobe:/bin/bash:readline /pid == 1234/ { time("%H:%M:%S ");printf("%s\n", str(retval));}' #As typed in PID=1234
host1# ./bpftrace -e 'uprobe:libc:getaddrinfo { printf("%s(%d) queried DNS for %s\n", comm, pid, str(arg0));}' #DNS queries through libc
```

### Use `ecapture` to extract clear text data from tls connections


```bash-console
host1# ./ecapture tls -m pcap -i eth0 --pcapfile=ecapture.pcapng host www.google.com and tcp port 443 
```
