#!/bin/sh
###############################################################################
## COPYRIGHT (C) 2020-2026 NEW ENTITY OPERATIONS INC. ALL RIGHTS RESERVED
## INSTANCE: SYNC_MIRROR.sh
## MODIFIED: 2026/06/15
## OVERVIEW: Sync your local package repository to an available core-node
###############################################################################

## Configs
export LOCATION_MIRROR_SYNC=syncMirror.ini

## Provide a generic parse-reader
IFS=
while read -r cLine; do
 ## parse
 configuration=$(printf '%s\n' "${cLine}" | sed -E 's/^([^:]*):.*$/\1/')
 value=$(printf '%s\n' "${cLine}" | sed -E 's/^[^:]*:[[:space:]]*//')

 ## globCase
 parseCase() {
  case "${1}" in
   ## exports
   DEFAULT_CALLBACK_MIRROR)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_FILE_TMP_DATE)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_GROUP)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_LAST_UPDATED)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MIRROR_OPERATOR)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MIRROR_STORAGE)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MIRROR_STORAGE_GENERIC)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_ROD)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_ROF)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_SLUG_TMP)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_USER)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_WRD)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_WRF)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   ## branch values
   DEFAULT_COMMUNITY)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_COMMUNITY_STAGING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_COMMUNITY_TESTING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_CORE)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_CORE_STAGING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_CORE_TESTING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_EXTRA)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_EXTRA_STAGING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_EXTRA_TESTING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_GNOME_UNSTABLE)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_IMAGES_LATEST)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_ISO_LATEST)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_KDE_UNSTABLE)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MIRROR_LOCATION_PRIMARY)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MIRROR_LOCATION_SECONDARY)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MULTILIB)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MULTILIB_STAGING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_MULTILIB_TESTING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_POOL)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_STAGING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_TESTING)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
   DEFAULT_WSL)
    eval "${1}=\${2}"
    eval "export ${1}"
    ;;
  esac
 }

 ## runtime
 parseCase "${configuration}" "${value}"

done < "${LOCATION_MIRROR_SYNC}"

## slugs
FILE_TMP_DATE="${DEFAULT_FILE_TMP_DATE}"
SLUG_TMP="${DEFAULT_SLUG_TMP}"

## Run as root
OPERATOR_DEFAULT="${DEFAULT_MIRROR_OPERATOR}"

## permsWriteReady*
permsWriteReadyDir=$DEFAULT_WRD
permsWriteReadyFile=$DEFAULT_WRF

## permsReadOnly*
permsReadOnlyDir=$DEFAULT_ROD
permsReadOnlyFile=$DEFAULT_ROF

## PERMISSIONS_*
export PERMISSIONS_GROUP="${DEFAULT_GROUP}"
export PERMISSIONS_USER="${DEFAULT_USER}"

## MIRROR_*

## production/custom mount
export MIRROR_STORAGE="${DEFAULT_MIRROR_STORAGE}"

## production/generic mount/nginx gateway
export MIRROR_STORAGE_GENERIC="${DEFAULT_MIRROR_STORAGE_GENERIC}"

## LAST_*
export LAST_UPDATED="${DEFAULT_LAST_UPDATED}"

## Callback mirror
export callback_mirror="${DEFAULT_CALLBACK_MIRROR}"

## Make call to new entity operations to get a response key
#keyMirrorNow = $(curl callback_mirror)
## If keyMirrorNow == providedRegex, proceed

## Deprecated
## ...

## In use
## ...

## Available mirrors

## Primary: Have to have rsync enabled
MIRROR_LOCATION_PRIMARY="${DEFAULT_MIRROR_LOCATION_PRIMARY}"

## Secondary: Have to have rsync enabled
MIRROR_LOCATION_SECONDARY="${DEFAULT_MIRROR_LOCATION_SECONDARY}"

## branch slugs
export BRANCH_CORE="${DEFAULT_CORE}"
export BRANCH_CORE_STAGING="${DEFAULT_CORE_STAGING}"
export BRANCH_CORE_TESTING="${DEFAULT_CORE_TESTING}"
export BRANCH_EXTRA="${DEFAULT_EXTRA}"
export BRANCH_EXTRA_STAGING="${DEFAULT_EXTRA_STAGING}"
export BRANCH_EXTRA_TESTING="${DEFAULT_EXTRA_TESTING}"
export BRANCH_GNOME_UNSTABLE="${DEFAULT_GNOME_UNSTABLE}"
export BRANCH_IMAGES_LATEST="${DEFAULT_IMAGES_LATEST}"
export BRANCH_ISO_LATEST="${DEFAULT_ISO_LATEST}"
export BRANCH_KDE_UNSTABLE="${DEFAULT_KDE_UNSTABLE}"
export BRANCH_MULTILIB="${DEFAULT_MULTILIB}"
export BRANCH_MULTILIB_STAGING="${DEFAULT_MULTILIB_STAGING}"
export BRANCH_MULTILIB_TESTING="${DEFAULT_MULTILIB_TESTING}"
export BRANCH_POOL="${DEFAULT_POOL}"
export BRANCH_WSL="${DEFAULT_WSL}"

