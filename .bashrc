# .bashrc
# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias l='ls'
alias ll='ls -la'
PS1='[\u@\h \W]\$ '

export DOTNET_ROOT=$HOME/thirdparty/dotnet
export SPRING_HOME=$HOME/thirdparty/spring-4.1.1
export JAVA_HOME=/usr/lib/jvm/openjdk25
export FLUTTER_ROOT=$HOME/thirdparty/flutter
export ANDROID_HOME="/home/kaede/thirdparty/android/sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"


export PATH=$PATH:$SPRING_HOME/bin
export PATH=$PATH:$FLUTTER_ROOT/bin
export PATH=$PATH:$HOME/thirdparty/dotnet
export PATH=$PATH:$ANDROID_ROOT/bin
export PATH=$PATH:/home/kaede/.dotnet/tools
