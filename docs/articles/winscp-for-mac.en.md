# WinSCP for Mac: How to Move an Existing SFTP Connection

[简体中文](winscp-for-mac.md)

WinSCP has no official macOS version. If your saved WinSCP connection uses SFTP, you can still connect to the same server from a Mac. SFTP is file transfer over SSH, so start by checking the protocol in your old WinSCP session.

## Copy the settings from your working connection

Write down the server address, port, username, and remote folder. Use the port saved in WinSCP, even if it differs from the default. Check whether you signed in with a password or a private key. If the key is protected, you'll need the key's passphrase when you open it.

## Use Cyberduck if you mainly transfer files

Open **Open Connection** in Cyberduck and choose **SFTP (SSH File Transfer Protocol)**. Enter the saved host, port, and username. Use your account password, or select your local key under **SSH Private Key**.

Once connected, open the destination folder and drag in a small test file from Finder. Give it a unique name so you don't overwrite an existing file. Check **Transfers** for **Upload complete**, then refresh the remote folder and check the file name and size.

![The Cyberduck Transfers window shows a completed SFTP upload](assets/winscp-for-mac/cyberduck-sftp.jpg)

## Use DartShell if you also need a terminal

If you upload configuration files and then run commands, check logs, or restart a service, open an SSH session in DartShell and bring up its SFTP pane. You can manage remote files and run commands in the same window. An SFTP-only account can still transfer files. Ask your administrator for shell access if your work requires it.

![An SSH terminal and the remote SFTP file list appear side by side in DartShell](assets/winscp-for-mac/dartshell-ssh-sftp.jpg)

## Do you need to convert a .ppk private key?

Try the original file first. Cyberduck supports PuTTY private keys of the RSA, DSA, ECDSA, and Ed25519 types. If your chosen client can't read your .ppk file, open the key in PuTTYgen on Windows and choose **Conversions → Export OpenSSH key**. Save a separate copy for the Mac and keep the original. The server can continue to use the public key it already has.

If you can list remote files but can't upload one, check whether your account has write permission for the destination folder.

You can download [Cyberduck from its official website](https://cyberduck.io/) and find DartShell by searching for **DartShell** in the Mac App Store.

Further reading on the DartShell website: [WinSCP for Mac and macOS alternatives](https://dartshell.com/blogs/winscp-for-mac).
