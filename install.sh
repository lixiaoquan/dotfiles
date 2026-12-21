#!/bin/bash
############################
# .make.sh
# This script creates symlinks from the home directory to any desired dotfiles in ~/dotfiles
############################

########## Variables

dir=~/dotfiles                    # dotfiles directory
olddir=~/dotfiles_old             # old dotfiles backup directory
files="bashrc vimrc vim cheat tmux.conf gitconfig pip dircolors \
       bash_aliases_internal bash_aliases_external toprc \
       tigrc bash_profile zshenv zshrc p10k.zsh vsvimrc npmrc"    # list of files/folders to symlink in homedir

##########

# create dotfiles_old in homedir
echo "Creating $olddir for backup of any existing dotfiles in ~"
mkdir -p $olddir
echo "...done"

# change to the dotfiles directory
echo "Changing to the $dir directory"
cd $dir
echo "...done"

case "$OSTYPE" in
  msys*)
    # To make ln -s work
    export MSYS=winsymlinks:nativestrict
    ;;
esac

# move any existing dotfiles in homedir to dotfiles_old directory, then create symlinks 
for file in $files; do
    echo "Moving any existing dotfiles from ~ to $olddir"
    mv ~/.$file ~/dotfiles_old/
    echo "Creating symlink to $file in home directory."
    ln -s $dir/$file ~/.$file
done

# Create the work shortcut even when its target is not available yet.
if [ ! -e "$HOME/work" ] && [ ! -L "$HOME/work" ]; then
  echo "Creating symlink to /LocalRun/$(id -un) at $HOME/work."
  ln -s "/LocalRun/$(id -un)" "$HOME/work"
fi

# Config different email according to network environment
source $dir/check_network_environment
if is_internal_network; then
  ln -s $dir/gitconfig-email-work ~/.gitconfig-email
else
  ln -s $dir/gitconfig-email-github ~/.gitconfig-email
fi
