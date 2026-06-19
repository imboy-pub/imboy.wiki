# 端对端加密（E2EE）

IMBoy 的 E2EE 基于零信任架构：**服务端永远无法解密消息内容**，即使数据库被攻破也无从获取明文。

---

## 加密原理

```
发送方                        服务端                      接收方
  │                             │                            │
  ├─ 生成 AES-256-GCM 会话密钥  │                            │
  ├─ 用接收方 RSA 公钥加密密钥  │                            │
  ├─ AES 加密消息体             │                            │
  ├──── [密文 + 加密密钥] ─────►│                            │
  │                             ├── 存储密文（不解密）────────►│
  │                             │                            ├─ RSA 私钥解密会话密钥
  │                             │                            ├─ AES 解密消息体
  │                             │                            └─ 显示明文
```

### 使用的算法

| 用途 | 算法 |
|------|------|
| 密钥交换 | RSA-OAEP-256（2048 bit） |
| 消息加密 | AES-256-GCM |
| 密钥指纹 | SHA-256 |

RSA 私钥**只存储在用户设备本地**，服务端仅保存公钥。

---

## 启用 E2EE

### 方式一：配置文件

编辑 `config/sys.config`（或通过环境变量）：

```erlang
{e2ee_mode, required}   %% disabled | optional | required
```

| 模式 | 说明 |
|------|------|
| `disabled` | 关闭 E2EE，所有消息明文传输 |
| `optional` | 客户端可选开启，服务端兼容两种消息 |
| `required` | 强制 E2EE，拒绝非加密消息 |

### 方式二：运行时修改（无需重启）

```bash
# 进入节点控制台
_rel/imboy/bin/imboy remote_console

# 切换为强制模式
config_ds:save_config(e2ee_mode, required).
config_ds:local_reload().
```

---

## 密钥生命周期

### 初始化（首次登录）

1. 客户端本地生成 RSA 密钥对
2. 公钥上传至服务端 `/v1/e2ee/user_keys`
3. 私钥加密后存储在本地安全存储（iOS Keychain / Android Keystore）

### 密钥轮换

- 用户主动触发：设置 → 安全 → 重新生成密钥对
- 轮换后旧密钥归档，历史消息仍可用旧私钥解密
- TOFU（首次使用信任）机制：密钥变更时向联系人发出警告提示

### 多设备场景

- 每台设备拥有独立密钥对（Device ID 绑定）
- 群消息：发送方对每个成员各自加密一份会话密钥
- 换机/重装：历史消息密文保留，私钥需从备份恢复

---

## 相关 API

| 端点 | 说明 |
|------|------|
| `POST /v1/e2ee/user_keys` | 上传设备公钥 |
| `GET /v1/e2ee/user_keys?uid=:uid` | 获取用户公钥列表 |
| `GET /v1/e2ee/group_member_keys?group_id=:id` | 获取群成员公钥列表 |

---

## 验证 E2EE 是否生效

在聊天界面，会话标题栏显示 🔒 图标表示当前会话已开启 E2EE。

后端日志验证：

```bash
# 查看消息处理日志
docker compose logs imboy | grep e2ee

# 确认消息未被服务端解密
# 日志中不应出现 "decrypt" 字样
```
