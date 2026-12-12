# MobaXterm for Mac: Move saved sessions to DartShell Pro

[简体中文](macos-mobaxterm.md) · [Read on DartShell](https://dartshell.com/blogs/macos-mobaxterm)

MobaXterm has no official Mac version. You can move saved SSH, RDP and VNC sessions from Windows to DartShell Pro without retyping every host.

In a test with three sample sessions, the SSH and RDP entries showed a username before the address. The VNC entry showed only an address and a port. Was anything lost? The username was blank in the original VNC record, too. Keep the Windows configuration until you have checked your usual connections on the Mac.

## Export a configuration file on Windows

In MobaXterm, open **Settings → Export configuration**. For the DartShell Pro importer, select **Do not encrypt the exported file**. The example below uses a .mobaconf file with three sample sessions.

This creates an unencrypted copy that may contain hostnames, account details and login information. Use an approved encrypted channel to transfer it privately. Keep it out of shared chats and online converters. If your organization prohibits unencrypted exports, check with your administrator first. Remove temporary copies after migration and retain your original configuration.

## Check the preview on your Mac

DartShell Pro is a remote connection manager for macOS. Find it in the Mac App Store. Open Hosts, click Import and choose the MobaXterm option on the right. Select your exported file.

![The MobaXterm importer is the fourth option in the Chinese interface](assets/macos-mobaxterm/import.jpg)

Expand the folder in the preview. Compare its session names and host addresses with the originals. This group contains a development machine, a Windows workstation and a VNC test machine.

![The expanded folder shows three sessions and their host addresses](assets/macos-mobaxterm/expand.jpg)

If one machine uses a custom port, write it down now. The preview shown here lists the addresses. You can check the port numbers in the saved list.

## Verify a connection after import

Click Import. The test reported three imported sessions, zero duplicates and zero failures. Close the result and select the same group in Hosts.

![The saved SSH, RDP and VNC sessions show ports 22, 3389 and 5900 respectively](assets/macos-mobaxterm/list.jpg)

In demo@192.0.2.10:22, demo is the username and 22 is the port. Compare those fields with your own settings. The sample addresses illustrate the import only. No remote login was attempted.

Try a familiar host, ideally the one with a custom port. If the address, port and username match but authentication fails, check the password or confirm that the correct SSH private key is selected on the Mac.

MobaXterm’s built-in X server does not move with the sessions. If you use remote graphical applications, configure X11 separately on your Mac and test a graphical application as well as the terminal.
