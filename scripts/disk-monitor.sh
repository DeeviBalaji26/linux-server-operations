
#!/bin/bash

THRESHOLD=80

echo "===== DISK MONITORING REPORT ====="
echo "Date: $(date)"
echo ""

echo "===== FILESYSTEM USAGE ====="
df -h
echo ""

echo "===== DISK USAGE WARNINGS ====="

df -P | awk -v limit="$THRESHOLD" '
NR > 1 {
    usage = $5
    gsub(/%/, "", usage)

    if (usage >= limit) {
        print "WARNING:", $6, "is", $5, "full"
        found = 1
    }
}
END {
    if (!found)
        print "All filesystems are below the threshold."
}'

echo ""

echo "===== END OF REPORT ====="
echo "----"

