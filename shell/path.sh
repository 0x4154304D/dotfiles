# Shared PATH setup for Bash and Zsh.
# Guard every optional tool path; keep configuration without adding dead entries.

path_prepend() {
  [ -d "$1" ] && PATH="$1${PATH:+:$PATH}"
}

path_append() {
  [ -d "$1" ] && PATH="${PATH:+$PATH:}$1"
}

path_finalize() {
  PATH=$(printf '%s' "$PATH" | awk -v RS=: -v ORS=: 'length($0) && !seen[$0]++ { print }')
  PATH=${PATH%:}
  export PATH
  unset -f path_prepend path_append path_finalize 2>/dev/null || true
}

path_prepend "$HOME/.cargo/bin"
path_prepend "$HOME/.local/bin"
path_append "/opt/maven/bin"
path_append "/opt/node/bin"

export MAVEN_HOME=/opt/maven
export NODE_HOME=/opt/node
