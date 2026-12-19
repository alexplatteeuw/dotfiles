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
# Retire les entrées mise héritées d'un terminal parent (VS Code, Orca...) : sinon mise ne remonte pas
# ses outils en tête du PATH et /usr/bin/ruby passe devant.
typeset -U path
path=(${path:#$HOME/.local/share/mise/*})
eval "$(mise activate zsh)"

# Évite qu'un terminal ouvert depuis une session Claude Code hérite du marqueur "session enfant"
# (sinon les transcripts ne sont pas sauvegardés). N'agit que sur les shells interactifs.
if [[ -o interactive ]]; then
  unset CLAUDE_CODE_CHILD_SESSION
fi
