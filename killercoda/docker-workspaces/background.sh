#!/bin/bash
set -euo pipefail

repo="https://github.com/Utkarsh2801/docker-workspaces.git"
source_dir="/root/docker-workspaces"

if [[ ! -d "$source_dir/.git" ]]; then
  git clone --depth 1 --branch main "$repo" "$source_dir"
fi

kubectl apply -f "$source_dir/config/crd/bases/workspaces.example.com_workspaces.yaml"

kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-provisioner/v0.0.31/deploy/local-path-storage.yaml
kubectl patch storageclass local-path -p '{"metadata":{"annotations":{"storageclass.kubernetes.io/is-default-class":"true"}}}'
kubectl -n local-path-storage rollout status deploy/local-path-provisioner --timeout=120s

kubectl apply -f "$source_dir/killercoda/docker-workspaces/manifests/operator.yaml"
kubectl -n docker-workspace-system rollout status deploy/docker-workspaces-controller-manager --timeout=180s

kubectl apply -f "$source_dir/killercoda/docker-workspaces/manifests/sample.yaml"

for _ in $(seq 1 60); do
  if kubectl -n default get pod ide -o jsonpath='{.status.phase}' 2>/dev/null | grep -qx Running; then
    touch /tmp/docker-workspaces-ready
    exit 0
  fi
  sleep 2
done

echo "Workspace did not reach Running state; inspect kubectl get pods,pvc -A" >&2
exit 1
