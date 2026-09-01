# -----------------------------------------------------------------------------
# Prompt instantané Powerlevel10k
# -----------------------------------------------------------------------------

typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# -----------------------------------------------------------------------------
# Profil de la machine
# -----------------------------------------------------------------------------

DOTFILES_PROFILE=""
DOTFILES_SHELL_DIR="$HOME/shell"

# Évite les doublons et expose les commandes communes sur toutes les machines.
typeset -U path PATH
path=("$HOME/bin" $path)

_dotfiles_source_directory() {
  local directory="$1"
  local file

  [[ -d "$directory" ]] || return 0
  for file in "$directory"/*.zsh(N); do
    [[ -r "$file" ]] && source "$file"
  done
}

if [[ -r "$HOME/dotfiles_profile" ]]; then
  IFS= read -r DOTFILES_PROFILE < "$HOME/dotfiles_profile"
fi

if [[ -z "$DOTFILES_PROFILE" ]]; then
  print -u2 "dotfiles: aucun profil trouvé dans ~/dotfiles_profile"
elif [[ "$DOTFILES_PROFILE" == *[!A-Za-z0-9._-]* ]]; then
  print -u2 "dotfiles: profil invalide dans ~/dotfiles_profile: $DOTFILES_PROFILE"
  DOTFILES_PROFILE=""
else
  DOTFILES_SPEC_SHELL_DIR="$DOTFILES_SHELL_DIR/spec_$DOTFILES_PROFILE"
  DOTFILES_SPEC_BIN_DIR="$HOME/bin/spec_$DOTFILES_PROFILE"

  if [[ ! -d "$DOTFILES_SPEC_SHELL_DIR" ]]; then
    print -u2 "dotfiles: configuration introuvable: $DOTFILES_SPEC_SHELL_DIR"
  fi

  [[ -d "$DOTFILES_SPEC_BIN_DIR" ]] && path=("$DOTFILES_SPEC_BIN_DIR" $path)
fi

# Chargé avant le prompt et Oh My Zsh pour préparer un environnement spécifique.
if [[ -n "${DOTFILES_SPEC_SHELL_DIR:-}" && -r "$DOTFILES_SPEC_SHELL_DIR/pre_init.sh" ]]; then
  source "$DOTFILES_SPEC_SHELL_DIR/pre_init.sh"
fi

# -----------------------------------------------------------------------------
# Oh My Zsh
# -----------------------------------------------------------------------------

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(zsh-autosuggestions)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
else
  print -u2 "dotfiles: Oh My Zsh introuvable dans $ZSH"
fi

# Configuration générée par `p10k configure`.
[[ -r "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

# -----------------------------------------------------------------------------
# Configuration commune, puis spécifique à la machine
# -----------------------------------------------------------------------------

_dotfiles_source_directory "$DOTFILES_SHELL_DIR"
if [[ -n "${DOTFILES_SPEC_SHELL_DIR:-}" ]]; then
  _dotfiles_source_directory "$DOTFILES_SPEC_SHELL_DIR"
fi

unfunction _dotfiles_source_directory

# pnpm
export PNPM_HOME="/home/jta/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# >>> Codex installer >>>
export PATH="/home/jta/.local/bin:$PATH"
# <<< Codex installer <<<
