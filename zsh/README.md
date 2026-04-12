# Zsh configuration

Zsh loads configuration files in this order:

1. `/etc/zshenv` — sets `ZDOTDIR` to point at this directory
2. `.zprofile` — login-time env vars: `EDITOR`, `PATH`, `LESS`, etc.
3. `.zshrc` — interactive shell config: history, completion, prompt, aliases

`ZDOTDIR` is set in `/etc/zshenv` by the install script, so Zsh loads these
files directly from this directory rather than `$HOME`.
