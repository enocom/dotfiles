# Sourced at login. Sets environment variables used across all shell types.

if [[ "$OSTYPE" == darwin* ]]; then
  export BROWSER='open'
fi

export EDITOR='nvim'
export VISUAL='nvim'
export PAGER='less'
export LESS='-F -g -i -M -R -S -w -X -z-4'

[[ -z "$LANG" ]] && export LANG='en_US.UTF-8'

# Prevent duplicate entries in path arrays.
typeset -gU cdpath fpath mailpath path

path=(
  $HOME/go/bin
  /usr/local/go/bin
  /usr/local/{bin,sbin}
  $path
)
