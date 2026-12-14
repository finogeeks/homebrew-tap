# Finogeeks Homebrew tap

[简体中文](#简体中文)

Install the FinShield Personal CLI on macOS (Apple Silicon or Intel) or Linux x86_64:

```sh
brew install finogeeks/tap/finshield
finsafe --version
```

The command is `finsafe`. The current formula installs CLI **0.11.90** from the
official **v0.12.2** release bundle; the [release metadata](https://github.com/finogeeks/finsafe/releases/download/v0.12.2/release.json)
records that the Unix payload was reused. Downloads are verified with pinned
SHA-256 checksums.

On Intel Macs, Homebrew may build dependencies from source. Install Apple's
Command Line Tools first if Homebrew requests them, and allow extra installation time.

Check your host with `finsafe probe`, then follow the
[macOS and Linux guide](https://finshield.finogeeks.club/en/overview/linux-macos.html)
to configure a policy. Linux helper/cgroup setup remains a separate host operation.
This package provides the CLI, not the Windows desktop widget or plugins.

To remove the Homebrew package:

```sh
brew uninstall finshield
```

The tap is maintained by Finogeeks and is separate from Homebrew's core repository.
The native engine and SDK are proprietary; the Personal edition is free under
the [product terms](https://github.com/finogeeks/finsafe/blob/main/integrations/hermes/windows/LICENSE.rtf).

## Verification and maintenance

[Native acceptance](https://github.com/finogeeks/homebrew-tap/actions/workflows/acceptance.yml)
checks Homebrew style/audit, installation, formula tests, host capability reporting,
reinstallation and removal on macOS arm64, macOS Intel and Linux x64.
The macOS job verifies the Apple Silicon payload's ad-hoc signature and records
that the published Intel payload is unsigned. Neither payload is claimed to have
Apple notarization. These checks are not a full sandbox security assessment.

This repository owns `Formula/finshield.rb`. For a new release, read its
`release.json`, use the actual Unix CLI version and archive paths, update all
platform checksums, and run native acceptance before merging. Do not infer CLI
version from the release tag.

## 简体中文

通过 Homebrew 安装 FinShield 个人版 CLI，支持 macOS Apple Silicon、Intel 和 Linux x86_64：

```sh
brew install finogeeks/tap/finshield
finsafe --version
```

命令名是 `finsafe`。当前 formula 从官方 **v0.12.2** 发行包安装 CLI **0.11.90**；
[发行元数据](https://github.com/finogeeks/finsafe/releases/download/v0.12.2/release.json)
明确记录了 Unix 产物复用。所有下载均使用固定的 SHA-256 校验。

Intel Mac 上 Homebrew 可能需要从源码构建依赖。若 Homebrew 提示缺少 Apple
Command Line Tools，请先安装，并为依赖构建预留时间。

运行 `finsafe probe` 检查主机，再按
[macOS 与 Linux 指南](https://finshield.finogeeks.club/zh-CN/overview/linux-macos.html)
配置策略。Linux 的 helper 和 cgroup 配置仍需单独完成。
此包提供命令行工具，不包含 Windows 桌面悬浮控件或插件。

卸载 Homebrew 包：

```sh
brew uninstall finshield
```

这是 Finogeeks 维护的公开 tap，与 Homebrew 官方核心仓库分开。
原生引擎和 SDK 为专有软件，个人版按
[产品条款](https://github.com/finogeeks/finsafe/blob/main/integrations/hermes/windows/LICENSE.rtf)
免费使用。

[原生验收](https://github.com/finogeeks/homebrew-tap/actions/workflows/acceptance.yml)
覆盖三个平台的 Homebrew 规则检查、安装、包测试、主机能力查询、重装与卸载。
macOS 验收验证 Apple Silicon 产物的 ad-hoc 签名，并明确记录官方 Intel 产物未签名。
这里不声明 Apple 公证认证，包检查也不是完整沙箱安全评估。
