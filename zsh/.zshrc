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
# --- Load local, machine-specific settings and secrets ---
# This will load your Google variables from a SECURE file
if [ -f ~/.zshrc.local ]; then
  source ~/.zshrc.local
fi

# --- direnv ---
# Load/unload environment variables on a per-directory basis
eval "$(direnv hook zsh)"
