# Useful live-debug commands

```bash-console
   #Check exec syscalls from running process
# strace -f -e execve -p $PID
   # Check all bash commands being executed in real-time using uproberet
```

Using `bpftrace`

```bash-console
    # All commands executed
# bpftrace -e 'tracepoint:syscalls:sys_enter_execve{
    printf("%s[%d]: file: %s, a[1]:%s a[2]:%s a[3]:%s\n", comm, pid, str(args->filename), str(args->argv[1]), str(args->argv[2]), str(args->argv[3]));
}'
   #  Commands as typed in by any running bash
# bpftrace -e 'uretprobe:/bin/bash:readline /comm=="bash"/ { time("%H:%M:%S  "); printf("%-6d %s\n", pid, str(retval));}'
   #  Commands as typed in by a running bash with PID=1234
# bpftrace -e ' uretprobe:/bin/bash:readline /pid == 1234/ { time("%H:%M:%S  "); printf("%s\n", str(retval)); }'
   #  DNS queries
# bpftrace -e 'uprobe:libc:getaddrinfo { printf("%s(%d) queried DNS for %s\n", comm, pid, str(arg0));}'
```

Using `ptcpdump` to check what process is doing a particular connection (and even from what container):

```bash-console
   # Who is connecting to www.google.com ?
# ptcpdump -i any 'host www.google.com'
   # What activity a container named BBBB has?
# ptcpdump -i any --container-name BBBB
```

Use `ecapture` to extract clear text data from tls connections

```bash-console
   # Capture https traffic to/from www.google.com
# ecapture tls -m pcap -i eth0 --pcapfile=ecapture.pcapng host www.google.com and tcp port 443
```

