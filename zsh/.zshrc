# Source aliases, functions, and exports:
for file in ~/dotfiles/zsh/.{exports,aliases,functions}; do
  [ -r "$file" ] && [ -f "$file" ] && source "$file"
done

ZSH_THEME="robbyrussell"
ZSH_DISABLE_COMPFIX=true

plugins=(git common-aliases)

# Docker CLI completions: fpath must be set before oh-my-zsh, which runs compinit once
fpath=(/Users/alexplatteeuw/.docker/completions $fpath)

source $ZSH/oh-my-zsh.sh

unalias rm cp mv # Remove interactive rm/cp/mv by default (brought by plugins/common-aliases)
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source "$HOME/.zprofile.d/clifen.zsh"
eval "$(mise activate zsh)"
