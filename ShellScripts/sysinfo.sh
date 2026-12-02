
#!/bin/bash

# Author: Erina Khan
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Author: Erina Khan"
echo "Roll Number: REPLACE_WITH_ROLL_NUMBER"
echo "Date: $(date)"

echo ""
echo "---------- CPU INFORMATION ----------"

lscpu | grep -E 'Model name|^CPU\(s\):'

echo ""
echo "---------- MEMORY INFORMATION ----------"

free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "---------- TOP 3 CPU PROCESSES ----------"

ps aux --sort=-%cpu | head -4

echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
