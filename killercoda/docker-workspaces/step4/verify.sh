#!/bin/bash
set -e
remaining=$(kubectl -n default get workspace/ide pod/ide pvc/ide --ignore-not-found -o name)
if [[ -n "$remaining" ]]; then
  echo "Workspace, Pod, or PVC still exists: $remaining" >&2
  exit 1
fi
echo "done"
