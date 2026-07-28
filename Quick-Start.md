# 快速开始

> 本页只提供入口。可执行部署步骤以 [Day-1 部署文档](https://imboy-pub.github.io/imboy/guides/operations/deployment/day1-quickstart) 和仓库内 [deploy/README.md](https://github.com/imboy-pub/imboy/blob/main/deploy/README.md) 为准。

## 生产部署

前置条件：Linux 服务器、Docker 24+、`docker compose` 插件、可用域名，以及公网可访问的 80/443 端口。生产环境必须使用强密钥，不要使用示例值。

```bash
git clone https://github.com/imboy-pub/imboy.git
cd imboy/deploy
cp .env.example .env
$EDITOR .env
bash preflight.sh --docker
docker compose -f docker-compose.prod.yml up -d
docker compose -f docker-compose.prod.yml ps
docker compose -f docker-compose.prod.yml logs -f imboy_backend
```

部署前请确认：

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
