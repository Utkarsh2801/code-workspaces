#!/bin/bash
set -e
kubectl -n default get pod ide >/dev/null
kubectl -n default get pvc ide >/dev/null
kubectl -n default get svc ide >/dev/null
echo "done"
