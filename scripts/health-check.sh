#!/bin/bash

echo "=== System Health Report ==="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo ""

echo "=== System Uptime ==="
uptime
echo ""

echo "=== CPU Information ==="
top -bn1 | head -n 5
echo ""

echo "=== Memory Usage ==="
free -h
echo ""

echo "=== Disc Usage ==="
df -h
echo ""
echo "End of the report"
echo "----"


