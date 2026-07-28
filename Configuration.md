# 配置说明

> Wiki 不复制完整环境变量表。配置真源是仓库的 `.env.example`、`config/*.config` 和 [配置参考](https://imboy-pub.github.io/imboy/reference/engineering/configuration-notes)。

## 配置来源

| 场景 | 来源 |
|---|---|
| 生产部署 | [deploy/.env.example](https://github.com/imboy-pub/imboy/blob/main/deploy/.env.example) |
| 本地运行 | `config/sys.local.config.example` + `IMBOYENV=local` |
| 后端默认配置 | `config/sys.config`、`config/debug.config`、`config/cron.config` |
| 客户端构建 | `imboyapp/example.env`、`--dart-define` |
| 管理后台构建 | `imboyadmin` 的 Vite 环境变量 |

## 生产必看

- 所有生产密钥必须显式配置，不能沿用开发默认值。
- JWT、数据库字段加密、管理后台 Cookie、客户端初始化加密和 API 签名相关配置必须按部署手册生成。
- `.env`、私钥、数据库密码和真实域名不应提交到任何仓库。
- 修改配置后重新执行前置检查，并查看后端启动日志。

## 详细参考

- [Day-1 部署](https://imboy-pub.github.io/imboy/guides/operations/deployment/day1-quickstart)
- [完整生产部署](https://imboy-pub.github.io/imboy/guides/operations/deployment/deployment)
- [配置工程笔记](https://imboy-pub.github.io/imboy/reference/engineering/configuration-notes)
- [系统要求](System-Requirements)
