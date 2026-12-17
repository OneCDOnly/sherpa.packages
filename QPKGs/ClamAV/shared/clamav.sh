#!/bin/bash
#*
#* Please don't edit this file directly, it was built and/or modified programmatically with the 'build-qpkgs.sh' script. (source: 'clamav.source')
#*
#* clamav.sh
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
readonly r_qpkg_name=ClamAV
readonly r_service_script_version=261217
InitService(){ qpkg_bin_path=$r_qpkg_path/bin
daemon_pid_pathfile=$r_sys_run_path/$r_qpkg_name.pid
readonly r_target_service_pathfile=/etc/init.d/antivirus.sh
readonly r_backup_service_pathfile=$r_target_service_pathfile.bak;}
StartQpkgCustom(){ IsError&&return
MakePaths
WatchForGit||{ SetError;return 1;}
if [[ ! -e $r_backup_service_pathfile ]];then cp "$r_target_service_pathfile" "$r_backup_service_pathfile"
/bin/sed -i 's|/usr/local/bin/clamscan|/opt/sbin/clamscan|' "$r_target_service_pathfile"
/bin/sed -i 's|/usr/local/bin/freshclam|/opt/sbin/freshclam|' "$r_target_service_pathfile"
/bin/sed -i ':a;N;$!ba;s|/bin/sh -c "$AV_SCAN_PATH $DRY_RUN_OPTIONS --dryrun|#/bin/sh -c "$AV_SCAN_PATH $DRY_RUN_OPTIONS --dryrun|2' "$r_target_service_pathfile"
/bin/sed -i ':a;N;$!ba;s|OPTIONS="$OPTIONS --countfile=/tmp/antivirous.job.$job_id.scanning"|OPTIONS="$OPTIONS --database=$ANTIVIRUS_CLAMAV"|2' "$r_target_service_pathfile"
/bin/sed -i 's|$FRESHCLAM -u admin -l /tmp/.freshclam.log|$FRESHCLAM -u admin --config-file=$FRESHCLAM_CONFIG --datadir=$ANTIVIRUS_CLAMAV -l /tmp/.freshclam.log|' "$r_target_service_pathfile"
eval "$r_target_service_pathfile" restart &>/dev/null;fi;[[ "$(</etc/profile)" =~ "freshclam" ]]||echo "alias freshclam='/opt/sbin/freshclam -u admin --config-file=/etc/config/freshclam.conf --datadir=/share/$(/sbin/getcfg Public path -f /etc/config/smb.conf|cut -d '/' -f 3)/.antivirus/usr/share/clamav -l /tmp/.freshclam.log'">>/etc/profile
DisplayAndCommitInfoToServiceLog 'start: OK'
return 0;}
StopQpkgCustom(){ IsError&&return
if [[ -e $r_backup_service_pathfile ]];then mv "$r_backup_service_pathfile" "$r_target_service_pathfile"
eval "$r_target_service_pathfile" restart &>/dev/null;fi;/bin/sed -i '/freshclam/d' /etc/profile
DisplayAndCommitInfoToServiceLog 'stop: OK'
return 0;}
StatusQpkgCustom(){ if IsNtError&&[[ -e $r_backup_service_pathfile ]];then printf active
exit 0;fi;printf inactive
exit 1;}
library_path=$(/usr/bin/readlink "$0" 2>/dev/null)
[[ -z $library_path ]]&&library_path=$0
library_path=$(/usr/bin/dirname "$library_path")
service_library_pathfile=$library_path/service-library.source
[[ ! -e $service_library_pathfile ]]&&service_library_pathfile=$library_path/service.lib
if [[ ! -e $service_library_pathfile ]];then printf '\033[1;31m%s\033[0m: %s\n' derp "QPKG service function library not found, can't continue."
exit 1;fi;source $service_library_pathfile
ProcessArgs
