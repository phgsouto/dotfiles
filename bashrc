
# history controls...
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000

# life improvement variables...
shopt -s checkwinsize
export EDITOR=nano

# check if we have batcat and use it, if not, stick with less
if [ $(which batcat) ]; then
    export PAGER=batcat
    BAT_PAGER=less
else
    export PAGER=less
fi

USER_NAME=$(whoami)
PRE_TEXT=''

if [ "$USER_NAME" = "root" ]; then
        PRE_TEXT="\e[1m\e[43mroot\e[0m "
fi


if [[ ${EUID} == 0 ]] ; then
    PS1='\[\033[01;31m\]\h\[\033[01;34m\] \W \$\[\033[00m\] '
else
    PS1='\[\033[01;32m\]\u@\h\[\033[01;34m\] \w \$\[\033[00m\] '
fi

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias dir='dir --color=auto'
    alias vdir='vdir --color=auto'

    alias grep='grep -i --color=auto'
    alias fgrep='fgrep -i --color=auto'
    alias egrep='egrep -i --color=auto'
fi

# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -Alh'
alias l='ls -CF'

# git aliases
alias gl='git log'
alias gc='git commit'
alias ga='git add'

# other useful aliases
alias ff='fastfetch'
alias cat='batcat'
