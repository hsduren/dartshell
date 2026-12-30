# How to Check Your Ubuntu Version and Linux Kernel Release

[中文](check-ubuntu-version.md) · [Website guide](https://dartshell.com/blogs/check-ubuntu-version)

If an installer offers Ubuntu 22.04 and 24.04 but your terminal reports `6.8.0-117-generic`, run `grep PRETTY_NAME /etc/os-release` on the target machine. On the server shown here, the result was `PRETTY_NAME="Ubuntu 24.04.4 LTS"`. That puts it in the **Ubuntu 24.04** group. Check the processor architecture separately if the installer also asks for it.

## Check both values in one SSH session

On a Mac, [connect to the server with Terminal or DartShell](https://dartshell.com/blogs/mac-ssh-terminal-vs-dartshell) first. If you manage several hosts, [check the alias in your SSH config](https://dartshell.com/blogs/import-ssh-config-dartshell) before running the commands. A local shell on your Mac reports information about your Mac.

Run these two commands in the same remote shell.

```bash
uname -r
grep PRETTY_NAME /etc/os-release
```

![One SSH session shows the kernel release and Ubuntu release name](images/check-ubuntu-version/terminal.png)

The first command prints the release of the running kernel. Keep the entire string, including `-117-generic`, when reporting a driver or kernel module issue. Two machines can share the 6.8 prefix and run different builds.

The second command reads the distribution name from the operating system's release file. Here, 24.04.4 is a point release of Ubuntu 24.04 LTS. Each numbering scheme answers a different question. A kernel release alone cannot tell you which Ubuntu point release is installed.

## Read the same values in DartShell

Double-click the monitoring bar at the bottom of the connected SSH window. The first tab shows CPU and memory usage. In the Chinese interface shown here, that tab is labeled 概览.

![The monitoring overview with the pointer over the second tab](images/check-ubuntu-version/overview.png)

Select the second tab, 系统 (System). Look for the Ubuntu name on the left. The field on the right contains the running kernel release, even though its label also includes the words “system version.”

![Ubuntu 24.04.4 LTS on the left and kernel 6.8.0-117-generic on the right](images/check-ubuntu-version/versions.png)

## What to include in a support request

For this machine, a useful one-line report is “Ubuntu 24.04.4 LTS, running kernel 6.8.0-117-generic.” If you switch SSH tabs while collecting diagnostics, verify the host and repeat both commands together. That keeps the release name from one server out of a report about another.
