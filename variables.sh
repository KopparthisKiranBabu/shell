#!/bin/bash

#conversation - manual way

echo "friend :: Hey kiran. How's going?"
echo "kiran :: Awwww that's a question.... its fine"
echo "friend :: you gone through tough phases but what a comeback with great success story"
echo "kiran :: yaa. thanks buddy"




#conversation - using varibales

PERSON1=firend
PERSON2=Kiran
# no space between PERSON and =
# we can access variable using $
echo "$PERSON1 :: Hey kiran. How's going?"
echo "$PERSON2 :: Awwww that's a question.... its fine"
echo "$PERSON1 :: you gone through tough phases but what a comeback with great success story"
echo "$PERSON2 :: yaa. thanks buddy"



#conversation - using special varibales

PERSON1=$1
PERSON2=$2
# $1 is special variable where we can access data dynamically
echo "$PERSON1 :: Hey kiran. How's going?"
echo "$PERSON2 :: Awwww that's a question.... its fine"
echo "$PERSON1 :: you gone through tough phases but what a comeback with great success story"
echo "$PERSON2 :: yaa. thanks buddy"




#conversation - reading data from user dynamically using read

echo "enter your username"
read USERNAME
echo "enter your password"
read -s PASSWORD
# we need to hide the password while tying, so we can use -s 
echo "Your USERNAME is $USERNAME"
echo "Your PASSWORD is $PASSWORD"



