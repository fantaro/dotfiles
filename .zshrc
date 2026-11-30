# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="ys"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
	colored-man-pages
	fzf
	git
	tmux
	zsh-autosuggestions
	zsh-syntax-highlighting
)
export FZF_BASE=/usr/bin/fzf

export EDITOR=/usr/bin/nvim
export SUDO_EDITOR=$EDITOR
export VISUAL=$EDITOR

source $ZSH/oh-my-zsh.sh

# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

# History configuration
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

# ZSH basic options
setopt APPEND_HISTORY
setopt AUTOCD
setopt CORRECT
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt NOBEEP
setopt NO_NOMATCH
setopt NUMERIC_GLOB_SORT  # sort file10 after file9, not after file1
setopt SHARE_HISTORY

# User configuration
if command -v fastfetch >/dev/null 2>&1; then
  fastfetch -c $HOME/.config/fastfetch/config.jsonc --logo-type file-raw --logo-height 10 --logo-width 5
fi

# alias for eza
alias ll='eza --color=always --group-directories-first --icons=always --time-style=long-iso -l'
alias la='eza --color=always --group-directories-first --icons=always --time-style=long-iso -a'
alias lla='eza --color=always --group-directories-first --icons=always --time-style=long-iso -al'
alias lt='eza --color=always --group-directories-first --icons=always --time-style=long-iso -T'
alias lta='eza --color=always --group-directories-first --icons=always --time-style=long-iso -aT'
alias lt1='eza --color=always --group-directories-first --icons=always --time-style=long-iso -T --level=1'
alias lta1='eza --color=always --group-directories-first --icons=always --time-style=long-iso -aT --level=1'
alias l.="eza -a | grep -e '^\.'"
alias tree='eza --color=never --group-directories-first --icons=never --time-style=long-iso --git-ignore -aT'

# alias for bat/batcat
if command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never --theme=Dracula'
elif command -v batcat >/dev/null 2>&1; then
  alias cat='batcat --paging=never --theme=Dracula'
fi

# alias for vim
alias vi=vim
alias vim=nvim

# alias for diff
alias diff='diff --color=auto'
alias vdiff='vim -d'

# alias for grep
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# alias for fzf (preview by vim)
if command -v bat >/dev/null 2>&1; then
  alias vfind='vim $(fzf --preview="bat --color=always {}")'
elif command -v batcat >/dev/null 2>&1; then
  alias vfind='vim $(fzf --preview="batcat --color=always {}")'
fi

# alias for rg
alias rg='rg --color=auto'

# alias for df
alias df='df -h'

# alias for git
alias ga='git add'
alias gac='git add . && git commit -m update'
alias gb='git branch'
alias gcd='git checkout develop'
alias gck='git checkout'
alias gcm='git checkout master'
alias gd='git diff'
alias gds='git diff --staged'
alias gdw='git diff --word-diff'
alias gdws='git diff --word-diff --staged'
alias gsh='git show'
alias gst='git status'

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
