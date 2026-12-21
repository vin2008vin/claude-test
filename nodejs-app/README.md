# Node.js Helm chart

Deploys an existing Node.js container image as a Kubernetes Deployment, exposed through a ClusterIP Service. Optional Ingress support is included.

## Prerequisites
- Kubernetes cluster and `kubectl` configured
- Helm 3+
- A Node.js application image available to your cluster

The container should listen on port `3000` by default and ideally serve `GET /` with a successful HTTP response for the default probes.

## Configure
Update `values.yaml`, especially:

```yaml
image:
  repository: your-dockerhub-username/your-nodejs-app
  tag: "1.0.0"
containerPort: 3000
```

If your app uses a different port, change `containerPort`. Set `livenessProbe.path` and `readinessProbe.path` to an endpoint that returns HTTP 2xx/3xx.

## Install
```bash
helm lint ./nodejs-app
helm template nodejs ./nodejs-app
helm upgrade --install nodejs ./nodejs-app --namespace app --create-namespace
```

Override image details at install time:
```bash
helm upgrade --install nodejs ./nodejs-app   --namespace app --create-namespace   --set image.repository=mydockerid/my-node-api   --set image.tag=1.0.0
```

## Verify and access
```bash
kubectl get pods -n app
kubectl get svc -n app
kubectl rollout status deployment/nodejs-nodejs-app -n app
kubectl port-forward svc/nodejs-nodejs-app 8080:80 -n app
```

Open `http://localhost:8080`.

## Uninstall
```bash
helm uninstall nodejs -n app
```

## Notes
- The chart deploys an image; it does not build your Node.js source code or create a Docker image.
- The default security context runs as UID 10001. Ensure your image supports non-root execution, or override `securityContext` in `values.yaml`.
- For production, use an immutable image tag (not `latest`), configure secrets through Kubernetes Secrets/external secret management, and set appropriate resource requests/limits.
