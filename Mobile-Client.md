# 移动客户端

IMBoy 移动端基于 Flutter 3.8，支持 iOS 和 Android，共享同一套代码库（`imboyapp/`）。

---

## 下载

| 渠道 | 说明 |
|------|------|
| 蒲公英 | https://www.pgyer.com/imboy（iOS TestFlight + Android APK） |
| GitHub Releases | https://github.com/imboy-pub/imboyapp/releases |
| 自建分发 | 见下方「构建」章节 |

---

## 连接自部署服务器

安装 App 后，在登录界面点击右上角设置图标，输入你的服务器地址：

```
服务器地址：https://yourdomain.com
```

> WebSocket 连接使用 `wss://yourdomain.com/ws`，App 会自动补全。

---

## 构建

### 前置要求

```bash
flutter --version    # 需要 3.8+
dart --version       # 随 Flutter 安装

cd imboyapp
flutter pub get
dart run slang       # 重新生成 i18n 代码（修改翻译文件后执行）
```

### Android

```bash
# 调试包
flutter build apk --debug

# 发布包（需配置签名）
flutter build apk --release
flutter build appbundle --release   # Google Play 上架用 .aab

# 签名配置见 android/key.properties.example
```

### iOS

> 需要 macOS + Xcode 15+

```bash
flutter build ios --release
# 通过 Xcode 归档并上传 App Store / TestFlight
open ios/Runner.xcworkspace
```

### 环境变量

在 `--dart-define` 中注入：

```bash
flutter run \
  --dart-define=APP_ENV=local \
  --dart-define=API_BASE_URL=http://192.168.1.100:8080
```

支持的 `APP_ENV` 值：`local` / `local_office` / `dev` / `prod`

---

## 功能特性

- **C2C 单聊** — 文字、图片、语音、文件、位置
- **C2G 群聊** — 最多 500 人，@提及，管理员权限
- **E2EE 加密** — 服务端零明文，可选开启
- **附件直传** — Garage S3 预签名上传，不经过应用服务器
- **多设备同步** — 消息实时推送至所有已登录设备
- **离线消息** — 重新上线后自动补全
- **10 种界面语言** — 中/英/日/韩/德/法/意/俄/阿/繁中

---

## 目录结构

```
imboyapp/
├── lib/
│   ├── app/              # App 入口、路由（go_router）
│   ├── features/         # 功能模块（chat, user, group, e2ee...）
│   ├── core/             # 公共层（network, storage, theme, i18n）
│   └── generated/        # slang 生成的 i18n 代码（不手动编辑）
├── assets/               # 图片、字体
├── i18n/                 # 翻译源文件（.i18n.json）
├── scripts/              # 构建脚本
└── test/                 # 单元测试
```

---

## 调试技巧

```bash
# 真机调试（必须使用真机，不支持模拟器做功能验证）
flutter run -d <device_id>

# 查看连接的设备
flutter devices

# 性能分析
flutter run --profile

# 清除构建缓存
flutter clean && flutter pub get
```

---

## 常见问题

**Q: 连接服务器超时**  
A: 检查手机与服务器的网络连通性，确认 HTTPS 证书有效，本地调试时使用 `--dart-define=APP_ENV=local`。

**Q: 消息发不出去**  
A: 查看后端日志确认 WebSocket 连接正常；检查 JWT Token 是否过期（App 会自动刷新，手动强制重登可重置）。

**Q: 图片/文件发送失败**  
A: 确认 Garage S3 存储配置正确，通过 `docker compose logs garage` 检查存储服务状态。

**Q: E2EE 提示「密钥不可用」**  
A: 对方可能刚换设备或重装了 App。需要对方重新上传公钥，或双方重新发起会话。
