# 管理后台

> 管理后台是 React/TypeScript 应用。工作区目录为 `imboyadmin/`，GitHub 仓库名称仍为 [imboy-admin-frontend](https://github.com/imboy-pub/imboy-admin-frontend)。

## 访问

生产访问地址由部署时的域名和反向代理配置决定，通常为独立的管理域名或 `/admin` 路径。不要把 Wiki 中的示例域名当作真实地址。

## 功能范围

- 用户、好友、群组和频道管理；
- 消息、举报和运营数据查看；
- 系统配置、权限和 License 管理；
- Prometheus/Grafana 可观测性入口（若部署栈已启用）。

## 安全要求

- 使用 HTTPS，管理员账号启用强密码和最小权限。
- 不在浏览器、截图、Issue 或 Wiki 中暴露管理 token。
- 管理接口的实际认证方式以当前后台和后端 API 契约为准，不要依赖旧的 `X-Admin-Token` 示例。

## 相关入口

- [生产部署](https://imboy-pub.github.io/imboy/guides/operations/deployment/deployment)
- [API 参考](API-Overview)
- [后台源码](https://github.com/imboy-pub/imboy-admin-frontend)
