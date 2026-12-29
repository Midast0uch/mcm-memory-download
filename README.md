# MCM Memory

One lasting memory for all your AI agents, for any kind of work. Explain your project once, and every new chat knows where you stopped.

**Early test version 0.10.1, for Windows.** A Mac version is on its way.

## Install

Open PowerShell and paste this line:

```powershell
irm https://raw.githubusercontent.com/Midast0uch/mcm-memory-download/main/install.ps1 | iex
```

Then close your AI apps and open them again. In Codex, type `/hooks` once and trust the two `mcm-memory` entries.

It connects the apps it finds: Claude Code (also in the Code tab of the Claude app), Codex, Cursor, VS Code, Gemini CLI and OpenCode.

## Or let your agent do it

> Install MCM Memory for me. It is a memory for AI agents. In PowerShell, run:
> `irm https://raw.githubusercontent.com/Midast0uch/mcm-memory-download/main/install.ps1 | iex`
> It should end with "Memory works." and "Installed." Tell me which apps it connected. If a line shows [!!], show it to me and stop.
> Then remind me to restart my AI apps, and in Codex to type /hooks once and trust the two mcm-memory entries.

## Try it

Open a project and tell your agent: "We launch in May. Remember that." Start a new chat and ask: "When do we launch?"

## Good to know

- Your memory starts empty and stays on your computer, in a folder `.mcm` in each project. MCM Memory uploads nothing. What your agent
  looks up becomes part of your chat, so your AI provider sees that part.
- Each project has its own memory. It is made the first time an agent works there.
- `mcm-memory view` in a project folder shows its memory as a map. `mcm-memory doctor` checks that everything works.
- `mcm-memory uninstall` disconnects your apps. Your memories stay until you delete them.
- Settings files of your apps are copied before their first change (`.before-mcm`).
- The program is not signed yet. The installer compares it with a fingerprint (SHA-256) before it runs it.

It contains work of others, see [LICENSES.txt](LICENSES.txt).
