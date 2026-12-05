#!/bin/bash
set -e
kubectl -n docker-workspace-system get deploy docker-workspaces-controller-manager >/dev/null
kubectl -n docker-workspace-system rollout status deploy/docker-workspaces-controller-manager --timeout=30s >/dev/null
echo "done"
