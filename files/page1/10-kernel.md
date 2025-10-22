## Kernel  Rootkits

- Compare `lsmod` and modules listed in `/proc/kallsyms` and `/sys/kernel/tracing/available_filter_functions` [hidden-module-finder.sh](https://gitlab.cern.ch/ComputerSecurity/public/forensics-toolkit)
- Check /proc/sys/kernel/tainted (<https://docs.kernel.org/admin-guide/tainted-kernels.html>) (flagbits 12 and 13)
- Check module taint\_flag: `for i in /sys/module/*/taint; do echo $i && cat $i;done` (O: out of tree, E: unsigned module)
