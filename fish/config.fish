if status is-interactive
    # Commands to run in interactive sessions can go here
end

export PATH="$HOME/go/bin:$PATH"

zoxide init fish | source
direnv hook fish | source
starship init fish | source

eval "$(/opt/homebrew/bin/brew shellenv)"

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# Added by Antigravity
fish_add_path /Users/danewalker/.antigravity/antigravity/bin
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
set --export --prepend PATH "/Users/danewalker/.rd/bin"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
