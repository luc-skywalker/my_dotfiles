# Homebrew
if [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"
elif command -v brew >/dev/null 2>&1; then
    eval "$(brew shellenv zsh)"
fi

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS   # skip saving duplicate commands
setopt HIST_IGNORE_SPACE  # skip commands starting with a space
setopt SHARE_HISTORY      # share history across open sessions
setopt HIST_VERIFY        # show expanded history before executing

# Options
setopt AUTO_CD            # type a directory name to cd into it
setopt AUTO_PUSHD         # push every cd onto the directory stack
setopt PUSHD_IGNORE_DUPS  # no duplicates in the stack
setopt CORRECT            # suggest corrections for mistyped commands
setopt NO_BEEP

# Key bindings
bindkey -e                # emacs keys (Ctrl+A/E, Ctrl+R, etc.)
bindkey '^[[A' history-search-backward  # up arrow: search history by prefix
bindkey '^[[B' history-search-forward

# Completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # case-insensitive

# Colors
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias vi='nvim'
alias d='dirs -v'         # show recent directories; jump with cd ~1, ~2, ...

# Prompt: user@host ~/dir $
autoload -Uz colors && colors
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '

# Local PATH
export PATH="$HOME/.local/bin:$PATH"
