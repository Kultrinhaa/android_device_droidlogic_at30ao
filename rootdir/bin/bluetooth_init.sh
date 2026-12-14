#!/vendor/bin/sh
#针对某些需要做特殊处理的蓝牙，放到这里来处理

#MT7920E模组蓝牙
cat /sys/bus/pci/devices/*/uevent | grep "PCI_ID=14C3:7961"
if [ $? == "0" ];then
	insmod /vendor/lib/modules/btmtk_uart_unify.ko
	/vendor/bin/uart_launcher -c 3000000 -f 3 -p /dev/ttyS1 &
fi
