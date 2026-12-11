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

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
 echo "run with sudo access"
fi
dnf install nginx -y