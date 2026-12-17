#!/bin/bash
#*
#* Please don't edit this file directly, it was built and/or modified programmatically with the 'build-qpkgs.sh' script. (source: 'slskd.source')
#*
#* slskd.sh
#*	  Copyright (C) 2017-2026 OneCD.
#*
#* Contact:
#*	  one.cd.only@gmail.com
#*
#* Description:
#*	  This is the service-script for the QPKG name show below as $r_qpkg_name
#*
#* Project:
#*	  https://git.io/sherpa
#*
#* Support forum topic:
#*	  https://community.qnap.com/t/qpkg-sherpa-a-mini-package-manager-cli/1081
#*
#* Tested on:
#*	  GNU bash, version 3.2.57(1)-release (aarch64-QNAP-linux-gnu)
#*	  GNU bash, version 3.2.57(1)-release (arm-none-linux-gnueabi)
#*	  GNU bash, version 3.2.57(1)-release (arm-openwrt-linux-gnu)
#*	  GNU bash, version 3.2.57(4)-release (arm-unknown-linux-gnueabihf)
#*	  GNU bash, version 3.2.57(2)-release (i686-pc-linux-gnu)
#*	  GNU bash, version 3.2.57(1)-release (x86_64-QNAP-linux-gnu)
#*		 Copyright (C) 2007 Free Software Foundation, Inc.
#*
#* Notes:
#*	  All sherpa scripts are optimised for compatibility with Bash 3.2 (via QTS BusyBox), as this is the native QNAP NAS shell. Be-careful reusing code in other shells. These scripts contain syntax quirks often compatible only with Bash.
#*
#* License:
#*	  This program is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.
#*	  This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY, without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
#*	  You should have received a copy of the GNU General Public License along with this program. If not, see http://www.gnu.org/licenses/
#*
readonly r_user_args_raw=$*
readonly r_qpkg_name=slskd
readonly r_service_script_version=261217
InitService(){ can_restart_to_update=true
check_network_before_start=true
generate_new_username_and_password=true
resolve_source_url=true
run_daemon_in_screen_session=true
check_port_name=UI
source_repo_domain=github.com
source_repo_owner=slskd
source_repo_project_name=slskd
source_repo_tag_scraper_rules='$r_sort_cmd -t"." -k1,1 -k2,2n'
source_url_arch=x64
start_retries=3
qpkg_bin_path=$r_qpkg_path/bin
qpkg_config_path=$r_qpkg_path/config
qpkg_repo_path=$r_qpkg_path/repo-cache
qpkg_temp_path=$r_qpkg_path/tmp
daemon_exec_pathfile=$qpkg_repo_path/slskd
daemon_pid_pathfile=$r_sys_run_path/$r_qpkg_name.pid
qpkg_backup_pathfile=$r_backup_path/$r_qpkg_name.config.tar.gz
qpkg_config_pathfile=$qpkg_config_path/config.yml
qpkg_config_default_pathfile=$qpkg_config_pathfile.def
export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
export TMPDIR=$qpkg_temp_path
source_asset_filename_match=linux-${source_url_arch}.zip
daemon_launch_cmd="$daemon_exec_pathfile --no-version-check --no-color --config=$qpkg_config_pathfile"
get_ui_listening_address_cmd='$r_yq_cmd ".web.ip_address" $qpkg_config_pathfile'
get_ui_port_cmd='$r_yq_cmd ".web.port" $qpkg_config_pathfile'
get_ui_port_secure_cmd='$r_yq_cmd ".web.https.port" $qpkg_config_pathfile'
get_ui_port_secure_enabled_test_cmd='[[ $($r_yq_cmd ".web.https.disabled" $qpkg_config_pathfile) = false ]]';}
GenerateUserPassCustom(){ [[ -e $qpkg_config_pathfile ]]||return
[[ -x $r_yq_cmd ]]||return
[[ -x /usr/bin/openssl ]]||return
$r_yq_cmd -i ".soulseek.username = \"$(/usr/bin/openssl rand -hex 8)\"" "$qpkg_config_pathfile"
$r_yq_cmd -i ".soulseek.password = \"$(/usr/bin/openssl rand -hex 8)\"" "$qpkg_config_pathfile";}
library_path=$(/usr/bin/readlink "$0" 2>/dev/null)
[[ -z $library_path ]]&&library_path=$0
library_path=$(/usr/bin/dirname "$library_path")
service_library_pathfile=$library_path/service-library.source
[[ ! -e $service_library_pathfile ]]&&service_library_pathfile=$library_path/service.lib
if [[ ! -e $service_library_pathfile ]];then printf '\033[1;31m%s\033[0m: %s\n' derp "QPKG service function library not found, can't continue."
exit 1;fi;source $service_library_pathfile
ProcessArgs
