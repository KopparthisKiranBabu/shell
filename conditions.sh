#!/bin/bash

# -gt -> greater than
# -lt -> less than
# -ne -> not equal
# -eq -> equal

# if [ expression ]; then
#  <code>
# fi

# if [ expression ]; then
#  <code>
# else 
#  <code>
# fi


# if [ expression ]; then
#  <code>
# elif [ expression ]; then 
#  <code>
# else
#  <code>
# fi


# Exit codes are from 0 to 127
# 0 is success
# remaining all are failures

# To get user id of a user
# USERID=$(id -u)
# echo "User id is : $USERID"

# To get root user id
# USERID=$(sudo id -u)
# echo "Rioot User id is : $USERID"

# Root user id is 0 and all other id's are greater than 0

# exit 1 is used to set the exit for the script manually


# Program 1

# AGE=18
# if [ $AGE -gt 18 ]; then 
#  echo "$AGE is eligible to vote"
# elif [ $AGE -lt 18 ]; then
#  echo "$AGE is not eligible to vote"
# else
#  echo "$AGE is just quilified to vote"
# fi


# Program 2

# USERID=$(sudo id -u)

# if [ $USERID -eq 0 ]; then
#  echo "eligible for installation"
# else
#  echo "Not eligible for installation"
# fi


# Program 3

# USERID=$(id -u)

# if [ $USERID -ne 0 ]; then
#  echo "run with sudo access"
# fi
# dnf install nginx -y

# Here when we run above program-3, if sudo access is not there means i will execute if statements.
# Along with if statement, we will get a system error as well.
# This is because the script is still running even though we got an error because system won't aware of our customized code.
# we need set manual exit for the code.

# program - 4

# USERID=$(id -u)

# if [ $USERID -ne 0 ]; then
#  echo "run with sudo access"
#  exit 1
# fi
# echo "installing nginx "
# dnf install nginx -y

# Here we set manual exit for the script. if the script detects an error, it will stop executing the script from there.
# exit 1 command is used for this purpose

# program - 5

# USERID=$(id -u)

# if [ $USERID -ne 0 ]; then
#  echo "run with sudo access"
#  exit 1
# fi

# echo "installing nginx "
# dnf install nginx -y

# if [ $? -ne 0 ]; then
#  echo "installing nginx is failure"
#  exit 1
# else
#  echo "installing nginx is successful"
# fi