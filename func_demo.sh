#!/bin/bash
BOARD="GLOBAL_DEFAULT"

flash_board() {
    local BOARD="$1"
    local INTERFACE="$2"
    echo "Inside function -> Flashing $BOARD via $INTERFACE"
}

flash_board "STM32F4" "SWD"
echo "Outside function -> Global BOARD is still: $BOARD"
