#!/bin/sh

set -eu

DOTFILES_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PROFILE_FILE="$DOTFILES_DIR/dotfiles_profile"
PROFILE=${1:-}

fail() {
  printf 'dotfiles: %s\n' "$1" >&2
  exit 1
}

for command in git stow zsh; do
  command -v "$command" >/dev/null 2>&1 || fail "commande requise introuvable: $command"
done

if [ -n "$PROFILE" ]; then
  case "$PROFILE" in
    *[!A-Za-z0-9._-]*) fail "nom de profil invalide: $PROFILE" ;;
  esac
  printf '%s\n' "$PROFILE" > "$PROFILE_FILE"
elif [ ! -s "$PROFILE_FILE" ]; then
  fail "profil manquant (utilisation: ./install.sh <profil>)"
else
  IFS= read -r PROFILE < "$PROFILE_FILE"
fi

case "$PROFILE" in
  ''|*[!A-Za-z0-9._-]*) fail "nom de profil invalide: $PROFILE" ;;
esac

[ -d "$DOTFILES_DIR/shell/spec_$PROFILE" ] || \
  fail "profil introuvable: shell/spec_$PROFILE"

printf '%s\n' 'Initialisation des sous-modules Git...'
git -C "$DOTFILES_DIR" submodule update --init --recursive

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  printf '%s\n' 'Installation de Oh My Zsh...'
  git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi

ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  printf '%s\n' 'Installation de zsh-autosuggestions...'
  git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions \
    "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
  printf '%s\n' 'Installation de Powerlevel10k...'
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
    "$ZSH_CUSTOM/themes/powerlevel10k"
fi

printf '%s\n' 'Déploiement des dotfiles...'
stow --dir="$DOTFILES_DIR" --target="$HOME" --restow .

printf 'dotfiles: installation terminée avec le profil %s\n' "$PROFILE"
