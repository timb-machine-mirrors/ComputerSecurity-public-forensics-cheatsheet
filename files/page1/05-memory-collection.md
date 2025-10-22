# Memory Collection

### Full memory:
```bash-console
for1$ ssh root@host1 ./avml /dev/stdout > host1.avml
( OR local) host1# ./avml $(hostname).avml
( OR nc) for1$ nc -v -l -p [PORT] > host1.avml
         host1# ./avml /dev/stdout | nc for1 [PORT]
```

### Processes:
```bash-console
host1# export PID=12345; kill -STOP $PID
host1# cp /proc/$PID/exe $PID.exe
(   A) host1# gcore $PID
(or B) host1# gdb -p $PID # Type gcore, detach, exit
```
