#!/bin/bash


# special variables
# special variables can be treated within double quotes only
# special variables are predefined in shell

echo "$1, $2, .. $n These are special variables"
echo "ALL variables passed to script : $@"
echo "Number of variables passed to script : $#"
echo "running script name : $0"
echo "Presnet working directory : $PWD"
echo "who is running or which user is running the script : $USER"
echo "user home directory : $HOME"
echo "Process id of the script : $$"

sleep 10 &
# & is used to make this command run in background

echo "Background process id : $1"
echo "Exit status of previous command : $?"

