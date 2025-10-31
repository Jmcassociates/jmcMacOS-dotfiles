# --- Homebrew Path (Apple Silicon) ---
eval "$(/opt/homebrew/bin/brew shellenv)"

# --- Zsh Setup ---
autoload -Uz compinit
compinit

# --- Tool Initializations ---
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(atuin init zsh)"
source <(carapace init zsh)

