
#!/bin/bash

echo "===== SYSTEM LOG SUMMARY ====="
echo "Date: $(date)"

ERRORS=$(journalctl -p err --since today --no-pager -q -o cat | wc -l)

WARNINGS=$(journalctl -p warning..warning --since today --no-pager -q -o cat | wc -l)

echo ""

echo "===== LOG STATISTICS ====="
echo "Error and critical log lines: $ERRORS"
echo "Warning log lines: $WARNINGS"
echo ""

echo "===== RECENT ERRORS ====="
journalctl -p err --since today -n 10 --no-pager
echo ""

echo "===== RECENT WARNINGS ====="
journalctl -p warning..warning --since today -n 10 --no-pager
echo ""

echo "===== END OF REPORT ====="
echo "-----"
