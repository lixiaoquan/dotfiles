# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# Terminal settings survive exec.
stty -ixon

# Hand off before loading Bash completion, common and fzf. zshrc loads its own.
if [[ -t 0 && -t 1 && -z ${BASH_EXECUTION_STRING:-} ]]; then
  _bashrc_handoff() {
    local arch local_root zsh_path
    arch=$(uname -m)
    local_root="$HOME/${arch}_local"
    [[ $arch == x86_64 ]] && local_root="$HOME/local"
    # Find user-installed shells and tmux before common sets up PATH.
    local PATH="$HOME/dotfiles/bin:$HOME/static_zsh/bin:$local_root/bin:$HOME/bin:$HOME/.local/bin:$PATH"

    if [[ -z ${TMUX:-} && -n ${SSH_TTY:-} ]] && tmux ls >/dev/null 2>&1; then
      tmux attach
    fi

    if [[ -z ${NO_ZSH:-} && $arch != sw_64 ]] && zsh_path=$(type -P zsh); then
      SHELL="$zsh_path" exec "$zsh_path" -l
    fi
  }
  _bashrc_handoff
  unset -f _bashrc_handoff
fi

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
  if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
    # We have color support; assume it's compliant with Ecma-48
    # (ISO/IEC-6429). (Lack of such support is extremely rare, and such
    # a case would tend to support setf rather than setaf.)
    color_prompt=yes
  else
    color_prompt=
  fi
fi

function git-branch-name {
   git symbolic-ref HEAD 2>/dev/null | cut -d"/" -f 3
#  git symbolic-ref --short -q HEAD
}

function git-branch-prompt {
  local branch=`git-branch-name`
  if [ $branch ]; then printf " [%s]" $branch; fi
}

if [[ "$OSTYPE" != "msys" ]]; then
  if [ "$color_prompt" = yes ]; then
    PS1="${debian_chroot:+($debian_chroot)}\[\033[0;32m\]\u@\h\[\033[00m\]:\[\033[0;34m\]\w\[\033[00m\]\$(git-branch-prompt)\n\$ "
  else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\n\$ '
  fi
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# Avoid Ctrl-s freeze console
bind -r '\C-s'

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi

  if [ -f /usr/share/bash-completion/completions/git ]; then
    . /usr/share/bash-completion/completions/git
  fi
fi

source $HOME/dotfiles/common

[ -f ~/.fzf.bash ] && source ~/.fzf.bash
