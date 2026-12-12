#!/bin/bash

USERNAME=$(id -u)
mkdir -p /var/log/shell
LOG_FOLDER="/var/log/shell"
LOG_FILE="$LOG_FOLDER/$0.log"

# Here we have created a folder and using it for storing logs
# we also created a file for this program to store logs

if [ $USERNAME -ne 0 ]; then
 echo "Run with Sudo Access" | tee -a $LOG_FILE
 # Here tee is command, -a is for append
 exit 1
fi

VALIDATE(){
  if [ $1 -ne 0 ]; then
   echo "installing $2 is failure" | tee -a $LOG_FILE
   exit 1
  else 
   echo "installing $2 is success" | tee -a $LOG_FILE
  fi

}

dnf install nginx -y &>> $LOG_FILE
# & is for storing all logs >> is for redirecting the logs $LOG_FILE is log storage file
VALIDATE $? nginx


dnf install mysql -y &>> $LOG_FILE
VALIDATE $? mysql


dnf install nodejs -y &>> $LOG_FILE
VALIDATE $? nodejs