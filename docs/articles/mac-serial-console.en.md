# Mac serial console tools: CoolTerm, Serial, and DartShell

[简体中文](mac-serial-console.md) · [DartShell website](https://dartshell.com/blogs/mac-serial-console)

Use a Mac serial console app to reach a switch through its Console port before you know or configure its management IP. A serial cable carries characters directly between the Mac and the device, so you can reach the management prompt and set up the IP from there.

## Check the Console port and pick an app

Look up the Console cable for your switch model. Some Console ports look like Ethernet jacks, so check the label and the hardware manual before plugging in. After connecting the cable, look for a newly listed serial device in your Mac app. If several ports look alike, unplug and reconnect the cable to see which one disappears and comes back.

- **Read logs or exchange serial data.** CoolTerm is free and covers both tasks.
- **Work in switch and router command lines.** Serial provides terminal emulation for interactive prompts, cursor movement, and menus.
- **Use the serial console and manage servers over SSH.** DartShell lets you save both kinds of connection in one Mac app. Search for DartShell Pro in the Mac App Store to find the app shown here.

## Set up a serial connection in DartShell

On the Hosts page, open the menu to the right of **New SSH** and choose **New SERIAL**.

![The New SERIAL option in the DartShell Hosts menu](assets/mac-serial-console/dartshell-protocol.jpg)

In the device form, select the serial port you just connected. You can also enter the device path manually if you know it.

Set the **baud rate, data bits, stop bits, parity, and flow control** from the hardware manual. A baud-rate mismatch can produce garbled output even when characters are arriving. The form shows DartShell's default of 115200. If your device manual specifies 9600 8N1, enter 9600 baud, eight data bits, no parity, and one stop bit. Check flow control separately in the manual.

![DartShell's serial port selector, baud-rate field, and serial settings](assets/mac-serial-console/serial-settings.jpg)

## Confirm the device responds

Save and open the connection, then press Return once. Look for a login request or a device prompt. If you get a prompt, use the device's documented version command to check that it can receive input and send a reply.

In a local simulation, the terminal sent **show version** over a virtual serial port. The simulated switch replied **Management IP: not configured** and returned to the **Switch>** prompt. The response confirmed serial communication while the management IP was still unset.

![The simulated switch returns its version and reports that the management IP is unset](assets/mac-serial-console/console-reply.jpg)

If the port is missing, check the cable and whether macOS recognizes the adapter. If data arrives but stays garbled, check that the serial settings match the device manual.
