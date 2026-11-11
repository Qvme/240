load ${devtype} ${devnum}:${distro_bootpart} ${kernel_addr_r} Image
load ${devtype} ${devnum}:${distro_bootpart} ${fdt_addr_r} sun50i-h618-x9turbo.dtb
load ${devtype} ${devnum}:${distro_bootpart} ${ramdisk_addr_r} rootfs.cpio.gz
setenv bootargs console=ttyS0,115200 earlycon=uart8250,mmio32,0x05000000 loglevel=8 ignore_loglevel clk_ignore_unused
booti ${kernel_addr_r} ${ramdisk_addr_r}:${filesize} ${fdt_addr_r}
