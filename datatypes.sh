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

echo "sum2 is $SUM2"
