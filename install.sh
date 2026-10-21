#!/bin/bash

git submodule update --init

# Stow dotfiles
stow fish
stow ghostty
stow nvim
stow zed
stow helix
stow doom
stow tmux

# make npm global directory
mkdir -p ~/.npm-global
npm config set prefix ~/.npm-global

# make emacs font rendering pretty on mac
defaults write org.gnu.Emacs AppleFontSmoothing -int 0
