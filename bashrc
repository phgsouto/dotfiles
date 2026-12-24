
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

# set prompt for normal users and root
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
alias gs='git status'

# other useful aliases
alias ff='fastfetch'
alias cat='bat'
alias newpwd='curl "https://www.random.org/passwords/?num=1&len=32&format=plain&rnd=new"'
