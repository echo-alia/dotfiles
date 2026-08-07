
export HISTSIZE=10000

bind -f /etc/inputrc

export PS1="\e[45;201m\u\e[45;219m@\e[45;1;201m\h\e[0m\e[45;201m:\e[45;1;37m\w/\e[0m\e[0m\n\$ "

export PAGER=less
export EDITOR=emacsclient

alias mpvs="mpv . -shuffle"
alias mpvsl="mpv . -shuffle --loop-playlist"
