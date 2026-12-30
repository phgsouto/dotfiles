
# history controls...
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000

# life improvement variables...
shopt -s checkwinsize
export EDITOR=nano

# path
PATH=$PATH:~/bin

# check if we have batcat and use it, if not, stick with less
if [[ $(which bat &> /dev/null) ]]; then
    export PAGER=bat
    export BAT_PAGER='less -R'
else
    export PAGER=less
fi

# Colors..
BRED='\e[1;31m'
BGRN='\e[1;32m'
BYEL='\e[1;33m'
BBLU='\e[1;34m'
BMAG='\e[1;35m'
BCYN='\e[1;36m'
CRESET='\e[0m'

# set prompt for normal users and root
if [[ ${EUID} == 0 ]] ; then
    PS1="\[${BCYN}\][\D{%F %T}] \[${BRED}\]\h \[${BBLU}\]\w\[${CRESET}\] \\$ "
else
    PS1="\[${BCYN}\][\D{%F %T}] \[${BGRN}\]\u@\h \[${BBLU}\]\w\[${CRESET}\] \\$ "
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
alias gs='git status'

# other useful aliases
alias ff='fastfetch'
alias cat='bat'
alias newpwd='curl "https://www.random.org/passwords/?num=1&len=32&format=plain&rnd=new"'
