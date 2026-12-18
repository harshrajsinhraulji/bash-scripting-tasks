#!/bin/bash
echo "Before shift: \$1=$1, \$2=$2, \$#=$#"
shift
echo "After shift:  \$1=$1, \$2=$2, \$#=$#"
