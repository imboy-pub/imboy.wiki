# Kubernetes 部署

> Kubernetes/Helm 部署仍属于生产部署专题。当前 Wiki 不维护一套独立的 Helm 参数副本，避免与仓库漂移。

## 先确认

1. 阅读 [生产部署手册](https://imboy-pub.github.io/imboy/guides/operations/deployment/deployment)。
2. 仓库提供实验性 Helm Chart（`deploy/helm/`）：**实验性质、不在交付支持范围内**——backend 副本数固定为 1、后端 HPA 默认关闭，不得据此承诺水平扩展；参数与限制以 [Chart README](https://github.com/imboy-pub/imboy/blob/main/deploy/helm/README.md) 为准。单机 Docker Compose 是当前受支持的部署形态。
3. 准备外部 PostgreSQL、对象存储、TLS、Secret、备份和监控方案。
4. 先在测试集群验证迁移、健康检查、滚动升级和回滚，再进入生产。

## 生产检查清单

- Secret 使用集群 Secret 管理，不写入 values 文件或 Git；
- 数据库和对象存储独立持久化，并完成恢复演练；
- Ingress/WSS、健康检查、资源限制和 PodDisruptionBudget 已验证；
- Prometheus/Grafana/Loki 或现有监控系统已接入；
- 升级前已阅读 [升级指南](Upgrade-Guide)。

## 相关入口

- [集群与可观测性](https://imboy-pub.github.io/imboy/guides/operations/clustering)
- [生产架构](https://imboy-pub.github.io/imboy/guides/operations/deployment/production-architecture)
- [备份恢复](https://imboy-pub.github.io/imboy/guides/operations/deployment/backup-restore)
- [Kubernetes 官方文档](https://kubernetes.io/docs/)
