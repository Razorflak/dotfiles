# Dotfiles

Configuration Unix partagée entre Linux et macOS, déployée dans le dossier
personnel avec GNU Stow.

## Mise en place de l'environnement

### Prérequis

- Git
- Zsh
- GNU Stow

### Première installation

1. Cloner le dépôt et ses sous-modules dans `~/dotfiles` :

   ```sh
   git clone --recurse-submodules <url-du-depot> ~/dotfiles
   cd ~/dotfiles
   ```

2. Lancer l'installation avec le profil de la machine :

   ```sh
   ./install.sh arch-perso
   ```

Le script :

- vérifie la présence de Git, Zsh et Stow ;
- enregistre le profil local dans `dotfiles_profile` ;
- initialise les sous-modules Git ;
- installe Oh My Zsh, `zsh-autosuggestions` et Powerlevel10k s'ils sont absents ;
- déploie les dotfiles dans le dossier personnel avec Stow.

Le profil doit déjà exister dans le dépôt, par exemple :

   ```text
   shell/spec_arch-perso/
   bin/spec_arch-perso/
   ```

3. Ouvrir un nouveau shell :

   ```sh
   exec zsh
   ```

Pour redéployer la configuration après une modification de sa structure :

```sh
cd ~/dotfiles
./install.sh
```

## Ajouter une nouvelle machine

Créer ses dossiers spécifiques, puis renseigner son profil :

```sh
cd ~/dotfiles
mkdir -p shell/spec_mac-perso bin/spec_mac-perso
./install.sh mac-perso
```

Le nom du profil peut contenir des lettres, des chiffres, des points, des
tirets et des underscores. Il ne doit contenir ni espace ni `/`.

`dotfiles_profile` est volontairement ignoré par Git : chaque machine conserve
ainsi son propre profil. `dotfiles_profile.sample` documente le format attendu.

## Fonctionnement

Au démarrage, `.zshrc` lit `~/dotfiles_profile`. Avec la valeur
`arch-perso`, il utilise les dossiers suivants :

```text
~/shell/spec_arch-perso/
~/bin/spec_arch-perso/
```

Le chargement se déroule dans cet ordre :

1. `shell/spec_<profil>/pre_init.sh`, s'il existe ;
2. tous les fichiers `shell/*.zsh`, communs à toutes les machines ;
3. tous les fichiers `shell/spec_<profil>/*.zsh`, propres à la machine.

Le dossier `bin/spec_<profil>` est automatiquement ajouté au début du
`PATH`. Le dossier commun `~/bin` est également ajouté au `PATH` sur toutes les
machines.

Un warning est affiché si `dotfiles_profile` est absent ou vide, si son
contenu est invalide, ou si le dossier `shell/spec_<profil>` n'existe pas.

## Secrets

Les configurations spécifiques sont versionnées, à l'exception des fichiers :

```text
shell/spec_*/secrets.zsh
```

Ces fichiers peuvent contenir les variables sensibles propres à une machine.
Ils sont chargés comme les autres fichiers `.zsh`, mais sont ignorés par Git.

## Mise à jour des sous-modules

```sh
git submodule update --init --recursive
```

Cette commande met en place la configuration Neovim et les plugins tmux
référencés par le dépôt.

## Paquets utiles

Liste de référence des paquets qui étaient installés avec Homebrew. Ils ne sont
pas installés automatiquement par `install.sh` afin de laisser chaque machine
utiliser son propre gestionnaire de paquets.

```text
fzf
hashicorp/tap/terraform
hello
jesseduffield/lazydocker/lazydocker
jq
lazygit
libvterm
lsd
msgpack
neovim
node@20
postgresql@14
python@3.12
ripgrep
stow
tmux
zoxide
```

Installation manuelle avec Homebrew, si souhaitée :

```sh
brew install fzf hashicorp/tap/terraform hello \
  jesseduffield/lazydocker/lazydocker jq lazygit libvterm lsd msgpack \
  neovim node@20 postgresql@14 python@3.12 ripgrep stow tmux zoxide
```
