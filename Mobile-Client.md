# 移动客户端

> Flutter 客户端源码仓库为 [imboy-flutter](https://github.com/imboy-pub/imboy-flutter)，本地工作区目录为 `imboyapp/`。

## 下载

- [蒲公英测试包](https://www.pgyer.com/imboy-app)
- [GitHub Releases](https://github.com/imboy-pub/imboy-flutter/releases)

## 本地运行

```bash
cd imboyapp
flutter pub get
flutter devices
flutter run -d <真机设备ID>
```

手机连接本地后端时，使用电脑的局域网 IP；手机上的 `127.0.0.1` 指向手机自身。

## 约束

- 功能验证使用真机，不用模拟器代替媒体、推送和真实网络链路验证。
- 写 UI 前先读 [DESIGN.md](https://github.com/imboy-pub/imboy-flutter/blob/main/DESIGN.md)。
- 翻译源文件在 `assets/i18n/`；附件 URL 必须经过 `AssetsService.viewUrl` 授权。

## 详细文档

- [移动端文档入口](https://github.com/imboy-pub/imboy-flutter/blob/main/docs/README.md)
- [功能状态](https://github.com/imboy-pub/imboy-flutter/blob/main/docs/reference/feature-status.md)
- [测试清单](https://github.com/imboy-pub/imboy-flutter/blob/main/docs/qa/full-app-test-checklist.md)
