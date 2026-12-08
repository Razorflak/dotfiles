alias ls='lsd'
alias l='ls -la'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'

alias vim='nvim'
alias v='nvim .'
alias lvim="nvim -u ~/.config/nvim/init_light.lua"


# Obsidian
alias oo='cd "$HOME/GDrive/Obsidian-vault/work" && nvim welcome.md'
alias or='vim "$HOME/GDrive/Obsidian-vault/work/inbox/"*.md'
# dispo bin: "on" pour nouvelle note et "og" pour déplacer les note tomove vers leur hub


alias fvim="fzf --bind 'enter:become(nvim {})'"

alias tm='tmux new-session -A -s dev'
