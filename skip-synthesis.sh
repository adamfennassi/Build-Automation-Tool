##
## EPITECH PROJECT, 2023
## B-SYN-200-LIL-2-1-automakefile-adam.fennassi
## File description:
## skip-synthesis.sh
##

#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <prefix>"
  exit 1
fi

prefix=$1

ls -l | while read -r line; do
  user=$(echo $line | awk '{print $3}')
  file=$(echo $line | awk '{print $9}')
  
  if [[ $file == $prefix* ]]; then
    echo "$user $file"
  fi
done

