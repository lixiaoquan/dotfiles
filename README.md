# Install
## Install basic
```bash
./install.sh
```
## Download tools
```bash
install/download.sh
```
## Install tools
```bash
install/tmux.sh
install/powerline_fonts.sh
install/zsh.sh
install/ohmyzsh.sh
install/fzf.sh
install/node.sh
install/vim.dev.sh
install/lazygit.sh
install/clangd.sh
install/skillshare.sh  # Offline CLI install from ~/packages (Linux amd64/arm64)
...
```

## Install tools (Windows)
```powershell
install\ahk.ps1   # AutoHotkey v2 portable + .ahk association, runs ahk\hotkeys.ahk
```

## Initialize Skillshare
After installing the CLI, run this with SSH access to ext-gitlab.

```bash
export XDG_CONFIG_HOME="$HOME/dotfiles/config"
install/skillshare_init.sh
```

On first setup the script initializes the full ai-config repository from
`ssh://git@ext-gitlab.denglin.com:23/xiaoquan.li/ai-config.git` with Claude and
universal skill targets. Set `SKILLSHARE_REMOTE` to override the URL.

Reruns use the local checkout and existing targets. To fetch published updates,
run `git -C "$XDG_CONFIG_HOME/skillshare" pull --ff-only` before rerunning the script.
The script syncs skills and adds passive memory guidance to Codex's
`~/.codex/AGENTS.md` and Claude Code's `~/.claude/CLAUDE.md`. Start a new session
to pick up the instructions. Both tools read `extras/memory/INDEX.md` directly.
Link new notes from that index. No additional sync is needed for local note edits.

## Troubleshooting
### Build zsh with error about cur_term
apt install libncurses-dev


## Update nvim plugin
1. PlugUpdate
2. CocUpdate
3. TSUpdate
4. sync dotfiles/vim and dotfiles/config/coc/extensions


## gitstatusd for powerlevel10
Copy downloaded binary ~/.cache/gitstatus/gitstatusd-linux-x86_64 to machines without internet access
