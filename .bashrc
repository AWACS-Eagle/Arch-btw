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
alias mp3="yt-dlp -x --audio-format mp3 --embed-thumbnail"
alias mp4="yt-dlp -S res,ext:mp4:m4a --recode mp4 --embed-thumbnail"
alias fm="nnn -d -e"
alias playlist="tmux new-window -n mpv 'mpv --loop-playlist=inf /home/awacs/Music/music/' \; swap-window -t 1"
export EDITOR=nvim
export SUDO_EDITOR=/usr/bin/nvim
export XCURSOR_THEME=Breeze_light
export XCURSOR_SIZE=24

if [ -n "$PS1" ] && [ -z "$TMUX" ]; then
    tmux new-session -A -s tmux-btw
fi
