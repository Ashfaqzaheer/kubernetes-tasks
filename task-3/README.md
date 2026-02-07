# 🟠 TASK 3 — Stateful Application with Persistent Storage

## 🎯 Goal
Run a **stateful Redis workload** in Kubernetes that **retains data across pod restarts** using persistent storage.

---

## 🧠 Concepts Covered
- StatefulSets  
- PersistentVolumeClaims (PVCs)  
- StorageClasses  
- Pod identity  
- Volume lifecycle  

---

## 📦 Application Details
- **Image:** `redis:7-alpine`
- **Replicas:** 1
- **Storage Path:** `/data`
- **Service Type:** Headless Service

---

## ❓ Why StatefulSet Is Required

A **StatefulSet** is used when an application:
- Requires **stable pod identities** (e.g., `redis-0`)
- Needs **persistent storage** tied to a specific pod
- Must maintain **data consistency across restarts**

Redis stores data on disk. If a normal Pod or Deployment restarts, the data may be lost.  
StatefulSets ensure that:
- The pod name stays the same
- The same Persistent Volume is reattached after restart

---

## 🔁 Deployment vs StatefulSet

| Feature | Deployment | StatefulSet |
|------|-----------|------------|
| Pod names | Random | Stable (`redis-0`) |
| Storage | Ephemeral / shared | Dedicated PVC per pod |
| Scaling | Parallel | Ordered |
| Best for | Stateless apps | Databases, queues |

---

## 💾 How Storage Works on Mac (Docker Desktop)

When using **Kubernetes on Mac with Docker Desktop**:

- Kubernetes uses a **local StorageClass**
- Volumes are stored inside Docker Desktop’s VM disk
- PVCs are **dynamically provisioned**
- Deleting a pod **does NOT delete the volume**
- PVC lifecycle is independent of the pod lifecycle

This allows data to persist even when pods are recreated.

---

## 🚀 How to Deploy

Apply the manifests:

```bash
kubectl apply -f service.yaml
kubectl apply -f statefulset.yaml
