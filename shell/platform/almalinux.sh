# AlmaLinux-specific environment.

# User-installed programs commonly use these locations.
path_prepend /usr/local/sbin
path_prepend /usr/local/bin
path_prepend "$HOME/bin"

path_finalize
