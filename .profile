# ~/.profile: the one place the login environment is loaded.
# Read by greetd (through sh), by POSIX login shells, and by zsh via the
# ~/.zshenv link to this file. Keep it POSIX sh: dash exits on a syntax error.
export ZDOTDIR="$HOME/.config/zsh"
for _f in "$ZDOTDIR"/env/*.env; do
  [ -r "$_f" ] && . "$_f"
done
unset _f
