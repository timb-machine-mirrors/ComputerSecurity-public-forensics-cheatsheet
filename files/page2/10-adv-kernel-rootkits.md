# Advanced check kernel rootkits

### Use `ftrace` (loaded modules vs functions/modules ) 
```bash-console
host1# diff -u <(lsmod|tail -n +2|awk '{print $1}'|sort)  <(cat /sys/kernel/tracing/available_filter_functions |sed -n 's/.*\[\([^]]*\)\].*/\1/p' |sort|uniq)|tail -n +3|grep '^+'
```

### One byte read ftrace hooks
```bash-console
host1# diff -ur <(cat /sys/kernel/tracing/enabled_functions) <(dd if=/sys/kernel/tracing/enabled_functions bs=1)
```

### One byte read kallsyms
```bash-console
host1# diff -ur <(cat /proc/kallsyms) <(dd if=/proc/kallsyms bs=1)
```
