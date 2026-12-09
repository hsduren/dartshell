# WinSCP 有 Mac 版吗？

[English](winscp-for-mac.en.md)

以前在 Windows 上用 WinSCP 给服务器传文件，换到 Mac 后，可以先打开 Windows 上还能用的那条连接，看看选的是什么协议。WinSCP 没有官方 Mac 版。要是旧连接用的是 SFTP，也就是通过 SSH 传文件，在 Mac 上找个支持 SFTP 的客户端，就能继续连接。

## 先把旧连接的信息记下来

记下服务器地址、端口、用户名，以及登录后要进入的远程目录。端口照旧连接里的数字填，有些服务器用的是自定义端口。再确认原来是用密码还是私钥登录。如果用私钥，记下文件的位置。私钥有口令的话，打开密钥时输入密钥口令。

## 平时只传文件，可以用 Cyberduck

打开 Cyberduck，点 **Open Connection**，选择 **SFTP (SSH File Transfer Protocol)**。填入原来的服务器地址、端口和账号。用密码登录，就填账号密码。用密钥登录，就在 **SSH Private Key** 里选择本地私钥。

连上后，先打开旧的远程目录，再从 Finder 拖一个小文件进去。要确认文件传到了哪里，可以打开 **Transfers** 查看上传是否完成，再回到远程目录刷新，核对文件名和大小。第一次测试可以给文件起个新名字，免得覆盖远程目录里的同名文件。

![Cyberduck 的传输列表显示「交接说明.txt」上传完成（Upload complete）](assets/winscp-for-mac/cyberduck-sftp.jpg)

## 传完还要上服务器处理事情，可以用 DartShell

如果你平时传完配置文件还要执行命令、看日志或重启服务，可以试试 DartShell。先用原来的连接信息新建一条 SSH 连接，再从会话里打开 SFTP 文件面板。这样传文件和执行命令都能在同一个窗口里完成。如果管理员给的是只允许传文件的账号，继续用 SFTP 即可，需要执行命令时再确认账号是否有终端权限。

![DartShell 左边是 SSH 终端，右边是 SFTP 远程文件列表](assets/winscp-for-mac/dartshell-ssh-sftp.jpg)

## 旧私钥是 .ppk，要转换吗？

先试试直接用原文件。Cyberduck 的文档列出了对 RSA、DSA、ECDSA 和 Ed25519 这几种 PuTTY 私钥的支持。如果你选的客户端明确提示不支持 .ppk，可以在 Windows 上用 PuTTYgen 打开旧密钥，选择 **Conversions → Export OpenSSH key**，另存一份给 Mac 用，原文件保留。转换的只是私钥文件格式，服务器上已有的公钥可以继续使用。

如果已经能看到远程目录，但上传失败，先问管理员这个账号能不能往目标目录写文件。

Cyberduck 可以从官网下载。DartShell 是一款把 SSH 终端和远程文件管理放在一起的 Mac 应用，可以在 Mac App Store 搜索「DartShell」。

官网延伸阅读：[在 Mac 上怎么用 WinSCP？](https://dartshell.com/zh-CN/blogs/winscp-for-mac)
