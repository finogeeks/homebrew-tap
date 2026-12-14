# Finogeeks Homebrew tap

[简体中文](#简体中文)

Install the FinShield Personal CLI on macOS (Apple Silicon or Intel) or Linux x86_64:

```sh
brew install finogeeks/tap/finshield
finsafe --version
```

The command is `finsafe`. The current formula installs CLI **0.11.90** from the
official **v0.12.2** release bundle; the [release metadata](https://github.com/finogeeks/finsafe/releases/download/v0.12.2/release.json)
records that the Unix payload was reused. The tap provides gzip archives of the
same tar payload, verified with pinned SHA-256 checksums. macOS installation
requires no additional Homebrew packages or compilation. Linux needs bubblewrap.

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

Package producers use Python 3.14+ to run `scripts/repack-archive.py` with the
official `.tar.zst` file, a new `.tar.gz` output path and `--sha256` from the
official release. The script checks the source checksum and verifies that both
archives decompress to identical tar bytes. It does not extract or modify any
program, signature, permission or companion file. Publish the gzip archives,
`SHA256SUMS` and the resulting provenance records in a tap release, then update
the formula. Existing product releases remain unchanged. End users need no Python.

The [current provenance](https://github.com/finogeeks/homebrew-tap/releases/download/cli-0.11.90/PROVENANCE.json)
records source URLs, source and output checksums, and identical-payload checks.

## 简体中文

通过 Homebrew 安装 FinShield 个人版 CLI，支持 macOS Apple Silicon、Intel 和 Linux x86_64：

```sh
brew install finogeeks/tap/finshield
finsafe --version
```

命令名是 `finsafe`。当前 formula 从官方 **v0.12.2** 发行包安装 CLI **0.11.90**；
[发行元数据](https://github.com/finogeeks/finsafe/releases/download/v0.12.2/release.json)
明确记录了 Unix 产物复用。tap 将相同 tar 内容改用 gzip 压缩，并固定 SHA-256 校验。
macOS 安装无需额外的 Homebrew 软件包或编译；Linux 需要 bubblewrap。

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

分发包由 `scripts/repack-archive.py` 重新压缩，校验前后 tar 内容逐字节相同，
不改程序、签名、权限或配套文件。原产品发行包保持不变。
[来源记录](https://github.com/finogeeks/homebrew-tap/releases/download/cli-0.11.90/PROVENANCE.json)
列出原始 URL、前后校验值和内容一致性结果。Python 只用于制作分发包，用户安装无需 Python。
