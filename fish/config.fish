if status is-interactive
    # Commands to run in interactive sessions can go here
end

export PATH="$HOME/go/bin:$PATH"

eval (/opt/homebrew/bin/brew shellenv fish)

if not set -q __devdane_fnm_initialized; and command -q fnm
    fnm env --use-on-cd --shell fish | source
    set -g __devdane_fnm_initialized 1
end
command -q zoxide; and zoxide init fish | source
command -q direnv; and direnv hook fish | source
command -q starship; and starship init fish | source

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

# >>> grok installer >>>
fish_add_path $HOME/.grok/bin
# <<< grok installer <<<

# Vast.ai API key for m1 serverless / Grok custom model
if test -f ~/.config/vastai/vast_api_key
    set -gx VAST_API_KEY (string trim (cat ~/.config/vastai/vast_api_key))
end

# kimi-code
fish_add_path -g "/Users/danewalker/.kimi-code/bin"

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/danewalker/.lmstudio/bin
# End of LM Studio CLI section



# opencode
fish_add_path /Users/danewalker/.opencode/bin

# Hermes Agent — ensure ~/.local/bin is on PATH
fish_add_path "$HOME/.local/bin"

# nub
set -gx PATH "$HOME/.nub/bin" $PATH

# Added by Antigravity IDE
fish_add_path /Users/danewalker/.antigravity-ide/antigravity-ide/bin
