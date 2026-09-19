# 升级指南

> 可执行升级步骤以 [后端升级手册](https://imboy-pub.github.io/imboy/guides/operations/upgrade-runbook) 和当前版本 `CHANGELOG.md` 为准。

## 升级前

- 确认目标版本、破坏性变更和客户端兼容性；
- 完成 PostgreSQL 与对象存储备份，并验证备份可恢复；
- 记录当前镜像、配置、迁移版本和运行状态；
- 在测试环境先完成迁移和回滚演练。

## Docker Compose 基本流程（社区版）

```bash
cd imboy/deploy
# 1) 修改 .env 中的 IMBOY_VERSION 为目标版本（单一版本来源，勿手改镜像 tag）
docker compose -f docker-compose.community.yml pull
docker compose -f docker-compose.community.yml up -d imboy_backend imboy_admin
docker compose -f docker-compose.community.yml ps
docker compose -f docker-compose.community.yml logs -f imboy_backend
```

社区版后端默认 `auto_migrate=true`，启动时自动执行数据库迁移。商务版发布与蓝绿迁移时序（expand 迁移先行、旧节点停机窗口）以升级手册和 `scripts/README.md` 为准，不要在社区版与商务版之间直接套用命令。

实际服务名、镜像名和升级顺序以当前 Compose 文件为准。不要直接执行旧版本 Wiki 中的固定镜像 tag 或数据库 SQL。

## 升级后验证

- 健康检查通过；
- 数据库迁移完成且无失败记录；
- REST、WebSocket、管理后台和移动端登录可用；
- 关键指标、日志和告警正常；
- 保留升级日志和回滚点。

## 相关入口

- [备份恢复](https://imboy-pub.github.io/imboy/guides/operations/deployment/backup-restore)
- [发布流程](https://imboy-pub.github.io/imboy/guides/release/RELEASE) · [版本与升级说明](https://github.com/imboy-pub/imboy/blob/main/RELEASES.md)
- [CHANGELOG](https://github.com/imboy-pub/imboy/blob/main/CHANGELOG.md)
