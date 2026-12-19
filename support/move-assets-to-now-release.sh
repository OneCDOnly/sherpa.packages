#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

./move-assets-to-release.sh "v${build_date}"
