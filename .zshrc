# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -v
# source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern) 
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=white'
export EDITOR=nvim
export SUDO_EDITOR=nvim
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/awacs/.zshrc'
PROMPT='%F{blue}%n@%m%f %F{green}%~%f $ '   
autoload -Uz compinit
compinit
alias fm='nnn -d -e' 
alias happy-birthday='cd Momoisay; ./momoisay -a Happy Birthday!'
alias asdf-discord='killall Discord; killall -9 Discord; pkill Discord; pkill -9 Discord'
alias asdf-steam='killall steam; killall -9 steam; pkill steam; pkill -9 steam'
# alias playlist="tmux new-window -n mpv 'mpv "$@"; tmux kill-window -t =mpv';mpv /home/awacs/Music/music/" 
alias playlist="tmux new-window -n mpv 'mpv /home/awacs/Music/music/' \; swap-window -t 1" 

if [ -n "$PS1" ] && [ -z "$TMUX" ]; then
  tmux new-session -A -s tmux-btw
fi
# End of lines added by compinstall
