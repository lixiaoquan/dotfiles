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
After installing the CLI, run once on a new machine with SSH access to ext-gitlab.
Use `--git-root root` because the repository tracks both `skills/` and `mcp.yaml`.

```bash
export XDG_CONFIG_HOME="$HOME/dotfiles/config"
skillshare init --git-root root --remote ssh://git@ext-gitlab.denglin.com:23/xiaoquan.li/ai-config.git
skillshare status
```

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
