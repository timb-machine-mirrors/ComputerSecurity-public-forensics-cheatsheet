# Volatility

### Generate profile (for redhat/alma9)
```bash-console
(redhat/alma9)  # dnf debuginfo-install kernel-$(uname -r)
$ dwarf2json linux --system-map /boot/System.map-$(uname -r) --elf /usr/lib/debug/lib/modules/$(uname -r)/vmlinux > mycustom.json
```
 
### List processes (with mycustom.json in local dir)
```bash-console
$ vol.py -s . --offline -f MYAVML_FILE linux.pslist
```

### List network
```bash-console
$ vol.py -s . --offline -f MYAVML_FILE linux.sockstat.Sockstat
```

### List modules
```bash-console
$ vol.py -s .  --offline -f MYAVML_FILE linux.lsmod.Lsmod
```

### Or use public 3rd party repo
```bash-console
$ BANNERS="https://github.com/Abyss-W4tcher/volatility3-symbols"
$ export BANNERS="${BANNERS}/raw/master/banners/banners.json"
$ vol.py -u "$BANNERS" -f MYAVML_FILE linux.pslist
```
