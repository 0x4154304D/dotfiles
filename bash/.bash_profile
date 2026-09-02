# Bash login shells should load the interactive configuration.
if [ -r "$HOME/.bashrc" ]; then
  . "$HOME/.bashrc"
fi
