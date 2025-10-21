# Volatility

### Generate profile (for redhat/alma9)
```bash-console
host1# dnf debuginfo-install kernel-$(uname -r)
for1$ dwarf2json linux --system-map /boot/System.map-$(uname -r) --elf /usr/lib/debug/lib/modules/$(uname -r)/vmlinux > mycustom.json
```
 
### List processes (with mycustom.json in local dir)
```bash-console
for1$ ./vol.py -s . --offline -f MYAVML_FILE linux.pslist
```

### List network
```bash-console
for1$ ./vol.py -s . --offline -f MYAVML_FILE linux.sockstat.Sockstat
```

### Or use public 3rd party repo
```bash-console
for1$ BANNERS="https://github.com/Abyss-W4tcher/volatility3-symbols"
for1$ export BANNERS="${BANNERS}/raw/master/banners/banners.json"
for1$ ./vol.py -u "$BANNERS" -f MYAVML_FILE linux.pslist
```
