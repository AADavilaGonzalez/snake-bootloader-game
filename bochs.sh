export BXSHARE=/usr/share/bochs
bochs -q -dbg \
    "memory: guest=1, host=1" \
    "pci: enabled=0" \
    "clock: sync=realtime" \
    "floppya: 360k=$1, status=inserted" \
