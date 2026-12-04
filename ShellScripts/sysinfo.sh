
#!/bin/bash

# Author: Sarthak Singh
# Roll Number: 2061730467
# System Information Report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Sarthak Singh"
echo "Roll Number: 2061730467"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
lscpu | grep -E 'Model name|Core\(s\) per socket|Socket\(s\)'

echo ""
echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"

