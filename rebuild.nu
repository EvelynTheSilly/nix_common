#!/usr/bin/env nix-shell
#! nix-shell -i nu -p nushell
sudo nixos-rebuild  switch --flake .
