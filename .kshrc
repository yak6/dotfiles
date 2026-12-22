# openbsd korn shell config
set -o emacs 
set -o csh-history
set -o ignoreeof
set -o noclobber # while overwriting use: echo "content" >| file.txt

export EDITOR=vim

# cursors
BLOCK_C=$(printf '\033[2 q')
BEAM_C=$(printf '\033[6 q')
UNDERLINE_C=$(printf '\033[4 q')

# ps1 
PS1='\['"$BLOCK_C"'\][\u@\h \w]$ '

# history settings
HISTFILE=$HOME/.ksh_history
HISTSIZE=100000
HISTCONTROL=ignoredups

# aliases
alias ls='ls --color' 
alias ip='ip --color'
alias grep='grep --color'

alias l='ls -CF'
alias ll='ls -tlh'
alias la='ls -A'

alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -Iv'
alias mkdir='mkdir -pv'

alias reload='. $HOME/.kshrc'

export PATH="$PATH:$(go env GOPATH)/bin"

# aliases for x11
alias xcp="xclip -selection clipboard" # copy to clipboard shortcut 
