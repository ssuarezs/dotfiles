# dotfiles

My personal development environment for macOS and Linux.

Built around Neovim, tmux and Zsh, with a keyboard-driven workflow on macOS.

## Setup

| Category | Tool |
| --- | --- |
| Terminal | [Ghostty](./ghostty) |
| Shell | [Zsh](./zsh) + Oh My Zsh + Oh My Posh |
| Editor | [Neovim](./nvim) |
| Multiplexer | [tmux](./tmux) |
| Git | [Lazygit](./lazygit) + Delta |
| Window manager | [OmniWM](./omniwm) |
| Keyboard | [Karabiner-Elements](./karabiner) |
| Launcher | [Raycast](./raycast) |
| AI | [Claude Code](./agents) + [OpenCode](./opencode) |
| System | [macOS defaults](./macos/defaults.sh) |

## Installation

### 0. Prerequisites

- [Homebrew](https://brew.sh)
- Git

### 1. Clone the repository

```sh
git clone https://github.com/ssuarezs/dotfiles.git ~/repos/dotfiles
cd ~/repos/dotfiles
```

### 2. Run the installer

> [!WARNING]
> At each symlink destination, the installer backs up existing files and directories
> with a `.backup.<timestamp>` suffix. It replaces existing symlinks without a backup.
>
> On macOS, review [macOS defaults](./macos/defaults.sh) first. The script disables
> many system keyboard shortcuts.

```sh
bash install.sh
```

The [installer](./install.sh):

- Installs CLI tools, Oh My Zsh, shell plugins and tmux plugins.
- Installs Node.js, Bun and .NET SDKs.
- Symlinks configuration files to their respective locations.
- Removes group and other write permissions from directories flagged by Zsh.

On macOS, it also:

- Installs GUI applications, Aspire and Nerd Fonts.
- Links the Karabiner-Elements and OmniWM configurations.
- Applies custom Dock, Finder and keyboard preferences.

### 3. Manual steps

- [ ] Install Neovim. The installer only links its configuration.
- [ ] Set Zsh as the default shell if needed.
- [ ] On macOS, import the latest [Raycast configuration](./raycast).
- [ ] On macOS, grant the permissions requested by Karabiner-Elements, OmniWM and Raycast.
- [ ] Restart the terminal.

## Included tools

| Category | Tools |
| --- | --- |
| CLI | `git` `gh` `curl` `ripgrep` `fd` `tree-sitter-cli` `gnu-tar` |
| Navigation | `zoxide` `eza` `bat` |
| Git | `lazygit` `git-delta` |
| Shell | `zsh-completions` `zsh-autosuggestions` `zsh-syntax-highlighting` |
| Runtimes and SDKs | Node.js, Bun, .NET |
| Applications (macOS) | Ghostty, Docker Desktop, Karabiner-Elements, OmniWM, Raycast, Aspire |
| Fonts (macOS) | PlemolJP NF, Iosevka Term Nerd Font |

## Updating

```sh
cd ~/repos/dotfiles
git pull
```

The symlinks point into this repository, so edits to linked files take effect
when each tool reloads its configuration. Rerun `bash install.sh` to pick up new
dependencies and symlinks. On macOS, this also reapplies system preferences.
