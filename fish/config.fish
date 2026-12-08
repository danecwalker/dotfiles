if status is-interactive
    # Commands to run in interactive sessions can go here
end

if not set -q SSH_AUTH_SOCK
  eval (ssh-agent -c) > /dev/null
end

if not ssh-add -l > /dev/null 2>&1
  ssh-add ~/.ssh/id_ed25519
end

if not set -q __devdane_fnm_initialized; and command -q fnm
    fnm env --use-on-cd --shell fish | source
    set -g __devdane_fnm_initialized 1
end
command -q zoxide; and zoxide init fish | source
command -q direnv; and direnv hook fish | source
command -q starship; and starship init fish | source
if status is-interactive
    and not set -q TMUX
    exec tmux
end
