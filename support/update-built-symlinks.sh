#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

find "$qpkgs_root_path" -type l -not -path './.git/*' -exec git add {} + && git commit -m 'update: built symlink files' && git push
