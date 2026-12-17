#!/bin/bash
#*
#* Please don't edit this file directly, it was built and/or modified programmatically with the 'build-qpkgs.sh' script. (source: 'medusa.source')
#*
#* medusa.sh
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
readonly r_qpkg_name=Medusa
readonly r_service_script_version=261217
InitService(){ allow_access_to_sys_packages=true
can_restart_to_update=true
install_pip_deps=true
silence_pypi_errors=true
check_port_name=UI
source_repo_branch=master
source_repo_branch_depth=shallow
source_repo_domain=github.com
source_repo_owner=pymedusa
source_repo_project_name=Medusa
start_retries=3
qpkg_bin_path=$r_qpkg_path/bin
qpkg_config_path=$r_qpkg_path/config
qpkg_pip_path=$r_qpkg_path/pip-cache
qpkg_repo_path=$r_qpkg_path/repo-cache
qpkg_temp_path=$r_qpkg_path/tmp
export SQLITE_TMPDIR=$qpkg_temp_path
export TMPDIR=$qpkg_temp_path
export TMP=$qpkg_temp_path
export TEMP=$qpkg_temp_path
qpkg_venv_path=$r_qpkg_path/venv
qpkg_wheels_path=$r_qpkg_path/qpkg-wheels
appl_version_pathfile=$qpkg_repo_path/medusa/common.py
daemon_exec_pathfile=$qpkg_venv_path/bin/python3
daemon_pid_pathfile=$r_sys_run_path/$r_qpkg_name.pid
daemon_script_pathfile=$qpkg_repo_path/start.py
qpkg_backup_pathfile=$r_backup_path/$r_qpkg_name.config.tar.gz
qpkg_config_pathfile=$qpkg_config_path/config.ini
qpkg_config_default_pathfile=$qpkg_config_pathfile.def
venv_pip_pathfile=$qpkg_venv_path/bin/pip
interpreter_pathfile=/opt/bin/python3
daemon_launch_cmd="$daemon_exec_pathfile $daemon_script_pathfile --daemon --nolaunch --datadir $(/usr/bin/dirname "$qpkg_config_pathfile") --config $qpkg_config_pathfile"
get_ui_listening_address_cmd="/sbin/getcfg general web_host -d undefined -f $qpkg_config_pathfile"
get_ui_port_cmd="/sbin/getcfg general web_port -d 0 -f $qpkg_config_pathfile"
get_ui_port_secure_cmd="/sbin/getcfg general web_port -d 0 -f $qpkg_config_pathfile"
get_ui_port_secure_enabled_test_cmd='[[ $(/sbin/getcfg general enable_https -d 0 -f '$qpkg_config_pathfile') = 1 ]]'
if [[ -e $qpkg_config_default_pathfile ]];then /sbin/setcfg General log_dir "$qpkg_config_path"/logs -f "$qpkg_config_default_pathfile"
/sbin/setcfg General cache_dir "$qpkg_config_path"/cache -f "$qpkg_config_default_pathfile";fi;if [[ -e $qpkg_config_pathfile ]];then /sbin/setcfg General log_dir "$qpkg_config_path"/logs -f "$qpkg_config_pathfile"
/sbin/setcfg General cache_dir "$qpkg_config_path"/cache -f "$qpkg_config_pathfile";fi;}
library_path=$(/usr/bin/readlink "$0" 2>/dev/null)
[[ -z $library_path ]]&&library_path=$0
library_path=$(/usr/bin/dirname "$library_path")
service_library_pathfile=$library_path/service-library.source
[[ ! -e $service_library_pathfile ]]&&service_library_pathfile=$library_path/service.lib
if [[ ! -e $service_library_pathfile ]];then printf '\033[1;31m%s\033[0m: %s\n' derp "QPKG service function library not found, can't continue."
exit 1;fi;source $service_library_pathfile
ProcessArgs
