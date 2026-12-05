#!/bin/bash
set -e
kubectl get storageclass local-path >/dev/null
kubectl get nodes >/dev/null
kubectl -n local-path-storage get deploy local-path-provisioner >/dev/null
echo "done"
