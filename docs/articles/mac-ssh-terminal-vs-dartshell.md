# Mac SSH 客户端怎么选？自带终端还是 DartShell？

[English](mac-ssh-terminal-vs-dartshell.en.md) · [官网原文](https://dartshell.com/zh-CN/blogs/mac-ssh-terminal-vs-dartshell)

现在有两台服务器，一台跑网站，一台跑数据库。网站这台叫 work-web，数据库这台叫 work-db。两台的用户名和端口都一样，连的时候，地址最后一位一个是 10，一个是 11。

你现在要连数据库。还记得该填哪个地址吗？

如果你平时就连一台，Mac 自带的终端就够了。经常换着连，我会先给每台机器起个自己看得懂的名字。至于要不要再装一个 SSH 客户端，就看你更习惯敲这个名字，还是从列表里找。

## 先用 Mac 自带的终端连一次

SSH 可以让你在 Mac 上打开另一台电脑的命令行。前提是那台电脑已经开启 SSH 服务，你有权限登录，也知道地址、用户名和端口。

比如数据库这台，管理员给你的用户名是 deploy，地址是 192.0.2.11，端口是 2222。在终端里，命令可以这样写。

`ssh -p 2222 deploy@192.0.2.11`

这里的地址只用来举例，实际操作时换成你自己的。@ 前面是服务器上的用户名，不一定跟你登录 Mac 的名字一样。-p 后面是端口。如果用默认的 22，通常可以省掉 -p 这一段。

不记得命令怎么写也没关系。在终端顶部打开 **Shell → 新建远程连接**，或者按 **Shift + Command + K**。

![终端的远程连接窗口，底部显示生成的 SSH 命令](assets/mac-ssh-terminal-vs-dartshell/terminal.jpg)

左边选 Secure Shell (ssh)，右边选主机。没有看到自己的服务器，就点右边列表下面的加号添加地址。再看窗口下方的 User，填上用户名，下面的命令就跟着变了。

注意看图里生成的是 **-p 22**，连的是本地虚拟机。前面那台数据库用的是 **2222**。如果你的服务器也改过端口，先核对这一项，再连接。

## 下次还要把地址输一遍吗？

不用。如果你已经在 Mac 的 ~/.ssh/config 里把数据库那台主机配成了 work-db，终端里输入 `ssh work-db` 就行。这里的 work-db 是你给这台机器起的别名，只在列表里看到这个名字，终端不一定就认识它。

那我什么时候会打开 DartShell？比如我只记得这两台都叫 work 开头，一时想不起来后面怎么写。

![在 DartShell 里搜 work，同时显示网站和数据库两台主机](assets/mac-ssh-terminal-vs-dartshell/work.jpg)

DartShell 是我做的 Mac SSH 客户端。图里这两台主机都已经保存在 SSH Config 组里。搜 **work**，两台都出来了。看名字下面那一行，work-web 的地址以 .10 结尾，work-db 以 .11 结尾。

![搜索 work-db 后只剩数据库主机，端口为 2222](assets/mac-ssh-terminal-vs-dartshell/db.jpg)

再补上 **-db**，就剩下一台。现在可以对照一下，用户名是 deploy，地址是 192.0.2.11，端口是 2222。跟开头那条命令正好对得上。

我觉得选客户端之前，可以先试一件事。把平时最常连的两三台机器起好名字。能顺手敲出 `ssh work-db`，继续用终端就挺方便。只记得项目名，想把同一组的机器放在一起看，再试试 DartShell。

在 Mac 上打开 Mac App Store，搜索 **DartShell** 就能找到。
