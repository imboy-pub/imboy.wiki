# push-all.sh 同步说明

> 本页说明仓内 `push-all.sh` 脚本的行为与常见故障处置。脚本本身由维护者修改，本页仅描述其现状。

## 作用

将本地 wiki 一次性同步推送到 GitHub、GitCode、Gitee 三个平台（三平台 wiki 互为镜像）。

## 用法

```bash
./push-all.sh            # 推送本地 main 分支
./push-all.sh <分支名>    # 推送指定本地分支
```

脚本内部会 `cd` 到自身所在目录（即本仓根），因此**可从任意工作目录调用**，不依赖调用方 cwd。

## 三平台远端清单

| 远端名 | 平台 | 推送目标分支 | 说明 |
|---|---|---|---|
| `github` | GitHub | `master` | GitHub wiki 默认读 master |
| `gitcode` | GitCode | `main` | GitCode wiki HEAD 指向 main |
| `origin` | Gitee | `master` | **远端名是 origin，不是 gitee**（历史配置，勿按直觉改名） |

推送方式为 `git push <remote> <本地分支>:<目标分支> -f`（强制推送）。

## 何时该跑

本地 wiki 有新提交、需要三平台同步对外可见时。通常每次编辑 wiki 页面并 commit 后跑一次。

## 跑前检查

1. 本地工作区已提交（`git status` 干净），确认要推的是本地 `main`。
2. 三个远端均已配置：`git remote -v` 应看到 `github`、`gitcode`、`origin`。
3. 知悉 `-f` 强推语义：远端历史会被本地覆盖；若他人在平台网页端直接改过 wiki，其改动将被覆盖丢失。

## 常见失败与处置

| 现象 | 原因 | 处置 |
|---|---|---|
| 输出 `✗ <remote> FAILED`，结尾 `Failed remotes: ...` | 单个平台推送失败 | 脚本不会因单平台失败中断其余平台；可对失败远端单独重推：`git push <remote> main:<目标分支> -f` |
| 首次推送失败 | 平台 wiki 仓库未初始化 | 按脚本提示：先在该平台 Web UI 上初始化 wiki（创建至少一个页面），再重跑 |
| 全部成功输出 `All platforms synced.` | — | 无需处置 |

脚本任一平台失败时以退出码 1 结束，可用于 CI/脚本联动判断。
