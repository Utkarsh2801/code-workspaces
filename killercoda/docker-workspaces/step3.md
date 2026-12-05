Create a second workspace or inspect the sample workspace created during setup:

```bash
kubectl get workspace -A
kubectl describe workspace ide
kubectl get pod,pvc,service,endpoints,ingress -n default
```

The workspace status should show a running phase after the Pod and PVC are ready:

```bash
kubectl get ws ide -o jsonpath='{.status.phase}{"\n"}'
```
