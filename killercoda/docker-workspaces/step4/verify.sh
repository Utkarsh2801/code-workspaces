#!/bin/bash
set -e
if ! response=$(curl --location --fail --silent --show-error --max-time 5 http://127.0.0.1:8080/); then
  echo "Start the port-forward command and leave it running before checking." >&2
  exit 1
fi
if ! grep -q 'code-server' <<< "$response"; then
  echo "Port 8080 is not serving the code-server editor." >&2
  exit 1
fi
echo "done"
