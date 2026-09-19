# 管理后台

> 管理后台是 React/TypeScript 应用。工作区目录为 `imboyadmin/`，GitHub 仓库名称仍为 [imboy-admin-frontend](https://github.com/imboy-pub/imboy-admin-frontend)。

## 访问

生产访问地址由部署时的域名和反向代理配置决定，通常为独立的管理域名或 `/admin` 路径。不要把 Wiki 中的示例域名当作真实地址。

首次部署后，浏览器访问 `/setup` 完成首启初始化向导（创建管理员账号；该入口仅首次可用，避免长期暴露）。

## 功能范围

- 用户、好友、群组、频道、消息、朋友圈和举报的运营管理；
- AI 助手、Bot、MCP 客户端治理；
- 组织（Organization）、客服（Customer Service）与企业业务（Enterprise Business，含离岗交接）治理面；
- 财务（钱包/充值/账单/计费）与系统配置、License 管理；
- Prometheus/Grafana 可观测性入口（社区版监控栈默认关闭，部署时以 `--profile monitoring` 启用）。

## 安全要求

- 使用 HTTPS，管理员账号启用强密码和最小权限（管理后台有独立的角色权限体系）。
- 不在浏览器、截图、Issue 或 Wiki 中暴露管理凭据。
- 管理接口的实际认证方式以当前后台和后端 API 契约为准（现为 Cookie 会话 + CSRF，RSA 加密登录），不要依赖旧的 `X-Admin-Token` 示例。

## 相关入口

- [生产部署](https://imboy-pub.github.io/imboy/guides/operations/deployment/deployment)
- [API 参考](API-Overview)
- [后台源码](https://github.com/imboy-pub/imboy-admin-frontend)
