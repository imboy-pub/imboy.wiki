# 常见问题（FAQ）

## 部署失败怎么办？

先查看服务状态和后端日志（社区版编排如下；商务版用户请替换为交付的编排文件）：

```bash
# 在 imboy/deploy/ 下执行（默认仓根编排，项目名 imboy）
docker compose --project-name imboy --profile prod --env-file .env -f ../docker-compose.yml ps
docker compose --project-name imboy --profile prod --env-file .env -f ../docker-compose.yml logs --tail=200 imboy_backend
```

再对照 [Day-1 部署](https://imboy-pub.github.io/imboy/guides/operations/deployment/day1-quickstart) 检查 Docker、环境变量、数据库、域名和端口。

## 配置改了但没有生效？

确认修改的是当前部署实际加载的 `.env`/配置文件，重新执行前置检查并重启对应服务。完整配置来源见 [配置说明](Configuration)。

## 消息或 WebSocket 不通？

检查 HTTPS/WSS、反向代理路径、JWT、客户端 API 地址和后端健康状态。不要把真实 token 或用户数据粘贴到公共 Issue。

## E2EE 消息无法解密？

先确认设备身份和密钥备份/迁移状态。E2EE 的当前协议与迁移边界见 [E2EE 说明](E2EE-Encryption)。

## 如何升级或回滚？

先备份，再阅读 [升级指南](Upgrade-Guide) 和主仓库的升级手册；不要直接套用旧版本 SQL。

## TSID能保证任意重启后不重复吗？

不能。V10没有持久化Cursor/Fence，同毫秒重启、跨重启回拨和同NodeId多实例都可能碰撞。跨Namespace同值则是合法行为，关联必须带业务域。具体配置与失败处理见[TSID V10](TSID)，不能通过移除数据库主键约束解决碰撞。

## 如何报告问题？

请通过 [GitHub Issues](https://github.com/imboy-pub/imboy/issues) 提供版本、部署方式、最小复现步骤和脱敏日志。安全漏洞不要公开提交，按仓库 [SECURITY.md](https://github.com/imboy-pub/imboy/blob/main/SECURITY.md) 流程处理。
