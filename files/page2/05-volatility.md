# Volatility

## Generate profile (for redhat/alma9, need same kernel than victim)
```bash-console
(redhat/alma9)  # dnf debuginfo-install kernel-$(uname -r)
$ dwarf2json linux --system-map /boot/System.map-$(uname -r) --elf /usr/lib/debug/lib/modules/$(uname -r)/vmlinux > mycustom.json
```
 
### List processes (with mycustom.json in local dir)
```bash-console
$ vol.py -s . --offline -f MY_AVML_MEM_FILE linux.pslist
```

### List network
```bash-console
$ vol.py -s . --offline  -f MY_AVML_MEM_FILE linux.sockstat.Sockstat
```

### List modules
```bash-console
$ vol.py -s .  --offilne -f MY_AVML_MEM_FILE linux.lsmod.Lsmod
```

### Or use public 3rd party repo
```bash-console
$ vol.py -u 'https://github.com/Abyss-W4tcher/volatility3-symbols/raw/master/banners/banners.json' -f MY_AVML_MEM_FILE linux.pslist
```
