#!/bin/bash

MOCK_JSON='[
  {"id": "BUS-101", "scheduled_epoch": 1764177600, "predicted_epoch": 1764178200},
  {"id": "BUS-102", "scheduled_epoch": 1764177600, "predicted_epoch": 1764177600},
  {"id": "BUS-103", "scheduled_epoch": 1764177600, "predicted_epoch": 1764179000}
]'

echo "=== Public Transport Delay Report ==="
echo "Generated at: $(date)"
echo "-------------------------------------"
echo ""

echo "$MOCK_JSON" | grep -o '{[^}]*}' | while read -r line; do
    id=$(echo "$line" | sed -n 's/.*"id": *"\([^"]*\)".*/\1/p')
    sched=$(echo "$line" | sed -n 's/.*"scheduled_epoch": *\([0-9]*\).*/\1/p')
    pred=$(echo "$line" | sed -n 's/.*"predicted_epoch": *\([0-9]*\).*/\1/p')

    delay_min=$(( (pred - sched) / 60 ))
    if [ "$delay_min" -ge 10 ]; then
        status="🚨 DELAYED"
    else
        status=""
    fi
    printf "%-10s | %6d min | %s\n" "$id" "$delay_min" "$status"
done

echo ""