## Deprecated
#export BRANCH_COMMUNITY="${DEFAULT_COMMUNITY}"
#export BRANCH_COMMUNITY_STAGING="${DEFAULT_COMMUNITY_STAGING}"
#export BRANCH_COMMUNITY_TESTING="${DEFAULT_COMMUNITY_TESTING}"
#export BRANCH_STAGING="${DEFAULT_STAGING}"
#export BRANCH_TESTING="${DEFAULT_TESTING}"

##################################################
## Safety wrapper
##################################################

breakCaseWrapper() {
 if [ -z "${1}" ]; then
  printf "Case %s is empty, breaking now!\n" "${2}"
  exit 1
 else
  printf "Set case %s to: %s\n" "${2}" "${1}"
 fi
}

## Generic breakCaseWrapper waterfall
breakCaseWrapper "${FILE_TMP_DATE}" "FILE_TMP_DATE"
breakCaseWrapper "${SLUG_TMP}" "SLUG_TMP"
breakCaseWrapper "${OPERATOR_DEFAULT}" "OPERATOR_DEFAULT"
breakCaseWrapper $permsWriteReadyDir "permsWriteReadyDir"
breakCaseWrapper $permsWriteReadyFile "permsWriteReadyFile"
breakCaseWrapper $permsReadOnlyDir "permsReadOnlyDir"
breakCaseWrapper $permsReadOnlyFile "permsReadOnlyFile"
breakCaseWrapper "${PERMISSIONS_GROUP}" "PERMISSIONS_GROUP"
breakCaseWrapper "${PERMISSIONS_USER}" "PERMISSIONS_USER"
breakCaseWrapper "${MIRROR_STORAGE}" "MIRROR_STORAGE"
breakCaseWrapper "${MIRROR_STORAGE_GENERIC}" "MIRROR_STORAGE_GENERIC"
breakCaseWrapper "${LAST_UPDATED}" "LAST_UPDATED"
breakCaseWrapper "${callback_mirror}" "callback_mirror"
breakCaseWrapper "${MIRROR_LOCATION_PRIMARY}" "MIRROR_LOCATION_PRIMARY"
breakCaseWrapper "${MIRROR_LOCATION_SECONDARY}" "MIRROR_LOCATION_SECONDARY"
breakCaseWrapper "${BRANCH_CORE}" "BRANCH_CORE"
breakCaseWrapper "${BRANCH_CORE_STAGING}" "BRANCH_CORE_STAGING"
breakCaseWrapper "${BRANCH_CORE_TESTING}" "BRANCH_CORE_TESTING"
breakCaseWrapper "${BRANCH_EXTRA}" "BRANCH_EXTRA"
breakCaseWrapper "${BRANCH_EXTRA_STAGING}" "BRANCH_EXTRA_STAGING"
breakCaseWrapper "${BRANCH_EXTRA_TESTING}" "BRANCH_EXTRA_TESTING"
breakCaseWrapper "${BRANCH_GNOME_UNSTABLE}" "BRANCH_GNOME_UNSTABLE"
breakCaseWrapper "${BRANCH_IMAGES_LATEST}" "BRANCH_IMAGES_LATEST"
breakCaseWrapper "${BRANCH_ISO_LATEST}" "BRANCH_ISO_LATEST"
breakCaseWrapper "${BRANCH_KDE_UNSTABLE}" "BRANCH_KDE_UNSTABLE"
breakCaseWrapper "${BRANCH_MULTILIB}" "BRANCH_MULTILIB"
breakCaseWrapper "${BRANCH_MULTILIB_STAGING}" "BRANCH_MULTILIB_STAGING"
breakCaseWrapper "${BRANCH_MULTILIB_TESTING}" "BRANCH_MULTILIB_TESTING"
breakCaseWrapper "${BRANCH_POOL}" "BRANCH_POOL"
breakCaseWrapper "${BRANCH_WSL}" "BRANCH_WSL"

## dep
#"${BRANCH_COMMUNITY}"
#"${BRANCH_COMMUNITY_STAGING}"
#"${BRANCH_COMMUNITY_TESTING}"
#"${BRANCH_STAGING}"
#"${BRANCH_TESTING}"
## unspecified
#"${keyMirrorNow}"

##################################################
## run_operation_*
##################################################

run_operation_build_mirror() {
 ## 1.) Create the container
 if [ -d "${MIRROR_STORAGE}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}"
  sudo mkdir -p "${MIRROR_STORAGE}"
  ## Make them ready-for use by the operator (default)
  sudo chown "${OPERATOR_DEFAULT}:${OPERATOR_DEFAULT}" -R "${MIRROR_STORAGE}"
  ## Make the mirror still readable
  sudo chmod -R $permsWriteReadyDir "${MIRROR_STORAGE}"
  printf "created-> %s\n" "${MIRROR_STORAGE}"
 fi




export BRANCH_WSL="${DEFAULT_WSL}"

## Deprecated
#export BRANCH_COMMUNITY="${DEFAULT_COMMUNITY}"
#export BRANCH_COMMUNITY_STAGING="${DEFAULT_COMMUNITY_STAGING}"
#export BRANCH_COMMUNITY_TESTING="${DEFAULT_COMMUNITY_TESTING}"
#export BRANCH_STAGING="${DEFAULT_STAGING}"
#export BRANCH_TESTING="${DEFAULT_TESTING}"


 ## If they don't exist, create them

 ## "${MIRROR_STORAGE}${BRANCH_CORE}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_CORE}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_CORE}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_CORE_STAGING}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_CORE_STAGING}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE_STAGING}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE_STAGING}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_CORE_STAGING}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE_STAGING}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_CORE_TESTING}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_CORE_TESTING}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE_TESTING}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE_TESTING}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_CORE_TESTING}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_CORE_TESTING}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_EXTRA}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_EXTRA}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_EXTRA}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_EXTRA_STAGING}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_EXTRA_STAGING}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA_STAGING}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA_STAGING}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_EXTRA_STAGING}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA_STAGING}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_EXTRA_TESTING}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_EXTRA_TESTING}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA_TESTING}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA_TESTING}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_EXTRA_TESTING}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_EXTRA_TESTING}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_GNOME_UNSTABLE}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_GNOME_UNSTABLE}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_GNOME_UNSTABLE}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_GNOME_UNSTABLE}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_GNOME_UNSTABLE}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_GNOME_UNSTABLE}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_IMAGES_LATEST}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_IMAGES_LATEST}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_IMAGES_LATEST}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_IMAGES_LATEST}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_IMAGES_LATEST}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_IMAGES_LATEST}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_ISO_LATEST}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_ISO_LATEST}" ]; then
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_ISO_LATEST}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_ISO_LATEST}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_ISO_LATEST}"
 else
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_ISO_LATEST}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_KDE_UNSTABLE}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_KDE_UNSTABLE}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_KDE_UNSTABLE}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_KDE_UNSTABLE}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_KDE_UNSTABLE}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_KDE_UNSTABLE}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_MULTILIB}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_MULTILIB}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_MULTILIB}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_MULTILIB_STAGING}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_MULTILIB_STAGING}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB_STAGING}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB_STAGING}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_MULTILIB_STAGING}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB_STAGING}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_MULTILIB_TESTING}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_MULTILIB_TESTING}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB_TESTING}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB_TESTING}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_MULTILIB_TESTING}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_MULTILIB_TESTING}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_POOL}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_POOL}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_POOL}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_POOL}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_POOL}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_POOL}"
 fi

 ## "${MIRROR_STORAGE}${BRANCH_WSL}"
 if [ -d "${MIRROR_STORAGE}${BRANCH_WSL}" ]; then
  printf "already exists, skipping-> %s\n" "${MIRROR_STORAGE}${BRANCH_WSL}"
 else
  printf "creating-> %s\n" "${MIRROR_STORAGE}${BRANCH_WSL}"
  sudo mkdir -p "${MIRROR_STORAGE}${BRANCH_WSL}"
  printf "created-> %s\n" "${MIRROR_STORAGE}${BRANCH_WSL}"
 fi

 ## Deprecated (2026)

 #sudo mkdir -p "${MIRROR_STORAGE}"community/os/x86_64
 #sudo mkdir -p "${MIRROR_STORAGE}"community-staging/os/x86_64
 #sudo mkdir -p "${MIRROR_STORAGE}"community-testing/os/x86_64
 #sudo mkdir -p "${MIRROR_STORAGE}"staging/os/x86_64
 #sudo mkdir -p "${MIRROR_STORAGE}"testing/os/x86_64
}

