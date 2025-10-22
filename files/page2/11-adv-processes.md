# Advanced processes

### Using `bpftrace` examples

```bash-console
host1# ./bpftrace -e 'tracepoint:syscalls:sys_enter_execve{
    printf("%s[%d]: file: %s, a[1]:%s a[2]:%s a[3]:%s\n", comm, pid, str(args->filename), str(args->argv[1]), str(args->argv[2]), str(args->argv[3]));
}' #All commands
host1# ./bpftrace -e 'uretprobe:/bin/bash:readline /comm=="bash"/ { time("%H:%M:%S ");printf("%-6d %s\n", pid, str(retval));}' # As typed in bash
host1# ./bpftrace -e 'uretprobe:/bin/bash:readline /pid == 1234/ { time("%H:%M:%S ");printf("%s\n", str(retval));}' #As typed in PID=1234
host1# ./bpftrace -e 'uprobe:libc:getaddrinfo { printf("%s(%d) queried DNS for %s\n", comm, pid, str(arg0));}' #DNS queries through libc
```