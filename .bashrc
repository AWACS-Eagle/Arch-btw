#
# ~/.bashrc
#
PS1="\u in \h \w \$"
PS1="\[\033[34m\]\u@\h\[\033[0m\]\[\033[32m\] \w\[\033[0m\] \$ "
# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias asdf-discord='killall Discord; killall -9 Discord; pkill Discord; pkill -9 Discord'
alias asdf-steam='killall steam; killall -9 steam; pkill steam; pkill -9 steam'
alias grep='grep --color=auto'
export SUDO_EDITOR=/usr/bin/nvim
export XCURSOR_THEME=Breeze_light
export XCURSOR_SIZE=24
