LOG_FILE="${1:-sample.log}"
REPORT_DATE=$(date +Y%-%m-%d)
REPORT_FILE="report_${REPORT_DATE}.txt"
echo "=== Log Analysis Report ($REPORT_DATE) ===" | tee "$REPORT_FILE"
echo "---------------------------------" | tee -a "$REPORT_FILE"
for KEYWORD in ERROR CRITICAL 404 500; do
    COUNT=$(grep -c "$KEYWORD" "$LOG_FILE" 2>/dev/null) 
    echo "$KEYWORD count: $COUNT" | tee -a "$REPORT_FILE"
done
echo "------------------------------------" | tee -a "$REPORT_FILE"
echo "Matched lines:" | tee -a "$REPORT_FILE"
grep -E "ERROR|CRITICAL|404|500" "$LOG_FILE" 2>/dev/null | tee -a "$REPORT_FILE"
echo "=== Saved to: $REPORT_FILE ==="
