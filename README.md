# Kubernetes Platform Demo

This repository is a production-style, beginner-friendly Kubernetes platform demo for a DevOps portfolio. It deploys a simple NGINX application with best-practice manifests, Helm chart basics, automation scripts, and horizontal autoscaling.

## What is included
- `namespace.yaml` — dedicated namespace `demo-platform`.
- `deployment.yaml` — NGINX Deployment (2 replicas by default) with resource requests/limits, liveness/readiness probes, and usage of ConfigMap & Secret.
- `configmap.yaml` — environment-style configuration consumed by the pod.
- `secret.yaml` — example opaque secret (base64 values). Replace in production.
- `service.yaml` — ClusterIP service exposing the pods internally.
- `ingress.yaml` — Ingress resource annotated for nginx-ingress controller.
- `hpa.yaml` — HorizontalPodAutoscaler (CPU utilization based).
- `helm-chart/` — basic Helm chart metadata and templates to install via Helm.
- `scripts/deploy.sh` and `scripts/cleanup.sh` — convenience scripts for local deployments.

## Architecture

The demo is intentionally simple to show standard platform building blocks:

- Namespace isolation: resources are kept inside `demo-platform`.
- Config and secrets: configuration is separated from code via `ConfigMap` and `Secret` and injected using `envFrom`.
- Deployment: NGINX runs in a Deployment with resource requests and limits to encourage stable scheduling.
- Service & Ingress: `ClusterIP` service exposes the pods; an `Ingress` routes external traffic (requires an ingress controller).
- HPA: autoscaling reacts to CPU utilization, demonstrating platform-level resilience.

## Quickstart (local cluster)

Requirements: kubectl configured, a Kubernetes cluster (minikube, kind, or cloud), and an ingress controller (e.g., nginx-ingress).

1. Apply everything (kubectl):

```bash
./scripts/deploy.sh
```

2. Verify resources:

```bash
kubectl get all -n demo-platform
kubectl get hpa -n demo-platform
```

3. Access the app:

- If using `minikube` you can run `minikube tunnel` and add an entry to `/etc/hosts` pointing `demo.local` to the ingress IP.
- If using a cloud load balancer, point DNS `demo.local` to the ingress address.

4. Helm install (optional):

```bash
helm install demo ./helm-chart --values ./helm-chart/values.yaml
```

5. Cleanup:

```bash
./scripts/cleanup.sh
# optionally: kubectl delete namespace demo-platform
```

## Security & production notes

- Replace example base64 secrets with a proper secret management solution (Vault, AWS Secrets Manager).
- Use TLS for Ingress (cert-manager) with Let's Encrypt for production domains.
- Lock down RBAC and network policies.
- Implement image scanning and supply-chain checks.

## Future improvements

- Add CI/CD pipeline examples (GitHub Actions) to lint manifests, run tests, and deploy to environments.
- Include automated tests (kubeconform/konk) and a preview environment using GitOps.
- Demonstrate canary or blue/green deployment strategies.

## License

MIT
# Kubernetes Platform Demo

This repository is a production-style, beginner-friendly Kubernetes platform demo for a DevOps portfolio. It deploys a simple NGINX application with best-practice manifests, Helm chart basics, automation scripts, and horizontal autoscaling.

## What is included
- `namespace.yaml` — dedicated namespace `demo-platform`.
- `deployment.yaml` — NGINX Deployment (2 replicas by default) with resource requests/limits, liveness/readiness probes, and usage of ConfigMap & Secret.
- `configmap.yaml` — environment-style configuration consumed by the pod.
- `secret.yaml` — example opaque secret (base64 values). Replace in production.
- `service.yaml` — ClusterIP service exposing the pods internally.
- `ingress.yaml` — Ingress resource annotated for nginx-ingress controller.
- `hpa.yaml` — HorizontalPodAutoscaler (CPU utilization based).
- `helm-chart/` — basic Helm chart metadata and `values.yaml` for bootstrapping.
- `scripts/deploy.sh` and `scripts/cleanup.sh` — convenience scripts for local deployments.

## Architecture

The demo is intentionally simple to show standard platform building blocks:

- Namespace isolation: resources are kept inside `demo-platform`.
- Config and secrets: configuration is separated from code via `ConfigMap` and `Secret` and injected using `envFrom`.
- Deployment: NGINX runs in a Deployment with resource requests and limits to encourage stable scheduling.
- Service & Ingress: `ClusterIP` service exposes the pods; an `Ingress` routes external traffic (requires an ingress controller).
- HPA: autoscaling reacts to CPU utilization, demonstrating platform-level resilience.

## Quickstart (local cluster)

Requirements: kubectl configured, a Kubernetes cluster (minikube, kind, or cloud), and an ingress controller (e.g., nginx-ingress).

1. Apply everything:

```bash
./scripts/deploy.sh
```

2. Verify resources:

```bash
kubectl get all -n demo-platform
kubectl get hpa -n demo-platform
```

3. Access the app:

- If using `minikube` you can run `minikube tunnel` and add an entry to `/etc/hosts` pointing `demo.local` to the ingress IP.
- If using a cloud load balancer, point DNS `demo.local` to the ingress address.

4. Cleanup:

```bash
./scripts/cleanup.sh
# optionally: kubectl delete namespace demo-platform
```

## Security & production notes

- Replace example base64 secrets with a proper secret management solution (Vault, AWS Secrets Manager).
- Use TLS for Ingress (cert-manager) with Let's Encrypt for production domains.
- Lock down RBAC and network policies.
- Implement image scanning and supply-chain checks.

## Future improvements

- Add a full Helm chart with templates for all manifests and support for feature flags in `values.yaml`.
- Add CI/CD pipeline examples (GitHub Actions) to lint manifests, run tests, and deploy to environments.
- Include automated tests (kubeconform/konk) and a preview environment using GitOps.
- Demonstrate canary or blue/green deployment strategies.

## License

MIT

