<br>

## Docker Workspaces on Kubernetes

This scenario deploys the Docker Workspaces Kubernetes operator in KillerCoda's free, ephemeral one-node Kubernetes environment.

The operator creates a code-server workspace as a Kubernetes Pod, with a PersistentVolumeClaim for `/workspace`. No Docker daemon or Docker socket is used.

The free scenario environment is limited to this one-hour session and one node. Pomerium, public DNS, and browser authentication are intentionally not installed; this lab demonstrates the Kubernetes control plane and resources.
