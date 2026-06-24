#!/bin/bash

REPORT="system_report.txt"

echo "========================" > $REPORT
echo "System Health Report" >> $REPORT
echo "Date: $(date)" >> $REPORT
echo "========================" >> $REPORT

echo "" >> $REPORT
echo "CPU Load:" >> $REPORT
top -bn1 | grep "load average" >> $REPORT

echo "" >> $REPORT
echo "Memory Usage:" >> $REPORT
free -h >> $REPORT

echo "" >> $REPORT
echo "Disk Usage:" >> $REPORT
df -h >> $REPORT

echo "Report Generated Successfully"
