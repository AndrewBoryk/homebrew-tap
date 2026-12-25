# Agent Empire for Homebrew

[Agent Empire](https://agentempire.codes) turns your software projects into a living world,
and tracks your Claude Code and Codex usage.

## Mac app

Today's usage, what's left of your limits and a live look at your empire, in your menu bar.
Needs an Apple silicon Mac (M1 or newer) and macOS 14 or later.

```bash
brew install --cask andrewboryk/tap/agent-empire
```

The app keeps itself up to date.

## Command line

Your usage in the terminal, on macOS and Linux. It never sends prompts, code or file paths.

```bash
brew install andrewboryk/tap/agent-empire-cli
agent-empire scan
agent-empire usage
```

## Remove

```bash
brew uninstall --cask agent-empire
agent-empire uninstall && brew uninstall agent-empire-cli
```

`agent-empire uninstall` turns off background sync and deletes its local data.

The files here are written by Agent Empire's release script. Questions: https://agentempire.codes
