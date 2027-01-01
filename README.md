# Inkstone · 砚台

[English](https://raistlinsha-plus.github.io/inkstone/) · [简体中文](https://raistlinsha-plus.github.io/inkstone/zh.html) · [Releases](https://github.com/raistlinsha-plus/inkstone/releases) · [Cask](Casks/inkstone.rb) · [Installation tests](https://github.com/raistlinsha-plus/homebrew-tap/actions/workflows/inkstone.yml)

## Install · 安装

This tap is maintained by the Inkstone project. Homebrew verifies the SHA-256 of the same Apple-notarized disk image used on the website. Requires an Apple Silicon Mac running macOS 13 or later.

这是砚台项目维护的 Homebrew 软件源。Homebrew 会下载与官网相同的 Apple 公证版安装包，并核对 SHA-256。适用于运行 macOS 13 或更高版本的 Apple Silicon Mac。

```sh
brew install --cask raistlinsha-plus/tap/inkstone
```

Open **Inkstone** from Applications. To use the bundled CLI, run `/Applications/Inkstone.app/Contents/MacOS/inkstone-cli --version`.

从「应用程序」打开 **Inkstone**。内置命令行工具随应用安装，无需另装。

### Already installed from a DMG? · 从手动安装切换

Compare versions with `brew info --cask raistlinsha-plus/tap/inkstone` and avoid downgrading. Save your work, verify a full library backup and quit with ⌘Q. Move the existing Inkstone.app out of Applications before installing. Keep the old app and the matching backup until you have checked your library.

先运行 `brew info --cask raistlinsha-plus/tap/inkstone` 核对版本。如果已装版本较新，请等软件源更新。保存文稿，校验整库备份，用 ⌘Q 退出。将原来的 Inkstone.app 移出「应用程序」，再执行安装命令。确认资料正常前，请保留旧应用和对应备份。

## Upgrade · 更新

Save your work, verify a backup and quit Inkstone first. 更新前请保存文稿、校验备份并退出砚台。

```sh
brew update
brew upgrade --cask raistlinsha-plus/tap/inkstone
```

## Uninstall · 卸载

```sh
brew uninstall --cask raistlinsha-plus/tap/inkstone
```

The cask removes the app and leaves your library in place. 此命令移除应用，保留资料库。

## Maintaining the cask

1. Publish the final signed and stapled DMG in [Inkstone Releases](https://github.com/raistlinsha-plus/inkstone/releases). Confirm both the disk image and the installed app pass Gatekeeper and `xcrun stapler validate`.
2. Download that exact asset and compare `shasum -a 256` with the published checksum. Update the version and SHA-256 in [Casks/inkstone.rb](Casks/inkstone.rb). Check the URL, architecture and macOS requirement against the new release.
3. After merging, check the Apple Silicon [install and uninstall workflow](https://github.com/raistlinsha-plus/homebrew-tap/actions/workflows/inkstone.yml). It tests the public tap without signing credentials.
