# 怎么查看 Ubuntu 版本？为什么和 uname -r 显示的不一样？

[English](check-ubuntu-version.en.md) · [官网原文](https://dartshell.com/zh-CN/blogs/check-ubuntu-version)

安装说明里让你在 Ubuntu 22.04 和 24.04 之间选一个。在服务器上敲了 `uname -r`，结果是 `6.8.0-117-generic`。这台机器到底选哪个？

先在要查的那台服务器上运行 `grep PRETTY_NAME /etc/os-release`。这次返回的是 `PRETTY_NAME="Ubuntu 24.04.4 LTS"`。如果安装说明按 Ubuntu 发行版分组，这台机器对应 **Ubuntu 24.04** 那一组。还需要选择处理器架构时，单凭这一行没法判断。

## 在同一个窗口核对两次输出

如果你用的是 Mac，先通过 SSH 连上目标主机。还没连接的话，可以参考 [Mac 自带终端和 DartShell 的 SSH 连接方法](https://dartshell.com/zh-CN/blogs/mac-ssh-terminal-vs-dartshell)。已经保存了多台服务器的，可以先[按 SSH 配置里的别名找到对应主机](https://dartshell.com/zh-CN/blogs/import-ssh-config-dartshell)。

保持在这个会话里，依次执行下面两条命令。

```bash
uname -r
grep PRETTY_NAME /etc/os-release
```

![同一台服务器依次返回了内核发行号和 Ubuntu 发行版名称](images/check-ubuntu-version/terminal.png)

第一行结果描述当前正在运行的 Linux 内核。排查驱动或内核模块问题时，保留完整的 `6.8.0-117-generic`，只发一个 6.8 会丢掉后面的信息。

第二行来自系统的发行信息文件。这里的 24.04.4 是 Ubuntu 24.04 LTS 的一个点版本。两套编号各有用途，不能从内核的 6.8 推算出 Ubuntu 的版本。

## 在 DartShell 里把两个版本放在一起看

连上服务器后，双击 SSH 窗口底部显示 CPU、内存的监控栏。展开后先看到的是「概览」，这里的两个圆环显示资源占用情况。

![DartShell 监控概览上方第二个标签是系统](images/check-ubuntu-version/overview.png)

点「概览」右边的「系统」。左侧「操作系统」显示 Ubuntu 24.04.4 LTS。右侧「内核 / 系统版本」显示 6.8.0-117-generic。右边的字段名里也有“系统版本”四个字，选安装教程时容易看错，直接认左边的 Ubuntu 名称就行。

![系统页左边是 Ubuntu 发行版，右边是 Linux 内核](images/check-ubuntu-version/versions.png)

## 发给别人排查时，怎么写清楚？

可以直接写成「Ubuntu 24.04.4 LTS，运行内核 6.8.0-117-generic」。如果对方只问装的是哪个 Ubuntu，发前半句就够了。要是换了 SSH 标签页，先核对主机，再把两条命令一起重跑一遍，免得把两台机器的信息写到一起。
