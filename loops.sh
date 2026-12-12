#!/bin/bash

# for i in {list of items}
# do
# code
# done

# for i in {1..100}
#  do
#   echo $i
#  done


# USERNAME=$(id -u)
# if [ $USERNAME -ne 0 ]; then
#  echo "Run with Sudo Access"
#  exit 1
# fi

# echo "You are running with sudo access"
# read -r -p "enter your package names" -a PACKAGES

# for i in "${PACKAGES[@]}"
#  do
#   dnf install $i -y
#   if [ $? -ne 0 ]; then
#    echo "$i installation is failure"
#   else
#    echo "$i installation is success"
#   fi
#  done
   



# create a script where we will be giving packages names to install,
# it should check root access, install given packages, verify whether package is already installed or not,
# stores logs

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
 echo "Run with sudo access"
 exit 1
fi

mkdir -p /var/log/loops
LOG_FILE=/var/log/loops/$0


read -r -p "Enter you package names to install" -a PACKAGES
for i in "${PACKAGES[@]}"
do
if [ $i -eq 0 ]; then
 echo "you didn't enter any pakcage name"
 exit -0
fi
done

for i in "${PACKAGES[@]}"
 do
  dnf list installed $i &>> $LOGFILE
  if [ $? -ne 0 ]; then
   echo "$i is installing now"
   dnf install $i -y &>> $LOGFILE
   echo "$i installation completed successfully"
  else
   echo "$i is already available, skipping now"
  fi
 done


  
