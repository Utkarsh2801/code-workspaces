Check that the cluster is ready and the local-path storage provisioner is available:

```bash
kubectl get nodes
kubectl get storageclass
kubectl get pods -n local-path-storage
```

The local-path StorageClass should be marked `(default)`.
