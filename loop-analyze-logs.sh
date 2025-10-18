#!/bin/bash
# This script analyzes log files in a specified directory and summarizes the number of error, fatal, and critical messages.
# It generates a report and highlights files with excessive number of issues. Each issue can be FATAL, CRITICAL or ERROR.
# Set the threshold below, default is 10.
LOG_DIR="/home/ap/bash_scripting/logs"
ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")
REPORT_FILE="$LOG_DIR/log_analysis_report.txt"
ISSUES_THRESHOLD=2

echo "Analyzing log files in directory: $LOG_DIR" > "$REPORT_FILE"
echo "=========================================" >> "$REPORT_FILE" #second line onwards should be '>>'..to append!!

echo -e "\nLog files modified in the last 24 hours:" >> "$REPORT_FILE"
# echo -e "\n" # -e tells echo to interpret escape sequences like \n and output a newline character.
# use command substitution to list files modified in the last 24 hours
LOG_FILES_LIST=$(find $LOG_DIR -name "*.log" -mtime -1)
echo "$LOG_FILES_LIST" >> "$REPORT_FILE"

for LOG_FILE in $LOG_FILES_LIST; do
    echo -e "\n=========================================" >> "$REPORT_FILE"
    echo -e "\n===========Analyzing file: $LOG_FILE=====" >> "$REPORT_FILE"
    echo -e "\n=========================================" >> "$REPORT_FILE"
    
    for PATTERN in ${ERROR_PATTERNS[@]}; do
        echo "$PATTERN msgs count: " >> "$REPORT_FILE"
        ERROR_COUNT=$(grep -c "$PATTERN" "$LOG_FILE")
        echo $ERROR_COUNT >> "$REPORT_FILE"

        if [ $ERROR_COUNT -gt $ISSUES_THRESHOLD ]; then
            echo -e "\n ⚠️   Action Required: too many $PATTERN messages in $LOG_FILE"
        fi

        echo -e "\n$PATTERN tagged messages in $LOG_FILE:" >> "$REPORT_FILE"
        echo "-----------------------------------------" >> "$REPORT_FILE"
        grep "$PATTERN" "$LOG_FILE" >> "$REPORT_FILE"
        echo "-----------------------------------------" >> "$REPORT_FILE"
    done
    echo "=========================================" >> "$REPORT_FILE"
done
echo -e "\nLog analysis completed. Report saved to $REPORT_FILE"