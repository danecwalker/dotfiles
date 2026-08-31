if not set -q __devdane_fnm_initialized; and command -q fnm
    fnm env --use-on-cd --shell fish | source
    set -g __devdane_fnm_initialized 1
end
