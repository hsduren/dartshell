# Mac 上怎么用 RDP 远程桌面？用 DartShell 连接 Windows

Windows 电脑放在另一间房，手边只有 Mac，怎么打开那台电脑的桌面？可以用 RDP。连上以后，Windows 仍然在原来的机器上运行，你在 Mac 的窗口里用鼠标和键盘操作它。

## 先在 Windows 上确认三件事

1. **能接收远程连接。** 在 Windows 打开「设置 → 系统 → 远程桌面」，确认开关已打开。Windows 专业版可以作为被连接的一端；家庭版不能用系统自带的远程桌面功能接受 RDP 连接。
2. **Mac 能连到这台电脑。** 两台电脑在同一个局域网时，先试 Windows 的局域网 IP；如果是公司电脑，按公司的要求先连 VPN。
3. **Windows 账号有权限。** 用的是允许远程登录的 Windows 账号和密码，不是 Mac 的登录密码。

## 在 DartShell 里新建连接

新建一个连接，协议选 **RDP**，填 Windows 的电脑名或 IP、账号和密码，再点 **Connect**。普通直连用默认端口 **3389** 就行，除非这台机器另有配置。

![DartShell 的 RDP 配置界面，显示协议、地址、端口等字段](../assets/mac-rdp-dartshell-connect/01-rdp-settings.jpg)
*这台测试用的 Windows 是 Mac 上的虚拟机，所以地址填 127.0.0.1，端口填转发后的 13389。连另一台电脑时，填那台电脑的地址，别照抄这里的值。*

## 连上后，先做个小验证

看到 Windows 桌面以后，点一下窗口里的「开始」菜单。菜单能打开，就说明 Mac 的点击已经传到远端。要是一直连不上，先查 Windows 有没有开远程桌面、地址填的是不是目标电脑、两边网络能不能连通；如果已经出现登录框再提示失败，再查账号或远程登录权限。

![完整的 Windows 桌面和任务栏显示在 Mac 窗口内](../assets/mac-rdp-dartshell-connect/02-windows-on-mac.jpg)
*任务栏在 Windows 窗口里，下面仍是 Mac 的 Dock。*

DartShell 是 Mac 上的远程连接工具。要按上面的步骤用 RDP，可以在 Mac App Store 搜索 **DartShell Pro**。
