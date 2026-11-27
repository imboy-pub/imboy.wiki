# 系统要求

> 具体版本和资源要求随部署栈变化，优先参考 [生产部署包](https://github.com/imboy-pub/imboy/tree/main/deploy) 和 [Day-1 部署文档](https://imboy-pub.github.io/imboy/guides/operations/deployment/day1-quickstart)。

## 生产环境

- Linux 服务器（Debian 13 基准）；
- Docker 24+ 与 Compose v2.23.1+（configs 内联需要）；
- PostgreSQL 及项目要求的扩展（生产镜像使用项目自维护的 PG 18 镜像，已内置 pg_jieba、TimescaleDB、pgvector、postgis 等扩展）；
- 可用的对象存储（部署栈默认使用 Garage/S3 兼容接口）；
- 五个必填域名（API、管理后台、客服组件 CS_WIDGET、RTC、TURN，两两不同；启用 Uptrace 观测另需 UPTRACE_DOMAIN）、TLS 证书，以及可访问的 80/443 端口；反向代理为 Nginx；
- 核心栈最低 4 GB 内存、10 GB 磁盘，建议 8 GB / 20 GB；启用 Uptrace 观测后最低 8 GB / 20 GB、建议 16 GB / 40 GB。

## 开发环境

- Erlang/OTP 28+（生产后端镜像为 OTP 29，见仓根 `Dockerfile` 的 erlang:29 builder 阶段）、GNU Make、Docker；
- Flutter 3.47.5+ stable / Dart 3.13+（SDK 约束 `^3.13.3`）；
- Android/iOS 真机用于功能和集成验证；
- Git，以及项目要求的 Node/bun 工具链（按对应仓库 README）。

## 端口和域名

不要直接套用旧 Wiki 中的固定端口。生产端口、内部服务端口和反向代理路径以当前仓根 `docker-compose.yml`（默认编排）或 `install.sh --site-compose` 交付编排、`.env.example` 和 Nginx 配置为准。

## 继续阅读

- [快速开始](Quick-Start)
- [配置说明](Configuration)
- [Kubernetes 部署](Deployment-Kubernetes)
