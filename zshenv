# Ubuntu runs compinit in /etc/zsh/zshrc. Oh My Zsh does it after setting fpath.
if [[ -o interactive && -r $HOME/.oh-my-zsh/oh-my-zsh.sh ]]; then
  skip_global_compinit=1
fi
