#!/bin/bash

# for i in {list of items}
# do
# code
# done

# for i in {1..100}
#  do
#   echo $i
#  done


USERNAME=$(id -u)
if [ $USERNAME -ne 0 ]; then
 echo "Run with Sudo Access"
 exit 1
fi

echo "You are running with sudo access"
read -r -p "enter your package names" -a PACKAGES

for i in "${PACKAGES[@]}"
 do
  dnf install $i -y
  if [ $? -ne 0 ]; then
   echo "$i installation is failure"
  else
   echo "$i installation is success"
  fi
 done
   
