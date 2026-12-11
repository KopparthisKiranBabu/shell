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
# we can pass the arguments while executing this script i.e sh variable.sh prassu kiran
# Here prassu will be accessed by $1 and kiran is accessed by $2



#conversation - reading data from user dynamically using read

echo "enter your username"
read USERNAME
echo "enter your password"
read -s PASSWORD
# we need to hide the password while tying, so we can use -s 
echo "Your USERNAME is $USERNAME"
echo "Your PASSWORD is $PASSWORD"



#Using dynamic commands and accessing that data while script is executing

TIMESTAMP=$(date)
echo "Script executed at $TIMESTAMP"
# Here date is dynamic command. 
# () these brackets will be used to execute the date command within the braces.
#  $ symbol is used to access the data which is avaibale in the braces () and it assigns that value to variable TIMESTAMP


# calculate script execution time between start and end using seconds

STARTTIME=$(date +%s)
# Here %s gives time in seconds
echo "Script starts at $STARTTIME"

sleep 10
# This command is used to hold the script for 10 seconds

ENDTIME=$(date +%s)
echo "Script ended at $ENDTIME"

TOTALTIME=$(($ENDTIME-$STARTTIME))
# Here first braces are for maths calculation, second braces is for assignng the value to variable using $
echo "Script run time is $TOTALTIME seconds"


