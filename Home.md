# IMBoy Wiki

> Wiki 是面向用户和运维的短入口，不是后端协议、内部架构或审计证据的第二份真源。

## 先看这里

| 目标 | 入口 |
|---|---|
| 快速部署 | [快速开始](Quick-Start) |
| 查看系统要求 | [系统要求](System-Requirements) |
| 配置服务 | [配置说明](Configuration) |
| 生产升级 | [升级指南](Upgrade-Guide) |
| Kubernetes | [Kubernetes 部署](Deployment-Kubernetes) |
| 常见问题 | [FAQ](FAQ) |
| API 对接 | [API 概览](API-Overview) |
| 移动端构建 | [移动客户端](Mobile-Client) |
| 参与贡献 | [贡献指南](Contributing) |

## 官方技术文档

完整教程、部署手册、API 契约、E2EE 规范和合规说明以 [IMBoy Docs](https://imboy-pub.github.io/imboy/) 为准。

常用页面：

- [Day-1 部署](https://imboy-pub.github.io/imboy/guides/operations/deployment/day1-quickstart)
- [生产部署手册](https://imboy-pub.github.io/imboy/guides/operations/deployment/deployment)
- [E2EE 协议规范](https://imboy-pub.github.io/imboy/reference/e2ee-protocol-specification)
- [REST API 目录](https://imboy-pub.github.io/imboy/reference/rest-api-v1-catalog)
- [WebSocket 协议](https://imboy-pub.github.io/imboy/reference/ws-protocol-contract)

## 项目定位

IMBoy 是可私有化部署的即时通讯平台，提供 REST、WebSocket、C2C/C2G 消息、可选 E2EE、附件存储和管理后台。

当前 E2EE 事实：部署策略开启 E2EE（`e2ee_mode=required/compliance`）后，C2C 新会话使用 **Olm（X3DH + Double Ratchet）**、群聊使用 **Megolm**；出厂默认（community=optional / enterprise=disabled）下消息明文，需管理后台开启。RSA-OAEP 仅用于历史消息解密，不是新消息的默认加密方案。附件加密自 2026-08 客户端新版起随 E2EE 会话启用。

## 代码仓库

| 模块 | 代码仓库/目录 |
|---|---|
| 后端 | [imboy](https://github.com/imboy-pub/imboy) |
| Flutter 客户端 | [imboy-flutter](https://github.com/imboy-pub/imboy-flutter) |
| React 管理后台 | [imboy-admin-frontend](https://github.com/imboy-pub/imboy-admin-frontend)，本地工作区目录为 `imboyadmin/` |
| JS SDK | [imboy-sdk-js](https://github.com/imboy-pub/imboy-sdk-js) |
| 数据库迁移库 | [erlang_migrate](https://gitee.com/imboy-pub/erlang_migrate) |

## 维护边界

- Wiki 只维护短步骤、FAQ 和入口链接。
- API、部署环境变量、协议算法发生变化时，先更新主仓库文档，再更新本 Wiki 的摘要。
- 不在 Wiki 中写入生产域名、真实密钥、个人信息或未经验证的默认账号。
