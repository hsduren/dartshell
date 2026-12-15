# How to use Remote Desktop on a Mac to connect to Windows with DartShell

If your Windows PC is in another room and you only have your Mac at hand, Remote Desktop (RDP) lets you open the Windows desktop in a Mac window. Windows keeps running on the other machine, while you control it with your Mac's keyboard and mouse.

## Check three things on Windows

1. **It can accept remote connections.** Go to **Settings → System → Remote Desktop** in Windows and turn it on. Windows Pro can accept built-in RDP connections; Windows Home cannot.
2. **Your Mac can reach the PC.** On the same local network, try the Windows PC's local IP address. For a work computer, use your organization's approved VPN if required.
3. **Your Windows account can sign in remotely.** Use the authorized Windows account and password, not your Mac login.

## Create an RDP connection in DartShell

Create a connection, select **RDP** as the protocol, enter the Windows computer name or IP address and your Windows credentials, then select **Connect**. Use the default port **3389** for a direct connection unless your setup uses a different port.

![The RDP settings in DartShell, including the protocol, address, and port](../assets/mac-rdp-dartshell-connect/01-rdp-settings.jpg)

*This test used a Windows VM on the same Mac, with a forwarded port. The address 127.0.0.1 and port 13389 are specific to that setup. To connect to another machine, use its actual address and configured port instead.*

## Check that the remote desktop responds

Once the Windows desktop appears, open its Start menu to check that the remote session is receiving your clicks. If you cannot establish a connection, first check that Remote Desktop is enabled, the address points to the right PC, and the machines can reach each other. If you reach a sign-in prompt but cannot authenticate, check the account and its Remote Desktop permissions.

![The complete Windows desktop and taskbar in a window on a Mac](../assets/mac-rdp-dartshell-connect/02-windows-on-mac.jpg)

*The Windows taskbar is inside the remote window. The Mac Dock is still visible below it.*

DartShell is a remote connection app for macOS. To follow these steps, search for **DartShell Pro** in the Mac App Store.
