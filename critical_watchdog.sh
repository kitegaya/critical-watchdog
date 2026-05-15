#!/bin/bash
LOG_FILE="$1"
DATE=$(date +%Y%m%d)
REPORT_FILE="critical_report_${DATE}.txt"
echo "Critical Error Report - Generated on $(date)" > "$REPORT_FILE"
grep CRITICAL "$LOG_FILE" >> "$REPORT_FILE"
echo "------------------------------------" >> "$REPORT_FILE"
echo "Total critical errors: $(grep -c CRITICAL "$LOG_FILE")" >> "$REPORT_FILE"
echo "Report saved to $REPORT_FILE"

