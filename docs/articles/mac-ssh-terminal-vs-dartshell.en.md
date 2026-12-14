# How to choose an SSH client on Mac: Terminal or DartShell?

[中文](mac-ssh-terminal-vs-dartshell.md) · [Read on DartShell](https://dartshell.com/blogs/mac-ssh-terminal-vs-dartshell)

You have two hosts, work-web and work-db. They use the same account and port. One address ends in .10, the other in .11. Which one runs the database?

For an occasional connection, Terminal already has what you need. If you switch hosts all day, give them useful names first. Then decide whether you prefer typing a name or picking it from a list.

## Make a connection in Terminal

SSH lets you run commands on a remote computer. You need access to its SSH service, an account, the host address and the port. Suppose the database host uses the account deploy and port 2222. The command looks like this.

`ssh -p 2222 deploy@192.0.2.11`

Replace the example address and account with your own. The name before @ is your remote username. It can differ from your Mac username. The -p option specifies the port. You can normally omit it for the default port, 22.

To build a command using the menus, open **Shell → New Remote Connection** in Terminal or press **Shift + Command + K**.

![Terminal builds the SSH command below the User field](assets/mac-ssh-terminal-vs-dartshell/terminal.jpg)

Select Secure Shell (ssh) on the left. Pick a server on the right or use the plus button under that list to add its address. Fill in User and watch the command change at the bottom.

Check the port before you connect. The local virtual machine in the screenshot uses **22**. The database example above uses **2222**.

## Find a host when you only remember part of its name

If you already have a work-db entry in ~/.ssh/config on your Mac, just type `ssh work-db`. A display name saved in another app alone does not give Terminal an SSH alias.

What if you only remember the first half of the name? That’s when I use the host list in DartShell, the SSH client I build for Mac.

![Searching for work returns both saved hosts](assets/mac-ssh-terminal-vs-dartshell/work.jpg)

Both entries are already in the SSH Config group. Search for **work** and compare the details below each name. The web server ends in .10 and the database ends in .11.

![The work-db result shows the account, address and port](assets/mac-ssh-terminal-vs-dartshell/db.jpg)

Add **-db** to narrow the list to one entry. The account is deploy, the address is 192.0.2.11 and the port is 2222. Those are the three values from the Terminal command.

Try naming two or three hosts you use regularly. If typing `ssh work-db` feels natural, stick with Terminal. If you remember the project but need to see its hosts together, try searching the list in DartShell.

You can find **DartShell** in the Mac App Store.
