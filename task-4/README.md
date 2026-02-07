# 🔵 TASK 4 — Autoscaling & Resource Management

## 🎯 Goal
Design a Kubernetes workload that demonstrates **production-grade resource management and autoscaling** using CPU-based Horizontal Pod Autoscaling (HPA).

The application must automatically **scale up under load** and **scale down when load is removed**, based on real-time metrics.

---

## 🧠 Concepts Covered
- CPU resource **requests and limits**
- Horizontal Pod Autoscaler (HPA)
- Metrics Server
- CPU-based scaling logic
- Pod behavior under load

---

## 📦 Application Overview
- **Container Image:** `k8s.gcr.io/hpa-example`
- **Workload Type:** Deployment
- **Autoscaling Range:** 1–5 replicas
- **Scaling Metric:** Average CPU utilization

---

## ❓ Why CPU Requests ≠ CPU Limits

CPU **requests** and **limits** serve different purposes:

- **CPU Request**
  - Minimum CPU guaranteed to the pod
  - Used by the scheduler to place pods on nodes
  - Used by HPA to calculate CPU utilization percentages

- **CPU Limit**
  - Maximum CPU the container is allowed to use
  - Enforced via CPU throttling
  - Not used directly by HPA for scaling decisions

Autoscaling decisions are based on **actual CPU usage relative to the requested CPU**, not the limit.

Incorrect values can cause:
- Over-scaling (requests too low)
- Slow scaling (requests too high)
- CPU throttling (limits too low)

---

## ⚙️ How HPA Makes Scaling Decisions

The Horizontal Pod Autoscaler continuously evaluates:

> **Current CPU usage vs requested CPU**

Conceptually, HPA uses the formula:

