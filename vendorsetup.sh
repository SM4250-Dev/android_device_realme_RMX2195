#
# This file is part of the OrangeFox Recovery Project
# Copyright (C) 2022 The OrangeFox Recovery Project
#
# OrangeFox is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# any later version.
#
# OrangeFox is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
#  Please maintain this if you use this script or any part of it
#

FDEVICE="RMX2195"

fox_get_target_device() {
local chkdev=$(echo "$BASH_SOURCE" | grep -w $FDEVICE)
   if [ -n "$chkdev" ]; then
      FOX_BUILD_DEVICE="$FDEVICE"
   else
      chkdev=$(set | grep BASH_ARGV | grep -w $FDEVICE)
      [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
   fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
   fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	export ALLOW_MISSING_DEPENDENCIES=true
	export LC_ALL="C"
	export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
	export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
	export FOX_USE_BASH_SHELL=1
	export FOX_ASH_IS_BASH=1
	export FOX_USE_NANO_EDITOR=1
	export FOX_USE_TAR_BINARY=1
	export FOX_USE_UNZIP_BINARY=1
	export FOX_REPLACE_BUSYBOX_PS=1
	export FOX_RESET_SETTINGS=1
	export OF_USE_GREEN_LED=1
	export FOX_VERSION=R10
	export OF_MAINTAINER=UdyneOS
	export OF_ALLOW_DISABLE_NAVBAR=0
	export OF_CHECK_OVERWRITE_ATTEMPTS=1
	export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1
	export OF_TWRP_COMPATIBILITY_MODE=1
	export OF_USE_TWRP_SAR_DETECT=1
	export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
	export OF_FORCE_DISABLE_DM_VERITY_FORCED_ENCRYPTION=1
	export OF_QUICK_BACKUP_LIST="/boot;/recovery;/data;/system;/vendor;/persist;modem;"
fi
