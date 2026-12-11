#!/bin/bash

# Redirections --> used to store the logs
# > --> used to Redirect the output.
# By default, only success output logs will be stored

# ex. ls -l > output.txt
# Here the log will be stored

# 1 is success and 2 is failure in redirections


# ls -l 1> output.txt --> stores the success logs
# lsasas -l 2> output.txt --> here command is wromg but we exeternally saying store the failure logs
# To avoid this success or failure logs, we use & symbol to store all the logs

# ls -l &> output.txt --> This will store all logs (success and failure)
# But previous output will override while using >
# so we should use >>
# ls -l &>> output.txt

# we can redirect/store the logs in /var/log/

USERNAME=$(id -u)
mkdir -p /var/log/shell
LOG_FOLDER="/var/log/shell"
LOG_FILE="$LOG_FOLDER/$0.log"

# Here we have created a folder and using it for storing logs
# we also created a file for this program to store logs

if [ $USERNAME -ne 0 ]; then
 echo "Run with Sudo Access"
 exit 1
fi

VALIDATE(){
  if [ $1 -ne 0 ]; then
   echo "installing $2 is failure"
   exit 1
  else 
   echo "installing $2 is success"
  fi

}

dnf install nginx -y &>> $LOG_FILE
# & is for storing all logs >> is for redirecting the logs $LOG_FILE is log storage file
VALIDATE $? nginx


dnf install mysql -y &>> $LOG_FILE
VALIDATE $? mysql


dnf install nodejs -y &>> $LOG_FILE
VALIDATE $? nodejs

