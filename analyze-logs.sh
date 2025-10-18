#!/bin/bash
# This script analyzes log files in a specified directory and summarizes the number of error, warning, and info messages.

LOG_DIR="/home/ap/bash_scripting/logs"
APP_LOG_FILE="$LOG_DIR/application.log"
SYS_LOG_FILE="$LOG_DIR/system.log"

ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")

echo "Analyzing log files in directory: $LOG_DIR"
echo "========================================="

echo -e "\nLog files modified in the last 24 hours:"
# echo -e "\n" # -e tells echo to interpret escape sequences like \n and output a newline character.
# use command substitution to list files modified in the last 24 hours
LOG_FILES_LIST=$(find $LOG_DIR -name "*.log" -mtime -1)
echo "$LOG_FILES_LIST"

echo -e "\nERROR tagged messages in application.log:"
echo "-----------------------------------------"
grep "${ERROR_PATTERNS[0]}" $APP_LOG_FILE

echo -e "\nCOUNT of ERROR and FATAL tagged messages in application.log:"
echo "ERROR msgs count: "; grep -c "${ERROR_PATTERNS[0]}" $APP_LOG_FILE
echo "FATAL msgs count: "; grep -c "${ERROR_PATTERNS[1]}" $APP_LOG_FILE

echo -e "\nCRITICAL tagged messages in system.log:"
echo "-----------------------------------------"
grep "${ERROR_PATTERNS[2]}" $SYS_LOG_FILE

echo -e "\nCOUNT of FATAL and CRITICAL tagged messages in system.log:"
echo "FATAL msgs count: "; grep -c "${ERROR_PATTERNS[1]}" $SYS_LOG_FILE
echo "CRITICAL msgs count: "; grep -c "${ERROR_PATTERNS[2]}" $SYS_LOG_FILE
echo "========================================="
