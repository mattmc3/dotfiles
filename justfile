# show this message
default:
    @just --list

# update all submodules
submodules:
    git submodule update --remote --recursive --merge
    git submodule foreach 'git checkout main && git pull origin main'

# create symlinks to dotfiles
stow:
    mkdir -p ~/.config
    stow -d home -t ~ --verbose --dotfiles .

# remove symlinks to dotfiles
unstow:
    stow -d home -t ~ --verbose --dotfiles -D .

# symlink firefox/chrome into the default Firefox profile
firefox:
    #!/usr/bin/env bash
    set -euo pipefail
    ffdir="$HOME/Library/Application Support/Firefox"
    # The [Install...] section names the profile Firefox actually launches.
    prof=$(awk -F= '/^\[Install/{s=1;next} /^\[/{s=0} s && $1=="Default"{print $2; exit}' "$ffdir/profiles.ini")
    [[ -n $prof ]] || { echo "no default profile in $ffdir/profiles.ini" >&2; exit 1; }
    [[ $prof == /* ]] || prof="$ffdir/$prof"
    if [[ -e $prof/chrome && ! -L $prof/chrome ]]; then
      if [[ -e $prof/chrome.bak ]]; then
        echo "$prof/chrome and chrome.bak both exist; clear one first" >&2
        exit 1
      fi
      mv "$prof/chrome" "$prof/chrome.bak"
      echo "moved existing chrome to chrome.bak"
    fi
    ln -sfn "{{justfile_directory()}}/firefox/chrome" "$prof/chrome"
    ls -l "$prof/chrome"
