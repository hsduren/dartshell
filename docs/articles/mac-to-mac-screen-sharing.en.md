# How to Remote Control Another Mac on the Same Network

If a file is on another Mac and both computers are on the same local network, try the built-in Screen Sharing app first. You can open a window or check a folder without installing a separate client or changing your router.

The **target Mac** is the one you want to control. The **local Mac** is the one in front of you. Start with the target.

## Enable Screen Sharing on the target Mac

Open **System Settings → General → Sharing**. Find **Screen Sharing**, open its information panel, and check that it is on. If you cannot turn it on, check whether Remote Management is in use. macOS does not let both run at the same time. Do not disable a management service on a work Mac without checking with your administrator.

Set **Allow access for** to **Only these users** and add the account you will use. You do not need to enable the separate VNC viewer password option when connecting from Apple’s own Screen Sharing app.

![Screen Sharing enabled with access restricted to specific accounts](../assets/mac-to-mac-screen-sharing/01-permission.jpg)

*This permission controls who can connect to the target Mac.*

Note the target’s address in the information panel or make a note of its local hostname. That is the address you will enter on the other Mac.

## Connect from your local Mac

Use Spotlight to open **Screen Sharing**. If the target is listed under **Network**, select it and connect. If it does not appear there, open **New Connection** and enter the target hostname or a reachable local IP address.

![The new connection dialog in Apple's Screen Sharing app](../assets/mac-to-mac-screen-sharing/02-connect.jpg)

*Use the target’s address, not the local Mac’s address or the example shown here.*

If a sign-in prompt appears, use the **username and password of an allowed account on the target Mac**. The two Macs do not need matching login passwords.

## Prove you can control it, not just see it

Once the remote desktop is visible, try opening a folder in the remote Finder. In this test I opened Project Notes and saw Read Me.txt inside it. That confirms the mouse input reached the remote Mac; it does not mean the file was copied to the local computer.

![Project Notes opened in the remote Finder, with Read Me.txt visible](../assets/mac-to-mac-screen-sharing/03-result.jpg)

If the target never shows up or the connection stalls **before** sign-in, check the network, confirm the target is awake, and make sure Screen Sharing is still on. If sign-in appears but the credentials are rejected, check the target’s allowed-user list and the password for that account.

For an occasional connection, the built-in app is enough. If you already use DartShell to keep track of several machines, you can save a named VNC connection for the ones you use often. This walkthrough tests a **local network** connection. A private address does not automatically work from another network, and you should not expose Screen Sharing directly to the internet just to connect to a home Mac.

---

[简体中文](mac-to-mac-screen-sharing.md)
