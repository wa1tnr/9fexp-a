#!/bin/sh

echo '        mouseport=ps2intellimouse'
echo '        vgasize=1024x768x32'
echo '        monitor=vesa'
echo

echo    '  press ENTER to continue'
read a

sleep 2

main_method() {
qemu-system-x86_64 -cpu host -m 1024 \
    -enable-kvm \
    -usb -device usb-tablet \
    -display gtk,zoom-to-fit=on \
    -net nic,model=virtio,macaddr=00:20:55:21:19:12 -net user \
    -device virtio-scsi-pci,id=scsi \
    -drive if=none,id=vd0,file=9front-rrr.qcow2.img \
    -device scsi-hd,drive=vd0 \
    -drive if=none,id=vd1,file=9front-11952.amd64.qcow2 \
    -device scsi-hd,drive=vd1,bootindex=0
}

main_method
exit 0


cat << _EOF__
  3.3.1.1

   qemu-img create -f qcow2 9front.qcow2.img 30G

   macaddr=00:20:91:37:33:77 -net user
_EOF__

# end.
