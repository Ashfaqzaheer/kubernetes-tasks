# Task 2 — Config & Secrets Driven Application

## 🎯 Objective
Demonstrate injecting configuration and secrets into a Kubernetes application using best practices.

---

## 🔧 How Configs Are Injected

### ConfigMap
- Injected as an **environment variable**
- Used for non-sensitive values
- Example:
  APP_ENV → production

### Secret
- Mounted as a **file inside the container**
- Used for sensitive data
- Example:
  /etc/secret/DB_PASSWORD

---

## 🔐 ConfigMap vs Secret

| Feature        | ConfigMap        | Secret           |
|---------------|------------------|------------------|
| Sensitivity   | Non-sensitive    | Sensitive        |
| Encoding      | Plain text       | Base64 encoded   |
| Storage       | etcd             | etcd (encrypted) |
| Usage         | ENV / Volume     | ENV / Volume     |

---

## 🔄 How to Rotate Configuration

1. Update the ConfigMap:
   ```bash
   kubectl edit configmap app-config
