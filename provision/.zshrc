export WORK_DIR=/Users/$USER/work_dir
export BIN=$WORK_DIR/bin
export SETTINGS_DIR=$WORK_DIR/settings

export PATH=$PATH:$BIN

export EDITOR=/usr/bin/vim

# powerlevel10k

# enable powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

source $SETTINGS_DIR/powerlevel10k/powerlevel10k.zsh-theme
source $SETTINGS_DIR/.p10k.zsh

# brew

if [[ "$(uname -s)" == 'Darwin' ]]; then
  export HOMEBREW_NO_AUTO_UPDATE=1
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# zsh

export HISTFILE=$HOME/.zsh_history

export HISTSIZE=5000
export SAVEHIST=5000

setopt AUTOCD
setopt EXTENDED_HISTORY
setopt HIST_FCNTL_LOCK
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY_TIME
setopt NOBEEP
setopt SHARE_HISTORY

typeset -U path fpath PATH FPATH
autoload -Uz compinit
() {
  emulate -L zsh -o extended_glob
  if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+48) ]]; then
    # dump is >48h old: full rescan, picks up new tools
    compinit
    touch ${ZDOTDIR:-$HOME}/.zcompdump
  else
    # recent: trust it, skip all checks
    compinit -C
  fi
}

bindkey -e

WORDCHARS=''

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' '+l:|=* r:|=*'
zstyle ':completion:*' menu select

source "$SETTINGS_DIR/zsh_plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"

function dt() {
  echo "sunnyvale    $(TZ='America/Los_Angeles' date '+%z    %Y-%m-%d    %H:%M:%S')"
  echo "chicago      $(TZ='America/Chicago' date '+%z    %Y-%m-%d    %H:%M:%S')"
  echo "new york     $(TZ='America/New_York' date '+%z    %Y-%m-%d    %H:%M:%S')"
  echo "UTC                   $(TZ=UTC date '+%Y-%m-%d    %H:%M:%S')"
  echo "fuzhou       $(TZ='Asia/Taipei' date '+%z    %Y-%m-%d    %H:%M:%S')"
}

# go

export GOPATH=$BIN/gopath
export PATH=$PATH:$BIN/go/bin:$GOPATH/bin

# vcpkg

export VCPKG_DISABLE_METRICS=1

export VCPKG_ROOT=$BIN/vcpkg
export PATH=$PATH:$VCPKG_ROOT

# uv

export UV_PYTHON_BIN_DIR=$BIN/uv/python_bin
export UV_PYTHON_INSTALL_DIR=$BIN/uv/python_install
export UV_TOOL_BIN_DIR=$BIN/uv/tool_bin
export UV_TOOL_DIR=$BIN/uv/tool

export PATH=$PATH:$UV_PYTHON_BIN_DIR
export PATH=$PATH:$UV_TOOL_BIN_DIR

# if command -v uv &> /dev/null; then
#   eval "$(uv generate-shell-completion zsh)"
# fi

# if command -v uvx &> /dev/null; then
#   eval "$(uvx --generate-shell-completion zsh)"
# fi
