load ${devtype} ${devnum}:${distro_bootpart} ${kernel_addr_r} Image
load ${devtype} ${devnum}:${distro_bootpart} ${fdt_addr_r} sun50i-h618-x9turbo.dtb
setenv bootargs console=ttyS0,115200 earlycon=uart8250,mmio32,0x05000000 loglevel=8 ignore_loglevel clk_ignore_unused root=PARTUUID=0e553abe-02 rootwait rw
booti ${kernel_addr_r} - ${fdt_addr_r}
