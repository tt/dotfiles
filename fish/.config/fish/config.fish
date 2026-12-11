if open -Ra "Secretive" 2>/dev/null
  set -x SSH_AUTH_SOCK $HOME/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh
end

#set -g fish_greeting

set -gx EDITOR vim

fish_add_path -g ~/bin ~/go/bin

if set -q REX_BIN_DIR
    fish_add_path --path --prepend --move $REX_BIN_DIR
end

alias assume="source (brew --prefix)/bin/assume.fish"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
