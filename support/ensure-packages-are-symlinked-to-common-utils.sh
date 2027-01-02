#!/usr/bin/env bash

source $HOME/scripts/nas/sherpa/support/environment.sourced || exit

declare -a arches
declare -a utils
declare arch
declare qpkg_path
declare util

arch=''
arches=(arm_64 arm-x19 arm-x31 arm-x41 x86_64 x86 x86_ce53xx)
qpkg_path=''
util=''
utils=(find grep less nice sed sleep sort stty timeout uname wc)

for qpkg_path in "$qpkgs_path"/*; do
	echo -e "\nQPKG: $(TextBrightWhite "$(basename "$qpkg_path")"), \$qpkg_path: '$qpkg_path'"

	for arch in ${arches[@]}; do
		check_path=$qpkg_path/$arch/bin

		[[ -d $check_path ]] || continue

		printf '\tarch: %s\n' "$arch"

		for util in ${utils[@]}; do
			if [[ -e $check_path/$util ]]; then
# 				echo "target: $util OK"
				:
			else
				printf '\t\tutility: %s is %s\n' "$(TextBrightRed "$util")" "$(TextBrightRed missing)"

				source_pathfile=$qpkgs_support_path/$arch/bin/$util
				target_pathfile=$check_path/$util

				if [[ -L $target_pathfile ]]; then
# 					echo 'symlink exists'
					:
				else
					printf '\t\t\tcreating symlink from: %s\n' "$source_pathfile"
					printf '\t\t\t\t... to: %s\n' "$target_pathfile"

					ln -sf "$(realpath -s --relative-to="$check_path" "$source_pathfile")" "$target_pathfile"

					if [[ -L $target_pathfile ]]; then
						printf '\t\tutility: %s now exists\n' "$(TextBrightGreen "$util")"
					else
						printf '\t\t%s\n' "$(TextBrightRed 'symlink creation failed')"
					fi
				fi
			fi
		done
	done
done

exit 0
