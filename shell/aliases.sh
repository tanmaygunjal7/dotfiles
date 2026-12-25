# Shared aliases for Bash and Zsh. Source this from ~/.bashrc or ~/.zshrc.

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -lah'
alias la='ls -A'

# Git
alias gs='git status -sb'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'

# Python
alias py='python3'
alias pip='python3 -m pip'
alias venv='python3 -m venv .venv'
alias activate='source .venv/bin/activate'

# Safety nets
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'

# Quick edit of this file
alias aliases='code ~/dotfiles/shell/aliases.sh'
