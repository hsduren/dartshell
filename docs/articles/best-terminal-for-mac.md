# Mac 终端怎么选？用一份访问日志试试自带终端、iTerm2 和 DartShell

从定位一次 404 到同时跟踪和统计请求，再到取回服务器文件，看看你在哪一步需要换工具。

## 先用自带终端找到打不开的页面

如果你只是偶尔查一次日志，先按 Command + 空格，输入“终端”。在终端里输入 cd 和一个空格，把日志所在的文件夹拖进窗口，回车。下面这条命令会列出包含 404 的行。

```sh
grep 404 access.log
```

![在模拟访问记录中核对 /about 最后一列的 404](images/best-terminal-for-mac/20.jpg)

这份模拟日志的五列分别是日期、时间、请求方法、路径和状态码。看最后一列，/about 返回了 404。如果路径本身也含有 404，直接搜会多算。对这份格式固定的文件，下面的命令只统计第五列。

```sh
awk '$5 == "404" {n++} END {print n+0}' access.log
```

## 让 iTerm2 一边显示新请求，一边查总数

按 Command + Shift + D 上下分屏。两个窗格先各执行一次 pwd，确认在同一个目录。在上面运行下面的命令，等新请求进来。

```sh
tail -f access.log
```

下面可以继续输入命令。演示用 grep -c 404 access.log 统计含有 404 的行，第一次是 3。等上面多一行，在下面按上方向键再回车，第二次是 4。

![手动重新执行查询，结果从 3 变为 4](images/best-terminal-for-mac/50.jpg)

只有上面在持续跟踪，下面每次都要重新查询。按 Control + C 停止跟踪。如果两个独立窗口用着顺手，自带终端按 Command + N 也能完成同样的工作。

## 文件在服务器上时，先确认要拿哪一份

在 DartShell 连接有权访问的 SSH 主机。需要区分多台主机时，先看[如何保存和辨认 SSH 连接](https://dartshell.com/zh-CN/blogs/mac-ssh-terminal-vs-dartshell)。在右侧远程文件列表里打开目标目录，核对文件名，右键选择下载，等传输记录显示完成后到本机目标目录核对。

![测试服务器上的说明文件下载完成](images/best-terminal-for-mac/73.jpg)

这里用另一台测试服务器上的说明文件演示下载，前面的模拟日志始终在本机。这个例子适合经常要翻目录找文件的人。已知完整路径而且习惯用 scp，就可以继续用原来的命令。这次没有比较传输速度。

## 复现实验

在空目录运行以下命令，创建独立样本。用上面的统计命令检查，预期结果为 1，整行搜索则会命中两行。

```sh
printf '%s\n' '2026-12-19 10:12:04 GET /product/404 200' '2026-12-19 10:12:08 GET /about 404' > access.log
```

[English](best-terminal-for-mac.en.md) · [官网图文](https://dartshell.com/zh-CN/blogs/best-terminal-for-mac)
