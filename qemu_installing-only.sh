#!/bin/sh

echo    '      I am the first line you should see.'

echo    '      I am the first line you should see.'
echo    '      I am the first line you should see.'
echo    '      I am the first line you should see.'
echo    '      I am the first line you should see.'
echo
echo    '  fshalt is what shuts down 9front easily here.'
echo
echo    "  The last thing you type in the > prompt is 'boot' to make it do so."
echo

echo '        mouseport=ps2intellimouse'
echo '        vgasize=1024x768x32'
echo '        monitor=vesa'
echo

echo    '  press ENTER to continue,'
echo    '    and press any key (once inside 9front)'
echo -n '    to enter the above items at the > prompt: '
read a

sleep 2
# echo
# echo sleeping long enough for you to change to a new desktop.
# sleep 8

echo This script does not run unedited.  Please edit it.
exit 0

qemu-system-x86_64 -cpu host -m 1024 \
    -enable-kvm \
    -net nic,model=virtio,macaddr=??:??:??:??:??:?? -net user \
    -device virtio-scsi-pci,id=scsi \
    -drive if=none,id=vd0,file=9front.qcow2.img \
    -device scsi-hd,drive=vd0 \
    -drive if=none,id=vd1,file=9front-11952.amd64.qcow2 \
    -device scsi-hd,drive=vd1,bootindex=0

exit 0

    # edit me up there: -net nic,model=virtio,macaddr=11:22:33:44:55:66 -net user \

cat << _EOF__
  3.3.1.1

   qemu-img create -f qcow2 9front.qcow2.img 30G

   macaddr=00:20:91:37:33:77 -net user
_EOF__

# end.
