#!/bin/bash

# Datatype is usually the type of data we are storing in variabe
# Major datatypes in shell is Number and String
# Everything is String in shell
# There is no major prominance of datatypes in shell.
# we can declare the variables without giving datatypes 


NUM1=100
NUM2=200

SUM1=$(($NUM1+$NUM2))

echo "sum1 is $SUM1"

NUM3=kiran
SUM2=$(($NUM1+$NUM3))
# Inside $((...)) arithmetic expansion, the shell evaluates kiran as an unset shell variable (not a literal string), which defaults to 0 in arithmetic context, computing 100 + 0 = 100.
# If a variable named kiran exists and holds a valid integer (such as kiran=25), the shell substitutes that value instead (100 + 25 = 125), whereas a non-numeric value causes an arithmetic evaluation error.

echo "sum2 is $SUM2"



#Array
#Array is list of continous strings

FRUITS=("Apple" "Banana" "Guava")
echo "Fruits are ${FRUITS[@]}"

# index starts from 0 and maximum size is size-0
# ending fruit is ${FRUITS[-1]}

echo "Ending Fruit is ${FRUITS[-1]}"