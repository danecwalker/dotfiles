if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Homebrew (macOS Apple Silicon, Intel macOS, or Linuxbrew)
for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew
    if test -x "$brew_bin"
        eval ("$brew_bin" shellenv fish)
        break
    end
end

# Tool paths (only added when present on this machine; fish_add_path deduplicates)
set -l extra_paths \
    "$HOME/.local/bin" \
    "$HOME/go/bin" \
    "$HOME/.bun/bin" \
    "$HOME/.rd/bin" \
    "$HOME/.grok/bin" \
    "$HOME/.kimi-code/bin" \
    "$HOME/.opencode/bin" \
    "$HOME/.nub/bin" \
    "$HOME/.antigravity/antigravity/bin" \
    "$HOME/.antigravity-ide/antigravity-ide/bin" \
    "$HOME/.lmstudio/bin"

for p in $extra_paths
    if test -d "$p"
        fish_add_path -g "$p"
    end
end

if test -d "$HOME/.bun"
    set -gx BUN_INSTALL "$HOME/.bun"
end

# Optional shell integrations (fnm lives in conf.d/fnm.fish)
command -q zoxide; and zoxide init fish | source
command -q direnv; and direnv hook fish | source
command -q starship; and starship init fish | source

# Vast.ai API key for m1 serverless / Grok custom model
if test -f "$HOME/.config/vastai/vast_api_key"
    set -gx VAST_API_KEY (string trim (cat "$HOME/.config/vastai/vast_api_key"))
end
