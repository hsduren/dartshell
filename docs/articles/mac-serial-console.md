# Mac 串口工具怎么选？CoolTerm、Serial 和 DartShell

[English](mac-serial-console.en.md) · [DartShell 官网中文版](https://dartshell.com/zh-CN/blogs/mac-serial-console)

刚拿到一台交换机，还不知道管理 IP，或者设备还没配 IP，一时没法用 SSH 管理。先看看机身上有没有标着 **Console** 的口。有的话，用串口线让 Mac 直接和设备收发字符，先进管理命令行，再处理 IP 配置。

## 先找 Console 口，再挑软件

照设备手册找对应的 Console 线。交换机上的 Console 口有时看起来也像网口，接之前先认准机身标识，确认线材和接法。接好后，在 Mac 的串口工具里找刚插线时新增的设备。名字有好几个？拔插一次，看看哪一项会跟着消失、出现。

**只想看日志或收发数据**，免费的 CoolTerm 就够了。

**经常进交换机、路由器的命令行**，可以试试 Serial，它能显示设备命令行里的光标、菜单等交互。

**还要用 SSH 管服务器**，可以用 DartShell，在同一个 Mac 应用里管理这两类连接。想用图里这套串口界面，可以在 Mac App Store 搜索「DartShell Pro」。

## 在 DartShell 里建串口连接

在 DartShell 的「主机」页，展开「新建 SSH」右侧的下拉菜单，选 **新建 SERIAL**。

![在主机页展开「新建 SSH」右侧的下拉菜单，选择「新建 SERIAL」。](assets/mac-serial-console/dartshell-protocol.jpg)

在「新建设备」窗口里，从「选择已检测到的设备」挑刚接上的串口。知道设备实际路径的话，也能手动填。

接下来照设备手册设置**波特率、数据位、停止位、校验位和流控**。波特率就是两边约好的通信速度，设错了可能也会收到字符，只是看上去像乱码。图里的 115200 是 DartShell 表单默认值。手册要是写 9600 8N1，就设成 9600、8 个数据位、无校验、1 个停止位，流控也按手册设。

![串口设备和各项参数都在「新建设备」窗口里。](assets/mac-serial-console/serial-settings.jpg)

## 连上后先看看有没有回显

保存并打开连接，先按一次回车，看看有没有登录提示或设备命令提示符。看到提示后，可以用手册里的版本查询命令确认收发是否正常。

在本地模拟中，终端通过虚拟串口发出了 `show version`，收到 `Management IP: not configured`，随后回到 `Switch>` 提示符。管理 IP 还没配置，串口已经能收发。

![本地模拟交换机返回版本信息，并提示管理 IP 尚未配置。](assets/mac-serial-console/console-reply.jpg)

如果 Mac 连端口都找不到，先检查线材和转接器有没有被识别。有回显但一直乱码，就先核对波特率和串口参数。
