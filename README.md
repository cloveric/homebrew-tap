# cloveric/tap

Homebrew packages for [QingYu · 清语](https://github.com/cloveric/tarovoice), voice typing that can run entirely on your computer.

```sh
brew install --cask cloveric/tap/tarovoice
```

Installs the full Mac app (Apple silicon, macOS 14 or later). It updates itself. To update through Homebrew instead, run `brew upgrade --cask --greedy tarovoice`.

安装完整的 Mac 版清语（Apple 芯片，macOS 14 以上）。清语会自己检查更新，也可以用上面的命令通过 Homebrew 更新。

`brew uninstall --cask tarovoice` keeps your dictionary and settings. Add `--zap` to delete them too.

卸载会保留词库和设置，加上 `--zap` 才一起删除。

For maintainers: `./update.sh VERSION` after a release is public.
