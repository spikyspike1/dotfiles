# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

PS1='\[\e[1;38;2;255;102;204m\][\u@\h \W]\[\e[22;97m\] >\[\e[0m\] '

export EDITOR=vim

alias ls='ls --color=auto'
alias dir='ls --color=auto'

alias icat='kitty +kitten icat'

alias ff='fastfetch'

alias reboot='systemctl reboot'
alias poweroff='systemctl poweroff'
alias soft-reboot='systemctl soft-reboot'

alias clr='clear'

if [[ -n "$TERM_PROGRAM" || -n "$KITTY_WINDOW_ID" ]]; then
	eval "$(starship init bash)"
	if [ -f /usr/share/bash-completion/bash_completion ]; then
		source /usr/share/bash-completion/bash_completion
	fi
	shopt -s histappend
	source ~/.local/share/blesh/ble.sh
	ble-face -s syntax_error 'fg=#ff8280'
	ble-face -s auto_complete 'fg=#666666'
fi

export PATH="$PATH:/home/spike/.local/bin"
