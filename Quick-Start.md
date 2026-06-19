# 快速开始

> 预计用时：5 分钟  
> 前提：已安装 Docker 20.10+ 和 Docker Compose v2+

---

## 1. 克隆后端仓库

```bash
git clone https://github.com/imboy-pub/imboy.git
cd imboy
```

## 2. 配置环境变量

```bash
cd deploy
cp .env.example .env
$EDITOR .env   # 按需修改以下关键项
```

**必须配置的字段：**

```dotenv
# 域名（影响 CORS、License 验证）
IMBOY_DOMAIN=yourdomain.com

# PostgreSQL
POSTGRES_PASSWORD=your_strong_password

# JWT 签名密钥（随机字符串，32 位以上）
IMBOY_JWT_SECRET=replace_with_random_string

# Garage S3（附件存储）
GARAGE_ADMIN_TOKEN=your_garage_admin_token
S3_ACCESS_KEY=your_access_key
S3_SECRET_KEY=your_secret_key
```

## 3. 前置检查

```bash
bash preflight.sh
```

脚本会检查端口占用、Docker 版本、环境变量完整性。绿色全通过后继续。

## 4. 启动服务

```bash
docker compose -f docker-compose.prod.yml up -d
```

启动的服务包括：

| 服务 | 端口 | 说明 |
|------|------|------|
| imboy | 8080 | 后端 HTTP/WebSocket |
| postgres | 5432 | PostgreSQL 18 |
| garage | 3900/3902 | S3 兼容对象存储 |
| caddy | 80/443 | 反向代理 + HTTPS |
| prometheus | 9090 | 指标采集 |
| grafana | 3000 | 可视化面板 |
| loki | 3100 | 日志聚合 |

## 5. 验证运行状态

```bash
# 查看服务状态
docker compose -f docker-compose.prod.yml ps

# 检查后端健康
curl http://localhost:8080/health

# 查看后端日志
docker compose logs -f imboy
```

返回 `{"status":"ok"}` 即表示后端正常运行。

## 6. 访问管理后台

打开浏览器访问 `http://yourdomain.com/admin`，默认超级管理员账号：

```
用户名：admin
密码：（首次访问时系统引导设置）
```

## 7. 下载移动端

- iOS / Android：https://www.pgyer.com/imboy
- Web 端：`http://yourdomain.com/web`

---

## 本地开发模式

```bash
cd imboy
cp config/sys.local.config.example config/sys.local.config
$EDITOR config/sys.local.config

# 启动数据库（Docker）
docker compose -f deploy/docker-compose.dev.yml up -d postgres

# 启动后端
IMBOYENV=local make run
```

---

## 下一步

- [配置详解](Configuration) — 查看所有可配置项
- [启用 E2EE](E2EE-Encryption) — 开启端对端加密
- [Kubernetes 部署](Deployment-Kubernetes) — 生产集群方案
