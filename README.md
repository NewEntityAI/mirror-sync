# mirror-sync
Maintain a generic local-first mirror by syncing to upstream storage systems

## Default universe
The provided 'universe' is set to 'arch' by default and assumes the operator is utilizing Arch Linux or similar downstream distributions.

## Configurations

All configurations are handled within syncMirror.ini and parsed at each shell runtime.

This is the generic overview of each section

|meta-class|variable|example|overview|
|---|---|---|---|
|universe|DEFAULT_UNIVERSE|arch|The default universe of the mirror|
|mirror|DEFAULT_CALLBACK_MIRROR|https://<RESPONDER_DOMAIN_HERE>/mirror/respond|optional callback-mirror support to determine relative sync-timing|
|mirror|DEFAULT_FILE_TMP_DATE|date_temp.txt|In transit date-making slug|
|mirror|DEFAULT_GROUP|www-data|The default public-gateway group|
|mirror|DEFAULT_LAST_UPDATED|last_updated.txt|The name of the last updated mirror alert|
|mirror|DEFAULT_MIRROR_LOCATION_PRIMARY|rsync://mirrors.ocf.berkeley.edu/archlinux/|sync-based upstream primary mirror|
|mirror|DEFAULT_MIRROR_LOCATION_SECONDARY|mirror.core.host/archlinux/|sync-based upstream secondary mirror|
|mirror|DEFAULT_MIRROR_OPERATOR|workerjim|The mirror user account that operates the autonomous mirrors|
|mirror|DEFAULT_MIRROR_STORAGE|/mnt/mirror/archlinux/|standard production-storage facility|
|mirror|DEFAULT_MIRROR_STORAGE_GENERIC|/usr/share/nginx/html/mirror/archlinux/|generic service-based storage facility|
|mirror|DEFAULT_SLUG_TMP|/tmp|The temporary directory used to unpack mirror items in-transit|
|mirror|DEFAULT_ROD|500|'Read-only directory' permissions|
|mirror|DEFAULT_ROF|400|'Read-only file' permissions|
|mirror|DEFAULT_USER|www-data|The default public-gateway user|
|mirror|DEFAULT_WRD|755|'Write-ready directory' permissions|
|mirror|DEFAULT_WRF|644|'Write-ready file' permissions|
|branch|DEFAULT_COMMUNITY|community/os/x86_64/|community-specific items|
|branch|DEFAULT_COMMUNITY_STAGING|community-staging/os/x86_64/|community-specific (staging) items|
|branch|DEFAULT_COMMUNITY_TESTING|community-testing/os/x86_64/|community-specific (testing) items|
|branch|DEFAULT_CORE|core/os/x86_64/|core-specific items|
|branch|DEFAULT_CORE_STAGING|core-staging/os/x86_64/|core-specific (staging) items|
|branch|DEFAULT_CORE_TESTING|core-testing/os/x86_64/|core-specific (testing) items|
|branch|DEFAULT_EXTR|extra/os/x86_64/|extra-specific items|
|branch|DEFAULT_EXTRA_STAGING|extra-staging/os/x86_64/|extra-specific (staging) items|
|branch|DEFAULT_EXTRA_TESTING|extra-testing/os/x86_64/|extra-specific (testing) items|
|branch|DEFAULT_GNOME_UNSTABLE|gnome-unstable/os/x86_64/|gnome-specific (unstable) items|
|branch|DEFAULT_IMAGES_LATEST|images/|image-specific items|
|branch|DEFAULT_ISO_LATEST|iso/|iso-specific items|
|branch|DEFAULT_KDE_UNSTABLE|kde-unstable/os/x86_64/|kde-specific (unstable) items|
|branch|DEFAULT_MULTILIB|multilib/os/x86_64/|multilib-specific items|
|branch|DEFAULT_MULTILIB_STAGING|multilib-staging/os/x86_64/|multilib-specific (staging) items|
|branch|DEFAULT_MULTILIB_TESTING|multilib-testing/os/x86_64/|multilib-specific (testing) items|
|branch|DEFAULT_POOL|pool/packages/|The catch-all 'pool' storage area|
|branch|DEFAULT_STAGING|staging/os/x86_64/|staging-specific items|
|branch|DEFAULT_TESTING|testing/os/x86_64/|testing-specific items|
|branch|DEFAULT_WSL|wsl/|wsl-specific items|
