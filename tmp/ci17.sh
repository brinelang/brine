cd ~/bci; ./brine build /mnt/c/Users/konar/code/brine/tmp/ps/min.br -o /tmp/mn >/dev/null 2>&1
objdump -d /tmp/mn --start-address=0x69d0 --stop-address=0x6a20 | tail -16
