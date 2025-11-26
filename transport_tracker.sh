#!/bin/bash

echo "=== Public Transport Delay Report ==="
echo "Generated at: $(date)"
echo "-------------------------------------"

read -r -d '' MOCK_JSON << EOF
{
  "arrivals": [
    { "id": "BUS-101", "scheduled_epoch": 1764177600, "predicted_epoch": 1764183600 },
    { "id": "BUS-102", "scheduled_epoch": 1764177600, "predicted_epoch": 1764177600 },
    { "id": "BUS-103", "scheduled_epoch": 1764177600, "predicted_epoch": 1764191600 }
  ]
}
EOF

echo "$MOCK_JSON" | jq -r '
  .arrivals[] | [.id, ((.predicted_epoch - .scheduled_epoch) / 60)] | @tsv
' | awk '{ delay=$2; flag=(delay>10) ? "🚨 DELAYED" : ""; printf "%-10s | %6.1f min | %s\n", $1, delay, flag }'
