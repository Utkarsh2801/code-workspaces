Inspect the operator deployment and wait for its pod:

```bash
kubectl -n docker-workspace-system get deploy,pod,svc
kubectl -n docker-workspace-system rollout status deploy/docker-workspaces-controller-manager
```

The deployment is an in-cluster operator. It watches `Workspace` custom resources and has RBAC to create Pods, PVCs, Services, Endpoints, and Ingress resources.