run_operation_unlock_mirror() {
 ## Update to the in-transit permissions
 sudo find "${MIRROR_STORAGE}" -type d -exec chmod $permsWriteReadyDir {} \;
 sudo find "${MIRROR_STORAGE}" -type f -exec chmod $permsWriteReadyFile {} \;
}

run_operation_sync_mirror() {

 ## locations

 ## In use
 ## core
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_CORE}" "${MIRROR_STORAGE}${BRANCH_CORE}"
 ## core-staging
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_CORE_STAGING}" "${MIRROR_STORAGE}${BRANCH_CORE_STAGING}"
 ## core-testing
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_CORE_TESTING}" "${MIRROR_STORAGE}${BRANCH_CORE_TESTING}"
 ## extra
 sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_EXTRA}" "${MIRROR_STORAGE}${BRANCH_EXTRA}"
 ## extra-staging
 sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_EXTRA_STAGING}" "${MIRROR_STORAGE}${BRANCH_EXTRA_STAGING}"
 ## extra-testing
 sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_EXTRA_TESTING}" "${MIRROR_STORAGE}${BRANCH_EXTRA_TESTING}"
 ## gnome-unstable
 sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_GNOME_UNSTABLE}" "${MIRROR_STORAGE}${BRANCH_GNOME_UNSTABLE}"
 ## images/latest/
 sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_IMAGES_LATEST}" "${MIRROR_STORAGE}${BRANCH_IMAGES_LATEST}"
 ## iso/latest/
 sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_ISO_LATEST}" "${MIRROR_STORAGE}${BRANCH_ISO_LATEST}"
 ## kde-unstable
 sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_KDE_UNSTABLE}" "${MIRROR_STORAGE}${BRANCH_KDE_UNSTABLE}"
 ## multilib
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_MULTILIB}" "${MIRROR_STORAGE}${BRANCH_MULTILIB}"
 ## multilib-staging
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_MULTILIB_STAGING}" "${MIRROR_STORAGE}${BRANCH_MULTILIB_STAGING}"
 ## multilib-testing
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_MULTILIB_TESTING}" "${MIRROR_STORAGE}${BRANCH_MULTILIB_TESTING}"
 ## pool
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_POOL}" "${MIRROR_STORAGE}${BRANCH_POOL}"
 ## wsl
 sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_WSL}" "${MIRROR_STORAGE}${BRANCH_WSL}"

 ## Deprecated (2026)

 ## community
 #sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_COMMUNITY}" "${MIRROR_STORAGE}${BRANCH_COMMUNITY}"
 ## community-staging
 #sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_COMMUNITY_STAGING}" "${MIRROR_STORAGE}${BRANCH_COMMUNITY_STAGING}"
 ## community-testing
 #sudo rsync -av --delete "${MIRROR_LOCATION_PRIMARY}${BRANCH_COMMUNITY_TESTING}" "${MIRROR_STORAGE}${BRANCH_COMMUNITY_TESTING}"
 ## staging
 #sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_STAGING}" "${MIRROR_STORAGE}${BRANCH_STAGING}"
 ## testing
 #sudo rsync -av --delete "${MIRROR_LOCATION_SECONDARY}${BRANCH_TESTING}" "${MIRROR_STORAGE}${BRANCH_TESTING}"
}

run_operation_time_stamp() {
 ## operations
 date > "${SLUG_TMP}/${FILE_TMP_DATE}"

 if [ -f "${SLUG_TMP}/${FILE_TMP_DATE}" ]; then
  sudo cp "${SLUG_TMP}/${FILE_TMP_DATE}" "${MIRROR_STORAGE}${LAST_UPDATED}"
 else
  printf "The timestamped file %s did not exist. It was not copied.\n" "${SLUG_TMP}/${FILE_TMP_DATE}"
 fi
}

run_operation_lock_mirror() {
 sudo chown "${PERMISSIONS_USER}:${PERMISSIONS_GROUP}" -R "${MIRROR_STORAGE}"
 ## Update to the static permissions
 sudo find "${MIRROR_STORAGE}" -type d -exec chmod $permsReadOnlyDir {} \;
 sudo find "${MIRROR_STORAGE}" -type f -exec chmod $permsReadOnlyFile {} \;
}


## Run operation commands
run_operation_build_mirror
run_operation_unlock_mirror
run_operation_sync_mirror
run_operation_time_stamp
run_operation_lock_mirror
