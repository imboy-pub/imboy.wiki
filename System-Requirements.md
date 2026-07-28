# 系统要求

> 具体版本和资源要求随部署栈变化，优先参考 [生产部署包](https://github.com/imboy-pub/imboy/tree/main/deploy) 和 [Day-1 部署文档](https://imboy-pub.github.io/imboy/guides/operations/deployment/day1-quickstart)。

## 生产环境

- Linux 服务器；
- Docker 24+ 与 `docker compose` 插件；
- PostgreSQL 及项目要求的扩展；
- 可用的对象存储（生产部署默认使用 Garage/S3 兼容接口）；
- 域名、TLS 证书，以及可访问的 80/443 端口；
- 生产建议至少 8 GB 内存、20 GB 可用磁盘，实际容量按用户数、消息和附件增长评估。

## 开发环境

- Erlang/OTP 28+、GNU Make、Docker；
- Flutter/Dart 3.8+；
- Android/iOS 真机用于功能和集成验证；
- Git，以及项目要求的 Node/bun 工具链（按对应仓库 README）。

## 端口和域名

不要直接套用旧 Wiki 中的固定端口。生产端口、内部服务端口和反向代理路径以当前 `docker-compose.prod.yml`、`.env.example` 和 Caddy/Nginx 配置为准。

## 继续阅读

- [快速开始](Quick-Start)
- [配置说明](Configuration)
- [Kubernetes 部署](Deployment-Kubernetes)
