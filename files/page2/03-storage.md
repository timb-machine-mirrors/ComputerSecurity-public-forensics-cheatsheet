# Storage Analysis

### Metadata Timeline with The Sleuth Kit
```bash-console
for1$ mmls image.dd
for1$ fls -o 20992 -r -m / image.dd > fls_20992.txt
for1$ for file in fls_*.txt; do mactime -b $file > “${file/.txt/.timeline}"; done
```

### Unallocated space
```bash-console
for1$ blkls image.dd > ~/evidence/unallocated.blkls
```

### Mount XFS image
```bash-console
for1# mount -t xfs host1.dd /evdisk -o loop,ro,nouuid,norecovery
```

### Ext4 journal recovery
```bash-console
for1$ debugfs -R 'dump <8> ./journal' host1.dd
for1$ ext4magic -j journal -m -d output
```
