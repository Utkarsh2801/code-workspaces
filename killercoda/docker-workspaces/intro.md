<br>

## Code Workspaces on Kubernetes

This scenario deploys the Code Workspaces Kubernetes operator in KillerCoda's free, ephemeral one-node Kubernetes environment.

The operator creates a code-server workspace as a Kubernetes Pod, with a PersistentVolumeClaim for `/workspace`. No Docker daemon or Docker socket is used.

You can open the editor through a temporary KillerCoda traffic link. The editor
and traffic link are **not password-protected**: anyone with the link can access
the workspace. Do not use real credentials, private code, or sensitive data.

The free scenario environment lasts up to one hour. All workspace data is lost
when the environment is deleted. Pomerium, public DNS, and browser authentication
are intentionally not installed.
