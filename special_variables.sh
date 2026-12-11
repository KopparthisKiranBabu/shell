#!/bin/bash


# special variables
# special variables can be treated within double quotes only
# special variables are predefined in shell

echo "$1, $2, .. $n These are special variables to access the data dynamically"
echo "ALL variables passed to script : $@"
echo "ALL variables passed to script : $*"
# $@ and $* difference is $@ will treat the each argument seperately but $* will treat all arguments as sigle argument
echo "Number of variables passed to script : $#"
echo "running script name : $0"
echo "Presnet working directory : $PWD"
echo "who is running or which user is running the script : $USER"
echo "user home directory : $HOME"
# The PWD, USER< HOME should be in capital letters only
echo "Process id of the script : $$"

sleep 10 &
# & is used to make this command run in background

echo "Process id of recently executed background process : $!"
echo "Exit status of previous command : $?"


To get user id of a user
USERID=$(id -u)
echo "User id is : $USERID"

To get root user id
USERID=$(sudo id -u)
echo "Rioot User id is : $USERID"