#!/bin/bash

echo "==Server Health Check=="
echo "Date: $(date)"
echo ""

echo "==Disk Usage=="
df -h | grep -v tmpfs

echo "==Memory=="
free -m

if pgrep -x "python3" > /dev/null
then
	echo "App is running"
else
	echo "App is not running"
fi
