#!/bin/bash
#live commands are saved in the following variables 

cpu=$(ps aux --sort=-%cpu | head -n 5)
ram=$(ps aux --sort=-%mem | head -n 5)
runtime=$(uptime)
rqdate=$(date)

echo "TOP RUNNING PROCESSES : "

echo "$cpu"					#the variables are called

echo "=============================="

echo "TOP PROGRAMS : "

echo "$ram"

echo "==============================="


echo "RUNTIME :  "

echo "$runtime"

echo "================================"


echo "This was delivered on the "$rqdate"    "

echo "================================="
echo "================================="

