qemu-system-i386 \
    -machine isapc \
    -cpu 486 \
    -m 1 \
    -drive file="$1",format=raw,if=floppy,index=0 \
    -gdb tcp::1234
