#!/bin/bash

brew install \
    asdf \
    bat \
    diff-so-fancy \
    eza \
    firefox \
    font-hasklug-nerd-font \
    fzf \
    gh \
    git-delta \
    gnupg \
    htop \
    imagemagick \
    mas \
    reattach-to-user-namespace \
    ripgrep \
    tlrc \
    tmux \
    zsh

brew install --cask \
    alacritty \
    google-chrome \
    postman \
    qnapi \
    raycast \
    slack \
    transmission \
    visual-studio-code \
    vlc

asdf plugin add nodejs
asdf plugin add golang
asdf plugin add python
asdf plugin add bun
asdf plugin add rust
asdf plugin add postgres

for tool in nodejs golang python bun rust; do
  # python: skip free-threaded builds (3.x.yt), which "asdf latest" can return
  version=$(asdf list all "$tool" | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -1)
  asdf install "$tool" "$version" && asdf set --home "$tool" "$version"
done

# mas - cli for mac app store
mas lucky \
    trello