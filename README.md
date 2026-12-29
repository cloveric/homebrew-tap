# cloveric/tap

Homebrew packages for [QingYu · 清语](https://github.com/cloveric/tarovoice), voice typing that can run entirely on your computer.

```sh
brew install --cask cloveric/tap/tarovoice
```

Installs the full Mac app (Apple silicon, macOS 14 or later). It updates itself. To update through Homebrew instead, run `brew upgrade --cask --greedy tarovoice`.

安装完整的 Mac 版清语（Apple 芯片，macOS 14 以上）。清语会自己检查更新，也可以用上面的命令通过 Homebrew 更新。

`brew uninstall --cask tarovoice` keeps your dictionary and settings. Add `--zap` to delete them too.

卸载会保留词库和设置，加上 `--zap` 才一起删除。

## Linux

```sh
brew install cloveric/tap/tarovoice-cli
```

Installs the command line version (x64 and arm64). Bind `qingyu-cli dictate --toggle --paste` to a shortcut: press it, talk, press it again, and the text is pasted into the window you are in. The [guide](https://github.com/cloveric/tarovoice/blob/main/docs/LINUX.md) (in Chinese) covers local speech recognition and what each desktop needs.

安装 Linux 命令行版（x64 和 arm64）。把 `qingyu-cli dictate --toggle --paste` 绑到系统快捷键：按一次开始说，再按一次，文字就粘贴到当前窗口。怎么准备本机识别、各种桌面要做什么，见 [Linux 说明](https://github.com/cloveric/tarovoice/blob/main/docs/LINUX.md)。

For maintainers: `./update.sh VERSION` after a release is public.
