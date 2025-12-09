#!/bin/bash
# * * * * * /mnt/ssd/pritesh/ironfish.sh >> /mnt/ssd/pritesh/ironfish_cron.log 2>&1

# Set up PATH to include Node.js (required for cron)
export PATH="/home/pritesh/.nvm/versions/node/v24.11.1/bin:$PATH"

# full path to ironfish
IRONFISH="/home/pritesh/.nvm/versions/node/v24.11.1/bin/ironfish"  # replace with `which ironfish` output
DATADIR="/mnt/ssd/ironfish-data"

STATUS=$($IRONFISH status --datadir=$DATADIR 2>&1 | grep "Node:" | awk '{print $2}')

if [ -z "$STATUS" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: Could not determine IronFish status"
elif [ "$STATUS" != "STARTED" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] IronFish is $STATUS → starting..."
    nohup $IRONFISH start --datadir=$DATADIR > /dev/null 2>&1 &
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] IronFish is $STATUS (no action needed)"
fi
