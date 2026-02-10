# Multi-Environment Helm App

This Helm chart deploys an NGINX application with environment-specific
configuration using values override files.

---

## 🎯 Why Helm?

Helm is used in real organizations to:
- Standardize Kubernetes deployments
- Manage configuration per environment
- Enable safe upgrades & rollbacks
- Version infrastructure as code
- Reduce YAML duplication

---

## 🚀 Install Per Environment

### Dev
```bash
helm install helm-app-dev ./helm-app -f values-dev.yaml
