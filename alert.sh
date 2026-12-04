#!/bin/sh
trap 'kill 0' INT

# Door 4 tripwire: alert if the app is ever reachable directly
( while true; do
    if curl -s -m 2 -o /dev/null http://localhost:3000; then
      echo "ALERT [Door 4] app is reachable directly on port 3000"
    fi
    sleep 10
  done ) &

# Doors 2 and 3: alert on every block
docker compose logs -f --tail=0 gateway waf | grep --line-buffered -E ' (403|429) |ModSecurity' | while read -r line; do
  echo "ALERT $(date '+%H:%M:%S') $line"
done