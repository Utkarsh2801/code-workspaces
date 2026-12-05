Inspect the resources that the operator reconciled:

```bash
kubectl -n default get pod ide -o wide
kubectl -n default get pvc ide
kubectl -n default get svc/ide endpoints/ide
kubectl -n default logs pod/ide -c workspace
```

Delete the workspace to exercise Kubernetes garbage-collection behavior:

```bash
kubectl delete workspace ide
kubectl get pod,pvc -n default
```

Because `storagePolicy` is `Delete`, deleting the `Workspace` removes the Pod and PVC when ownership cleanup completes. If they still appear, wait a moment before checking again.
