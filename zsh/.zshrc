# History
setopt EXTENDED_HISTORY       # Write timestamp and duration to the history file.
setopt SHARE_HISTORY          # Share history across all open sessions.
setopt HIST_IGNORE_ALL_DUPS   # Keep only the most recent copy of a repeated command.
setopt HIST_IGNORE_SPACE      # Don't save commands that start with a space.
setopt HIST_VERIFY            # Show the expanded command before running a history substitution.

HISTFILE="${ZDOTDIR:-$HOME}/.zhistory"
HISTSIZE=10000
SAVEHIST=10000

# Completion
# Initialize the completion system. The cache avoids regenerating the dump
# file on every shell start — it only rebuilds if it's more than 20 hours old.
autoload -Uz compinit
_comp_dump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"
mkdir -p "${_comp_dump:h}"
if [[ $_comp_dump(#qNmh-20) ]]; then
  compinit -C -d "$_comp_dump"
else
  compinit -i -d "$_comp_dump"
fi
unset _comp_dump

setopt COMPLETE_IN_WORD   # Complete from both ends of a word.
setopt ALWAYS_TO_END      # Move cursor to end after completing.
setopt AUTO_MENU          # Show a menu on successive Tab presses.
setopt AUTO_LIST          # List choices on ambiguous completion.
setopt AUTO_PARAM_SLASH   # Append a trailing slash when completing directories.
unsetopt MENU_COMPLETE    # Don't auto-select the first entry.
unsetopt FLOW_CONTROL     # Disable Ctrl-S/Ctrl-Q flow control.

# Case-insensitive completion (e.g. "foo" matches "Foo").
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Show a selectable menu with color-coded descriptions.
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format ' %F{yellow}-- %d --%f'
zstyle ':completion:*:warnings' format ' %F{red}-- no matches found --%f'

# Cache slow completions (package managers, SSH hosts, etc.).
zstyle ':completion::complete:*' use-cache on
zstyle ':completion::complete:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"

# Key bindings
# Use emacs-style line editing (Ctrl-A, Ctrl-E, Ctrl-R, etc.).
bindkey -e

# Make common terminal keys work correctly.
bindkey "${terminfo[khome]}" beginning-of-line
bindkey "${terminfo[kend]}"  end-of-line
bindkey "${terminfo[kdch1]}" delete-char

# Aliases
if [[ "$OSTYPE" == darwin* ]]; then
  alias ls='ls -G'   # macOS: enable colorized output
else
  alias ls='ls --color=auto'
fi
alias l='ls -1A'     # One column, including hidden files
alias ll='ls -lAh'   # Long format, human-readable sizes
alias grep='grep --color=auto'

# Prompt
# Uses the built-in vcs_info to show the current git branch and dirty state.
# Format: (branch ±) directory $
autoload -Uz add-zsh-hook vcs_info
zstyle ':vcs_info:git:*' formats '(%F{blue}%b%f%u%c)'
zstyle ':vcs_info:git:*' actionformats '(%F{blue}%b%f|%a%u%c)'
zstyle ':vcs_info:*' check-for-changes yes
zstyle ':vcs_info:git:*' unstagedstr ' %F{red}±%f'
zstyle ':vcs_info:git:*' stagedstr ' %F{yellow}●%f'
# Capture $? before vcs_info runs and overwrites it, then store the indicator
# as a variable so the prompt string can reference it directly.
_prompt_indicator="%F{green}つ%f "
function _prompt_precmd {
  if [[ $? -eq 0 ]]; then
    _prompt_indicator="%F{green}つ%f "
  else
    _prompt_indicator="%F{red}×%f "
  fi
  vcs_info
}
add-zsh-hook precmd _prompt_precmd
setopt PROMPT_SUBST
PROMPT='${vcs_info_msg_0_:+${vcs_info_msg_0_} }%B%c%b ${_prompt_indicator}'

# Git utilities
function hardmain {
  git fetch --prune && git reset --hard origin/main
}

# Delete all local branches except main/master.
function dbr {
  git for-each-ref --format '%(refname:short)' refs/heads |
    grep -v "master\|main" |
    xargs git branch -D
}

# Per-machine settings not tracked in version control.
if [[ -f "${ZDOTDIR:-$HOME}/private.zsh" ]]; then
  source "${ZDOTDIR:-$HOME}/private.zsh"
fi
