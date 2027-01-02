#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

git add "$qpkgs_support_path"/*.elf && git commit -m 'update: binary support files' && git push
