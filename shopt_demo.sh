#!/bin/bash
touch Firmware.BIN
shopt -u nocaseglob
echo "Without nocaseglob: $(ls *.bin 2>/dev/null || echo 'No match')"

shopt -s nocaseglob
echo "With nocaseglob:    $(ls *.bin)"
rm -f Firmware.BIN
