# Memory Collection

## Full memory:
```bash-console
host1# ./avml /dev/stdout | nc forensics [PORT]
( OR local) host1# ./avml $(hostname).dmp
```
## Processes:
```bash-console
host1# export PID=12345; kill -STOP $PID
host1# cp /proc/$PID/exe $PID.exe
(   A) host1# gcore $PID
(or B) host1# gdb -p $PID # Type gcore, detach, exit
```

