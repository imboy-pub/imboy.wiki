# 快速开始

> 本页只提供入口。可执行部署步骤以 [Day-1 部署文档](https://imboy-pub.github.io/imboy/guides/operations/deployment/day1-quickstart) 和仓库内 [deploy/README.md](https://github.com/imboy-pub/imboy/blob/main/deploy/README.md) 为准。

## 生产部署

前置条件：Linux 服务器（Debian 13 基准）、Docker 24+ 与 Compose v2.23.1+、五个必填域名（API、管理后台、客服组件 CS_WIDGET、RTC、TURN，两两不同），以及公网可访问的 80/443 端口。生产环境必须使用强密钥，不要使用示例值。

开源社区版（随仓库分发的编排）：

```bash
git clone https://github.com/imboy-pub/imboy.git
cd imboy/deploy
cp .env.example .env
$EDITOR .env          # 填写五个必填域名（两两不同；IMBOY_BASE_URL 必须恰为 https://<API_DOMAIN>）、数据库口令等必需项
bash preflight.sh
bash install.sh
# 状态与日志（默认使用仓根 docker-compose.yml，项目名 imboy）
docker compose --project-name imboy --profile prod --env-file .env -f ../docker-compose.yml ps
docker compose --project-name imboy --profile prod --env-file .env -f ../docker-compose.yml logs -f imboy_backend
```

站点自有 Compose（`deploy/docker-compose.prod.yml` 等）不随开源仓分发，通过官方渠道获取后放入 `deploy/`，以 `bash install.sh --site-compose` 部署；文件缺失时安装器会提示。（2026-11 说明：`--edition` 参数与 `docker-compose.community.yml` 已随安装器统一改造移除，现行命令以本页与 `deploy/install.sh --help` 为准。）

部署前请确认：

- 若安装时创建超管（`install.sh --admin-phone ...`），须先 `export IMBOY_CTL_COOKIE=<所部署镜像 vm.args 的 -setcookie 值>`（社区 GHCR 镜像为 `imboy_local_dev_only`；安装器已不内置样例值）。不传 `--admin-phone` 则无需此项；
- PostgreSQL、附件存储、JWT、管理后台 Cookie 等必需配置已填写；
- 域名和 TLS 配置指向当前服务器；
- 已完成数据库备份与恢复策略；
- 没有把 `.env`、密钥或生产数据提交到 Git。

## 本地开发

```bash
cd imboy
bash scripts/dev_setup.sh
make compile
IMBOYENV=local make run
```

本地开发、配置项和故障排查见：

- [配置说明](Configuration)
- [系统要求](System-Requirements)
- [FAQ](FAQ)
- [后端快速上手](https://imboy-pub.github.io/imboy/tutorials/quickstart-backend)

## 下一步

- [E2EE 协议规范](https://imboy-pub.github.io/imboy/reference/e2ee-protocol-specification)
- [API 概览](API-Overview)
- [升级指南](Upgrade-Guide)
- [Kubernetes 部署](Deployment-Kubernetes)
