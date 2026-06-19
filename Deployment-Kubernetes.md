# Kubernetes 部署

本文档介绍使用 Helm Chart 将 IMBoy 部署到 Kubernetes 集群。适用于需要高可用、弹性扩容的生产环境。

---

## 前置要求

- Kubernetes 1.28+
- Helm 3.12+
- 已安装 cert-manager（用于自动 TLS）
- 已配置 Ingress Controller（推荐 nginx-ingress）
- 外部 PostgreSQL 18+（或使用集群内 CloudNativePG）
- 外部 S3 兼容存储（Garage、AWS S3 或 MinIO）

---

## 快速部署

### 1. 添加 Helm 仓库

```bash
helm repo add imboy https://charts.imboy.pub
helm repo update
```

### 2. 创建配置文件

```yaml
# values.yaml
image:
  repository: ghcr.io/imboy-pub/imboy
  tag: "latest"

replicaCount: 2

env:
  IMBOY_DOMAIN: "yourdomain.com"
  IMBOY_JWT_SECRET: "your-random-secret-32chars-minimum"
  HTTP_PORT: "8080"

database:
  host: "postgres.example.com"
  port: 5432
  name: "imboy"
  user: "imboy"
  # 密码通过 Secret 注入，见下方

s3:
  endpoint: "https://s3.example.com"
  bucket: "imboy"
  region: "us-east-1"
  # access/secret key 通过 Secret 注入

ingress:
  enabled: true
  className: "nginx"
  host: "yourdomain.com"
  tls:
    enabled: true
    certManager: true

resources:
  requests:
    memory: "512Mi"
    cpu: "250m"
  limits:
    memory: "2Gi"
    cpu: "2"
```

### 3. 创建 Secrets

```bash
kubectl create namespace imboy

kubectl create secret generic imboy-secrets \
  --namespace=imboy \
  --from-literal=db-password='your_db_password' \
  --from-literal=s3-access-key='your_access_key' \
  --from-literal=s3-secret-key='your_secret_key'
```

### 4. 安装

```bash
helm install imboy imboy/imboy \
  --namespace=imboy \
  --values=values.yaml
```

---

## 验证部署

```bash
# 查看 Pod 状态
kubectl get pods -n imboy

# 查看服务日志
kubectl logs -n imboy -l app.kubernetes.io/name=imboy -f

# 健康检查
kubectl exec -n imboy deploy/imboy -- curl -s localhost:8080/health
```

---

## 水平扩展

```bash
# 手动扩容
kubectl scale deployment/imboy -n imboy --replicas=4

# 配置 HPA（自动扩容）
kubectl autoscale deployment/imboy \
  --namespace=imboy \
  --min=2 --max=10 \
  --cpu-percent=70
```

IMBoy 后端是无状态服务（会话状态存储在 PostgreSQL），可安全水平扩展。

---

## 数据库（CloudNativePG）

如需在集群内运行 PostgreSQL：

```bash
# 安装 CloudNativePG operator
helm install cnpg cloudnative-pg/cloudnative-pg \
  --namespace=cnpg-system --create-namespace

# 创建 PostgreSQL 集群
kubectl apply -f - <<EOF
apiVersion: postgresql.cnpg.io/v1
kind: Cluster
metadata:
  name: imboy-pg
  namespace: imboy
spec:
  instances: 3
  postgresql:
    version: "18"
  storage:
    size: 50Gi
  bootstrap:
    initdb:
      database: imboy
      owner: imboy
EOF
```

---

## 可观测性

Helm Chart 默认部署 ServiceMonitor（需要 kube-prometheus-stack）：

```bash
# 安装监控栈
helm install monitoring prometheus-community/kube-prometheus-stack \
  --namespace=monitoring --create-namespace

# IMBoy 指标将自动被采集
# Grafana 面板 ID: 见 deploy/grafana/dashboards/
```

---

## 升级

```bash
helm upgrade imboy imboy/imboy \
  --namespace=imboy \
  --values=values.yaml \
  --set image.tag="v1.2.0"
```

数据库迁移在 Pod 启动时自动执行（通过 init container）。

---

## 回滚

```bash
# 查看历史版本
helm history imboy -n imboy

# 回滚到上一版本
helm rollback imboy -n imboy

# 回滚到指定版本
helm rollback imboy 2 -n imboy
```
