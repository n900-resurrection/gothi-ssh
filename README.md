# gothi-ssh

A module for [gothi](https://github.com/n900-resurrection/n900-gothi): the entry **SSH server** in the menu **Modules** shows whether the SSH server of the system (`openssh-server`, port 22) runs, **OK** starts or stops it, and the addresses to connect to are shown while it runs. Handy for switching the server off on a public network.

| off | starting | on |
|---|---|---|
| ![Off](screenshots/off.png) | ![Starting](screenshots/starting.png) | ![On](screenshots/on.png) |

*(Screenshots are rendered on a computer with the same code, a made-up address and commands that only simulate the server.)*

A stopped server accepts no new connections; a session that is already open stays. The system starts the server again at the next boot. The module controls it through `sudo gainroot` (the way every Maemo application gets root) and `/etc/init.d/ssh`.

It has no code: `module.json` names the commands (the state is read from `/var/run/sshd.pid` and `/proc`, because the user may not signal a root process), and a deed for the dolphin (2 XP). The package depends on `gothi` and `openssh-server`.
