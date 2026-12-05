#!/bin/bash
set -e
kubectl -n default get workspace ide >/dev/null
phase=$(kubectl -n default get workspace ide -o jsonpath='{.status.phase}')
[[ "$phase" == "running" ]]
kubectl -n default get pod ide >/dev/null
kubectl -n default get pvc ide >/dev/null
echo "done"
