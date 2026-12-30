# MCM · Model Context Memory

Keep project decisions, files and handoffs available across chats and compatible AI apps. MCM runs locally and stores each project’s memory in its own `.mcm` folder.

## Install 0.10.6

Close your AI apps. Choose the command for your computer. Each installer checks the program’s SHA-256 before running setup. Review the [Windows installer](install.ps1) or [Mac installer](install.sh) first.

### Windows x64 · PowerShell

```powershell
irm https://raw.githubusercontent.com/Midast0uch/mcm-memory-download/main/install.ps1 | iex
```

### Mac with Apple silicon · Terminal

```sh
curl -fsSL https://raw.githubusercontent.com/Midast0uch/mcm-memory-download/main/install.sh | bash
```

Windows builds are unsigned and the Mac build isn’t notarized. If your system blocks MCM, stop and check for a signed release.

## Check your first project

Wait for “Memory works.” and “Installed.” Reopen your apps and a fresh terminal. Run `mcm doctor` in the project folder. In Codex, review the MCM entries in `/hooks`.

Ask your assistant to remember “We launch Tuesday because support is on duty.” Start a new chat in that project and ask when you launch and why. Run `mcm view` to explore the project.

## Your data

MCM keeps memory on your computer. Anything your assistant retrieves can become part of the chat your AI provider receives. Back up your settings and project memories before upgrading. To roll back, restore the backups before running older setup.

- `mcm update` checks for and installs an available update.
- `mcm uninstall` disconnects your apps and keeps your memories.
- The original `mcm-memory` command still works.

[Releases and checksums](https://github.com/Midast0uch/mcm-memory-download/releases) · [Licenses](LICENSES.txt)
