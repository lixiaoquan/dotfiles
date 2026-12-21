# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="agnoster"
# ZSH_THEME="ys"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# Caution: this setting can cause issues with multiline prompts (zsh 5.7.1 and newer seem to work)
# See https://github.com/ohmyzsh/ohmyzsh/issues/5765
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-z zsh-autosuggestions zsh-syntax-highlighting alias-tips zsh-abbr)

# Before loading oh-my-zsh.sh
ZSHZ_CMD=j

# History settings
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY           # Share history across sessions
setopt EXTENDED_HISTORY        # Add timestamps to history
setopt HIST_IGNORE_DUPS        # Don't record duplicates

source $ZSH/oh-my-zsh.sh

# Treat // as single / in path completion (instead of /*/)
zstyle ':completion:*' squeeze-slashes true

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# After loading oh-my-zsh.sh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=60'

# ctrl-j is occupied by tmux, so we use F5
# bindkey '^[[15~' autosuggest-execute
# ctrl-j is occupied by tmux, so we use ,
bindkey ',' autosuggest-execute

alias -s txt="vim"

source $HOME/dotfiles/common

# Cache generated hooks. Rebuild when the executable changes, even if an
# installer preserved its modification time.
_source_zsh_hook() {
  local exe=$commands[$1] dir=${XDG_CACHE_HOME:-$HOME/.cache}/zsh-hooks
  local cache=$dir/$1.zsh key header tmp script
  local -A info
  [[ -n $exe ]] || return 1
  if zmodload -F zsh/stat b:zstat && zstat -H info "$exe"; then
    key="# $exe $info[inode] $info[ctime] $info[mtime] $info[size]"
    if [[ -r $cache ]] && IFS= read -r header < "$cache" && [[ $header == "$key" ]]; then
      source "$cache"
      return
    fi
  fi

  script=$("$exe" "${@:2}") || return 1
  [[ -n $script ]] || return 1
  if [[ -n $key ]] && mkdir -p -m 700 "$dir" && tmp=$(mktemp "$cache.XXXXXXXX"); then
    print -rl -- "$key" "$script" > "$tmp" && mv -f "$tmp" "$cache" || rm -f "$tmp"
  fi
  eval "$script"
}

# Keep the installer's PATH setup and support older, file-based fzf setups.
if [[ -r ~/.fzf.zsh ]]; then
  _fzf_setup=$(<~/.fzf.zsh)
  if [[ $_fzf_setup == *$'\nsource <(fzf --zsh)' ]]; then
    eval "${_fzf_setup%$'\nsource <(fzf --zsh)'}"
    _source_zsh_hook fzf --zsh
  else
    source ~/.fzf.zsh
  fi
  unset _fzf_setup
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

function toggle-transient-prompt() {
  (( ${+functions[p10k]} )) || return
  if [[ ${POWERLEVEL9K_TRANSIENT_PROMPT-} == off ]]; then
    typeset -g POWERLEVEL9K_TRANSIENT_PROMPT=always
  else
    typeset -g POWERLEVEL9K_TRANSIENT_PROMPT=off
  fi
  p10k reload
  if zle; then
    zle push-input
    zle accept-line
  fi
}

# Enable completion for my scripts or commands
compdef _gnu_generic sync to_sh_home to_cd_home

# Abbreviations: only use if zsh-abbr is installed
if (( ${+functions[abbr]} )); then
  export ABBR_SET_EXPANSION_CURSOR=1
fi

# direnv
export DIRENV_LOG_FORMAT=""
(( $+commands[direnv] )) && _source_zsh_hook direnv hook zsh
unfunction _source_zsh_hook
