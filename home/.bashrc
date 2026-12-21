[[ $- != *i* ]] && return

alias ls='ls --color=auto -FA --group-directories-first'
alias grep='grep --color=auto'
alias cls="printf '\033[2J\033[3J\033[1;1H'"

PS1='[\[\e[1;34m\]\u@\h\[\e[0m\] \[\e[1;32m\]\W\[\e[0m\]]\[\e[1;31m\]\$\[\e[0m\] '
