#!/bin/bash

#Get the highest CPU percentage (located in roll 2 column 9 , strips away the decimal part) and put in variable
cpuperc=$(ps aux --sort=-%cpu | awk 'NR==2 {print $3}' | cut -d. -f1)

#Get the name of the specific process causing the spike (located in roll 2  column 12) and put in variable
procname=$(ps aux --sort=-%cpu | awk 'NR==2 {print $11}' )

threshold=80

#conditions to check if process crossed the threshold
if [ "$cpuperc" -gt "$threshold" ]; then

#outcome:an alarm is raised. message is put in variabe
    alert_msg="ALERT! '$procname' has crossed the safety threshold! Current usuage: $cpuperc"


#message is sent to gmail. 
    echo "$alert_msg" | mailx -s "CRITICAL CPU ALERT" a*****@gmail.com

fi

