The operator created a Pod and a PVC for the editor:

```bash
kubectl -n default get pod ide -o wide
kubectl -n default get pvc ide
kubectl -n default get svc/ide endpoints/ide
```

**The editor has no authentication. Anyone with the traffic link can access
your workspace. Do not use passwords, tokens, private code, or sensitive data.**

Start port forwarding in the terminal and leave it running:

```bash
kubectl -n default port-forward --address 0.0.0.0 pod/ide 8080:8080
```

Once you see `Forwarding from 0.0.0.0:8080`, [open the code-server editor]({{TRAFFIC_HOST1_8080}}).
Alternatively, use the terminal's traffic/port menu and select port 8080.
In the editor, open the `/workspace` folder to use the PVC-backed storage.

Keep the terminal command running while using the editor; press Ctrl+C to stop
access when finished. The workspace remains until the session ends or you
delete it. All data is lost when the KillerCoda environment is deleted.
