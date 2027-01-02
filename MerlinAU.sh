#!/bin/sh
##############################################################################
# MerlinAU.sh (MerlinAutoUpdate)
#
# Project Created: 2023-Oct-01 by @ExtremeFiretop
# Official Co-Author: @Martinski W. since 2023-Nov-01
# Last Modified: 2027-Jan-01
#
# MerlinAU™ / MerlinAutoUpdate™
# Official project: https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router
#
# Licensed under the GNU General Public License v3.0.
# Additional terms under GPLv3 Section 7 apply to covered material.
# See ADDITIONAL_TERMS.md.
#
# MerlinAU™ and MerlinAutoUpdate™ are project trademarks.
# The GPLv3 license does not grant trademark rights. See TRADEMARKS.md.
##############################################################################

set -u

## Set version for each Production Release ##
readonly SCRIPT_VERSION=1.7.8
readonly SCRIPT_VERSTAG="27010112"
readonly SCRIPT_NAME="MerlinAU"
## Set to "master" for Production Releases ##
SCRIPT_BRANCH="master"

##----------------------------------------##
## Modified by Martinski W. [2024-Jul-03] ##
##----------------------------------------##
# Script URL Info #
readonly SCRIPT_URL_BASE="https://raw.githubusercontent.com/ExtremeFiretop/MerlinAutoUpdate-Router"
SCRIPT_URL_REPO="${SCRIPT_URL_BASE}/$SCRIPT_BRANCH"

# Production release assets are used for install/update downloads so GitHub's
# native per-asset download counters can provide aggregate usage statistics.
# Development builds continue to use raw.githubusercontent.com.
readonly RELEASE_URL_BASE="https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router/releases/download"
readonly RELEASE_INSTALL_ASSET="${SCRIPT_NAME}-install.sh"
readonly RELEASE_UPDATE_ASSET="${SCRIPT_NAME}-update.sh"

# Firmware URL Info #
readonly FW_SFURL_BASE="https://sourceforge.net/projects/asuswrt-merlin/files"
readonly FW_SFURL_RELEASE_SUFFIX="Release"
readonly FW_GITURL_RELEASE_3004="https://api.github.com/repos/Asuswrt-Merlin/asuswrt-merlin.ng-3004.gnuton/releases/latest"
readonly FW_GITURL_RELEASE_3006="https://api.github.com/repos/Asuswrt-Merlin/asuswrt-merlin.ng-3006.gnuton/releases/latest"
readonly FW_SHA256_URL="https://www.asuswrt-merlin.net/download"
readonly FW_SHA256_MIRROR_URL="https://fwupdate.asuswrt-merlin.net/sha256sums-ng.txt"

# RMerlin PGP Minimum F/W Versions #
readonly RMERLIN_PGP_MIN_FW_386="3004.386.14.3"
readonly RMERLIN_PGP_MIN_FW_388="3004.388.13.2"
readonly RMERLIN_PGP_MIN_FW_3006="3006.102.10.0"

# RMerlin PGP Signing Key Info #
readonly RMERLIN_PGP_KEY_STATE="active"
readonly RMERLIN_PGP_KEY_CREATED="1796746043"
readonly RMERLIN_PGP_KEY_EXPIRES="0"
readonly RMERLIN_PGP_FINGERPRINT="D23F7FBF90A6F88DC0E8B69CCD2CD32D0C0E77AE"
readonly RMERLIN_PGP_KEY_SHA256="87471ad15b2749848e2b8dff07b1c2f1e8d2279577c180be638d75b5fa697b4d"
readonly RMERLIN_PGP_PUBLIC_KEY='-----BEGIN PUBLIC KEY-----
MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAvTxIFpnQGNF3GcCyqkFx
oDdSL5l0A83wiynAkGYAQX/sJRP55nzJC29XjTIBMsoauthJ6Cny3wHA/fYHvrYY
tttm297TX3YrrUERg0Sdvbx6LbK9ZT9GK8LtldADXbq72qe7cbiuf0qhXwUA4Q3j
u/V9zRnnUkJDf+ggq7E+4o1sAR9ojE6CyzmqK9rHwJ2zoy7fOlmRb2JZZ5/UZYiW
n6K7w1JrbAuB8Gkw/5cCQv3IPf+Rr3jXJtgTKv6mUkMFA0RdGUl/4EQC3LUV13aL
nGtwyvEJpqy6P8AfOwbUB8DpC+Cuwu/93SngB3JQHFqcLtItPEvnS8HMKsLt8Ruv
f0dACtR27tSHgoOwyr4s7bniSYRzJwpx4iGuHFIz8FGQOfmrUZRExEFp14YgpgJm
2DwzGxJ5RksOZZ4ZeASBGaglLEZayB27VaBWRTEObeEFUMDeFR+3IAl8nOEMv44G
5GDoixZku4BDvyMzC9rD07TG7Gp7/K78ion3KTj9DtpUA41d+Y3b4TrZSCtEDnqA
l85rpaZO8GH3ko3Y0eMD2Mrm7Gdq2kiduEN6eyn3bzlZ/XGmxCRq3h1Zyv9oeubc
SS3I9fGGIV3gChiB9OA5P+ttgFP5hPEmAXrU2rZgIEpsNrTCaYOyZvmB4sQtHjN8
JUplYnqxWk9yKSiggMZTZoUCAwEAAQ==
-----END PUBLIC KEY-----'

# MerlinAU Release Signing Keys #
_ReleasePublicKeys_()
{
    cat <<'MERLINAUKEYS'
-----BEGIN PUBLIC KEY-----
MIGbMBAGByqGSM49AgEGBSuBBAAjA4GGAAQBO8d8wTJ35NzFoATQXglRLEsKDoIH
g0y2cND6HNLgw/jWfvfmx4cJtrf41/xm4r1AlbbrTvnaKXuOyJ1WmOaai5MABVrQ
fWdPJZ5Bo2Q1NPBD0F4eIfvUpKirQotSBJu1QK0ssHGPLvoz7u8aThrdEr2aVtjD
uOgscoJep5LGUI9D0g4=
-----END PUBLIC KEY-----
-----BEGIN PUBLIC KEY-----
MIIKMjALBglghkgBZQMEAxMDggohADb/7VBlei0+zA5IRaKuIHd+Ml1CnGJzWSYx
Cpfa4EM0Dtxgo9hWpH8E7T+nDOU2YBjEV9NMlt0HDMcbxa8K+h9wAHBOyn6fyzEG
2eCjwoY0ZcbgG8IFH9aqQioEJPm2O8Ljj+oyd/PfDb9JhrZPUnlQ26A+7g2ISg73
nd9+F2zNrApm65IYr8Wb4ml0o99lPPhUTef9sYQELWp3hhILgjoO4ID0nTYGT92u
Y1jYkSVyJZEsIAWpWxHck2JW83wp2GvhgOf+on2I7PftYKuzkmVwFkWjbTcQVHye
gtEyzYBtpGLKhjMt8xyQ9K0D9Ew+HQPIew1NK5MEND0O055KBUR/jtkf9Er7izLU
avW535p+yVzjLuKW7mXkZPidNJMwZuVmxj9E4uCkaRZVpRswvYWhl5wZA/i94zAy
2BX4Fv6zAI8cgLXOP277JKll/Uj03lf0DF9vwo17N55XDLLOwbn+9O97Vk3RFFP4
QGu6l4AkMnXw22dysMTArVty9zwhfKF7LNQ7ssb9N2rEwrhSDrSixwROyE1MpEmH
nyTurvGYvHGMN24ti28pTBPXw68OwVcPIWb58WIIUBl4VosCtqkpWzeXKjMpxaC/
6Q2hit6qh0w0o8pqjoLU3lHZ3M+EIx3S6w1Tafn02r79W/xV6G64Y6XWHQw5l18h
APj08GCkChCDkMdj6UtrRzkekB9KvzcN1l/Sc1I199S9zz2qTC6MR6tkeVNrDFtr
wDVunQxzYJ1lKK+QXSGHclHtowZbF4LMyR9S/7pgavUknW/+j3/jXJApdWHwrQRN
IliS+4/UnC7kubOPtIJto2VHDKyNE8h7oTa3nHK/bRp/J3kKpzcNaeAmNVqpaKrl
DIdUfnFiP9oNvI+PquWh6g0b4fXvIE3lvHxKPgi8fmW+5kSOBkI3w6RVqBxfhQn1
axphjbUJePJfFfI8WOiTfjycejsjLXF+eGO4gkqJyKFI3PUHiDyxKNPJnbnQ/pgy
KhLoqnzIX4UbnI3Omz1yYzJPOH1eBJgxzSR7HOrPKescZsuWWuzNW3pmqSC9DPR2
FzSj4dZt96WoqTHPtJRYf0BoCTDl4USOJnYOtmhmDNJHwtFD/hY8PMvN5hA5jr3N
VzS24FbC8KgH8wjLz2gprlMbmG9rtwcNLYEDsf5rxj+Sz65nH9JvjmDeKXSV/uKv
HMC0+GFMgFf/NAsh4t2rZj3fH4RH1K6tueSbxVcEhRXrEn9lyCtxqEhAddjjaeHC
/eSkCSwFr3ee18FJeULeFVb/Yz21M/6XAm5cKCutWWSkljZUG9uGFtjMZujuu0bj
orTLW+wtlctQsXizFimqYzSVJkkto1PjJoo5JHp0EiBxJOiwMP/qBbruXtw8n1Ot
3ht+Js65fJ1L2+MLAgtpUJE269P5gGsek1DWC1tRnEZMHtUKcxm8V5OTcJN2CkR3
jVfvlR7trkBRbHsDc8b+dI1uU1mZvgk3CELZsdEpqumUtUMduz6oWn3S50y972GO
QyUbsMzK0Sbzir3zl6fUYGmfkfL4+vKFafH0N6SUwnhBBYBmKzBfMEgckKnfTjRz
QNr1nbo9cp/qAPGNkKbhmEMty7y8tC7au5/o49c59oasm+ffSIzc17dJscjIZhoS
tcAaC+UXjD4AlQJD8Anzn9ZqhG+vl0XT2JHLjeOvr9qxGZ8vsM44D473vC34n6mY
y7xK+7NnQDf1gPfOUCVLLFlhT3QA0E/9nu02Ys753nrhsCI2youny/h5yXOk4IDz
1fbnKror3j3IPe5owr0dDISLWNNW7l/l3X7mqDZXfwgKm9ASltPdfNGVIHlZlNPw
c7yyXpBrIbCStVVrtkDudWI1edtISO2ruWQhvBSJ3BG7lySMDd2r6yQ1XsxtZOUt
/tl2qyXOYFZFCTNHmqzq0Y4rPqRcTN/GOsqDvdtvWzI/nNC7d2VavEo85lH24haM
x0Hnx8bw1IXJ5+4ShOxAvg8xDOMtfK8goseTHs4hRvFMNb69M5M7HGqKz+D6tscU
aU4cZeAwpX0aicOtwtU7muCs0rChNdJMLPbCya7I+ME50EzvIo2MUwYcuF/RWFyJ
4LCbWFkKfon+Y678ilGuTj26X6IYrcDNGckqS8EdurN9or4i/+gJ8txLTdxmZSfK
jxi+KxM4T/ayhx83AM9lk/gxn7FouzqDo0FvPv87upwDKHV+6FSUvgG0UVQdCEod
uvzHveBc+inmhq4cGVNddz9kskp+dHdNPwB5Zk+I/xKYLlqb7HYlWsN/nnCMPO6A
1tmJTU59AEYy7NUF1l6otKOgJHX6sFts0EvFlnjhw8yBQoZEkqmqa9qhurYlolt3
FiS2ZWwUtp31otRShIDk8NeYjSkFa544dqUt95ZpdKlMq3EJtbhq1JgZDm5rBfUS
dq/Hu+/VMcNowGlp0I4DpvT9vHBLDKE8eNsoPhFbnY3HX5wSiV8yTA8Nz8PiSHeR
ZetIt4QYAr3mMxpAMJ/2O5txIKTA+qLs0EZMDxmJSbC6OpZE5rhH0xCHTNqZZ4ma
m+6pkRQFDMYQU9yrlRp8fmgYG079YYRCBvV+oIBcBbrYw7sed1U/21ebEt04UWu0
7AZKRar/f8jdDOft62wUvcwZAVPviDNBbP/XMfQzDShuI2uvgRwuF3PvrQ3NJTwT
MLQ+HJ7toyuqLOYI4+N0Oug0XdwU/VQO4TipBeF1W9CsLrIIdcVQSkqyZtQqJA0M
BDLR7/nt5Lv1Zo+XyfujazFDxTXSr9FVvFEc5mR5O9WJ+rkz9u/BBIydgGUJa6xc
foPvV/m6JIg3g29Nlc7v/3OJ46HqaJqEPsAZuhZ+FA51M7l/+ppiikGq8xUidYjY
4NBtXfPcNfMbJS4/IlAXKvnNIpGNF140cO1sa6P0bAm/CMODwz2rHpNRPzfoPHWn
CID3/kOnf+OveVRsKaPiVnZfBHTLgapLr1SBzQW9RhzPBT2JWGeypMN+xfEfX8CO
zyQL5+K61FjBG6/eVysX6VF2lMRt5jLYYM0125SL1Ea/UKdV9yrQ+Ie/ni22GqCJ
ZlYCcbIW1dBVVKl+ch+CiOluvFbgn6YBgnHsc1aobdx8z3NSIIWdB2GsCZaOsfuU
hH28OnR3r2LFueAU502nztJ9+SUo0Qzn4dsD8JvWX2+1ywntb/GU4isoas7oZQSe
Je/nzezE/u3qLvGjFZyFQbEl5pLV0N3+wXGp6myrjOMyEDys1AlgdHMvQOj6bllU
uYaVmcxF7ndHgGNVoH40Plq+AJsN5R/DUASlAu0ZrxqhFiduqMTWBI57S6FkFBYu
IWK6wgmQ3R8NZnrRMmgfQbONFVcTORdGb4SRR/mLjMBQ81u7nM/nRw+Bx3x+/KUd
Z/YPRVAk2PMBtKp3vLBcKSLc1Ey0080YnIsaAXW5KCspVzY95W4NSoBjISOqt7Mb
ggoV3NMIYxLPCVMj6uCwDkivASNLgg==
-----END PUBLIC KEY-----
MERLINAUKEYS
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-31] ##
##----------------------------------------##
# Changelog Info #
readonly CL_URL_NG="${FW_SFURL_BASE}/Documentation/Changelog-NG.txt/download"
readonly CL_URL_386="${FW_SFURL_BASE}/Documentation/Changelog-386.txt/download"
readonly CL_URL_3006="${FW_SFURL_BASE}/Documentation/Changelog-3006.txt/download"

readonly high_risk_terms="factory default reset|features are disabled|break backward compatibility|must be manually|strongly recommended"

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-24] ##
##----------------------------------------##
# For new script version updates from source repository #
DLRepoVersion=""
DLRepoVersionNum=""
DLRepoBuildNum=0
ScriptBuildNum=0
ScriptVersionNum=""
scriptUpdateNotify=0

# For router model check #
routerModelCheckFailed=false
offlineUpdateTrigger=false


# To support automatic script updates from AMTM #
doScriptUpdateFromAMTM=true

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-18] ##
##----------------------------------------##
readonly NOct="\e[0m"
readonly BOLDct="\e[1m"
readonly BLKct="\e[1;30m"
readonly REDct="\e[1;31m"
readonly GRNct="\e[1;32m"
readonly YLWct="\e[1;33m"
readonly BLUEct="\e[1;34m"
readonly MGNTct="\e[1;35m"  #Magenta#
readonly CYANct="\e[1;36m"
readonly WHITEct="\e[1;37m"
readonly CRITct="\e[1;41m"
readonly InvREDct="\e[41m"
readonly InvGRNct="\e[42m"
readonly InvMGNct="\e[45m"
readonly InvBREDct="\e[30;101m"
readonly InvBGRNct="\e[30;102m"
readonly InvBYLWct="\e[30;103m"
readonly InvBMGNct="\e[30;105m"

readonly pLogERROR=3
readonly pLogWARNG=4
readonly logTagSTR="${SCRIPT_NAME}_[$$]"

readonly ScriptFileName="${0##*/}"
readonly ScriptFNameTag="${ScriptFileName%%.*}"
readonly ScriptDirNameD="${ScriptFNameTag}.d"

if [ "$SCRIPT_BRANCH" = "master" ]
then readonly branchxStr_TAG="[Branch: $SCRIPT_BRANCH]"
else readonly branchxStr_TAG="[Branch: development]"
fi
readonly INSTALLED_SCRIPT_BRANCH="$SCRIPT_BRANCH"
readonly versionDev_TAG="${SCRIPT_VERSION}_${SCRIPT_VERSTAG}"

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-15] ##
##----------------------------------------##
readonly TEMP_DIR="/tmp/var/tmp"
readonly ADDONS_PATH="/jffs/addons"
readonly SCRIPTS_PATH="/jffs/scripts"
readonly SETTINGS_DIR="${ADDONS_PATH}/$ScriptDirNameD"
readonly CONFIG_FILE="${SETTINGS_DIR}/custom_settings.txt"
readonly SCRIPT_VERPATH="${SETTINGS_DIR}/version.txt"
readonly HELPER_JSFILE="${SETTINGS_DIR}/CheckHelper.js"
readonly PSWD_CHECK_JS="${SETTINGS_DIR}/PswdCheckStatus.js"
readonly CHANGELOG_PATH="${SETTINGS_DIR}/changelog.txt"
readonly SHARED_SETTINGS_FILE="${ADDONS_PATH}/custom_settings.txt"
readonly SHARED_WEB_DIR="$(readlink -f /www/user)"
readonly SCRIPT_WEB_DIR="${SHARED_WEB_DIR}/$SCRIPT_NAME"
readonly SCRIPT_WEB_ASP_FILE="${SCRIPT_NAME}.asp"
readonly SCRIPT_WEB_ASP_PATH="$SETTINGS_DIR/$SCRIPT_WEB_ASP_FILE"
readonly TEMP_MENU_TREE="/tmp/menuTree.js"
readonly ORIG_MENU_TREE="/www/require/modules/menuTree.js"
readonly WEBUI_LOCKFD=386
readonly WEBUI_LOCKFILE="/tmp/addonwebui.lock"
readonly TEMPFILE="/tmp/MerlinAU_settings_$$.txt"
readonly webPageFileRegExp="user([1-9]|[1-2][0-9])[.]asp"
readonly webPageLineTabExp="\{url: \"$webPageFileRegExp\", tabName: "
readonly webPageLineRegExp="${webPageLineTabExp}\"$SCRIPT_NAME\"\},"
readonly curlHTTPstatusStr="HTTP_Status_Code"
readonly curlTmpLogFPath="${TEMP_DIR}/tmpCurl_${ScriptFNameTag}_$$.TMP.LOG"
readonly curlErrLogFPath="${TEMP_DIR}/tmpCurl_${ScriptFNameTag}_$$.ERR.LOG"
readonly curlTmpRespFile="${TEMP_DIR}/tmpCurl_${ScriptFNameTag}_$$.RESP.TXT"

# Temporary NVRAM key to indicate when a F/W Update is in progress #
readonly nvramTempFWupdateKey="merlinau_fw_update"

# Give FIRST priority to built-in binaries over any other #
export PATH="/bin:/usr/bin:/sbin:/usr/sbin:$PATH"

##-------------------------------------##
## Added by Martinski W. [2024-Sep-15] ##
##-------------------------------------##
# For handling 3rd-party add-on cron jobs #
readonly USB_OPT_DIRPATH1="/opt"
readonly USB_OPT_DIRPATH2="/tmp/opt"
readonly USB_MNT_DIRPATH1="/mnt"
readonly USB_MNT_DIRPATH2="/tmp/mnt"

readonly cronJobsRegEx1="[[:blank:]]+${ADDONS_PATH}/.* "
readonly cronJobsRegEx2="[[:blank:]]+${SCRIPTS_PATH}/.* "
readonly cronJobsRegEx3="[[:blank:]]+${USB_OPT_DIRPATH1}/.* "
readonly cronJobsRegEx4="[[:blank:]]+${USB_OPT_DIRPATH2}/.* "
readonly cronJobsRegEx5="[[:blank:]]+${USB_MNT_DIRPATH1}/.* "
readonly cronJobsRegEx6="[[:blank:]]+${USB_MNT_DIRPATH2}/.* "
readonly addonCronJobList="/home/root/addonCronJobList_$$.txt"

##----------------------------------------##
## Modified by Martinski W. [2024-Jun-05] ##
##----------------------------------------##
ScriptsDirPath="$SCRIPTS_PATH"
ScriptFilePath="${SCRIPTS_PATH}/${SCRIPT_NAME}.sh"

if [ ! -f "$ScriptFilePath" ]
then
    ScriptsDirPath="$(pwd)"
    ScriptFilePath="$(pwd)/$ScriptFileName"
fi

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Dec-21] ##
##------------------------------------------##
#-------------------------------------------------------#
# Notification preferences belong to MerlinAU.
# Existing AMTM profiles are read in place.
#-------------------------------------------------------#
readonly FW_UpdateEMailFormatTypeDefault=HTML
readonly FW_UpdateEMailNotificationDefault=DISABLED
readonly amtmMailDirPath="/jffs/addons/amtm/mail"
readonly amtmMailConfFile="${amtmMailDirPath}/email.conf"
readonly amtmMailPswdFile="${amtmMailDirPath}/emailpw.enc"
readonly tempEMailContent="${TEMP_DIR}/tempEMailContent.$$.TXT"
readonly tempEMailBodyMsg="${TEMP_DIR}/tempEMailBodyMsg.$$.TXT"
readonly tempNodeEMailList="${TEMP_DIR}/tempNodeEMailList.$$.TXT"
readonly saveEMailInfoMsg="${SETTINGS_DIR}/savedEMailInfoMsg.SAVE.TXT"
readonly theEMailDateTimeFormat="%Y-%b-%d %a %I:%M:%S %p %Z"

if [ -z "$(which crontab)" ]
then cronListCmd="cru l"
else cronListCmd="crontab -l"
fi

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-22] ##
##----------------------------------------##
inMenuMode=true
webguiMode=false
isVerbose=false
FlashStarted=false
fwUpdateSignalPhase="normal"
fwUploadPID=0
fwUploadWatchdogPID=0
MerlinChangeLogURL=""
GnutonChangeLogURL=""
keepConfigFile=false
bypassPostponedDays=false
runLoginCredentialsTest=false

if [ -t 0 ] && ! tty | grep -qwi "NOT"
then
   isVerbose=true
   readonly isInteractive=true
   readonly gSavedSTTY="$(stty -g)"
else
   readonly isInteractive=false
fi

if [ "$isInteractive" = "false" ] && { [ $# -eq 0 ] || [ -z "$1" ] ; }
then
   logger -st "$logTagSTR" -p "$pLogERROR" "**ERROR**: CLI Menu is NOT available in a non-interactive shell"
   exit 1
fi

# Main LAN Network Info #
readonly myLAN_HostName="$(nvram get lan_hostname)"
readonly mainLAN_IFname="$(nvram get lan_ifname)"
readonly mainLAN_IPaddr="$(nvram get lan_ipaddr)"
readonly mainNET_IPaddr="$(ip route show | grep -E "[[:blank:]]+dev[[:blank:]]+${mainLAN_IFname}[[:blank:]]+proto[[:blank:]]+" | awk -F ' ' '{print $1}')"

# RegExp for IPv4 address #
readonly IPv4octet_RegEx="([0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])"
readonly IPv4addrs_RegEx="(${IPv4octet_RegEx}\.){3}${IPv4octet_RegEx}"
readonly IPv4privt_RegEx="(^10\.|^172\.1[6-9]\.|^172\.2[0-9]\.|^172\.3[0-1]\.|^192\.168\.)"

##----------------------------------------##
## Modified by Martinski W. [2024-Oct-03] ##
##----------------------------------------##
readonly fwInstalledBaseVers="$(nvram get firmver | sed 's/\.//g')"
readonly fwInstalledBuildVers="$(nvram get buildno)"
readonly fwInstalledExtendNum="$(nvram get extendno)"
readonly fwInstalledInnerVers="$(nvram get innerver)"
readonly fwInstalledBranchVer="${fwInstalledBaseVers}.$(echo "$fwInstalledBuildVers" | awk -F'.' '{print $1}')"

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Jan-23] ##
##------------------------------------------##
# For minimum supported firmware version check.
# *NOTE*: Due to Gnuton F/W being behind RMerlin
# F/W releases, remove support for F/W versions
# that are 5 builds behind the latest production.
#------------------------------------------------#
MinFirmwareVerCheckFailed=false
NewMinSupportedFirmwareVers="TBD"
readonly MinSupportedFW_3004_386_Ver="3004.386.13.2"
readonly MinSupportedFW_3004_388_Ver="3004.388.9.2"
readonly MinSupportedFW_3006_102_Ver="3004.388.8.4"

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-09] ##
##----------------------------------------##
case "$fwInstalledBranchVer" in
   "3004.386") MinSupportedFirmwareVers="$MinSupportedFW_3004_386_Ver" ;;
   "3004.388") MinSupportedFirmwareVers="$MinSupportedFW_3004_388_Ver" ;;
   "3006.102") MinSupportedFirmwareVers="$MinSupportedFW_3006_102_Ver" ;;
            *) MinSupportedFirmwareVers="$MinSupportedFW_3004_386_Ver"
esac

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-19] ##
##----------------------------------------##
aiMeshNodes_OK=false
mountWebGUI_OK=false
inMainRouterMode=false
inAccessPointMode=false

readonly nvramSWmode="$(nvram get sw_mode)"
if [ "$nvramSWmode" = "1" ]
then
    mountWebGUI_OK=true
    aiMeshNodes_OK=true
    inMainRouterMode=true
else
    if [ "$nvramSWmode" = "3" ] && \
       [ "$(nvram get wlc_psta)" = "0" ]
    then
        mountWebGUI_OK=true
        aiMeshNodes_OK=false
        inAccessPointMode=true
    fi
fi

readonly mainMenuReturnPromptStr="Press <Enter> to return to the Main Menu..."
readonly advnMenuReturnPromptStr="Press <Enter> to return to the Advanced Options Menu..."
readonly emailMenuReturnPromptStr="Press <Enter> to return to Email Settings..."
readonly logsMenuReturnPromptStr="Press <Enter> to return to the Log Options Menu..."
theMenuReturnPromptMsg="$mainMenuReturnPromptStr"
readonly SEPstr="----------------------------------------------------------"

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
# menu setup variables #
readonly padStr="      "
readonly theExitStr="${GRNct}e${NOct}=Exit to Main Menu"
readonly theMUExitStr="${GRNct}e${NOct}=Exit"
readonly theADExitStr="${GRNct}e${NOct}=Exit to Advanced Options Menu"
readonly theLGExitStr="${GRNct}e${NOct}=Exit to Log Options Menu"
readonly menuCancelAndExitStr="${GRNct}e${NOct}=Exit Menu"
readonly menuSavedThenExitStr="${GRNct}s${NOct}=Save&Exit"
readonly menuReturnToBeginStr="${GRNct}b${NOct}=Back to Top"

##-------------------------------------##
## Added by Martinski W. [2024-Aug-15] ##
##-------------------------------------##
routerLoginFailureMsg="Please try the following:
1. Confirm that you are *not* already logged into the router webGUI using a web browser.
2. Check that the \"Enable Access Restrictions\" option from the webGUI is *not* set up
   to restrict access to the router webGUI from the router's IP address [${GRNct}${mainLAN_IPaddr}${NOct}].
3. Confirm your password via the \"Set Router Login Password\" option from the Main Menu."

##----------------------------------------##
## Modified by Martinski W. [2023-Dec-23] ##
##----------------------------------------##
userLOGFile=""
userTraceFile="${SETTINGS_DIR}/${ScriptFNameTag}_Trace.LOG"
userDebugFile="${SETTINGS_DIR}/${ScriptFNameTag}_Debug.LOG"
LOGdateFormat="%Y-%m-%d %H:%M:%S"
_LogMsgNoTime_() { _UserLogMsg_ "_NOTIME_" "$@" ; }

_UserTraceLog_()
{
   local logTime="$(date +"$LOGdateFormat")"
   if [ $# -eq 0 ] || [ -z "$1" ]
   then
       echo >> "$userTraceFile"
   elif [ $# -eq 1 ]
   then
       echo "$logTime" "$1" >> "$userTraceFile"
   elif [ "$1" = "_NOTIME_" ]
   then
       echo "$2" >> "$userTraceFile"
   else
       echo "$logTime" "${1}: $2" >> "$userTraceFile"
   fi
}

_UserLogMsg_()
{
   if [ -z "$userLOGFile" ] || [ ! -f "$userLOGFile" ]
   then return 1 ; fi

   local logTime="$(date +"$LOGdateFormat")"
   if [ $# -eq 0 ] || [ -z "$1" ]
   then
       echo >> "$userLOGFile"
   elif [ $# -eq 1 ]
   then
       echo "$logTime" "$1" >> "$userLOGFile"
   elif [ "$1" = "_NOTIME_" ]
   then
       echo "$2" >> "$userLOGFile"
   else
       echo "$logTime" "${1}: $2" >> "$userLOGFile"
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Oct-05] ##
##------------------------------------------##
DoPrintf()
{
    if "$isInteractive" && "$isVerbose"
    then printf "$@"
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2026-Feb-22] ##
##----------------------------------------##
Say()
{
   local logMsg
   DoPrintf "${1}\n"
   # Remove all "color escape sequences" from the system log file entries #
   logMsg="$(echo "$1" | \
   sed 's/\\e\[[0-1]m//g; s/\\e\[[3-4][0-9]m//g; s/\\e\[[0-1];[3-4][0-9]m//g; s/\\e\[30;10[1-9]m//g; s/\\n/ /g')"
   _UserLogMsg_ "$logMsg"
   printf "$logMsg" | logger -t "$logTagSTR"
}

##----------------------------------------##
## Modified by Martinski W. [2026-Sep-20] ##
##----------------------------------------##
_MsgToSysLog_()
{
    local logPrioNum

    if [ $# -gt 1 ] && [ -n "$2" ] && \
       echo "$2" | grep -qE '^[1-6]$'
    then logPrioNum="$2"
    else logPrioNum="$pLogWARNG"
    fi
    logger -st "$logTagSTR" -p "$logPrioNum" "$1"
}

##----------------------------------------##
## Modified by Martinski W. [2023-Nov-20] ##
##----------------------------------------##
_WaitForEnterKey_()
{
   ! "$isInteractive" && return 0
   local promptStr

   if [ $# -gt 0 ] && [ -n "$1" ]
   then promptStr="$1"
   else promptStr="Press <Enter> to continue..."
   fi

   printf "\n$promptStr"
   read -rs EnterKEY ; echo
}

##-------------------------------------##
## Modified Martinski W. [2025-Feb-18] ##
##-------------------------------------##
_WaitForYESorNO_()
{
   local defltCode=0  defltAnswer=NO  promptStr

   if [ $# -eq 0 ]
   then defltCode=0 ; defltAnswer=NO
   elif [ "$1" = "NO" ]
   then defltCode=1 ; defltAnswer=NO
   elif [ "$1" = "YES" ]
   then defltCode=0 ; defltAnswer=YES
   fi

   ! "$isInteractive" && return "$defltCode"

   if [ $# -eq 0 ] || [ -z "$1" ] || \
      echo "$1" | grep -qE "^(YES|NO)$"
   then promptStr=" [yY|nN]?  "
   else promptStr="$1 [yY|nN]?  "
   fi

   printf "$promptStr" ; read -r YESorNO
   [ -z "$YESorNO" ] && YESorNO="$defltAnswer"
   if echo "$YESorNO" | grep -qE "^([Yy](es)?|YES)$"
   then echo "OK" ; return 0
   else echo "NO" ; return 1
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Jan-01] ##
##------------------------------------------##
readonly LockFilePath="/tmp/var/${ScriptFNameTag}.LOCK"

# Serialize only the short file edits. Use a separate guard because sed -i
# and mv replace the lock file. Closing FD 9 releases the guard on every exit.
_ReleaseLock_()
(
   flock -x 9 || exit 1
   [ -s "$LockFilePath" ] || exit 0

   # A timed-out caller may own none of the remaining rows.
   if [ -n "${1:-}" ]
   then sed -i "/^$$|${1}\$/d" "$LockFilePath"
   else sed -i "/^$$|/d" "$LockFilePath"
   fi
) 9>>"${LockFilePath}.guard"

## Defaults ##
LockSleepDelaySecs=5
LockMaxTimeoutSecs=120

if [ $# -eq 0 ] || [ -z "$1" ]
then
   #Interactive Mode#
   LockMaxTimeoutSecs=5
else
   case "$1" in
       run_now|amtmupdate|resetLockFile)
           LockSleepDelaySecs=2
           LockMaxTimeoutSecs=1
           ;;
       startup|addCronJob)
           LockMaxTimeoutSecs=600
           ;;
   esac
fi

##------------------------------------------##
## Added by ExtremeFiretop [2026-Oct-20]    ##
##------------------------------------------##
_IsMerlinAU_PID_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi

   # First confirm the PID still exists. #
   kill -0 "$1" 2>/dev/null || return 1

   # Preserve the existing process-name check for direct executions. #
   if pidof "$ScriptFileName" | grep -qow "$1"
   then return 0 ; fi

   # Cron starts MerlinAU as "sh /jffs/scripts/MerlinAU.sh ...", so the
   # process name is "sh". Verify the script path in the process argv. #
   [ -r "/proc/$1/cmdline" ] || return 1
   tr '\0' '\n' < "/proc/$1/cmdline" | grep -Fxq "$ScriptFilePath"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2027-Jan-01] ##
##------------------------------------------##
# Return the blocking PID on stdout only when another process owns the lock.
# A clock correction can make a new lock look hours old. Check each owner
# instead, retaining live locks of other types in the existing PID|type format.
_TryAcquireLock_()
(
   local lockTypeReq="$1"  ownerPID  ownerType  activeLocks=""

   flock -x 9 || exit 1
   if [ -s "$LockFilePath" ]
   then
       while IFS='|' read -r ownerPID ownerType
       do
           case "$ownerPID" in
               ''|0*|*[!0-9]*) continue ;;
           esac

           if [ "$ownerPID" = "$$" ]
           then
               [ "$ownerType" = "$lockTypeReq" ] && exit 0
           elif ! _IsMerlinAU_PID_ "$ownerPID"
           then
               continue
           elif [ "$lockTypeReq" = cliAnyLock ] || \
                [ "$ownerType" = cliAnyLock ] || [ "$ownerType" = "$lockTypeReq" ]
           then
               echo "$ownerPID"
               exit 1
           fi
           activeLocks="${activeLocks}${ownerPID}|${ownerType}
"
       done < "$LockFilePath" || exit 1
   fi

   # Publish the retained rows and new owner together while holding the guard.
   if ! printf '%s%s|%s\n' "$activeLocks" "$$" "$lockTypeReq" > "$LockFilePath.$$" ||
      ! mv -f "$LockFilePath.$$" "$LockFilePath"
   then
       rm -f "$LockFilePath.$$"
       exit 1
   fi
) 9>>"${LockFilePath}.guard"

_AcquireLock_()
{
   local lockTypeReq="${1:-cliAnyLock}"  oldPID  sleepSecs
   local waitTimeoutSecs=0  retCode=1  savedVerbose="$isVerbose"

   isVerbose=true
   while true
   do
       if oldPID="$(_TryAcquireLock_ "$lockTypeReq")"
       then
           retCode=0
           break
       fi
       if [ -z "$oldPID" ]
       then
           Say "${REDct}**ERROR**${NOct}: Unable to update $LockFilePath."
           break
       fi

       # Bound this caller's wait without ever evicting a live lock owner.
       if [ "$waitTimeoutSecs" -ge "$LockMaxTimeoutSecs" ]
       then
           Say "${REDct}**ERROR**${NOct}: $lockTypeReq still held by PID $oldPID."
           break
       fi
       if [ "$((waitTimeoutSecs % 10))" -eq 0 ]
       then
           Say "Lock Found [$lockTypeReq, PID=$oldPID]. Waited $waitTimeoutSecs secs."
       fi
       sleepSecs="$((LockMaxTimeoutSecs - waitTimeoutSecs))"
       [ "$sleepSecs" -gt "$LockSleepDelaySecs" ] && sleepSecs="$LockSleepDelaySecs"
       sleep "$sleepSecs"
       waitTimeoutSecs="$((waitTimeoutSecs + sleepSecs))"
   done

   isVerbose="$savedVerbose"
   return "$retCode"
}

##-------------------------------------##
## Added for initialization operations ##
##-------------------------------------##
initMutexFLock_FD=577
initMutexFLock_FN="/tmp/var/${ScriptFNameTag}_Initialization.FLock"

#--------------------------------------------------------------#
# This is a mutually exclusive, blocking FLOCK mechanism used
# to protect initialization routines when concurrent MerlinAU
# executions are running (e.g. called from services-start).
#--------------------------------------------------------------#
_AcquireInitMutexFLock_()
{
   eval exec "${initMutexFLock_FD}>$initMutexFLock_FN"
   if flock -x "$initMutexFLock_FD" 2>/dev/null
   then return 0
   fi
   eval exec "${initMutexFLock_FD}>&-"
   return 1
}

_ReleaseInitMutexFLock_()
{
   flock -u "$initMutexFLock_FD" 2>/dev/null
   eval exec "${initMutexFLock_FD}>&-"
}

##-------------------------------------##
## Added by Martinski W. [2026-Mar-18] ##
##-------------------------------------##
fwupMutexFLock_FD=576
fwupMutexFLock_FN="/tmp/var/${ScriptFNameTag}_FW_Update.FLock"
fwupMutexFLock_OK=false  #DO NOT have FLock#

_ReleaseMutexFLock_()
{
    if [ $# -gt 0 ] && \
       [ "$1" = "checkLockOK" ] && \
       [ "$fwupMutexFLock_OK" != "true" ]
    then return 0
    fi
    printf '' > "$fwupMutexFLock_FN"
    flock -u "$fwupMutexFLock_FD" 2>/dev/null
    eval exec "${fwupMutexFLock_FD}>&-"
    fwupMutexFLock_OK=false
}

##-------------------------------------##
## Added by Martinski W. [2026-Mar-18] ##
##-------------------------------------##
#--------------------------------------------------------------#
# This is a mutually exclusive, non-blocking FLOCK mechanism
# to be used when MerlinAU is perforning a F/W Update so that
# AMTM can check and prevent running automatic script updates
# while the F/W Update is in progress.
#--------------------------------------------------------------#
_AcquireMutexFLock_()
{
    local retCode  savedVerbose
    local procInfo  procName  procIDno  procIDof=""

    savedVerbose="$isVerbose" ; isVerbose=true

    if [ -s "$fwupMutexFLock_FN" ]
    then
        procInfo="$(head -n1 "$fwupMutexFLock_FN")"
        procName="$(echo "$procInfo" | cut -d'|' -f1)"
        procIDno="$(echo "$procInfo" | cut -d'|' -f2)"
        if [ -n "$procName" ] && [ -n "$procIDno" ]
        then procIDof="$(pidof "$procName")"
        fi
        if [ -z "$procIDof" ] || \
           ! echo "$procIDof" | grep -qow "$procIDno"
        then
            Say "Stale F/W Update Lock Found. Resetting lock file..."
            _ReleaseMutexFLock_
        fi
    fi

    eval exec "$fwupMutexFLock_FD>$fwupMutexFLock_FN"
    if flock -x -n "$fwupMutexFLock_FD" 2>/dev/null
    then
        printf "$(basename "$0")|$$\n" > "$fwupMutexFLock_FN"
        retCode=0 ; fwupMutexFLock_OK=true
    else
        procInfo="$(head -n1 "$fwupMutexFLock_FN")"
        if [ -n "$procInfo" ]
        then procInfo="$(echo "$procInfo" | sed 's/|/, PID=/')"
        fi
        Say "${REDct}**ERROR**${NOct}: Another process [$procInfo] has the F/W Update Lock file."
        retCode=1 ; fwupMutexFLock_OK=false
    fi

    isVerbose="$savedVerbose"
    return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2025-Sep-01] ##
##-------------------------------------##
# Intended for BOTH 'grep' & 'sed' cmds
#---------------------------------------#
_EscapeChars_()
{ printf "%s" "$1" | sed 's/[][\/{}()$|.*^&+-]/\\&/g' ; }

##------------------------------------------##
## Added by ExtremeFiretop [2026-Nov-07]    ##
##------------------------------------------##
_HandleTerminationSignal_()
{
   local signalName="$1"

   case "$fwUpdateSignalPhase" in
       preflash)
           # At this point cron jobs and services may already be stopped and
           # USB storage may already be unmounted. Do not leave the router in
           # that partial preflash state if the controlling shell is stopped.
           trap '' HUP INT QUIT ABRT TERM
           _MsgToSysLog_ "*WARNING*: Signal [$signalName] received during F/W preflash preparation. Cancelling the update and rebooting to restore stopped services."

           # Do not run the normal cleanup path here: it may restart Entware
           # while rc.unslung is itself being interrupted. Restore only the
           # temporary NVRAM state/guard and let the reboot restore runtime
           # services and addon cron state cleanly.
           _ClearFWUpdateGuard_
           _ReleaseLock_
           _ReleaseMutexFLock_ checkLockOK
           sync
           /sbin/service reboot
           exit 1
           ;;
       upload)
           # Once upgrade.cgi has been started the firmware upload/reboot
           # sequence must remain protected. Releasing locks or cleaning up
           # here could allow another MerlinAU action to start while Curl is
           # still uploading the image. The upload wait loop below remains
           # active until the Curl child really exits.
           _MsgToSysLog_ "*WARNING*: Signal [$signalName] received during protected F/W upload/reboot wait. Signal ignored until the flash sequence completes."
           return 0
           ;;
       *)
           trap '' HUP INT QUIT ABRT TERM
           _DoCleanUp_ 0 "$keepZIPfile" "$keepWfile"
           _DoExit_ 0
           ;;
   esac
}

##-------------------------------------##
## Added by Martinski W. [2023-Dec-26] ##
##-------------------------------------##
_DoExit_()
{
   local exitCode=0
   [ $# -gt 0 ] && [ -n "$1" ] && exitCode="$1"
   _RestoreLowMemoryState_
   _ReleaseLock_
   _ReleaseMutexFLock_ checkLockOK
   _IgnoreKeypresses_ OFF
   exit "$exitCode"
}

##-------------------------------------##
## Added by Martinski W. [2025-Nov-01] ##
##-------------------------------------##
_CenterTextStr_()
{
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ] || \
       ! echo "$2" | grep -qE "^[1-9][0-9]+$"
    then echo ; return 1
    fi
    local stringLen="${#1}"
    local space1Len="$((($2 - stringLen)/2))"
    local space2Len="$space1Len"
    local totalLen="$((space1Len + stringLen + space2Len))"

    if [ "$totalLen" -lt "$2" ]
    then space2Len="$((space2Len + 1))"
    elif [ "$totalLen" -gt "$2" ]
    then space1Len="$((space1Len - 1))"
    fi
    if [ "$space1Len" -gt 0 ] && [ "$space2Len" -gt 0 ]
    then printf "%*s%s%*s" "$space1Len" '' "$1" "$space2Len" ''
    else printf "%s" "$1"
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-01] ##
##----------------------------------------##
_ShowLogo_()
{
   local showBranchStr
   if [ $# -gt 0 ] && [ "$1" = "true" ]
   then showBranchStr=true
   else showBranchStr=false
   fi
   local spaceLen=58  colorCT
   [ "$SCRIPT_BRANCH" = "master" ] && colorCT="$GRNct" || colorCT="$MGNTct"
   echo
   printf "${YLWct}\n"
   printf "      __  __           _ _               _    _  \n"
   printf "     |  \/  |         | (_)         /\  | |  | | \n"
   printf "     | \  / | ___ _ __| |_ _ __    /  \ | |  | | \n"
   printf "     | |\/| |/ _ | '__| | | '_ \  / /\ \| |  | | \n"
   printf "     | |  | |  __| |  | | | | | |/ ____ | |__| | \n"
   printf "     |_|  |_|\___|_|  |_|_|_| |_/_/    \_\____/ ${GRNct}v${SCRIPT_VERSION}${NOct}\n"

   "$showBranchStr" && \
   printf "\n${colorCT}%s${NOct}\n" "$(_CenterTextStr_ "$branchxStr_TAG" "$spaceLen")"
   echo
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-19] ##
##----------------------------------------##
_ShowAbout_()
{
    local webUI_Page  webUI_URL="[Not Available]"
    if "$mountWebGUI_OK"
    then
        webUI_Page="$(_Check_WebGUI_Page_Exists_)"
        if [ "$webUI_Page" != "NONE" ]
        then webUI_URL="$(_GetRouterURL_)/$webUI_Page"
        fi
    fi

    clear
    _ShowLogo_ true

    printf "About ${MGNTct}${SCRIPT_VERS_INFO}${NOct}\n"
    cat <<EOF
  $SCRIPT_NAME is a tool for automating firmware updates on AsusWRT-Merlin,
  ensuring your router stays up-to-date with the latest features and
  security patches. It greatly simplifies the firmware update process
  by automatically checking for, downloading, and applying the latest
  firmware version update that is currently available.
  [Developed by ExtremeFiretop and Martinski W.]

WebUI Tab URL
  $webUI_URL

License
  $SCRIPT_NAME is free to use under the GNU General Public License
  version 3 (GPL-3.0) https://opensource.org/licenses/GPL-3.0

Help & Support
  https://www.snbforums.com/forums/asuswrt-merlin-addons.60/?prefix_id=41

Wiki page:
  https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router/wiki

Source code
  https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router
EOF
    echo
    _DoExit_ 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-22] ##
##----------------------------------------##
_ShowHelp_()
{
    clear
    _ShowLogo_ true

    printf "HELP ${MGNTct}${SCRIPT_VERS_INFO}${NOct}\n"
    cat <<EOF
Available commands:
  ${SCRIPT_NAME}.sh about           describe add-on functionality
  ${SCRIPT_NAME}.sh help            show available commands & Wiki URL
  ${SCRIPT_NAME}.sh checkupdates    check for available MerlinAU updates
  ${SCRIPT_NAME}.sh forceupdate     update to latest MerlinAU version
  ${SCRIPT_NAME}.sh run_now         run F/W update process
  ${SCRIPT_NAME}.sh processNodes    run update check on nodes
  ${SCRIPT_NAME}.sh develop         switch to development branch
  ${SCRIPT_NAME}.sh stable          switch to stable master branch
  ${SCRIPT_NAME}.sh startup         run startup initialization actions
  ${SCRIPT_NAME}.sh install         install MerlinAU files
  ${SCRIPT_NAME}.sh uninstall       uninstall MerlinAU files

Wiki page:
  https://github.com/ExtremeFiretop/MerlinAutoUpdate-Router/wiki
EOF
    echo
    _DoExit_ 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-31] ##
##----------------------------------------##
## To support new "3006" F/W Basecode ##
if [ "$fwInstalledBaseVers" -ge 3006 ]
then readonly nvramLEDsVar=AllLED
else readonly nvramLEDsVar=led_disable
fi

# Save initial LEDs state to put it back later #
readonly LEDsInitState="$(nvram get "$nvramLEDsVar")"
LEDsToggleState="$LEDsInitState"
Toggle_LEDs_PID=""

# To enable/disable the built-in "F/W Update Check" #
FW_UpdateCheckState="$(nvram get firmware_check_enable)"
readonly FW_WebsUpdateFile="webs_update.sh"
readonly FW_UpdateCheckScript="/usr/sbin/$FW_WebsUpdateFile"

##-------------------------------------##
## Added by Martinski W. [2023-Nov-24] ##
##-------------------------------------##
#---------------------------------------------------------#
# The USB-attached drives can have multiple partitions
# with different file systems (NTFS, ext3, ext4, etc.),
# which means that multiple mount points can be found.
# So for the purpose of choosing a default value here
# we will simply select the first mount point found.
# Users can later on change it by typing a different
# mount point path or directory using the Main Menu.
#---------------------------------------------------------#
_GetDefaultUSBMountPoint_()
{
   local mountPointPath  retCode=0
   local mountPointRegExp="^/dev/sd.* /tmp/mnt/.*"

   mountPointPath="$(grep -m1 "$mountPointRegExp" /proc/mounts | awk -F ' ' '{print $2}')"
   [ -z "$mountPointPath" ] && retCode=1
   echo "$mountPointPath" ; return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-31] ##
##----------------------------------------##
# Background function to create a blinking LED effect #
_Toggle_LEDs_()
{
   if [ -z "$LEDsToggleState" ]
   then
       sleep 1
       Toggle_LEDs_PID=""
       return 1
   fi

   if [ $# -eq 0 ] || [ -z "$1" ] || \
      ! echo "$1" | grep -qE "^[2-5]$"
   then blinkRateSecs=2
   else blinkRateSecs="$1"
   fi

   while true
   do
      LEDsToggleState="$((! LEDsToggleState))"
      nvram set ${nvramLEDsVar}="$LEDsToggleState"
      /sbin/service restart_leds > /dev/null 2>&1
      sleep "$blinkRateSecs"
   done
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-31] ##
##----------------------------------------##
_Reset_LEDs_()
{
   local doTrace=false
   [ $# -gt 0 ] && [ "$1" -eq 1 ] && doTrace=false
   if "$doTrace"
   then
       Say "START _Reset_LEDs_"
       _UserTraceLog_ "START _Reset_LEDs_"
   fi

   # Check if the process with that PID is still running #
   if [ -n "$Toggle_LEDs_PID" ] && \
      kill -EXIT "$Toggle_LEDs_PID" 2>/dev/null
   then
       kill -TERM "$Toggle_LEDs_PID"
       wait "$Toggle_LEDs_PID"
       # Set LEDs to their "initial state" #
       nvram set ${nvramLEDsVar}="$LEDsInitState"
       /sbin/service restart_leds >/dev/null 2>&1
       sleep 2
   fi
   Toggle_LEDs_PID=""

   if "$doTrace"
   then
       Say "EXIT _Reset_LEDs_"
       _UserTraceLog_ "EXIT _Reset_LEDs_"
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-Apr-06] ##
##----------------------------------------##
_GetRouterURL_()
{
    local urlProto  urlDomain  urlPort

    if [ "$(nvram get http_enable)" = "1" ]
    then urlProto="https"
    else urlProto="http"
    fi

    urlDomain="$(nvram get lan_domain)"
    if [ -z "$urlDomain" ]
    then urlDomain="$mainLAN_IPaddr"
    else urlDomain="${myLAN_HostName}.$urlDomain"
    fi

    urlPort="$(nvram get "${urlProto}_lanport")"
    if [ "$urlPort" -eq 80 ] || [ "$urlPort" -eq 443 ]
    then urlPort=""
    else urlPort=":$urlPort"
    fi

    echo "${urlProto}://${urlDomain}${urlPort}"
}

##----------------------------------------------##
## Added/Modified by Martinski W. [2023-Nov-20] ##
##----------------------------------------------##
_GetRouterModelID_()
{
   local retCode=1  routerModelID=""
   local nvramModelKeys="odmpid wps_modelnum model build_name"
   for nvramKey in $nvramModelKeys
   do
       routerModelID="$(nvram get "$nvramKey")"
       [ -n "$routerModelID" ] && retCode=0 && break
   done
   echo "$routerModelID" ; return "$retCode"
}

##----------------------------------------------##
## Added/Modified by Martinski W. [2023-Nov-20] ##
##----------------------------------------------##
_GetRouterProductID_()
{
   local retCode=1  routerProductID=""
   local nvramProductKeys="productid build_name odmpid"
   for nvramKey in $nvramProductKeys
   do
       routerProductID="$(nvram get "$nvramKey")"
       [ -n "$routerProductID" ] && retCode=0 && break
   done
   echo "$routerProductID" ; return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2023-Nov-28] ##
##-------------------------------------##
_ScriptVersionStrToNum_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then echo 0 ; return 1 ; fi
   local verNum  verStr

   verStr="$(echo "$1" | awk -F '_' '{print $1}')"
   verNum="$(echo "$verStr" | awk -F '.' '{printf ("%d%03d%03d\n", $1,$2,$3);}')"
   verNum="$(echo "$verNum" | sed 's/^0*//')"
   echo "$verNum" ; return 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Nov-23] ##
##---------------------------------------##
_GetGnutonReleaseURL_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi

   case "$1" in
       3004) echo "$FW_GITURL_RELEASE_3004" ;;
       3006) echo "$FW_GITURL_RELEASE_3006" ;;
          *) return 1 ;;
   esac
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Aug-11] ##
##----------------------------------------##
_GetFirmwareVariantFromRouter_()
{
   local hasGNUtonFW=false

   ##FOR TESTING/DEBUG ONLY##
   if false  # Change to true for forcing GNUton flag #
   then echo "true" ; return 0 ; fi
   ##FOR TESTING/DEBUG ONLY##

   # Check if installed F/W NVRAM vars contain "gnuton" #
   if echo "$fwInstalledInnerVers" | grep -iq "gnuton" || \
      echo "$fwInstalledExtendNum" | grep -iq "gnuton"
   then hasGNUtonFW=true ; fi

   echo "$hasGNUtonFW" ; return 0
}

##-------------------------------------------##
## Modified by ExtremeFiretop [2025-July-24] ##
##-------------------------------------------##
_FWVersionStrToNum_()
{
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
    then echo ; return 1 ; fi

    USE_BETA_WEIGHT="$(Get_Custom_Setting FW_Allow_Beta_Production_Up)"

    local verNum  verStr="$1"
    local fwBasecodeVers=""  numOfFields  prodFlag  tagRank
    local stableRank=2  betaRank=1  alphaRank=0  buildDigits=0

    # If beta weight is NOT enabled, all tags get the same rank (0) #
    if [ "$USE_BETA_WEIGHT" != "ENABLED" ]
    then
        stableRank=0 ; betaRank=0 ; alphaRank=0
    fi
    tagRank="$stableRank"

    #--------------------------------------------------------------
    # Handle any 'alpha/beta' in the version string to be sure
    # that we always get good numerical values for comparison.
    #--------------------------------------------------------------
    if echo "$verStr" | grep -qiE '(alpha|beta)'
    then
        if   echo "$verStr" | grep -qi 'alpha'; then tagRank="$alphaRank"
        elif echo "$verStr" | grep -qi 'beta' ; then tagRank="$betaRank"
        fi

        # Replace '.alpha|.beta' and anything following it with ".0" #
        verStr="$(echo "$verStr" | sed 's/[.][Aa]lpha.*/.0/ ; s/[.][Bb]eta.*/.0/')"
        # Remove 'alpha|beta' and anything following it #
        verStr="$(echo "$verStr" | sed 's/[_-]\?[Aa]lpha.*// ; s/[_-]\?[Bb]eta.*//')"
    fi

    numOfFields="$(echo "$verStr" | awk -F '.' '{print NF}')"

    if [ "$numOfFields" -lt "$2" ]
    then fwBasecodeVers="$fwInstalledBaseVers" ; fi

    #-----------------------------------------------------------
    # Temporarily remove Basecode version to avoid issues with
    # integers greater than the maximum 32-bit signed integer
    # when doing arithmetic computations with shell cmds.
    #-----------------------------------------------------------
    if [ "$numOfFields" -gt 3 ]
    then
        fwBasecodeVers="$(echo "$verStr" | cut -d'.' -f1)"
        verStr="$(echo "$verStr" | cut -d'.' -f2-)"
    fi
    #-----------------------------------------------------------
    # FIX: capture trailing build-suffix digits ONLY if there is
    # a non-digit-and-non-dot char before them (e.g. "-gnuton2").
    # Plain "388.9.2" should NOT set buildDigits.
    #-----------------------------------------------------------
    if printf '%s' "$verStr" | grep -q '[^0-9.]'
    then
        buildDigits="$(printf '%s' "$verStr" | sed -n 's/^[0-9.]*[^0-9.]\+\([0-9]\+\)$/\1/p')"
    fi
    buildDigits="$(printf "%02d" "${buildDigits:-0}")"

    # Production/Beta/Alpha weight digit #
    prodFlag="$tagRank"

    # Strip the non-numeric tail so we feed only dotted numbers #
    verStr="$(echo "$verStr" | sed 's/[^0-9.]*$//')"

    # Core numeric conversion (Major Minor Patch) + build suffix + tag weight #
    verNum="$(echo "$verStr" | awk -F'.' '{printf ("%d%02d%02d\n", $1,$2,$3);}')${buildDigits}${prodFlag}"

    # Now prepend the F/W Basecode version #
    [ -n "$fwBasecodeVers" ] && verNum="${fwBasecodeVers}$verNum"

    echo "$verNum" ; return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-19] ##
##----------------------------------------##
if "$inMainRouterMode" 
then
    readonly FW_Update_CRON_DefaultSchedule="0 0 * * *"
else
    ## Set 20 minutes AFTER for APs and AiMesh Nodes ##
    readonly FW_Update_CRON_DefaultSchedule="20 0 * * *"
fi
readonly meshUpdate_WaitSecs=6

## Recommended 15 minutes BEFORE the F/W Update ##
readonly ScriptAU_CRON_DefaultSchedule="45 23 * * *"

## For Automatic Script Updates Cron Schedule ##
readonly SW_Update_CRON_DefaultSchedDays="* x *"

readonly CRON_MINS_RegEx="([0-9]|[1-5][0-9])"
readonly CRON_HOUR_RegEx="([0-9]|1[0-9]|2[0-3])"

readonly CRON_DAYofMONTH_rexp1="([1-9]|[1-2][0-9]|3[0-1])"
readonly CRON_DAYofMONTH_rexp2="${CRON_DAYofMONTH_rexp1}[-]${CRON_DAYofMONTH_rexp1}"
readonly CRON_DAYofMONTH_rexp3="${CRON_DAYofMONTH_rexp2}[/][2-9]"
readonly CRON_DAYofMONTH_rexp4="${CRON_DAYofMONTH_rexp1}([,]${CRON_DAYofMONTH_rexp1})+"
readonly CRON_DAYofMONTH_RegEx="($CRON_DAYofMONTH_rexp1|$CRON_DAYofMONTH_rexp2|$CRON_DAYofMONTH_rexp3|$CRON_DAYofMONTH_rexp4)"

readonly CRON_DAYofWEEK_Names="([S|s]un|[M|m]on|[T|t]ue|[W|w]ed|[T|t]hu|[F|f]ri|[S|s]at)"
readonly CRON_DAYofWEEK_rexp1="[0-6][-][0-6][/][2-3]"
readonly CRON_DAYofWEEK_rexp2="${CRON_DAYofWEEK_Names}|[0-6]"
readonly CRON_DAYofWEEK_rexp3="${CRON_DAYofWEEK_Names}[-]${CRON_DAYofWEEK_Names}|[0-6][-][0-6]"
readonly CRON_DAYofWEEK_rexp4="${CRON_DAYofWEEK_Names}([,]${CRON_DAYofWEEK_Names})+|[0-6]([,][0-6])+"
readonly CRON_DAYofWEEK_RegEx="($CRON_DAYofWEEK_rexp1|$CRON_DAYofWEEK_rexp2|$CRON_DAYofWEEK_rexp3|$CRON_DAYofWEEK_rexp4)"

readonly CRON_MONTH_NAMES="(Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)"
readonly CRON_MONTH_RegEx="$CRON_MONTH_NAMES([\/,-]$CRON_MONTH_NAMES)*|([*1-9]|1[0-2])([\/,-]([1-9]|1[0-2]))*"

readonly CRON_UNKNOWN_DATE="**ERROR**: UNKNOWN Date Found"

##------------------------------------------##
## Modified by Martinski W. [2024-Aug-06]   ##
##------------------------------------------##
# To postpone a firmware update for a few days #
readonly FW_UpdateMinimumPostponementDays=0
readonly FW_UpdateDefaultPostponementDays=15
readonly FW_UpdateMaximumPostponementDays=199
readonly FW_UpdateNotificationDateFormat="%Y-%m-%d_%H:%M:00"

readonly MODEL_ID="$(_GetRouterModelID_)"
readonly PRODUCT_ID="$(_GetRouterProductID_)"

##FOR TESTING/DEBUG ONLY##
##readonly PRODUCT_ID="TUF-AX3000_V2"
##readonly MODEL_ID="$PRODUCT_ID"
##FOR TESTING/DEBUG ONLY##

readonly FW_FileName="${PRODUCT_ID}_firmware"
readonly FW_SFURL_RELEASE="${FW_SFURL_BASE}/${PRODUCT_ID}/${FW_SFURL_RELEASE_SUFFIX}/"
readonly isGNUtonFW="$(_GetFirmwareVariantFromRouter_)"
readonly FW_GITURL_RELEASE="$(_GetGnutonReleaseURL_ "$fwInstalledBaseVers")"

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-05] ##
##----------------------------------------##
readonly FW_RouterProductID="${GRNct}${PRODUCT_ID}${NOct}"
# Some Model IDs have a lower case suffix of the same Product ID #
if [ "$PRODUCT_ID" = "$(echo "$MODEL_ID" | tr 'a-z' 'A-Z')" ]
then
    readonly FW_RouterModelID="$PRODUCT_ID"
    readonly FW_RouterModelIDstr="$FW_RouterProductID"
else
    readonly FW_RouterModelID="${PRODUCT_ID}/$MODEL_ID"
    readonly FW_RouterModelIDstr="${FW_RouterProductID}/${GRNct}${MODEL_ID}${NOct}"
fi

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-05] ##
##----------------------------------------##
_ChangeToDev_()
{
    if ! _AcquireLock_ cliFileLock
    then return 1
    fi
    SCRIPT_BRANCH="dev"
    SCRIPT_URL_REPO="${SCRIPT_URL_BASE}/$SCRIPT_BRANCH"
    _SCRIPT_UPDATE_ force
    _DoExit_ 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-05] ##
##----------------------------------------##
_ChangeToStable_()
{
    if ! _AcquireLock_ cliFileLock
    then return 1
    fi
    SCRIPT_BRANCH="master"
    SCRIPT_URL_REPO="${SCRIPT_URL_BASE}/$SCRIPT_BRANCH"
    _SCRIPT_UPDATE_ force
    _DoExit_ 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-15] ##
##----------------------------------------##
#-------------------------------------------------------------#
# Since a list of current mount points can have a different
# order after each reboot, or when USB drives are unmounted
# (unplugged) & then mounted (plugged in) manually by users,
# to validate a given mount point path selection we have to
# go through the current list & check for the specific path.
# We also make a special case for Entware "/opt/" paths.
#-------------------------------------------------------------#
_ValidateUSBMountPoint_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi

   local mounPointPaths  expectedPath  mountPointList
   local symblPath  realPath1  realPath2  foundPathOK
   local mountPointRegExp="^/dev/sd.* /tmp/mnt/.*"

   mounPointPaths="$(grep "$mountPointRegExp" /proc/mounts | awk -F ' ' '{print $2}')"
   [ -z "$mounPointPaths" ] && return 1

   expectedPath="$1"
   if echo "$1" | grep -qE "^(/opt/|/tmp/opt/)" && [ -d /tmp/opt ]
   then
       realPath1="$(readlink -f /tmp/opt)"
       realPath2="$(ls -l /tmp/opt | awk -F ' ' '{print $11}')"
       symblPath="$(ls -l /tmp/opt | awk -F ' ' '{print $9}')"
       [ -L "$symblPath" ] && [ -n "$realPath1" ] && \
       [ -n "$realPath2" ] && [ "$realPath1" = "$realPath2" ] && \
       expectedPath="$(/usr/bin/dirname "$realPath1")"
   fi

   mountPointList=""
   foundPathOK=false

   for thePATH in $mounPointPaths
   do
      if echo "${expectedPath}/" | grep -qE "^${thePATH}/"
      then foundPathOK=true ; break ; fi
      mountPointList="$mountPointList $thePATH"
   done
   "$foundPathOK" && return 0

   ## Report found Mount Points on failure ##
   if [ $# -gt 1 ] && [ "$2" -eq 1 ] && [ -n "$mountPointList" ]
   then Say "Mount points found:\n$mountPointList" ; fi
   return 1
}

##------------------------------------------##
## Added by ExtremeFiretop [2026-Dec-18]    ##
##------------------------------------------##
# Path settings must be absolute and fit on a single config line #
_IsValidFWDirectoryPath_()
{
   case "$1" in
       /*) ;;
       *) return 1 ;;
   esac
   case "$1" in
       *[[:cntrl:]]* | *\"* | *\'* | *\\*) return 1 ;;
   esac
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2023-Nov-24] ##
##----------------------------------------##
if USBMountPoint="$(_GetDefaultUSBMountPoint_)" && _IsValidFWDirectoryPath_ "$USBMountPoint"
then
    USBConnected="${GRNct}True${NOct}"
    readonly FW_Update_ZIP_DefaultSetupDIR="$USBMountPoint"
    readonly FW_Update_LOG_BASE_DefaultDIR="$USBMountPoint"
else
    USBMountPoint=""
    USBConnected="${REDct}False${NOct}"
    readonly FW_Update_ZIP_DefaultSetupDIR="/home/root"
    readonly FW_Update_LOG_BASE_DefaultDIR="$ADDONS_PATH"
fi

##-------------------------------------##
## Added by Martinski W. [2025-Jan-15] ##
##-------------------------------------##
_SetUp_FW_UpdateZIP_DirectoryPaths_()
{
   local theDirPath=""
   if [ $# -eq 1 ] && _IsValidFWDirectoryPath_ "$1" && [ -d "$1" ]
   then
       theDirPath="$1"
   else
       theDirPath="$(Get_Custom_Setting FW_New_Update_ZIP_Directory_Path "$FW_Update_ZIP_DefaultSetupDIR")"
   fi
   FW_ZIP_BASE_DIR="$theDirPath"
   FW_ZIP_DIR="${FW_ZIP_BASE_DIR}/$FW_ZIP_SUBDIR"
   FW_ZIP_FPATH="${FW_ZIP_DIR}/${FW_FileName}.zip"
}

##-------------------------------------##
## Added by Martinski W. [2025-Jan-15] ##
##-------------------------------------##
_SetUp_FW_UpdateLOG_DirectoryPaths_()
{
   local theDirPath=""
   if [ $# -eq 1 ] && _IsValidFWDirectoryPath_ "$1" && [ -d "$1" ]
   then
       theDirPath="$1"
   else
       theDirPath="$(Get_Custom_Setting FW_New_Update_LOG_Directory_Path "$ADDONS_PATH")"
   fi
   FW_LOG_BASE_DIR="$theDirPath"
   FW_LOG_DIR="${FW_LOG_BASE_DIR}/$FW_LOG_SUBDIR"
}

##-------------------------------------##
## Added by Martinski W. [2025-Mar-07] ##
##-------------------------------------##
_WriteVarDefToPswdCheckJSFile_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then return 1; fi

   local varValue  fixedVal
   if [ $# -eq 3 ] && [ "$3" = "true" ]
   then varValue="$2"
   else varValue="'${2}'"
   fi

   if [ ! -s "$PSWD_CHECK_JS" ]
   then
       echo "var $1 = ${varValue};" > "$PSWD_CHECK_JS"
   elif ! grep -q "^var $1 =.*" "$PSWD_CHECK_JS"
   then
       echo "var $1 = ${varValue};" >> "$PSWD_CHECK_JS"
   elif ! grep -q "^var $1 = ${varValue};" "$PSWD_CHECK_JS"
   then
       fixedVal="$(echo "$varValue" | sed 's/[\/&]/\\&/g')"
       sed -i "s/^var $1 =.*/var $1 = ${fixedVal};/" "$PSWD_CHECK_JS"
   fi
}

##-------------------------------------##
## Added by Martinski W. [2025-Mar-07] ##
##-------------------------------------##
_GetLoginPswdCheckStatusCodeJS_()
{
   if [ ! -s "$PSWD_CHECK_JS" ] ; then echo "0" ; return 0 ; fi
   local checkCode
   checkCode="$(grep "^var loginPswdCheckStatus =" "$PSWD_CHECK_JS" | awk -F '[ ;]' '{print $4}')"
   if [ -z "$checkCode" ]
   then echo "0"
   else echo "$checkCode"
   fi
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2025-Apr-09] ##
##-------------------------------------##
_GetLoginPswdCheckStatusMsgeJS_()
{
   if [ ! -s "$PSWD_CHECK_JS" ] ; then echo "UNKNOWN" ; return 0 ; fi
   local checkMsge
   checkMsge="$(grep "^var loginPswdCheckMsgStr =" "$PSWD_CHECK_JS" | awk -F "[=']" '{print $3}')"
   if [ -z "$checkMsge" ]
   then echo "UNKNOWN"
   else echo "$checkMsge"
   fi
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2025-Mar-07] ##
##-------------------------------------##
_UpdateLoginPswdCheckHelper_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local checkCode  checkMsge  prevChkCode

   case "$1" in
       InitPWD)
           checkCode=0
           checkMsge="Password is EMPTY."
           ;;
       NoACCESS)
           checkCode=1
           checkMsge="Login access is RESTRICTED."
           ;;
       OldPSWD)
           prevChkCode="$(_GetLoginPswdCheckStatusCodeJS_)"
           if [ -n "$prevChkCode" ] && [ "$prevChkCode" -gt 1 ]
           then
               return 0
           else
               checkCode=2
               checkMsge="Password is unchanged."
           fi
           ;;
       NewPSWD)
           checkCode=3
           checkMsge="Password is NOT verified."
           ;;
       SUCCESS)
           checkCode=4
           checkMsge="Password is verified."
           ;;
       FAILURE)
           checkCode=5
           checkMsge="Password is INVALID."
           ;;
       UNKNOWN)
           prevChkCode="$(_GetLoginPswdCheckStatusCodeJS_)"
           if [ -n "$prevChkCode" ] && [ "$prevChkCode" -gt 1 ]
           then
               return 0
           else
               checkCode=6
               checkMsge="UNKNOWN"
           fi
           ;;
       *) ##IGNORE##
           return 1 ;;
   esac

   _WriteVarDefToPswdCheckJSFile_ "loginPswdCheckStatus" "$checkCode" true
   _WriteVarDefToPswdCheckJSFile_ "loginPswdCheckMsgStr" "$checkMsge"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-09] ##
##----------------------------------------##
_InitCustomDefaultsConfig_()
{
   [ ! -d "$SETTINGS_DIR" ] && mkdir -m 755 -p "$SETTINGS_DIR"

   if [ ! -f "$CONFIG_FILE" ]
   then
      {
         echo "FW_New_Update_Notification_Date TBD"
         echo "FW_New_Update_Notification_Vers TBD"
         echo "FW_New_Update_Postponement_Days=$FW_UpdateDefaultPostponementDays"
         echo "FW_New_Update_EMail_Notification $FW_UpdateEMailNotificationDefault"
         echo "FW_New_Update_EMail_FormatType=\"${FW_UpdateEMailFormatTypeDefault}\""
         echo "FW_New_Update_Cron_Job_Schedule=\"${FW_Update_CRON_DefaultSchedule}\""
         echo "FW_New_Update_ZIP_Directory_Path=\"${FW_Update_ZIP_DefaultSetupDIR}\""
         echo "FW_New_Update_LOG_Directory_Path=\"${FW_Update_LOG_BASE_DefaultDIR}\""
         echo "FW_New_Update_LOG_Preferred_Path=\"${FW_Update_LOG_BASE_DefaultDIR}\""
         echo "FW_New_Update_EMail_CC_Name=TBD"
         echo "FW_New_Update_EMail_CC_Address=TBD"
         echo "FW_New_Update_Changelog_Approval=TBD"
         echo "credentials_base64 TBD"
         echo "CheckChangeLog ENABLED"
         echo "FW_Update_Check TBD"
         echo "Allow_Updates_OverVPN DISABLED"
         echo "FW_Allow_Beta_Production_Up ENABLED"
         echo "Allow_Script_Auto_Update DISABLED"
         echo "Script_Update_Cron_Job_SchedDays=\"${SW_Update_CRON_DefaultSchedDays}\""
      } > "$CONFIG_FILE"
      chmod 664 "$CONFIG_FILE"
      _UpdateLoginPswdCheckHelper_ InitPWD
      return 1
   fi
   local retCode=0  preferredPath

   if ! grep -q "^FW_New_Update_Notification_Date " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 1 ]
       then echo "FW_New_Update_Notification_Date TBD" >> "$CONFIG_FILE"
       else sed -i "1 i FW_New_Update_Notification_Date TBD" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_Notification_Vers " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 2 ]
       then echo "FW_New_Update_Notification_Vers TBD" >> "$CONFIG_FILE"
       else sed -i "2 i FW_New_Update_Notification_Vers TBD" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_Postponement_Days=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 3 ]
       then echo "FW_New_Update_Postponement_Days=$FW_UpdateDefaultPostponementDays" >> "$CONFIG_FILE"
       else sed -i "3 i FW_New_Update_Postponement_Days=$FW_UpdateDefaultPostponementDays" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_EMail_Notification " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 4 ]
       then echo "FW_New_Update_EMail_Notification $FW_UpdateEMailNotificationDefault" >> "$CONFIG_FILE"
       else sed -i "4 i FW_New_Update_EMail_Notification $FW_UpdateEMailNotificationDefault" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_EMail_FormatType=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 5 ]
       then echo "FW_New_Update_EMail_FormatType=\"${FW_UpdateEMailFormatTypeDefault}\"" >> "$CONFIG_FILE"
       else sed -i "5 i FW_New_Update_EMail_FormatType=\"${FW_UpdateEMailFormatTypeDefault}\"" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_Cron_Job_Schedule=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 6 ]
       then echo "FW_New_Update_Cron_Job_Schedule=\"${FW_Update_CRON_DefaultSchedule}\"" >> "$CONFIG_FILE"
       else sed -i "6 i FW_New_Update_Cron_Job_Schedule=\"${FW_Update_CRON_DefaultSchedule}\"" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_ZIP_Directory_Path=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 7 ]
       then echo "FW_New_Update_ZIP_Directory_Path=\"${FW_Update_ZIP_DefaultSetupDIR}\"" >> "$CONFIG_FILE"
       else sed -i "7 i FW_New_Update_ZIP_Directory_Path=\"${FW_Update_ZIP_DefaultSetupDIR}\"" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_LOG_Directory_Path=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 8 ]
       then echo "FW_New_Update_LOG_Directory_Path=\"${FW_Update_LOG_BASE_DefaultDIR}\"" >> "$CONFIG_FILE"
       else sed -i "8 i FW_New_Update_LOG_Directory_Path=\"${FW_Update_LOG_BASE_DefaultDIR}\"" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_LOG_Preferred_Path=" "$CONFIG_FILE"
   then
       preferredPath="$(Get_Custom_Setting FW_New_Update_LOG_Directory_Path "$ADDONS_PATH")"
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 9 ]
       then       echo "FW_New_Update_LOG_Preferred_Path=\"${preferredPath}\"" >> "$CONFIG_FILE"
       else sed -i "9 i FW_New_Update_LOG_Preferred_Path=\"${preferredPath}\"" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_EMail_CC_Name=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 10 ]
       then echo "FW_New_Update_EMail_CC_Name=TBD" >> "$CONFIG_FILE"
       else sed -i "10 i FW_New_Update_EMail_CC_Name=TBD" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_EMail_CC_Address=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 11 ]
       then echo "FW_New_Update_EMail_CC_Address=TBD" >> "$CONFIG_FILE"
       else sed -i "11 i FW_New_Update_EMail_CC_Address=TBD" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_New_Update_Changelog_Approval=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 12 ]
       then echo "FW_New_Update_Changelog_Approval=TBD" >> "$CONFIG_FILE"
       else sed -i "12 i FW_New_Update_Changelog_Approval=TBD" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^credentials_base64 " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 13 ]
       then echo "credentials_base64 TBD" >> "$CONFIG_FILE"
       else sed -i "13 i credentials_base64 TBD" "$CONFIG_FILE"
       fi
       _UpdateLoginPswdCheckHelper_ InitPWD
       retCode=1
   else
       _UpdateLoginPswdCheckHelper_ UNKNOWN
   fi
   if ! grep -q "^CheckChangeLog " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 14 ]
       then echo "CheckChangeLog ENABLED" >> "$CONFIG_FILE"
       else sed -i "14 i CheckChangeLog ENABLED" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_Update_Check " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 15 ]
       then echo "FW_Update_Check TBD" >> "$CONFIG_FILE"
       else sed -i "15 i FW_Update_Check TBD" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^Allow_Updates_OverVPN " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 16 ]
       then echo "Allow_Updates_OverVPN DISABLED" >> "$CONFIG_FILE"
       else sed -i "16 i Allow_Updates_OverVPN DISABLED" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^FW_Allow_Beta_Production_Up " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 17 ]
       then echo "FW_Allow_Beta_Production_Up ENABLED" >> "$CONFIG_FILE"
       else sed -i "17 i FW_Allow_Beta_Production_Up ENABLED" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^Allow_Script_Auto_Update " "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 18 ]
       then echo "Allow_Script_Auto_Update DISABLED" >> "$CONFIG_FILE"
       else sed -i "18 i Allow_Script_Auto_Update DISABLED" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   if ! grep -q "^Script_Update_Cron_Job_SchedDays=" "$CONFIG_FILE"
   then
       if [ "$(wc -l < "$CONFIG_FILE")" -lt 19 ]
       then echo "Script_Update_Cron_Job_SchedDays=\"${SW_Update_CRON_DefaultSchedDays}\"" >> "$CONFIG_FILE"
       else sed -i "19 i Script_Update_Cron_Job_SchedDays=\"${SW_Update_CRON_DefaultSchedDays}\"" "$CONFIG_FILE"
       fi
       retCode=1
   fi
   dos2unix "$CONFIG_FILE"
   chmod 664 "$CONFIG_FILE"

   return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2025-Apr-07] ##
##-------------------------------------##
_InitCustomUserSettings_()
{
   FW_UpdateCronJobSchedule="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
   ScriptAutoUpdateSetting="$(Get_Custom_Setting Allow_Script_Auto_Update)"
   ScriptUpdateCronSchedDays="$(Get_Custom_Setting Script_Update_Cron_Job_SchedDays)"

   FW_UpdatePostponementDays="$(Get_Custom_Setting FW_New_Update_Postponement_Days)"
   FW_UpdateExpectedRunDate="$(Get_Custom_Setting FW_New_Update_Expected_Run_Date)"

   # Load the notification preferences shared by both email sources #
   _LoadEMailPreferences_

   _SetUp_FW_UpdateZIP_DirectoryPaths_
   _SetUp_FW_UpdateLOG_DirectoryPaths_
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-27] ##
##---------------------------------------##
_LoadEMailPreferences_()
{
   # F/W Update Email Notifications #
   sendEMailFormaType="$(Get_Custom_Setting FW_New_Update_EMail_FormatType)"
   sendEMailNotificationsFlag="$(Get_Custom_Setting FW_New_Update_EMail_Notification)"

   # Secondary Email Address #
   sendEMail_CC_Name="$(Get_Custom_Setting FW_New_Update_EMail_CC_Name)"
   sendEMail_CC_Address="$(Get_Custom_Setting FW_New_Update_EMail_CC_Address)"

   # Use plain text unless the saved format is HTML #
   if [ "$sendEMailFormaType" = "HTML" ]
   then
       isEMailFormatHTML=true
   else
       isEMailFormatHTML=false
       sendEMailFormaType="Plain Text"
   fi
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_EncodeCredentials_()
{
   # Use the same username and password format as the router login #
   printf '%s:%s' "$1" "$2" | openssl base64 -A
}

##----------------------------------------##
## Modified by Martinski W. [2025-Sep-25] ##
##----------------------------------------##
Get_Custom_Setting()
{
    if [ $# -eq 0 ] || [ -z "$1" ]; then echo "**ERROR**"; return 1; fi
    [ ! -d "$SETTINGS_DIR" ] && mkdir -m 755 -p "$SETTINGS_DIR"

    local setting_value=""  setting_type="$1"  default_value="TBD"
    [ $# -gt 1 ] && default_value="$2"

    if [ -s "$CONFIG_FILE" ]
    then
        case "$setting_type" in
            email_smtp_profile)
                # Read all SMTP fields from the same copy of the settings file #
                awk '
                /^(email_smtp_|email_credentials_base64)/ {
                    key = $1

                    # Reject duplicate keys and missing field separators #
                    if (key in value || !sub(/^[^ ]+ +/, "")) {
                        exit 1
                    }

                    if (key !~ /^email_smtp_(host|port|protocol|router|from|to)$/ &&
                        key !~ /^email_smtp_(from|to)_name$/ &&
                        key != "email_credentials_base64") {
                        exit 1
                    }

                    # Sender and recipient names must be enclosed in quotes #
                    if (key ~ /_name$/ && !(sub(/^"/, "") && sub(/"$/, ""))) {
                        exit 1
                    }

                    value[key] = $0
                    found++
                }

                END {
                    # Keep the field order expected by _ReadNativeEMailConfig_ #
                    if (found) {
                        print value["email_smtp_host"],
                              value["email_smtp_port"],
                              value["email_smtp_protocol"],
                              value["email_smtp_from"],
                              value["email_smtp_from_name"],
                              value["email_smtp_to"],
                              value["email_smtp_to_name"],
                              value["email_smtp_router"],
                              value["email_credentials_base64"]
                    }
                }' OFS='\n' "$CONFIG_FILE"
                return $?
                ;;
            "ROGBuild" | "TUFBuild" | \
            "credentials_base64" | \
            "CheckChangeLog" | \
            "FW_Update_Check" | \
            "Allow_Updates_OverVPN" | \
            "FW_Allow_Beta_Production_Up" | \
            "FW_Auto_Backupmon" | \
            "Allow_Script_Auto_Update" | \
            "FW_New_Update_EMail_Notification" | \
            "FW_New_Update_Notification_Date" | \
            "FW_New_Update_Notification_Vers")
                setting_value="$(grep -E "^$setting_type .+" "$CONFIG_FILE" | awk -F' ' '{print $2}')"
                ;;
            "FW_New_Update_ZIP_Directory_Path" | \
            "FW_New_Update_LOG_Directory_Path" | \
            "FW_New_Update_LOG_Preferred_Path")
                # Reject missing or duplicate path settings #
                setting_value="$(awk -v key="$setting_type" '
                    index($0, key "=") == 1 { value=substr($0, length(key)+2); count++ }
                    END { if (count == 1) print value }
                ' "$CONFIG_FILE")" || setting_value=""
                case "$setting_value" in
                    \"*\") setting_value="${setting_value#\"}"; setting_value="${setting_value%\"}" ;;
                    \'*\') setting_value="${setting_value#\'}"; setting_value="${setting_value%\'}" ;;
                esac
                _IsValidFWDirectoryPath_ "$setting_value" || setting_value=""
                ;;
            "FW_New_Update_Postponement_Days"  | \
            "FW_New_Update_Changelog_Approval" | \
            "FW_New_Update_Expected_Run_Date"  | \
            "FW_New_Update_Cron_Job_Schedule"  | \
            "Script_Update_Cron_Job_SchedDays" | \
            "FW_New_Update_EMail_FormatType" | \
            "FW_New_Update_EMail_CC_Name" | \
            "FW_New_Update_EMail_CC_Address")
                grep -q "^${setting_type}=" "$CONFIG_FILE" && \
                setting_value="$(grep -E "^${setting_type}=.+" "$CONFIG_FILE" | cut -f2- -d'=' | sed "s/['\"]//g")"
                ;;
            *)
                setting_value="**ERROR**"
                ;;
        esac
        if [ -z "$setting_value" ]
        then echo "$default_value"
        else printf '%s\n' "$setting_value"
        fi
    else
        echo "$default_value"
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2026-Sep-25] ##
##----------------------------------------##
Update_Custom_Settings()
{
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ] ; then return 1 ; fi

    local fixedVal  oldVal=""
    local setting_type="$1"  setting_value="$2"

    # Check if the directory exists, and if not, create it #
    [ ! -d "$SETTINGS_DIR" ] && mkdir -m 755 -p "$SETTINGS_DIR"

    case "$setting_type" in
        email_smtp_profile)
            local stageDir="${CONFIG_FILE}.smtp.$$"
            local result=1

            # Lock the settings file while replacing the entire SMTP profile #
            if ! _AcquireLock_ cliFileLock
            then
                return 1
            fi

            # Keep the temporary copy on the same filesystem for the final rename #
            if [ -s "$CONFIG_FILE" ] && mkdir -m 700 "$stageDir"
            then
                local stagedFile="$stageDir/settings"

                # Preserve file permissions and remove the previous SMTP fields #
                if cp -p "$CONFIG_FILE" "$stagedFile" && \
                   sed '/^email_smtp_/d; /^email_credentials_base64/d' \
                       "$CONFIG_FILE" > "$stagedFile"
                then
                    # Skip the new fields when removing the profile #
                    if [ "$setting_value" = remove ] || \
                       printf '%s\n' "$setting_value" >> "$stagedFile"
                    then
                        if mv -f "$stagedFile" "$CONFIG_FILE"
                        then
                            result=0
                        fi
                    fi
                fi

                # Clean up only the directory created by this invocation #
                rm -rf "$stageDir"
            fi

            _ReleaseLock_ cliFileLock
            return "$result"
            ;;
        "ROGBuild" | "TUFBuild" | \
        "credentials_base64" | \
        "CheckChangeLog" | \
        "FW_Update_Check" | \
        "Allow_Updates_OverVPN" | \
        "FW_Allow_Beta_Production_Up" | \
        "FW_Auto_Backupmon" | \
        "Allow_Script_Auto_Update" | \
        "FW_New_Update_EMail_Notification" | \
        "FW_New_Update_Notification_Date" | \
        "FW_New_Update_Notification_Vers")
            if [ -s "$CONFIG_FILE" ]
            then
                if [ "$(grep -c "^$setting_type " "$CONFIG_FILE")" -gt 0 ]
                then
                    if [ "$setting_value" != "$(grep -E "^$setting_type .+" "$CONFIG_FILE" | cut -f2 -d' ')" ]
                    then
                        fixedVal="$(_EscapeChars_ "$setting_value")"
                        sed -i "s/^${setting_type}.*/$setting_type $fixedVal/" "$CONFIG_FILE"
                    fi
                else
                    echo "$setting_type $setting_value" >> "$CONFIG_FILE"
                fi
            else
                echo "$setting_type $setting_value" > "$CONFIG_FILE"
            fi
            ;;
        "FW_New_Update_ZIP_Directory_Path" | \
        "FW_New_Update_LOG_Directory_Path" | \
        "FW_New_Update_LOG_Preferred_Path")
            _IsValidFWDirectoryPath_ "$setting_value" || return 1
            if [ -f "$CONFIG_FILE" ]
            then
                oldVal="$(Get_Custom_Setting "$setting_type" "")"
                if [ "$oldVal" != "$setting_value" ]
                then
                    # Replace the first entry and discard duplicate keys #
                    local tempConfigFile="${CONFIG_FILE}.$$.TEMP"
                    if ! cp -p "$CONFIG_FILE" "$tempConfigFile" || \
                       ! awk -v key="$setting_type" -v val="'${setting_value}'" '
                        index($0, key "=") == 1 {
                            if (!found++) print key "=" val
                            next
                        }
                        { print }
                        END { if (!found) print key "=" val }
                    ' "$CONFIG_FILE" > "$tempConfigFile" || \
                       ! mv -f "$tempConfigFile" "$CONFIG_FILE"
                    then
                        rm -f "$tempConfigFile"
                        return 1
                    fi
                fi
            else
                printf "%s='%s'\n" "$setting_type" "$setting_value" > "$CONFIG_FILE" || return 1
            fi
            if [ "$setting_type" = "FW_New_Update_ZIP_Directory_Path" ]
            then
                _SetUp_FW_UpdateZIP_DirectoryPaths_ "$setting_value"
            elif [ "$setting_type" = "FW_New_Update_LOG_Directory_Path" ]
            then
                _SetUp_FW_UpdateLOG_DirectoryPaths_ "$setting_value"
            fi
            ;;
        "FW_New_Update_Postponement_Days"  | \
        "FW_New_Update_Changelog_Approval" | \
        "FW_New_Update_Expected_Run_Date"  | \
        "FW_New_Update_Cron_Job_Schedule"  | \
        "Script_Update_Cron_Job_SchedDays" | \
        "FW_New_Update_EMail_FormatType" | \
        "FW_New_Update_EMail_CC_Name" | \
        "FW_New_Update_EMail_CC_Address")
            if [ -s "$CONFIG_FILE" ]
            then
                if grep -qE "^${setting_type}=.*" "$CONFIG_FILE"
                then
                    oldVal="$(grep -E "^${setting_type}=.+" "$CONFIG_FILE" | cut -f2- -d'=' | sed "s/['\"]//g")"
                    if [ -z "$oldVal" ] || [ "$oldVal" != "$setting_value" ]
                    then
                        fixedVal="$(_EscapeChars_ "$setting_value")"
                        sed -i "s/${setting_type}=.*/${setting_type}='${fixedVal}'/" "$CONFIG_FILE"
                    fi
                else
                    echo "$setting_type='${setting_value}'" >> "$CONFIG_FILE"
                fi
            else
                echo "$setting_type='${setting_value}'" > "$CONFIG_FILE"
            fi
            if [ "$setting_type" = "FW_New_Update_Postponement_Days" ]
            then
                FW_UpdatePostponementDays="$setting_value"
            #
            elif [ "$setting_type" = "FW_New_Update_Expected_Run_Date" ]
            then
                FW_UpdateExpectedRunDate="$setting_value"
            #
            elif [ "$setting_type" = "FW_New_Update_EMail_FormatType" ]
            then
                sendEMailFormaType="$setting_value"
                [ "$sendEMailFormaType" = "HTML" ] && \
                isEMailFormatHTML=true || isEMailFormatHTML=false
            #
            elif [ "$setting_type" = "FW_New_Update_EMail_CC_Name" ]
            then
                sendEMail_CC_Name="$setting_value"
            #
            elif [ "$setting_type" = "FW_New_Update_EMail_CC_Address" ]
            then
                sendEMail_CC_Address="$setting_value"
            #
            elif [ "$setting_type" = "FW_New_Update_Cron_Job_Schedule" ]
            then
                FW_UpdateCronJobSchedule="$setting_value"
                _WebUI_AutoScriptUpdateCronSchedule_
                _WebUI_AutoFWUpdateCheckCronSchedule_
            #
            elif [ "$setting_type" = "Script_Update_Cron_Job_SchedDays" ]
            then
                ScriptUpdateCronSchedDays="$setting_value"
                _WebUI_AutoScriptUpdateCronSchedule_
            fi
            ;;
        *)
            # Generic handling for arbitrary settings #
            if grep -qE "^${setting_type}=.*" "$CONFIG_FILE"
            then
                oldVal="$(grep -E "^${setting_type}=.+" "$CONFIG_FILE" | cut -f2- -d'=' | sed "s/['\"]//g")"
                if [ -z "$oldVal" ] || [ "$oldVal" != "$setting_value" ]
                then
                    fixedVal="$(_EscapeChars_ "$setting_value")"
                    sed -i "s/^${setting_type}=.*/${setting_type}='${fixedVal}'/" "$CONFIG_FILE"
                fi
            else
                echo "${setting_type}='${setting_value}'" >> "$CONFIG_FILE"
            fi
            ;;
    esac
    return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Jun-04] ##
##----------------------------------------##
Delete_Custom_Settings()
{
    if [ $# -lt 1 ] || [ -z "$1" ] || [ ! -f "$CONFIG_FILE" ]
    then return 1 ; fi

    local setting_type="$1"
    sed -i "/^${setting_type}[ =]/d" "$CONFIG_FILE"
    return $?
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Dec-21] ##
##------------------------------------------##
_GetAllNodeSettings_()
{
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
    then echo "**ERROR**" ; return 1; fi

    ## Node Setting KEY="Node_{MACaddress}_{keySuffix}" ##
    local fullKeyName="Node_${1}_${2}"
    local setting_value="TBD"  matched_lines

    # Ensure the settings directory exists #
    [ ! -d "$SETTINGS_DIR" ] && mkdir -m 755 -p "$SETTINGS_DIR"

    if [ -f "$CONFIG_FILE" ]
    then
        matched_lines="$(grep -E "^${fullKeyName}=.*" "$CONFIG_FILE")"
        if [ -n "$matched_lines" ]
        then
            # Accept both generations of node settings. Strip only paired quotes.
            setting_value="$(echo "$matched_lines" | head -n 1 | cut -f2- -d'=')"
            case "$setting_value" in
                \'*\'|\"*\")
                    setting_value="${setting_value#?}"
                    setting_value="${setting_value%?}"
                    ;;
            esac
        fi
    fi
    echo "$setting_value"
}

##-------------------------------------##
## Added by Martinski W. [2025-Feb-23] ##
##-------------------------------------##
extCheckRETvarID=0x00
extCheckZIPdirID=0x01
extCheckLOGdirID=0x02
extCheckALLvarID=0x0F
extCheckZIPdirOK=true
extCheckLOGdirOK=true
extCheckRETvarOK=true
extCheckZIPdirMG="OK"
extCheckLOGdirMG="OK"
extCheckRETvarMG="OK"

##-------------------------------------##
## Added by Martinski W. [2025-Feb-25] ##
##-------------------------------------##
_WebUI_FW_UpdateZIPDirPathDefault_()
{
   local defltDirPath="/home/root"
   if [ -n "$USBMountPoint" ] && \
      _ValidateUSBMountPoint_ "$FW_ZIP_BASE_DIR"
   then defltDirPath="$FW_ZIP_BASE_DIR" ; fi
   _WriteVarDefToHelperJSFile_ "defaultFWUpdateZIPdirPath" "$defltDirPath"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-25] ##
##----------------------------------------##
_InitHelperJSFile_()
{
   ! "$mountWebGUI_OK" && return 0

   [ ! -s "$HELPER_JSFILE" ] && \
   {
     echo "var externalCheckID = 0x00;"
     echo "var externalCheckOK = true;"
     echo "var externalCheckMsg = '';"
   } > "$HELPER_JSFILE"

   _WebUI_FW_UpdateZIPDirPathDefault_

   # Publish email availability for the current profile. #
   _RefreshEMailConfig_

   _WebUI_AutoScriptUpdateCronSchedule_
   _WebUI_AutoFWUpdateCheckCronSchedule_
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-25] ##
##----------------------------------------##
_UpdateHelperJSFile_()
{
   if [ $# -lt 2 ] || \
      [ -z "$1" ] || [ -z "$2" ] || \
      ! "$mountWebGUI_OK"
   then return 1; fi

   local extCheckMsg=""
   if [ $# -gt 2 ] && [ -n "$3" ]
   then extCheckMsg="$3" ; fi

   if [ "$(($1 & extCheckZIPdirID))" -gt 0 ]
   then
       extCheckZIPdirOK="$2"
       extCheckZIPdirMG="$extCheckMsg"
   fi
   if [ "$(($1 & extCheckLOGdirID))" -gt 0 ]
   then
       extCheckLOGdirOK="$2"
       extCheckLOGdirMG="$extCheckMsg"
   fi

   if [ "$1" = "$extCheckALLvarID" ] || \
      [ "$extCheckZIPdirOK" = "$extCheckLOGdirOK" ]
   then
       extCheckRETvarOK="$extCheckZIPdirOK"
       extCheckRETvarID="$((extCheckZIPdirID | extCheckLOGdirID))"
       if "$extCheckZIPdirOK"
       then
           extCheckRETvarMG="$extCheckZIPdirMG"
       else
           extCheckRETvarMG="${extCheckZIPdirMG}\n\n${extCheckLOGdirMG}"
       fi
   elif ! "$extCheckZIPdirOK"
   then
       extCheckRETvarOK="$extCheckZIPdirOK"
       extCheckRETvarID="$extCheckZIPdirID"
       extCheckRETvarMG="$extCheckZIPdirMG"
   elif ! "$extCheckLOGdirOK"
   then
       extCheckRETvarOK="$extCheckLOGdirOK"
       extCheckRETvarID="$extCheckLOGdirID"
       extCheckRETvarMG="$extCheckLOGdirMG"
   fi

   {
     echo "var externalCheckID = ${extCheckRETvarID};"
     echo "var externalCheckOK = ${extCheckRETvarOK};"
     echo "var externalCheckMsg = '${extCheckRETvarMG}';"
   } > "$HELPER_JSFILE"

   _WebUI_FW_UpdateZIPDirPathDefault_

   # Publish email availability for the current profile. #
   _RefreshEMailConfig_

   _WebUI_AutoScriptUpdateCronSchedule_
   _WebUI_AutoFWUpdateCheckCronSchedule_
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-23] ##
##----------------------------------------##
_Validate_FW_UpdateLOG_DirectoryPath_()
{
   if [ $# -eq 0 ] || ! _IsValidFWDirectoryPath_ "$1" ; then return 1 ; fi

   local updateHelperJS=false
   if [ $# -eq 2 ] && [ "$2" = "true" ]
   then updateHelperJS=true ; fi

   if [ ! -d "$1" ]
   then
       if "$updateHelperJS"
       then
           checkErrorMsg="The directory path for F/W update log files is NOT found:\n[$1]"
           _UpdateHelperJSFile_ "$extCheckLOGdirID" "false" "$checkErrorMsg"
       fi
       Say "${REDct}**ERROR**${NOct}: Directory path [${REDct}${1}${NOct}] for F/W update log files is NOT found."
       _WaitForEnterKey_
       return 1
   fi

   if [ "$1" = "$FW_LOG_DIR" ] || [ "$1" = "$FW_LOG_BASE_DIR" ]
   then
       _UpdateHelperJSFile_ "$extCheckLOGdirID" "true"
       return 0
   fi

   local newFullDirPath=""  newBaseDirPath="$1"

   if echo "$newBaseDirPath" | grep -qE "/${FW_LOG_SUBDIR}$"
   then newFullDirPath="$newBaseDirPath"
   else newFullDirPath="${newBaseDirPath}/$FW_LOG_SUBDIR"
   fi
   mkdir -p -m 755 "$newFullDirPath" 2>/dev/null
   if [ ! -d "$newFullDirPath" ]
   then
       if "$updateHelperJS"
       then
           checkErrorMsg="The directory path for F/W update log files cannot be created:\n[$newFullDirPath]"
           _UpdateHelperJSFile_ "$extCheckLOGdirID" "false" "$checkErrorMsg"
       fi
       Say "${REDct}**ERROR**${NOct}: Could NOT create directory path [${REDct}${newFullDirPath}${NOct}] for F/W update log files."
       _WaitForEnterKey_
       return 1
   fi
   # Move any existing log files to new directory #
   mv -f "${FW_LOG_DIR}"/*.log "$newFullDirPath" 2>/dev/null
   # Remove now the obsolete directory path #
   rm -fr "${FW_LOG_DIR:?}"
   # Update the log directory paths after validation #
   Update_Custom_Settings FW_New_Update_LOG_Directory_Path "$newBaseDirPath"
   Update_Custom_Settings FW_New_Update_LOG_Preferred_Path "$newBaseDirPath"
   _UpdateHelperJSFile_ "$extCheckLOGdirID" "true"
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-23] ##
##----------------------------------------##
_Set_FW_UpdateLOG_DirectoryPath_()
{
   local newLOG_BaseDirPath="$FW_LOG_BASE_DIR"

   while true
   do
      printf "\nEnter the directory path where the subdirectory [${GRNct}${FW_LOG_SUBDIR}${NOct}] will be located.\n"
      printf "[${theLGExitStr}]\n"
      printf "[Current Base Path: ${GRNct}${FW_LOG_BASE_DIR}${NOct}]:  "
      read -r userInput

      if [ -z "$userInput" ] ; then break ; fi
      if echo "$userInput" | grep -qE "^(e|exit|Exit)$" ; then return 1 ; fi

      if echo "$userInput" | grep -q '/$'
      then userInput="${userInput%/*}" ; fi

      if echo "$userInput" | grep -q '//'   || \
         echo "$userInput" | grep -q '/$'   || \
         ! echo "$userInput" | grep -q '^/' || \
         [ "${#userInput}" -lt 4 ]          || \
         [ "$(echo "$userInput" | awk -F '/' '{print NF-1}')" -lt 2 ]
      then
          printf "\n${REDct}INVALID input.${NOct}\n"
          _WaitForEnterKey_
          clear
          continue
      fi

      if [ -d "$userInput" ]
      then newLOG_BaseDirPath="$userInput" ; break ; fi

      rootDir="${userInput%/*}"
      if [ ! -d "$rootDir" ]
      then
          printf "\n${REDct}**ERROR**${NOct}: Root directory path [${REDct}${rootDir}${NOct}] does NOT exist.\n\n"
          printf "\n${REDct}INVALID input.${NOct}\n"
          _WaitForEnterKey_
          clear
          continue
      fi

      printf "The directory path '${REDct}${userInput}${NOct}' does NOT exist.\n\n"
      if ! _WaitForYESorNO_ "Do you want to create it now"
      then
          printf "Directory was ${REDct}NOT${NOct} created.\n\n"
      else
          mkdir -m 755 "$userInput" 2>/dev/null
          if [ -d "$userInput" ]
          then newLOG_BaseDirPath="$userInput" ; break
          else printf "\n${REDct}**ERROR**${NOct}: Could NOT create directory [${REDct}${userInput}${NOct}].\n\n"
          fi
      fi
   done

   if [ -d "$newLOG_BaseDirPath" ]
   then
       if ! _Validate_FW_UpdateLOG_DirectoryPath_ "$newLOG_BaseDirPath"
       then return 1
       fi
       echo "The directory path for the log files was updated successfully."
       _WaitForEnterKey_ "$logsMenuReturnPromptStr"
   fi
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-23] ##
##----------------------------------------##
_Validate_FW_UpdateZIP_DirectoryPath_()
{
   if [ $# -eq 0 ] || ! _IsValidFWDirectoryPath_ "$1" ; then return 1 ; fi

   local updateHelperJS=false
   if [ $# -eq 2 ] && [ "$2" = "true" ]
   then updateHelperJS=true ; fi

   if [ ! -d "$1" ]
   then
       if "$updateHelperJS"
       then
           checkErrorMsg="The directory path for F/W update files is NOT found:\n[$1]"
           _UpdateHelperJSFile_ "$extCheckZIPdirID" "false" "$checkErrorMsg"
       fi
       Say "${REDct}**ERROR**${NOct}: Directory path [${REDct}${1}${NOct}] for F/W update files is NOT found."
       _WaitForEnterKey_
       return 1
   fi

   if [ "$1" = "$FW_ZIP_DIR" ] || [ "$1" = "$FW_ZIP_BASE_DIR" ]
   then
       _UpdateHelperJSFile_ "$extCheckZIPdirID" "true"
       return 0
   fi

   local newFullDirPath=""  newBaseDirPath="$1"

   if echo "$newBaseDirPath" | grep -qE "/${FW_ZIP_SUBDIR}$"
   then newFullDirPath="$newBaseDirPath"
   else newFullDirPath="${newBaseDirPath}/$FW_ZIP_SUBDIR"
   fi
   mkdir -p -m 755 "$newFullDirPath" 2>/dev/null
   if [ ! -d "$newFullDirPath" ]
   then
       if "$updateHelperJS"
       then
           checkErrorMsg="The directory path for F/W update files cannot be created:\n[$newFullDirPath]"
           _UpdateHelperJSFile_ "$extCheckZIPdirID" "false" "$checkErrorMsg"
       fi
       Say "${REDct}**ERROR**${NOct}: Could NOT create directory path [${REDct}${newFullDirPath}${NOct}] for F/W update files."
       _WaitForEnterKey_
       return 1
   fi
   # Remove now the obsolete directory path #
   rm -fr "${FW_ZIP_DIR:?}"
   rm -f "${newFullDirPath}"/*.zip  "${newFullDirPath}"/*.sha256
   Update_Custom_Settings FW_New_Update_ZIP_Directory_Path "$newBaseDirPath"
   _UpdateHelperJSFile_ "$extCheckZIPdirID" "true"
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-23] ##
##----------------------------------------##
_Set_FW_UpdateZIP_DirectoryPath_()
{
   local newZIP_BaseDirPath="$FW_ZIP_BASE_DIR"

   while true
   do
      printf "\nEnter the directory path where the update subdirectory [${GRNct}${FW_ZIP_SUBDIR}${NOct}] will be located.\n" 
      if [ -n "$USBMountPoint" ] && _ValidateUSBMountPoint_ "$FW_ZIP_BASE_DIR"
      then
          printf "Default directory for USB-attached drive: [${GRNct}${FW_ZIP_BASE_DIR}${NOct}]\n"
      else
          printf "Default directory for 'Local' storage is: [${GRNct}/home/root${NOct}]\n"
      fi
      printf "\n[${theADExitStr}]\n"
      printf "[Current Base Path: ${GRNct}${FW_ZIP_BASE_DIR}${NOct}]:  "
      read -r userInput

      if [ -z "$userInput" ] ; then break ; fi
      if echo "$userInput" | grep -qE "^(e|E|exit|Exit)$" ; then return 1 ; fi

      if echo "$userInput" | grep -q '/$'
      then userInput="${userInput%/*}" ; fi

      if echo "$userInput" | grep -q '//'   || \
         echo "$userInput" | grep -q '/$'   || \
         ! echo "$userInput" | grep -q '^/' || \
         [ "${#userInput}" -lt 4 ]          || \
         [ "$(echo "$userInput" | awk -F '/' '{print NF-1}')" -lt 2 ]
      then
          printf "\n${REDct}INVALID input.${NOct}\n"
          _WaitForEnterKey_
          clear
          continue
      fi

      if [ -d "$userInput" ]
      then newZIP_BaseDirPath="$userInput" ; break ; fi

      rootDir="${userInput%/*}"
      if [ ! -d "$rootDir" ]
      then
          printf "\n${REDct}**ERROR**${NOct}: Root directory path [${REDct}${rootDir}${NOct}] does NOT exist.\n\n"
          printf "\n${REDct}INVALID input.${NOct}\n"
          _WaitForEnterKey_
          clear
          continue
      fi

      printf "The directory path '${REDct}${userInput}${NOct}' does NOT exist.\n\n"
      if ! _WaitForYESorNO_ "Do you want to create it now"
      then
          printf "Directory was ${REDct}NOT${NOct} created.\n\n"
      else
          mkdir -m 755 "$userInput" 2>/dev/null
          if [ -d "$userInput" ]
          then newZIP_BaseDirPath="$userInput" ; break
          else printf "\n${REDct}**ERROR**${NOct}: Could NOT create directory [${REDct}${userInput}${NOct}].\n\n"
          fi
      fi
   done

   if [ -d "$newZIP_BaseDirPath" ]
   then
       if ! _Validate_FW_UpdateZIP_DirectoryPath_ "$newZIP_BaseDirPath"
       then return 1
       fi
       if "$isGNUtonFW"
       then
           echo "The directory path for the F/W update file was updated successfully." 
       else
           echo "The directory path for the F/W ZIP file was updated successfully."
       fi
       keepWfile=0
       _WaitForEnterKey_ "$advnMenuReturnPromptStr"
   fi
   return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Jan-27] ##
##------------------------------------------##
# NOTE:
# Depending on available RAM & storage capacity of the
# target router, it may be required to have USB-attached
# storage for the ZIP file so that it can be downloaded
# in a separate directory from the firmware bin file.
#-----------------------------------------------------------
readonly FW_LOG_SUBDIR="${ScriptDirNameD}/logs"
readonly FW_BIN_SUBDIR="${ScriptDirNameD}/$FW_FileName"
readonly FW_ZIP_SUBDIR="${ScriptDirNameD}/$FW_FileName"

FW_BIN_BASE_DIR="/home/root"
FW_BIN_DIR="${FW_BIN_BASE_DIR}/$FW_BIN_SUBDIR"

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-15] ##
##----------------------------------------##
_SetUp_FW_UpdateZIP_DirectoryPaths_
_SetUp_FW_UpdateLOG_DirectoryPaths_

##----------------------------------------##
## Modified by Martinski W. [2023-Nov-24] ##
##----------------------------------------##
# The built-in F/W hook script file to be used for
# setting up persistent jobs to run after a reboot.
readonly hookScriptFName="services-start"
readonly hookScriptFPath="${SCRIPTS_PATH}/$hookScriptFName"
readonly hookScriptTagStr="#Added by $ScriptFNameTag#"

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-07] ##
##----------------------------------------##
# F/W Update Email Notifications #
isEMailFormatHTML=true
isEMailConfigReady=false
emailConfigSource=""

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-07] ##
##----------------------------------------##
# Define the CRON job command to execute #
readonly SCRIPT_UP_CRON_JOB_RUN="sh $ScriptFilePath checkupdates"
readonly SCRIPT_UP_CRON_JOB_TAG="${ScriptFNameTag}_ScriptUpdate"
readonly DAILY_SCRIPT_UPDATE_CHECK_JOB="$ScriptFilePath scriptAUCronJob &"
readonly DAILY_SCRIPT_UPDATE_CHECK_HOOK="[ -x $ScriptFilePath ] && $DAILY_SCRIPT_UPDATE_CHECK_JOB $hookScriptTagStr"

# Define the CRON job command to execute #
readonly CRON_JOB_RUN="sh $ScriptFilePath run_now"
readonly CRON_JOB_TAG_OLD="$ScriptFNameTag"
readonly CRON_JOB_TAG="${ScriptFNameTag}_FWUpdate"
readonly CRON_SCRIPT_JOB="$ScriptFilePath addCronJob &"
readonly CRON_SCRIPT_HOOK="[ -x $ScriptFilePath ] && $CRON_SCRIPT_JOB $hookScriptTagStr"

# Define post-reboot run job command to execute #
readonly POST_REBOOT_SCRIPT_JOB="$ScriptFilePath postRebootRun &"
readonly POST_REBOOT_SCRIPT_HOOK="[ -x $ScriptFilePath ] && $POST_REBOOT_SCRIPT_JOB $hookScriptTagStr"

# Define post-update email notification job command to execute #
readonly POST_UPDATE_EMAIL_SCRIPT_JOB="$ScriptFilePath postUpdateEmail &"
readonly POST_UPDATE_EMAIL_SCRIPT_HOOK="[ -x $ScriptFilePath ] && $POST_UPDATE_EMAIL_SCRIPT_JOB $hookScriptTagStr"

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Dec-20] ##
##------------------------------------------##
_CleanUpOldLogFiles_()
{
    _IsValidFWDirectoryPath_ "$FW_LOG_DIR" || return 1
    [ "$FW_LOG_DIR" = "${FW_LOG_BASE_DIR}/$FW_LOG_SUBDIR" ] || return 1
    [ ! -d "$FW_LOG_DIR" ] && return 0
    [ ! -L "$FW_LOG_DIR" ] && [ ! -L "${FW_LOG_DIR%/*}" ] || return 1

    local retCode=0  logFile  topLogFile=""  oldLogFile

    # Find the most recent regular log file #
    for logFile in "$FW_LOG_DIR"/"${MODEL_ID}"_FW_Update_*.log
    do
        [ -f "$logFile" ] && [ ! -L "$logFile" ] || continue
        if [ -z "$topLogFile" ] || [ "$logFile" -nt "$topLogFile" ]
        then topLogFile="$logFile" ; fi
    done
    [ -z "$topLogFile" ] && return 0

    # Delete regular logs older than 30 days, keeping the most recent #
    for logFile in "$FW_LOG_DIR"/"${MODEL_ID}"_FW_Update_*.log
    do
        [ "$logFile" != "$topLogFile" ] && \
        [ -f "$logFile" ] && [ ! -L "$logFile" ] || continue
        if ! oldLogFile="$(/usr/bin/find "$logFile" -mtime +30 -print)"
        then retCode=1
        elif [ -n "$oldLogFile" ]
        then rm -f "$logFile" || retCode=1
        fi
    done
    return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2024-Jan-27] ##
##----------------------------------------##
#-------------------------------------------------------------------------------------------
# This code is in case the user-selected USB mount point isn't available anymore.
# If the USB drive is selected as the log location but it goes offline for some reason,
# any call to the "Say" function creates a new '/tmp/mnt/XXXX' directory.
# In such a case where the USB drive is unmounted, we need to change the log directory
# back to a local directory. First if-statement executes first and updates to local 'jffs'
# directory if no USB drives are found. If ANY DefaultUSBMountPoint found, then move the
# log files from their local jffs location to the default mount location.
# We don't know the user selected yet because it's local at this time and was changed
# by the else statement. Remove the old log directory location from jffs, and update the
# settings file again to the new default again. This creates a semi-permanent switch which
# can reset back to default if the user-selected mount points aren't valid anymore.
#-------------------------------------------------------------------------------------------
UserSelectedLogPath="$(Get_Custom_Setting FW_New_Update_LOG_Directory_Path)"
if [ ! -d "$UserSelectedLogPath" ] || [ ! -r "$UserSelectedLogPath" ]; then
    Update_Custom_Settings FW_New_Update_LOG_Directory_Path "$ADDONS_PATH"
fi

UserPreferredLogPath="$(Get_Custom_Setting FW_New_Update_LOG_Preferred_Path)"
if ! _IsValidFWDirectoryPath_ "$UserPreferredLogPath"
then
   UserPreferredLogPath="$FW_LOG_BASE_DIR"
   Update_Custom_Settings FW_New_Update_LOG_Preferred_Path "$UserPreferredLogPath"
fi
if echo "$UserPreferredLogPath" | grep -qE "^(/tmp/mnt/|/tmp/opt/|/opt/)" && \
   _ValidateUSBMountPoint_ "$UserPreferredLogPath" && \
   [ "$UserPreferredLogPath" != "$FW_LOG_BASE_DIR" ]
then
   mv -f "${FW_LOG_DIR}"/*.log "${UserPreferredLogPath}/$FW_LOG_SUBDIR" 2>/dev/null
   rm -fr "${FW_LOG_DIR:?}"
   Update_Custom_Settings FW_New_Update_LOG_Directory_Path "$UserPreferredLogPath"
fi

##-------------------------------------##
## Added by Martinski W. [2025-Feb-12] ##
##-------------------------------------##
_Check_WebGUI_Page_Exists_()
{
   local webPageStr  webPageFile  theWebPage

   if [ ! -f "$TEMP_MENU_TREE" ]
   then echo "NONE" ; return 1 ; fi

   theWebPage="NONE"
   webPageStr="$(grep -E -m1 "^$webPageLineRegExp" "$TEMP_MENU_TREE")"
   if [ -n "$webPageStr" ]
   then
       webPageFile="$(echo "$webPageStr" | grep -owE "$webPageFileRegExp" | head -n1)"
       if [ -n "$webPageFile" ] && [ -s "${SHARED_WEB_DIR}/$webPageFile" ]
       then theWebPage="$webPageFile" ; fi
   fi
   echo "$theWebPage"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-12] ##
##----------------------------------------##
_GetWebUIPage_()
{
   local webPageFile  webPagePath  webPageTemp

   webPageFile="$(_Check_WebGUI_Page_Exists_)"

   for index in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
   do
       webPageTemp="user${index}.asp"
       webPagePath="${SHARED_WEB_DIR}/$webPageTemp"

       if [ -s "$webPagePath" ] && \
          [ "$(md5sum < "$1")" = "$(md5sum < "$webPagePath")" ]
       then
           webPageFile="$webPageTemp"
           break
       elif [ "$webPageFile" = "NONE" ] && [ ! -s "$webPagePath" ]
       then
           webPageFile="$webPageTemp"
       fi
   done
   echo "$webPageFile"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-11] ##
##----------------------------------------##
_Mount_WebUI_()
{
   if [ ! -f "$SCRIPT_WEB_ASP_PATH" ]
   then
       Say "${CRITct}**ERROR**${NOct}: The WebUI page file for $SCRIPT_NAME is NOT found."
       return 1
   fi
   local webPageFile  webPageTitleFile

   Say "Mounting WebUI page for ${SCRIPT_NAME}..."

   if ! eval exec "$WEBUI_LOCKFD>$WEBUI_LOCKFILE"
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to open the WebUI lock file."
       return 1
   fi
   if ! flock -x "$WEBUI_LOCKFD"
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to acquire the WebUI lock."
       return 1
   fi

   webPageFile="$(_GetWebUIPage_ "$SCRIPT_WEB_ASP_PATH")"
   if [ -z "$webPageFile" ] || [ "$webPageFile" = "NONE" ]
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to mount the $SCRIPT_NAME WebUI page."
       flock -u "$WEBUI_LOCKFD"
       return 1
   fi
   webPageTitleFile="${SHARED_WEB_DIR}/$(echo "$webPageFile" | cut -f1 -d'.').title"

   if ! cp -fp "$SCRIPT_WEB_ASP_PATH" "${SHARED_WEB_DIR}/$webPageFile"
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to copy the $SCRIPT_NAME WebUI page."
       flock -u "$WEBUI_LOCKFD"
       return 1
   fi
   if ! printf '%s\n' "$SCRIPT_NAME" > "$webPageTitleFile"
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to create the $SCRIPT_NAME WebUI title file."
       flock -u "$WEBUI_LOCKFD"
       return 1
   fi

   if [ ! -f "$TEMP_MENU_TREE" ]
   then
       if ! cp -fp "$ORIG_MENU_TREE" "$TEMP_MENU_TREE"
       then
           Say "${CRITct}**ERROR**${NOct}: Unable to create the temporary WebUI menu tree."
           flock -u "$WEBUI_LOCKFD"
           return 1
       fi
   fi

   if ! sed -i "/url: \"$webPageFile\", tabName: \"$SCRIPT_NAME\"/d" "$TEMP_MENU_TREE"
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to update the temporary WebUI menu tree."
       flock -u "$WEBUI_LOCKFD"
       return 1
   fi

   # Insert new page tab in the 'Administration' menu #
   if ! sed -i "/url: \"Advanced_FirmwareUpgrade_Content.asp\", tabName:/a {url: \"$webPageFile\", tabName: \"$SCRIPT_NAME\"}," "$TEMP_MENU_TREE"
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to add the $SCRIPT_NAME tab to the WebUI menu tree."
       flock -u "$WEBUI_LOCKFD"
       return 1
   fi

   # It is normal for this to fail when no previous bind mount exists. #
   umount "$ORIG_MENU_TREE" 2>/dev/null
   if ! mount -o bind "$TEMP_MENU_TREE" "$ORIG_MENU_TREE"
   then
       Say "${CRITct}**ERROR**${NOct}: Unable to bind-mount the $SCRIPT_NAME WebUI menu tree."
       flock -u "$WEBUI_LOCKFD"
       return 1
   fi
   flock -u "$WEBUI_LOCKFD"

   Say "${GRNct}$SCRIPT_NAME WebUI page was mounted as $webPageFile successfully."
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-07] ##
##----------------------------------------##
_CheckFor_WebGUI_Page_()
{
   if "$mountWebGUI_OK" && \
      [ "$(_Check_WebGUI_Page_Exists_)" = "NONE" ]
   then
       if [ ! -s "$SCRIPT_WEB_ASP_PATH" ]
       then
           _ReleaseLock_
           exec "$ScriptFilePath" install
           exit 0
       else
           _Mount_WebUI_
       fi
   fi
}

##-------------------------------------##
## Added by Martinski W. [2025-Apr-07] ##
##-------------------------------------##
_CheckFor_VersionFile_()
{
   if [ ! -s "$SCRIPT_VERPATH" ]
   then
       _ReleaseLock_
       exec "$ScriptFilePath" install
       exit 0
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-12] ##
##----------------------------------------##
_Unmount_WebUI_()
{
   if [ ! -f "$SCRIPT_WEB_ASP_PATH" ]
   then
       Say "${InvBYLWct}*INFO*${NOct}: The WebUI page file for $SCRIPT_NAME is NOT found."
       return 1
   fi
   local webPageFile

   Say "Unmounting WebUI page for $SCRIPT_NAME"

   eval exec "$WEBUI_LOCKFD>$WEBUI_LOCKFILE"
   flock -x "$WEBUI_LOCKFD"

   webPageFile="$(_GetWebUIPage_ "$SCRIPT_WEB_ASP_PATH")"
   if [ -z "$webPageFile" ] || [ "$webPageFile" = "NONE" ]
   then
       Say "WebUI page file for $SCRIPT_NAME is NOT found to uninstall."
       flock -u "$WEBUI_LOCKFD"
       return 1
   fi

   if [ -f "$TEMP_MENU_TREE" ]
   then
       sed -i "/url: \"$webPageFile\", tabName: \"$SCRIPT_NAME\"/d" "$TEMP_MENU_TREE"
   fi
   rm -f "${SHARED_WEB_DIR}/$webPageFile"
   rm -f "${SHARED_WEB_DIR}/$(echo "$webPageFile" | cut -f1 -d'.').title"

   umount "$ORIG_MENU_TREE" 2>/dev/null
   mount -o bind "$TEMP_MENU_TREE" "$ORIG_MENU_TREE"
   flock -u "$WEBUI_LOCKFD"

   Say "${GRNct}$SCRIPT_NAME WebUI page unmounted successfully."
   /sbin/service restart_httpd >/dev/null 2>&1 &
   return 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_ManageSSHAlias_()
{
   local profileFile="/jffs/configs/profile.add"
   local aliasLine="alias merlinau=\"sh $2\" # MerlinAU"
   local prefix=""

   # Leave symbolic links and special files untouched #
   if [ -L "$profileFile" ]
   then
       return 0
   fi

   if [ -e "$profileFile" ]
   then
       if [ ! -f "$profileFile" ]
       then
           return 0
       fi

       if [ ! -r "$profileFile" ] || [ ! -w "$profileFile" ]
       then
           return 1
       fi
   fi

   case "$1" in
       create)
           # Register the shortcut for future SSH logins #
           if [ ! -f "$2" ]
           then
               return 0
           fi

           # Keep an existing merlinau executable on PATH #
           if which merlinau >/dev/null 2>&1
           then
               return 0
           fi

           if [ -s "$profileFile" ]
           then
               # Check for existing aliases and functions without sourcing the file #
               if grep -Eq -e "^[[:space:]]*alias.*[[:space:]'\"]merlinau['\"]?=" \
                   -e '^[[:space:]]*merlinau[[:space:]]*[(]' \
                   -e '^[[:space:]]*function[[:space:]]+merlinau([ (]|$)' \
                   "$profileFile"
               then
                   return 0
               elif [ "$?" -ne 1 ]
               then
                   # Only a successful search with no matches permits an append #
                   return 1
               fi

               # Start the alias on a new line if the last line has no newline #
               if ! [ "$(tail -n1 "$profileFile" | wc -l)" -eq 1 ]
               then
                   prefix='\n'
               fi
           fi

           if ! mkdir -p "${profileFile%/*}"
           then
               return 1
           fi

           printf '%b%s\n' "$prefix" "$aliasLine" >> "$profileFile"
           ;;

       delete)
           # Remove only the exact alias installed by MerlinAU #
           if [ ! -f "$profileFile" ] || ! grep -Fqx "$aliasLine" "$profileFile"
           then
               return 0
           fi

           sed -i "/^$(_EscapeChars_ "$aliasLine")\$/d" "$profileFile"
           ;;
   esac
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-27] ##
##---------------------------------------##
_EnsureHookNewline_()
{
   local hookScriptFile="$1"

   # Keep the previous command intact when MerlinAU removes its hook. #
   if [ -s "$hookScriptFile" ] && [ "$(tail -n1 "$hookScriptFile" | wc -l)" -eq 0 ]
   then
       echo >> "$hookScriptFile"
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-12] ##
##----------------------------------------##
_AutoStartupHook_()
{
   local theScriptNameTag="#${SCRIPT_NAME}#"
   local theHookScriptFile="${SCRIPTS_PATH}/services-start"
   local theScriptFilePath="${SCRIPTS_PATH}/${SCRIPT_NAME}.sh"

   # Allow only one MerlinAU process to update the SSH profile at a time #
   if _AcquireInitMutexFLock_
   then
       # Continue with the startup hook even if the optional alias fails #
       if ! _ManageSSHAlias_ "$1" "$theScriptFilePath"
       then
           Say "Warning: Unable to update the merlinau SSH alias."
       fi

       _ReleaseInitMutexFLock_
   fi

   case "$1" in
       create)
           if [ -f "$theHookScriptFile" ]
           then
               theLineCount="$(grep -c "$theScriptNameTag" "$theHookScriptFile")"
               theLineCountEx="$(grep -cx '\[ -x '"$theScriptFilePath"' \] && '"$theScriptFilePath"' startup "$@" & '"$theScriptNameTag" "$theHookScriptFile")"

               if [ "$theLineCount" -gt 1 ] || { [ "$theLineCountEx" -eq 0 ] && [ "$theLineCount" -gt 0 ] ; }
               then
                    sed -i "/${theScriptNameTag}/d" "$theHookScriptFile"
               fi
               if [ "$theLineCountEx" -eq 0 ]
               then
                  _EnsureHookNewline_ "$theHookScriptFile" || return 1

                  {
                    echo '[ -x '"$theScriptFilePath"' ] && '"$theScriptFilePath"' startup "$@" & '"$theScriptNameTag"
                  } >> "$theHookScriptFile"
               fi
           else
              {
                echo "#!/bin/sh" ; echo
                echo '[ -x '"$theScriptFilePath"' ] && '"$theScriptFilePath"' startup "$@" & '"$theScriptNameTag"
                echo
              } > "$theHookScriptFile"
           fi
           chmod 755 "$theHookScriptFile"
           ;;
       delete)
           if [ -f "$theHookScriptFile" ] && \
              { grep -q "$theScriptNameTag" "$theHookScriptFile" || \
                grep -q "$theScriptFilePath" "$theHookScriptFile" ; }
           then
               theFixedPath="$(echo "$theScriptFilePath" | sed 's/[\/.]/\\&/g')"
               sed -i "/${theScriptNameTag}/d" "$theHookScriptFile"
               sed -i "/$theFixedPath startup/d" "$theHookScriptFile"
           fi
           ;;
   esac
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-12] ##
##----------------------------------------##
_AutoServiceEvent_()
{
   local theScriptNameTag="#${SCRIPT_NAME}#"
   local theHookScriptFile="${SCRIPTS_PATH}/service-event"
   local theScriptFilePath="${SCRIPTS_PATH}/${SCRIPT_NAME}.sh"

   case "$1" in
       create)
           if [ -f "$theHookScriptFile" ]
           then
               theLineCount="$(grep -c "$theScriptNameTag" "$theHookScriptFile")"
               theLineCountEx="$(grep -cx 'if echo "$2" | /bin/grep -q "'"$SCRIPT_NAME"'" ; then { '"$theScriptFilePath"' service_event "$@" & }; fi '"$theScriptNameTag" "$theHookScriptFile")"

               if [ "$theLineCount" -gt 1 ] || { [ "$theLineCountEx" -eq 0 ] && [ "$theLineCount" -gt 0 ]; }
               then
                   sed -i "/${theScriptNameTag}/d" "$theHookScriptFile"
               fi
               if [ "$theLineCountEx" -eq 0 ]
               then
                  _EnsureHookNewline_ "$theHookScriptFile" || return 1

                  {
                    echo 'if echo "$2" | /bin/grep -q "'"$SCRIPT_NAME"'" ; then { '"$theScriptFilePath"' service_event "$@" & }; fi '"$theScriptNameTag"
                  } >> "$theHookScriptFile"
               fi
           else
              {
                echo "#!/bin/sh" ; echo
                echo 'if echo "$2" | /bin/grep -q "'"$SCRIPT_NAME"'" ; then { '"$theScriptFilePath"' service_event "$@" & }; fi '"$theScriptNameTag"
                echo
              } > "$theHookScriptFile"
           fi
           chmod 755 "$theHookScriptFile"
           ;;
       delete)
           if [ -f "$theHookScriptFile" ] && \
              { grep -q "$theScriptNameTag" "$theHookScriptFile" || \
                grep -q "$theScriptFilePath" "$theHookScriptFile" ; }
           then
               theFixedPath="$(echo "$theScriptFilePath" | sed 's/[\/.]/\\&/g')"
               sed -i "/${theScriptNameTag}/d" "$theHookScriptFile"
               sed -i "/$theFixedPath service_event/d" "$theHookScriptFile"
           fi
           ;;
   esac
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-05] ##
##----------------------------------------##
_SetVersionSharedSettings_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] || \
      ! echo "$1" | grep -qE "^(local|server|delete)$"
   then return 1; fi

   if [ "$1" = "delete" ]
   then
       if [ -f "$SHARED_SETTINGS_FILE" ]
       then
           if grep -q "^MerlinAU_version_" "$SHARED_SETTINGS_FILE"
           then
               sed -i "/^MerlinAU_version_local/d" "$SHARED_SETTINGS_FILE"
               sed -i "/^MerlinAU_version_server/d" "$SHARED_SETTINGS_FILE"
           fi
       fi
       return 0
   fi
   if [ $# -lt 2 ] || [ -z "$2" ] ; then return 1; fi

   local versionTypeStr=""
   [ "$1" = "local" ] && versionTypeStr="MerlinAU_version_local"
   [ "$1" = "server" ] && versionTypeStr="MerlinAU_version_server"

   if [ -f "$SHARED_SETTINGS_FILE" ]
   then
       if grep -q "^${versionTypeStr}.*" "$SHARED_SETTINGS_FILE"
       then
           if [ "$2" != "$(grep "^$versionTypeStr" "$SHARED_SETTINGS_FILE" | cut -f2 -d' ')" ]
           then
               sed -i "s/^${versionTypeStr}.*/$versionTypeStr $2/" "$SHARED_SETTINGS_FILE"
           fi
       else
           echo "$versionTypeStr $2" >> "$SHARED_SETTINGS_FILE"
       fi
   else
      echo "$versionTypeStr $2" > "$SHARED_SETTINGS_FILE"
   fi
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-20] ##
##----------------------------------------##
_CreateDirPaths_()
{
   if [ ! -d "$SETTINGS_DIR" ]
   then
      mkdir -p "$SETTINGS_DIR"
      chmod 755 "$SETTINGS_DIR"
   fi
   ! "$mountWebGUI_OK" && return 0

   if [ ! -d "$SCRIPT_WEB_DIR" ]
   then
      mkdir -p "$SCRIPT_WEB_DIR"
      chmod 775 "$SCRIPT_WEB_DIR"
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-07] ##
##----------------------------------------##
_CreateSymLinks_()
{
   if [ -d "$SCRIPT_WEB_DIR" ]
   then
       rm -rf "${SCRIPT_WEB_DIR:?}/"* 2>/dev/null
   fi
   ! "$mountWebGUI_OK" && return 0

   ln -sf "$CONFIG_FILE" "${SCRIPT_WEB_DIR}/config.htm" 2>/dev/null
   ln -sf "$HELPER_JSFILE" "${SCRIPT_WEB_DIR}/checkHelper.js" 2>/dev/null
   ln -sf "$PSWD_CHECK_JS" "${SCRIPT_WEB_DIR}/pswdCheckStatus.js" 2>/dev/null
   ln -sf "$CHANGELOG_PATH" "${SCRIPT_WEB_DIR}/changelog.htm" 2>/dev/null
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-07] ##
##----------------------------------------##
_WriteVarDefToHelperJSFile_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then return 1; fi

   local varValue  fixedVal
   if [ $# -eq 3 ] && [ "$3" = "true" ]
   then varValue="$2"
   else varValue="'${2}'"
   fi

   if [ ! -s "$HELPER_JSFILE" ]
   then
       echo "var $1 = ${varValue};" > "$HELPER_JSFILE"
   elif ! grep -q "^var $1 =.*" "$HELPER_JSFILE"
   then
       echo "var $1 = ${varValue};" >> "$HELPER_JSFILE"
   elif ! grep -q "^var $1 = ${varValue};" "$HELPER_JSFILE"
   then
       fixedVal="$(echo "$varValue" | sed 's/[\/&]/\\&/g')"
       sed -i "s/^var $1 =.*/var $1 = ${fixedVal};/" "$HELPER_JSFILE"
   fi
}

##-------------------------------------##
## Added by Martinski W. [2025-Jan-20] ##
##-------------------------------------##
_WebUI_AutoFWUpdateCheckCronSchedule_()
{
   ! "$mountWebGUI_OK" && return 0
   local fwUpdtCronScheduleRaw  fwUpdtCronScheduleStr
   fwUpdtCronScheduleRaw="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
   fwUpdtCronScheduleStr="$(_TranslateCronSchedHR_ "$fwUpdtCronScheduleRaw")"
   _WriteVarDefToHelperJSFile_ "fwAutoUpdateCheckCronSchedHR" "$fwUpdtCronScheduleStr"
}

##-------------------------------------##
## Added by Martinski W. [2025-Jan-20] ##
##-------------------------------------##
_WebUI_AutoScriptUpdateCronSchedule_()
{
   ! "$mountWebGUI_OK" && return 0
   local scriptUpdtCronSchedRaw  scriptUpdtCronSchedStr
   scriptUpdtCronSchedRaw="$(_GetScriptAutoUpdateCronSchedule_)"
   scriptUpdtCronSchedStr="$(_TranslateCronSchedHR_ "$scriptUpdtCronSchedRaw")"
   _WriteVarDefToHelperJSFile_ "scriptAutoUpdateCronSchedHR" "$scriptUpdtCronSchedStr"
}

##-------------------------------------##
## Added by Martinski W. [2025-Jan-27] ##
##-------------------------------------##
_RefreshEMailConfig_()
{
   # The SSH menus need the current profile even when the WebUI is unmounted. #
   _LoadEMailConfig_ 0

   if ! "$mountWebGUI_OK"
   then
       return 0
   fi

   # A saved native profile takes precedence even when it needs repair. #
   local profileSource="${emailConfigSource:-none}"
   if "$hasNativeEMail"
   then
       profileSource=native
   fi

   # Report the profile separately from the notification preference. #
   _WriteVarDefToHelperJSFile_ "emailConfigSource" "$profileSource"
   _WriteVarDefToHelperJSFile_ "isEMailConfigReady" "$isEMailConfigReady" true

   # Older WebUI pages still read the original readiness flag. #
   _WriteVarDefToHelperJSFile_ "isEMailConfigEnabledInAMTM" \
       "$isEMailConfigReady" true
}

##----------------------------------------##
## Modified by Martinski W. [2025-Nov-16] ##
##----------------------------------------##
_ActionsAfterNewConfigSettings_()
{
   if [ ! -s "${CONFIG_FILE}.bak" ] || \
      diff -q "$CONFIG_FILE" "${CONFIG_FILE}.bak" >/dev/null 2>&1
   then return 1 ; fi

   _ConfigOptionChanged_()
   {
      if diff -U0 "$CONFIG_FILE" "${CONFIG_FILE}.bak" | grep -q "$1"
      then return 0
      else return 1
      fi
   }
   local ccNewEmailAddr  ccNewEmailName  newScriptAUpdateVal

   if _ConfigOptionChanged_ "FW_New_Update_EMail_CC_Address="
   then
       ccNewEmailAddr="$(Get_Custom_Setting FW_New_Update_EMail_CC_Address)"
       ccNewEmailName="${ccNewEmailAddr%%@*}"
       Update_Custom_Settings FW_New_Update_EMail_CC_Name "$ccNewEmailName"
   fi
   if _ConfigOptionChanged_ "FW_New_Update_Postponement_Days="
   then
       _Calculate_NextRunTime_ recal
   fi
   if _ConfigOptionChanged_ "Allow_Script_Auto_Update"
   then
       ScriptAutoUpdateSetting="$(Get_Custom_Setting Allow_Script_Auto_Update)"
       if [ "$ScriptAutoUpdateSetting" = "DISABLED" ]
       then
           _DelScriptAutoUpdateHook_
           _DelScriptAutoUpdateCronJob_
       elif [ "$ScriptAutoUpdateSetting" = "ENABLED" ]
       then
           scriptUpdateCronSched="$(_GetScriptAutoUpdateCronSchedule_)"
           if _ValidateCronJobSchedule_ "$scriptUpdateCronSched"
           then
              _AddScriptAutoUpdateCronJob_ && _AddScriptAutoUpdateHook_
           fi
       fi
   fi
   if _ConfigOptionChanged_ "CheckChangeLog"
   then
       currentChangelogValue="$(Get_Custom_Setting CheckChangeLog)"
       if [ "$currentChangelogValue" = "DISABLED" ]
       then
           Delete_Custom_Settings "FW_New_Update_Changelog_Approval"
       elif [ "$currentChangelogValue" = "ENABLED" ]
       then
           Update_Custom_Settings FW_New_Update_Changelog_Approval TBD
       fi
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-07] ##
##----------------------------------------##
_UpdateConfigFromWebUISettings_()
{
   [ ! -s "$SHARED_SETTINGS_FILE" ] && return 1

   local settingsMergeOK=true  logMsgTag="with errors."
   local oldLoginCredsENC  doRouterLoginTest=false

   # Check for 'MerlinAU_' entries excluding 'version' #
   if [ "$(grep "^MerlinAU_" "$SHARED_SETTINGS_FILE" | grep -vc "_version")" -gt 0 ]
   then
       Say "Updated settings from WebUI found, merging into $CONFIG_FILE"
       cp -a "$CONFIG_FILE" "${CONFIG_FILE}.bak"

       # Extract 'MerlinAU_' entries excluding 'version' #
       grep "^MerlinAU_" "$SHARED_SETTINGS_FILE" | grep -v "_version" > "$TEMPFILE"
       sed -i 's/^MerlinAU_//g;s/ /=/g' "$TEMPFILE"

       while IFS='' read -r line || [ -n "$line" ]
       do
           keySettingName="$(echo "$line" | cut -f1 -d'=')"
           keySettingValue="$(echo "$line" | cut -f2- -d'=')"

           # The CLI saves the entire SMTP profile in a single update. #
           # Skip individual profile fields when merging WebUI settings. #
           case "$keySettingName" in
               email_smtp_*|email_credentials_base64)
                   continue
                   ;;
           esac

           if [ "$keySettingName" = "FW_New_Update_ZIP_Directory_Path" ]
           then
               if _Validate_FW_UpdateZIP_DirectoryPath_ "$keySettingValue" true
               then
                   Say "Directory path [$keySettingValue] was updated successfully."
               else
                   settingsMergeOK=false
                   Say "**ERROR**: Could NOT update directory path [$keySettingValue]"
               fi
               continue
           elif [ "$keySettingName" = "FW_New_Update_LOG_Directory_Path" ]
           then
               if _Validate_FW_UpdateLOG_DirectoryPath_ "$keySettingValue" true
               then
                   Say "Directory path [$keySettingValue] was updated successfully."
               else
                   settingsMergeOK=false
                   Say "**ERROR**: Could NOT update directory path [$keySettingValue]"
               fi
               continue
           fi
           if [ "$keySettingName" = "FW_New_Update_Cron_Job_Schedule" ]
           then  # Replace delimiter char placed by the WebGUI #
               keySettingValue="$(echo "$keySettingValue" | sed 's/|/ /g')"
           fi
           if [ "$keySettingName" = "credentials_base64" ]
           then
               oldLoginCredsENC="$(Get_Custom_Setting credentials_base64)"
               if [ "$oldLoginCredsENC" = "$keySettingValue" ]
               then _UpdateLoginPswdCheckHelper_ OldPSWD
               else _UpdateLoginPswdCheckHelper_ NewPSWD
               fi
               doRouterLoginTest="$runLoginCredentialsTest"
           fi
           Update_Custom_Settings "$keySettingName" "$keySettingValue"
       done < "$TEMPFILE"

       # Extract 'MerlinAU_version_*' separately (if found) #
       grep '^MerlinAU_version_.*' "$SHARED_SETTINGS_FILE" > "$TEMPFILE"
       # Now remove all 'MerlinAU_*' entries #
       sed -i "/^MerlinAU_.*/d" "$SHARED_SETTINGS_FILE"

       # Reconstruct the shared settings file #
       mv -f "$SHARED_SETTINGS_FILE" "${SHARED_SETTINGS_FILE}.bak"
       cat "${SHARED_SETTINGS_FILE}.bak" "$TEMPFILE" > "$SHARED_SETTINGS_FILE"
       rm -f "$TEMPFILE" "${SHARED_SETTINGS_FILE}.bak"

       _ActionsAfterNewConfigSettings_

       "$settingsMergeOK" && logMsgTag="successfully."
       Say "Merge of updated settings from WebUI was completed ${logMsgTag}"

       if ! "$settingsMergeOK"
       then  ## Reset for Next Check ##
           { sleep 15 ; _UpdateHelperJSFile_ "$extCheckALLvarID" "true" ; } &
       fi

       ## Do this ONLY IF requested by user ##
       "$doRouterLoginTest" && _TestLoginCredentials_
   else
       Say "No updated settings from WebUI found. No merge into $CONFIG_FILE necessary."
   fi
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2025-Mar-24] ##
##-------------------------------------##
_GetDLScriptVersion_()
{
    if [ $# -eq 0 ] || [ -z "$1" ] || [ ! -s "$1" ]
    then echo ; return 1 ; fi

    # Validate the entire file before returning any text to the WebUI.
    [ "$(wc -c < "$1")" -le 25 ] || return 1
    LC_ALL=C tr -c '0123456789.\r\n' '?' < "$1" | LC_ALL=C awk -F '[.]' '
        function valid(part) { return part ~ /^(0|[1-9][0-9]?[0-9]?)$/ }
        { sub(/\r$/, "") }
        NR == 1 && NF == 3 && $0 != "0.0.0" &&
            valid($1) && valid($2) && valid($3) { version = $0 }
        NR == 2 && $0 ~ /^[0-9]+$/ && length($0) <= 10 &&
            $0 + 0 <= 2147483647 { build = $0 }
        END {
            if (!length(version) || NR > 2 || (NR == 2 && !length(build)))
                exit 1
            printf "%s|%.0f\n", version, build + 0
        }'
}

##---------------------------------------##
## Added by ExtremeFiretop [2025-Jul-24] ##
##---------------------------------------##
_Get_GnutonWebUpdate_ScriptVersTag_()
{
    if [ $# -eq 0 ] || [ -z "$1" ] || [ ! -s "$1" ]
    then echo 0 ; return 1 ; fi
    sed -n 's/.*SCRIPT_VERSTAG="\([0-9]\+\)".*/\1/p' "$1" | tail -n1
    [ $? -ne 0 ] && echo 0
}

##---------------------------------------------##
## Modified by ExtremeFiretop [2026-Dec-24]    ##
##---------------------------------------------##
# Verify SIGMON release signatures using native OpenSSL. #
_VerifyReleaseSignature_()
(
    [ "$#" -eq 2 ] && [ -f "$1" ] && [ ! -L "$1" ] || exit 1
    PATH=/bin:/usr/bin:/sbin:/usr/sbin
    LC_ALL=C
    export PATH LC_ALL
    unset LD_LIBRARY_PATH OPENSSL_CONF OPENSSL_MODULES
    umask 077
    local sigFile="$1"  html=0  sigDir  sigLines  pqStart  pqEnd
    local ecStart  ecEnd  sigLast  opensslVers  pqRequired  sigType

    local sigLabel="${SCRIPT_NAME}.$2"
    case "$2" in
        sh) ;;
        asp) html=1 ;;
        *) exit 1 ;;
    esac

    # OpenSSL 3.5+ must verify both signatures, even if its PQ provider fails. #
    opensslVers="$(openssl version 2>/dev/null)" || exit 1
    pqRequired="$(printf '%s\n' "$opensslVers" | awk '
        $1 == "OpenSSL" && $2 ~ /^[0-9]+\.[0-9]+\./ {
            split($2, v, ".")
            print (v[1] > 3 || (v[1] == 3 && v[2] >= 5)) ? "yes" : "no"
        }')"
    case "$pqRequired" in yes|no) ;; *) exit 1 ;; esac

    sigDir="$(_PGP_PrivateDir_)" || exit 1
    trap "rm -rf '$sigDir'" EXIT
    trap 'exit 1' HUP INT QUIT TERM

    # The ECDSA signature includes the ML-DSA signature block. #
    sigLines="$(awk '
        $0 == "#-----BEGIN ML-DSA-87 SIGNATURE-----" {p=NR; a++}
        $0 == "#-----END ML-DSA-87 SIGNATURE-----"   {q=NR; b++}
        $0 == "#-----BEGIN SIGNATURE-----"           {c=NR; d++}
        $0 == "#-----END SIGNATURE-----"             {e=NR; f++}
        END {
            if (a!=1 || b!=1 || d!=1 || f!=1 || p+1>=q || c+1>=e)
                exit 1
            print p, q, c, e, NR
        }' "$sigFile")" || exit 1
    set -- $sigLines
    [ "$#" -eq 5 ] || exit 1
    pqStart="$1" ; pqEnd="$2" ; ecStart="$3" ; ecEnd="$4" ; sigLast="$5"
    [ "$ecStart" -eq "$((pqEnd + 1 + 2 * html))" ] && \
    [ "$sigLast" -eq "$((ecEnd + html))" ] && \
    [ "$(wc -l < "$sigFile")" -eq "$sigLast" ] || exit 1

    if [ "$html" -eq 1 ]
    then
        [ "$pqStart" -gt 1 ] && \
        [ "$(sed -n "$((pqStart - 1))p" "$sigFile")" = '<!--' ] && \
        [ "$(sed -n "$((pqEnd + 1))p" "$sigFile")" = '-->' ] && \
        [ "$(sed -n "$((ecStart - 1))p" "$sigFile")" = '<!--' ] && \
        [ "$(tail -n1 "$sigFile")" = '-->' ] || exit 1
    fi

    # Decode the exact trailing signature blocks. #
    for sigType in pq ec
    do
        if [ "$sigType" = pq ]
        then set -- "$pqStart" "$pqEnd"
        else set -- "$ecStart" "$ecEnd"
        fi
        awk -v first="$1" -v last="$2" '
            NR > first && NR < last {
                if ($0 !~ /^#[A-Za-z0-9+\/]+=?=?$/ || length($0)>65)
                    bad=1
                printf "%s", substr($0,2)
            }
            END {if (bad) exit 1}' "$sigFile" > "$sigDir/$sigType.b64" || exit 1
        openssl base64 -d -A -in "$sigDir/$sigType.b64" \
            -out "$sigDir/$sigType.sig" 2>/dev/null || exit 1
        openssl base64 -A -in "$sigDir/$sigType.sig" \
            -out "$sigDir/$sigType.check" 2>/dev/null || exit 1
        cmp -s "$sigDir/$sigType.b64" "$sigDir/$sigType.check" || exit 1
        [ -s "$sigDir/$sigType.sig" ] || exit 1
    done
    [ "$(wc -c < "$sigDir/pq.sig")" -eq 4627 ] || exit 1

    _ReleasePublicKeys_ | awk -v dir="$sigDir" '
        /^-----BEGIN PUBLIC KEY-----$/ {n++}
        n==1 {print > (dir "/ec.pem")}
        n==2 {print > (dir "/pq.pem")}
        END {if (n!=2) exit 1}' || exit 1

    head -n "$((ecStart - 1 - html))" "$sigFile" > "$sigDir/body" || exit 1
    openssl dgst -sha512 -verify "$sigDir/ec.pem" \
        -signature "$sigDir/ec.sig" "$sigDir/body" >/dev/null 2>&1 || exit 1
    if [ "$pqRequired" = yes ]
    then
        head -n "$((pqStart - 1 - html))" "$sigFile" > "$sigDir/body" || exit 1
        openssl pkeyutl -verify -pubin -inkey "$sigDir/pq.pem" -rawin \
            -in "$sigDir/body" -sigfile "$sigDir/pq.sig" >/dev/null 2>&1 || exit 1
        Say "$sigLabel passed both ECDSA P-521 and ML-DSA-87 signature checks."
    else
        Say "$sigLabel passed the ECDSA P-521 signature check."
        Say "ML-DSA-87 signature verification is not supported by this F/W version."
    fi
    exit 0
)

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-15] ##
##----------------------------------------##
_CurlFileDownload_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then return 1
   fi
   local tempFilePathDL="${2}.DL.$$.TMP"
   local srceFilePathURL
   local curlRetCode  returnCODE  statusSTRx  httpStatusSTR

   if [ $# -gt 2 ] && [ -n "$3" ]
   then srceFilePathURL="$3"
   else srceFilePathURL="${SCRIPT_URL_REPO}/$1"
   fi

   rm -f "$tempFilePathDL"
   printf '' > "$curlErrLogFPath"
   printf '' > "$curlTmpLogFPath"

   curl -LSs --retry 3 --retry-delay 5 --retry-connrefused \
   --connect-timeout 30 --max-time 60 \
   -w "${curlHTTPstatusStr}: %{http_code}\n" --stderr "$curlErrLogFPath" \
   "$srceFilePathURL" --output "$tempFilePathDL" >> "$curlTmpLogFPath"
   curlRetCode="$?"

   returnCODE="$curlRetCode"
   statusSTRx="Curl Status Code: $curlRetCode"
   httpStatusSTR="$(grep -oE "${curlHTTPstatusStr}: [4-5][0-9]{2,}" "$curlTmpLogFPath")"

   if [ "$curlRetCode" -eq 0 ] && \
      [ -z "$httpStatusSTR" ] && [ -s "$tempFilePathDL" ]
   then
       # Check both version downloads before replacing even the cached copy.
       if [ "$1" = "version.txt" ]
       then
           local verStr  versionError=""
           if ! verStr="$(_GetDLScriptVersion_ "$tempFilePathDL")"
           then
               versionError="Invalid $SCRIPT_NAME version.txt."
           elif [ "$INSTALLED_SCRIPT_BRANCH" = "master" ] && \
                [ "$SCRIPT_BRANCH" = "master" ] && \
                ! [ "$(_ScriptVersionStrToNum_ "${verStr%|*}")" -ge \
                    "$(_ScriptVersionStrToNum_ "$SCRIPT_VERSION")" ]
           then
               versionError="Refusing $SCRIPT_NAME downgrade to v${verStr%|*}."
           fi
           if [ -n "$versionError" ]
           then
               Say "${REDct}**ERROR**${NOct}: $versionError"
               rm -f "$tempFilePathDL" "$curlErrLogFPath" "$curlTmpLogFPath"
               return 1
           fi
       fi
       if [ -n "${4:-}" ] && ! _VerifyReleaseSignature_ "$tempFilePathDL" "$4"
       then
           Say "${REDct}**ERROR**${NOct}: Digital signature check for [$1] failed."
           rm -f "$tempFilePathDL" "$curlErrLogFPath" "$curlTmpLogFPath"
           return 1
       fi
       if [ "$1" = "$SCRIPT_WEB_ASP_FILE" ] && \
          [ -f "$2" ] && [ -f "$TEMP_MENU_TREE" ] && \
          ! diff -q "$tempFilePathDL" "$2" >/dev/null 2>&1
       then updatedWebUIPage=true
       else updatedWebUIPage=false
       fi
       if ! mv -f "$tempFilePathDL" "$2"
       then
           returnCODE=111
           rm -f "$tempFilePathDL"
       fi
   else
       if [ "$curlRetCode" -eq 0 ] && [ -z "$httpStatusSTR" ]
       then returnCODE=1 ; statusSTRx="Empty download"
       elif [ "$curlRetCode" -eq 0 ]
       then
           returnCODE="$(echo "$httpStatusSTR" | awk -F' ' '{print $2}')"
           statusSTRx="HTTP Status Code: $returnCODE"
       fi
       if [ -s "$curlErrLogFPath" ] && "$isInteractive"
       then echo ; cat "$curlErrLogFPath"
       fi
       Say "${REDct}**ERROR**${NOct}: Unable to download the file [$2] [${MGNTct}${statusSTRx}${NOct}]"
       rm -f "$tempFilePathDL"
   fi

   rm -f "$curlErrLogFPath" "$curlTmpLogFPath"
   return "$returnCODE"
}

##---------------------------------------------##
## Modified by ExtremeFiretop [2026-Dec-18]    ##
##---------------------------------------------##
# Download a production script from a version-pinned GitHub Release asset.
# Separate install/update URLs count download events without role markers.
# This provides aggregate GitHub# download counts without adding a third-party redirect service
# or a persistent client identifier.
_DownloadReleaseScriptAsset_()
{
   if [ $# -lt 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]
   then return 1
   fi

   local assetKind="$1"  releaseVersion="$2"  destFilePath="$3"
   local assetName  releaseBaseURL  tempScriptPath

   case "$assetKind" in
       install) assetName="$RELEASE_INSTALL_ASSET" ;;
       update)  assetName="$RELEASE_UPDATE_ASSET" ;;
       *) return 1 ;;
   esac

   releaseBaseURL="${RELEASE_URL_BASE}/${releaseVersion}"
   tempScriptPath="${destFilePath}.REL.$$.TMP"
   rm -f "$tempScriptPath"

   if ! _CurlFileDownload_ "$assetName" "$tempScriptPath" \
        "${releaseBaseURL}/${assetName}" sh
   then
       rm -f "$tempScriptPath"
       return 1
   fi

   if ! grep -Fxq "readonly SCRIPT_VERSION=$releaseVersion" "$tempScriptPath" || \
      ! grep -Fxq 'SCRIPT_BRANCH="master"' "$tempScriptPath"
   then
       Say "${REDct}**ERROR**${NOct}: Downloaded $SCRIPT_NAME script does not match the requested release."
       rm -f "$tempScriptPath"
       return 1
   fi

   if ! mv -f "$tempScriptPath" "$destFilePath"
   then
       rm -f "$tempScriptPath"
       return 1
   fi
   return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Nov-23] ##
##------------------------------------------##
_DownloadScriptFiles_()
{
   local retCode=0  isUpdateAction  updatedWebUIPage  webUIUpdateNeeded  theWebPage
   local scriptDownloadOK=false  releaseVersion  webAspURL  webAspSigType=""
   local versionDestPath="$SCRIPT_VERPATH"
   local webAspDestPath="$SCRIPT_WEB_ASP_PATH"
   local scriptDestPath="$ScriptFilePath"
   local stagedVersionPath  stagedWebAspPath  stagedScriptPath
   local versionBackupPath  webAspBackupPath  scriptBackupPath
   local versionHadLiveFile=false  webAspHadLiveFile=false  scriptHadLiveFile=false
   local versionCommitted=false  webAspCommitted=false  scriptCommitted=false

   if [ $# -gt 0 ] && [ "$1" = "update" ]
   then
       isUpdateAction=true

       # Stage every update file beside its final destination. Nothing live is
       # replaced until all required downloads have completed successfully.
       stagedVersionPath="${SCRIPT_VERPATH}.UPDATE.$$.TMP"
       stagedWebAspPath="${SCRIPT_WEB_ASP_PATH}.UPDATE.$$.TMP"
       stagedScriptPath="${ScriptFilePath}.UPDATE.$$.TMP"
       versionBackupPath="${SCRIPT_VERPATH}.UPDATE.$$.BAK"
       webAspBackupPath="${SCRIPT_WEB_ASP_PATH}.UPDATE.$$.BAK"
       scriptBackupPath="${ScriptFilePath}.UPDATE.$$.BAK"
       versionDestPath="$stagedVersionPath"
       webAspDestPath="$stagedWebAspPath"
       scriptDestPath="$stagedScriptPath"
       rm -f "$stagedVersionPath" "$stagedWebAspPath" "$stagedScriptPath" \
             "$versionBackupPath" "$webAspBackupPath" "$scriptBackupPath"
   else
       isUpdateAction=false
   fi
   updatedWebUIPage=false
   webUIUpdateNeeded=false

   if _CurlFileDownload_ "version.txt" "$versionDestPath"
   then
       chmod 664 "$versionDestPath"
   else
       Say "${REDct}**ERROR**${NOct}: Unable to download latest version file for $SCRIPT_NAME."
       return 1
   fi

   webAspURL="${SCRIPT_URL_REPO}/$SCRIPT_WEB_ASP_FILE"
   if [ "$SCRIPT_BRANCH" = "master" ]
   then
       releaseVersion="$(head -n1 "$versionDestPath" 2>/dev/null | tr -d '\r')"
       if [ -z "$releaseVersion" ] || \
          { "$isUpdateAction" && [ -n "$DLRepoVersion" ] && [ "$DLRepoVersion" != "$releaseVersion" ] ; }
       then
           Say "${REDct}**ERROR**${NOct}: Unable to identify the requested $SCRIPT_NAME release."
           if "$isUpdateAction"
           then rm -f "$stagedVersionPath" "$stagedWebAspPath" "$stagedScriptPath" ; fi
           return 1
       fi
       webAspURL="${SCRIPT_URL_BASE}/${releaseVersion}/$SCRIPT_WEB_ASP_FILE"
       webAspSigType="asp"
   fi

   if "$mountWebGUI_OK" && \
      _CurlFileDownload_ "$SCRIPT_WEB_ASP_FILE" "$webAspDestPath" "$webAspURL" "$webAspSigType"
   then
       [ "$SCRIPT_BRANCH" = "master" ] || dos2unix "$webAspDestPath"
       chmod 664 "$webAspDestPath"

       if "$isUpdateAction"
       then
           # _CurlFileDownload_ cannot compare a staged path with the live ASP,
           # so preserve the existing WebUI-change behavior explicitly here.
           if [ -f "$SCRIPT_WEB_ASP_PATH" ] && [ -f "$TEMP_MENU_TREE" ] && \
              ! diff -q "$webAspDestPath" "$SCRIPT_WEB_ASP_PATH" >/dev/null 2>&1
           then
               webUIUpdateNeeded=true
           fi
       elif "$updatedWebUIPage"
       then
           theWebPage="$(_GetWebUIPage_ "$SCRIPT_WEB_ASP_PATH")"
           if [ -n "$theWebPage" ] && [ "$theWebPage" != "NONE" ]
           then
               sed -i "/url: \"$theWebPage\", tabName: \"$SCRIPT_NAME\"/d" "$TEMP_MENU_TREE"
               rm -f "${SHARED_WEB_DIR}/$theWebPage"
               rm -f "${SHARED_WEB_DIR}/$(echo "$theWebPage" | cut -f1 -d'.').title"
           fi
       fi
   elif "$mountWebGUI_OK"
   then
       retCode=1
       Say "${REDct}**ERROR**${NOct}: Unable to download latest WebUI ASP file for $SCRIPT_NAME."
   fi

   # Stable production installs/updates use GitHub Release assets so GitHub
   # can count aggregate install/update downloads. Development stays on raw
   # GitHub and is intentionally excluded from production download counts.
   if [ "$SCRIPT_BRANCH" = "master" ]
   then
       if "$isUpdateAction"
       then
           if _DownloadReleaseScriptAsset_ update "$releaseVersion" "$scriptDestPath"
           then scriptDownloadOK=true
           fi
       elif [ "${2:-}" = "--count-install" ]
       then
           # For a raw-source bootstrap only: request one counted installer.
           # Existing counted AMTM/manual bootstraps must not use this flag.
           if _DownloadReleaseScriptAsset_ install "$releaseVersion" "$ScriptFilePath"
           then scriptDownloadOK=true
           fi
       else
           # AMTM/manual setup already downloaded the counted install asset.
           # Reuse the bootstrap instead of requesting it twice.
           if _VerifyReleaseSignature_ "$ScriptFilePath" sh
           then scriptDownloadOK=true
           else
               Say "${REDct}**ERROR**${NOct}: Existing installation bootstrap is missing or its digital signature is invalid."
           fi
       fi
   elif _CurlFileDownload_ "${SCRIPT_NAME}.sh" "$scriptDestPath"
   then
       scriptDownloadOK=true
   fi

   if "$scriptDownloadOK"
   then
       [ "$SCRIPT_BRANCH" = "master" ] || dos2unix "$scriptDestPath"
       chmod 755 "$scriptDestPath"
   else
       retCode=1
       Say "${REDct}**ERROR**${NOct}: Unable to download latest script file for $SCRIPT_NAME."
   fi

   if "$isUpdateAction"
   then
       # A failed staged download must leave the currently-installed files
       # untouched so the next update check can retry normally.
       if [ "$retCode" -ne 0 ]
       then
           rm -f "$stagedVersionPath" "$stagedWebAspPath" "$stagedScriptPath" \
                 "$versionBackupPath" "$webAspBackupPath" "$scriptBackupPath"
           return "$retCode"
       fi

       # Keep rollback copies before changing any installed file. The staged
       # files live beside their destinations, so each final mv is atomic on
       # the destination filesystem; the backups protect the cross-file
       # transaction if a later replacement fails.
       if [ -f "$ScriptFilePath" ]
       then
           if ! cp -fp "$ScriptFilePath" "$scriptBackupPath"
           then
               Say "${REDct}**ERROR**${NOct}: Unable to create rollback copy of the installed $SCRIPT_NAME script."
               rm -f "$stagedVersionPath" "$stagedWebAspPath" "$stagedScriptPath" \
                     "$versionBackupPath" "$webAspBackupPath" "$scriptBackupPath"
               return 1
           fi
           scriptHadLiveFile=true
       fi

       if "$mountWebGUI_OK" && [ -f "$SCRIPT_WEB_ASP_PATH" ]
       then
           if ! cp -fp "$SCRIPT_WEB_ASP_PATH" "$webAspBackupPath"
           then
               Say "${REDct}**ERROR**${NOct}: Unable to create rollback copy of the $SCRIPT_NAME WebUI ASP file."
               rm -f "$stagedVersionPath" "$stagedWebAspPath" "$stagedScriptPath" \
                     "$versionBackupPath" "$webAspBackupPath" "$scriptBackupPath"
               return 1
           fi
           webAspHadLiveFile=true
       fi

       if [ -f "$SCRIPT_VERPATH" ]
       then
           if ! cp -fp "$SCRIPT_VERPATH" "$versionBackupPath"
           then
               Say "${REDct}**ERROR**${NOct}: Unable to create rollback copy of the $SCRIPT_NAME version file."
               rm -f "$stagedVersionPath" "$stagedWebAspPath" "$stagedScriptPath" \
                     "$versionBackupPath" "$webAspBackupPath" "$scriptBackupPath"
               return 1
           fi
           versionHadLiveFile=true
       fi

       _RollbackScriptFileUpdate_()
       {
           local rollbackOK=true

           if "$versionCommitted"
           then
               if "$versionHadLiveFile"
               then
                   if ! cp -fp "$versionBackupPath" "$SCRIPT_VERPATH"
                   then rollbackOK=false
                   fi
               else
                   rm -f "$SCRIPT_VERPATH" || rollbackOK=false
               fi
           fi

           if "$webAspCommitted"
           then
               if "$webAspHadLiveFile"
               then
                   if ! cp -fp "$webAspBackupPath" "$SCRIPT_WEB_ASP_PATH"
                   then rollbackOK=false
                   fi
               else
                   rm -f "$SCRIPT_WEB_ASP_PATH" || rollbackOK=false
               fi
           fi

           if "$scriptCommitted"
           then
               if "$scriptHadLiveFile"
               then
                   if ! cp -fp "$scriptBackupPath" "$ScriptFilePath"
                   then rollbackOK=false
                   fi
               else
                   rm -f "$ScriptFilePath" || rollbackOK=false
               fi
           fi

           rm -f "$stagedVersionPath" "$stagedWebAspPath" "$stagedScriptPath"

           if "$rollbackOK"
           then
               rm -f "$versionBackupPath" "$webAspBackupPath" "$scriptBackupPath"
               return 0
           fi

           Say "${CRITct}**ERROR**${NOct}: Script-update rollback was incomplete. Rollback copies were retained for recovery."
           return 1
       }

       # Commit only after every required file is staged and rollback copies
       # are available. The script is made live first and version.txt is
       # deliberately the final commit marker.
       if ! mv -f "$stagedScriptPath" "$ScriptFilePath"
       then
           Say "${REDct}**ERROR**${NOct}: Unable to replace the installed $SCRIPT_NAME script."
           _RollbackScriptFileUpdate_
           return 1
       fi
       scriptCommitted=true

       if "$mountWebGUI_OK"
       then
           if ! mv -f "$stagedWebAspPath" "$SCRIPT_WEB_ASP_PATH"
           then
               Say "${REDct}**ERROR**${NOct}: Unable to replace the $SCRIPT_NAME WebUI ASP file."
               _RollbackScriptFileUpdate_
               return 1
           fi
           webAspCommitted=true
       fi

       if ! mv -f "$stagedVersionPath" "$SCRIPT_VERPATH"
       then
           Say "${REDct}**ERROR**${NOct}: Unable to replace the $SCRIPT_NAME version file."
           _RollbackScriptFileUpdate_
           return 1
       fi
       versionCommitted=true

       rm -f "$versionBackupPath" "$webAspBackupPath" "$scriptBackupPath"

       if "$mountWebGUI_OK" && "$webUIUpdateNeeded"
       then
           theWebPage="$(_GetWebUIPage_ "$SCRIPT_WEB_ASP_PATH")"
           if [ -n "$theWebPage" ] && [ "$theWebPage" != "NONE" ]
           then
               sed -i "/url: \"$theWebPage\", tabName: \"$SCRIPT_NAME\"/d" "$TEMP_MENU_TREE"
               rm -f "${SHARED_WEB_DIR}/$theWebPage"
               rm -f "${SHARED_WEB_DIR}/$(echo "$theWebPage" | cut -f1 -d'.').title"
           fi
           _Mount_WebUI_
       fi
   fi
   return "$retCode"
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Jan-23] ##
##---------------------------------------##
_GetRemoteMinSupportedFirmwareVers_()
{
   # Returns the minimum supported F/W version string for the #
   # currently-installed F/W branch (e.g. 3004.388), based on #
   # the *REMOTE* script content. Returns code 0 on success. #
   local tmpScript srceScriptUrl current_version branchVer branchKey
   local varName minVers defaultVar

   tmpScript="/tmp/${SCRIPT_NAME}.sh.minfw.tmp"
   if [ "$SCRIPT_BRANCH" = "master" ] && [ -n "$DLRepoVersion" ]
   then
        # Inspect the version-pinned repository source rather than the counted
        # update asset so this compatibility check does not inflate update metrics.
        srceScriptUrl="${SCRIPT_URL_BASE}/${DLRepoVersion}/${SCRIPT_NAME}.sh"
   else
        srceScriptUrl="${SCRIPT_URL_REPO}/${SCRIPT_NAME}.sh"
   fi

   current_version="$(_GetCurrentFWInstalledLongVersion_)"
   if [ -n "$fwInstalledBranchVer" ]
   then branchVer="$fwInstalledBranchVer"
   else branchVer="$(echo "$current_version" | awk -F '.' '{print $1"."$2}')"
   fi
   branchKey="$(echo "$branchVer" | tr '.' '_')"
   varName="MinSupportedFW_${branchKey}_Ver"

   curl -LSs --retry 4 --retry-delay 5 --retry-connrefused \
        "$srceScriptUrl" -o "$tmpScript" || return 1
   [ -s "$tmpScript" ] || { rm -f "$tmpScript"; return 1; }

   minVers="$(grep -m1 "^readonly ${varName}=" "$tmpScript" | \
             sed -n 's/^readonly [^=]*="\([^"]*\)".*/\1/p')"

   if [ -z "$minVers" ]
   then
       defaultVar="$(grep -m1 \
         '^[[:space:]]*[*])[[:space:]]*MinSupportedFirmwareVers="\$MinSupportedFW_' \
         "$tmpScript" | \
         sed -n 's/.*\$\([A-Za-z0-9_]*\)".*/\1/p')"

       if [ -n "$defaultVar" ]
       then
           minVers="$(grep -m1 "^readonly ${defaultVar}=" "$tmpScript" | \
                     sed -n 's/^readonly [^=]*="\([^"]*\)".*/\1/p')"
       fi
   fi

   rm -f "$tmpScript"

   [ -n "$minVers" ] || return 1
   printf '%s' "$minVers"
   return 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Jan-23] ##
##---------------------------------------##
_CheckNewScriptMinFWBeforeUpdate_()
{
   # Returns 0 if OK (or unknown), 1 if the NEW script requires newer FW. #
   # Sets global NewMinSupportedFirmwareVers when known. #
   local current_version numOfFields numCurrentVers numNewMinVers
   local newMinVers

   # If already known, reuse it (do not re-download / re-parse remote script) #
   if [ -n "$NewMinSupportedFirmwareVers" ] && \
      [ "$NewMinSupportedFirmwareVers" != "TBD" ]
   then
       newMinVers="$NewMinSupportedFirmwareVers"
   else
       newMinVers="$(_GetRemoteMinSupportedFirmwareVers_)" || return 0
       [ -n "$newMinVers" ] || return 0

       # Cache for future calls #
       NewMinSupportedFirmwareVers="$newMinVers"
   fi

   current_version="$(_GetCurrentFWInstalledLongVersion_)"
   numOfFields="$(echo "$current_version" | awk -F '.' '{print NF}')"

   numCurrentVers="$(_FWVersionStrToNum_ "$current_version" "$numOfFields")"
   numNewMinVers="$(_FWVersionStrToNum_ "$newMinVers" "$numOfFields")"

   [ "$numCurrentVers" -lt "$numNewMinVers" ] && return 1
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2026-May-21] ##
##----------------------------------------##
_SCRIPT_UPDATE_()
{
   local current_version

   ScriptUpdateDeclined=false
   if [ $# -gt 0 ] && [ "$1" = "force" ]
   then
       printf "\n${CYANct}Force downloading latest script version...${NOct}\n"
       if ! _CheckForNewScriptUpdates_ -quietcheck
       then return 1
       fi
       printf "${CYANct}Downloading latest version [$DLRepoVersion] of ${SCRIPT_NAME}${NOct}\n"

       current_version="$(_GetCurrentFWInstalledLongVersion_)"
       if ! _CheckNewScriptMinFWBeforeUpdate_
       then
           _WriteVarDefToHelperJSFile_ "minimumScriptFWRequired" "$NewMinSupportedFirmwareVers"
           printf "\n${CRITct}*WARNING*${NOct}: MerlinAU v${DLRepoVersion} "
           printf "requires a newer router firmware version.\n"
           printf "\nCurrent F/W version found: ${REDct}%s${NOct}" "$current_version"
           printf "\nMinimum version supported: ${GRNct}%s${NOct}\n" "$NewMinSupportedFirmwareVers"
           printf "\n${BOLDct}RECOMMENDATION:${NOct}\nUpdate the router firmware first before updating the MerlinAU script.\n"
           if "$isInteractive"
           then
               printf "\n${BOLDct}Continue to download and update the script anyway?${NOct}"
               if ! _WaitForYESorNO_
               then
                   ScriptUpdateDeclined=true
                   printf "\n${GRNct}Update cancelled.${NOct}\n"
                   return 1
               fi
           else
               # Non-interactive (auto-update): do NOT brick the script #
               _SendEMailNotification_ FAILED_SCRIPT_UPDATE_MIN_FW_STATUS
               return 1
           fi
       fi

       if _DownloadScriptFiles_ update
       then
           printf "${CYANct}$SCRIPT_NAME files were successfully updated.${NOct}\n\n"
           if "$mountWebGUI_OK"
           then
               _SetVersionSharedSettings_ local "$DLRepoVersion"
               _SetVersionSharedSettings_ server "$DLRepoVersion"
           fi
           if ! "$isInteractive"
           then
               _SendEMailNotification_ SUCCESS_SCRIPT_UPDATE_STATUS
           fi
           sleep 1
           if "$isInteractive" && { [ $# -lt 2 ] || [ -z "$2" ] ; }
           then
               _ReleaseLock_
               exec "$ScriptFilePath"
               exit 0
           else
               return 0  #Unattended#
           fi
       else
           if ! "$isInteractive"
           then
               _SendEMailNotification_ FAILED_SCRIPT_UPDATE_STATUS
           fi
           return 1
       fi
   fi

   ! _CheckForNewScriptUpdates_ && return 1

   if "$ScriptUpdateDeclined"
   then
       ScriptUpdateDeclined=false
       return 0
   fi

   clear
   _ShowLogo_

   printf "\n${YLWct}Script Update Utility${NOct}\n\n"
   printf "${CYANct}Version Currently Installed:  ${YLWct}${SCRIPT_VERSION}${NOct}\n"
   printf "${CYANct}Update Version Available Now: ${YLWct}${DLRepoVersion}${NOct}\n\n"

   if "$mountWebGUI_OK"
   then _SetVersionSharedSettings_ server "$DLRepoVersion"
   fi

   current_version="$(_GetCurrentFWInstalledLongVersion_)"
   if ! _CheckNewScriptMinFWBeforeUpdate_
   then
       _WriteVarDefToHelperJSFile_ "minimumScriptFWRequired" "$NewMinSupportedFirmwareVers"
       printf "\n${CRITct}*WARNING*${NOct}: MerlinAU v${DLRepoVersion} "
       printf "requires a newer router firmware version.\n"
       printf "\nCurrent F/W version found: ${REDct}%s${NOct}" "$current_version"
       printf "\nMinimum version supported: ${GRNct}%s${NOct}\n" "$NewMinSupportedFirmwareVers"
       printf "\n${BOLDct}RECOMMENDATION:${NOct}\nUpdate the router firmware first before updating the MerlinAU script.\n\n"
   fi

   if [ "$SCRIPT_VERSION" = "$DLRepoVersion" ] && \
      { [ -z "$DLRepoBuildNum" ] || [ "$DLRepoBuildNum" = "$ScriptBuildNum" ]; }
   then
      echo -e "${CYANct}You are on the latest version! Would you like to download anyway?${NOct}"
      echo -e "${CYANct}This will overwrite your currently installed version.${NOct}"
      if _WaitForYESorNO_
      then
          printf "\n\n${CYANct}Downloading $SCRIPT_NAME $DLRepoVersion version.${NOct}\n"

          if _DownloadScriptFiles_ update
          then
              if "$mountWebGUI_OK"
              then _SetVersionSharedSettings_ local "$DLRepoVersion"
              fi
              printf "\n${CYANct}Download successful!${NOct}\n"
              printf "$(date) - Successfully updated $SCRIPT_NAME v${DLRepoVersion}\n"
              printf "${CYANct}Restarting script...${NOct}\n"
              sleep 1
              _ReleaseLock_
              exec "$ScriptFilePath"
              exit 0
          fi
      else
          printf "\n\n${GRNct}Exiting Script Update Utility...${NOct}\n"
          sleep 1
          return 0
      fi
   elif [ "$scriptUpdateNotify" != "0" ]
   then
      if [ -n "$DLRepoBuildNum" ] && [ "$DLRepoBuildNum" -gt "$ScriptBuildNum" ]
      then echo -e "${CYANct}Developer update with timestamp $DLRepoBuildNum available!${NOct}"
      fi 
      echo -e "${CYANct}Bingo! New version available! Would you like to update now?${NOct}"
      if _WaitForYESorNO_
      then
          printf "\n\n${CYANct}Downloading $SCRIPT_NAME $DLRepoVersion version.${NOct}\n"

          if _DownloadScriptFiles_ update
          then
              if "$mountWebGUI_OK"
              then _SetVersionSharedSettings_ local "$DLRepoVersion"
              fi
              printf "\n${CYANct}Download successful!${NOct}\n"
              printf "\n$(date) - Successfully updated $SCRIPT_NAME v${DLRepoVersion}\n"
              printf "${CYANct}Restarting script...${NOct}\n"
              sleep 1
              _ReleaseLock_
              exec "$ScriptFilePath"
              exit 0
          else
              _WaitForEnterKey_
              return 1
          fi
      else
          printf "\n\n${GRNct}Exiting Script Update Utility...${NOct}\n"
          sleep 1
          return 0
      fi
   fi
}

##-------------------------------------##
## Added by Martinski W. [2026-Feb-22] ##
##-------------------------------------##
ScriptUpdateFromAMTM()
{
    local retCode=1

    ScriptAutoUpdateSetting="$(Get_Custom_Setting Allow_Script_Auto_Update)"
    if ! "$doScriptUpdateFromAMTM" || \
       [ "$ScriptAutoUpdateSetting" = "ENABLED" ]
    then
        printf "Automatic script updates via AMTM are currently disabled.\n\n"
        return 1
    fi
    if [ $# -gt 0 ] && [ "$1" = "check" ]
    then return 0
    fi
    if _AcquireLock_ cliFileLock
    then
        _SCRIPT_UPDATE_ force unattended
        retCode="$?"
        _ReleaseLock_ cliFileLock
    fi
    return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2026-May-21] ##
##----------------------------------------##
_CheckForNewScriptUpdates_()
{
   local verStr  DLScriptVerPath="${SCRIPT_VERPATH}.DL.TMP"
   echo
   DLRepoVersion="$SCRIPT_VERSION"
   if [ -s "$SCRIPT_VERPATH" ]
   then
       if verStr="$(_GetDLScriptVersion_ "$SCRIPT_VERPATH")"
       then
           DLRepoVersion="$(echo "$verStr" | awk -F '|' '{print $1}')"
           DLRepoBuildNum="$(echo "$verStr" | awk -F '|' '{print $2}')"
           ScriptBuildNum="$DLRepoBuildNum"
       fi
   fi

   if ! _CurlFileDownload_ "version.txt" "$DLScriptVerPath"
   then
       Say "${REDct}**ERROR**${NOct}: Unable to download latest version file for $SCRIPT_NAME."
       scriptUpdateNotify=0
       return 1
   fi

   if verStr="$(_GetDLScriptVersion_ "$DLScriptVerPath")"
   then
       DLRepoVersion="$(echo "$verStr" | awk -F '|' '{print $1}')"
       DLRepoBuildNum="$(echo "$verStr" | awk -F '|' '{print $2}')"
   fi
   rm -f "$DLScriptVerPath"

   if [ -z "$DLRepoVersion" ]
   then
       Say "${REDct}**ERROR**${NOct}: Variable for downloaded version is empty."
       scriptUpdateNotify=0
       return 1
   fi

   DLRepoVersionNum="$(_ScriptVersionStrToNum_ "$DLRepoVersion")"
   ScriptVersionNum="$(_ScriptVersionStrToNum_ "$SCRIPT_VERSION")"

   if [ "$DLRepoVersionNum" -gt "$ScriptVersionNum" ] || \
      {
        [ "$DLRepoBuildNum" -gt "$ScriptBuildNum" ] && \
        [ "$DLRepoVersionNum" -eq "$ScriptVersionNum" ]
      }
   then
       if ! _CheckNewScriptMinFWBeforeUpdate_
       then
           _WriteVarDefToHelperJSFile_ "minimumScriptFWRequired" "$NewMinSupportedFirmwareVers"
       else 
           _WriteVarDefToHelperJSFile_ "minimumScriptFWRequired" "TBD"
       fi
       scriptUpdateNotify="New script update available.
${REDct}v${SCRIPT_VERSION}${NOct} --> ${GRNct}v${DLRepoVersion}${NOct}"
       _WriteVarDefToHelperJSFile_ "isScriptUpdateAvailable" "$DLRepoVersion"

       if [ $# -gt 0 ] && [ "$1" = "-quietcheck" ]
       then return 0
       fi
       Say "$myLAN_HostName - A new script version update (v$DLRepoVersion) is available to download."
       if [ "$ScriptAutoUpdateSetting" = "ENABLED" ]
       then
           if "$isInteractive" && { [ $# -eq 0 ] || [ -z "$1" ] ; }
           then
               _SCRIPT_UPDATE_ force
           else
               _SCRIPT_UPDATE_ force unattended
           fi
       fi
   else
       scriptUpdateNotify=0
       _WriteVarDefToHelperJSFile_ "minimumScriptFWRequired" "TBD"
       _WriteVarDefToHelperJSFile_ "isScriptUpdateAvailable" "TBD"
   fi
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2023-Nov-22] ##
##----------------------------------------##
_GetLatestFWUpdateVersionFromRouter_()
{
   local retCode=0  webState  newVersionStr

   webState="$(nvram get webs_state_flag)"
   if [ -z "$webState" ] || [ "$webState" -eq 0 ]
   then retCode=1 ; fi

   newVersionStr="$(nvram get webs_state_info | sed 's/_/./g')"
   if [ $# -eq 0 ] || [ -z "$1" ]
   then
       newVersionStr="$(echo "$newVersionStr" | awk -F '-' '{print $1}')"
   fi

   [ -z "$newVersionStr" ] && retCode=1
   echo "$newVersionStr" ; return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2026-Apr-06] ##
##-------------------------------------##
_Check_PostReboot_FWUpdate_Setup_()
{
   local fwInstalledVersion  savedInstalledVersion  savedNewUpdateVersion
   local emailHookPresent=false

   if [ ! -s "$saveEMailInfoMsg" ]
   then return 1
   fi

   # Record the firmware result even if email is temporarily unavailable. #
   fwInstalledVersion="$(_GetCurrentFWInstalledLongVersion_)"
   #-----------------------------------------------------------#
   # Remove "_rog" or "_tuf" or -gHASHVALUES suffix to avoid 
   # version comparison failure. Keep 'Beta' & 'Alpha' tags.
   #-----------------------------------------------------------#
   fwInstalledVersion="$(echo "$fwInstalledVersion" | sed -E 's/(_(rog|tuf)|-g[0-9a-f]{10})$//')"

   savedInstalledVersion="$(grep "^FW_InstalledVersion=" "$saveEMailInfoMsg" | awk -F '=' '{print $2}')"
   savedNewUpdateVersion="$(grep "^FW_NewUpdateVersion=" "$saveEMailInfoMsg" | awk -F '=' '{print $2}')"
   if [ -n "$savedInstalledVersion" ] && \
      [ -n "$savedNewUpdateVersion" ] && \
      [ "$savedNewUpdateVersion" = "$fwInstalledVersion" ]
   then
       Say "Flashing of new F/W Update version ${fwInstalledVersion} for the ${MODEL_ID} router was successful."
       Update_Custom_Settings FW_New_Update_Notification_Vers TBD
       Update_Custom_Settings FW_New_Update_Expected_Run_Date TBD
   fi

   if [ "$(Get_Custom_Setting CheckChangeLog)" = "ENABLED" ]
   then
      Update_Custom_Settings "FW_New_Update_Changelog_Approval" "TBD"
   fi

   if [ -f "$hookScriptFPath" ] && \
      grep -qE "$POST_UPDATE_EMAIL_SCRIPT_JOB" "$hookScriptFPath"
   then
       emailHookPresent=true
   fi

   # Keep a complete notification until delivery succeeds. #
   if [ "$sendEMailNotificationsFlag" != "ENABLED" ] || \
      [ -z "$savedInstalledVersion" ] || [ -z "$savedNewUpdateVersion" ]
   then
       rm -f "$saveEMailInfoMsg"
       if "$emailHookPresent"
       then
           _DelPostUpdateEmailNotifyScriptHook_
       fi
   elif ! "$emailHookPresent"
   then
       # services-start may have already passed the missing job this boot. #
       _AddPostUpdateEmailNotifyScriptHook_
       sh "$ScriptFilePath" postUpdateEmail &
   fi
}

##-------------------------------------##
## Added by Martinski W. [2026-Apr-06] ##
##-------------------------------------##
_Do_PostReboot_FWUpdate_Setup_()
{
   local fwInstalledVersion  fwNewUpdateVersion

   if ! "$offlineUpdateTrigger"
   then fwNewUpdateVersion="$(_GetLatestFWUpdateVersionFromRouter_ 1)"
   else fwNewUpdateVersion="$(Get_Custom_Setting FW_New_Update_Notification_Vers)"
   fi

   fwInstalledVersion="$(_GetCurrentFWInstalledLongVersion_)"
   #-----------------------------------------------------------#
   # Remove "_rog" or "_tuf" or -gHASHVALUES suffix to avoid 
   # version comparison failure. Keep 'Beta' & 'Alpha' tags.
   #-----------------------------------------------------------#
   fwInstalledVersion="$(echo "$fwInstalledVersion" | sed -E 's/(_(rog|tuf)|-g[0-9a-f]{10})$//')"

   {
      echo "FW_InstalledVersion=$fwInstalledVersion"
      echo "FW_NewUpdateVersion=$fwNewUpdateVersion"
   } > "$saveEMailInfoMsg"

   # The sender loads the email profile after the router starts. #
   if [ "$sendEMailNotificationsFlag" != "ENABLED" ]
   then
       return 1
   fi

   _AddPostUpdateEmailNotifyScriptHook_
}

##----------------------------------------##
## Modified by Martinski W. [2026-Apr-06] ##
##----------------------------------------##
_CreateEMailContent_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local fwInstalledVersion  fwNewUpdateVersion
   local savedInstalledVersion  savedNewUpdateVersion
   local subjectStrTag  subjectStr  emailBodyTitle=""  release_version

   rm -f "$tempEMailContent" "$tempEMailBodyMsg"

   if [ "$1" = AGGREGATED_UPDATE_NOTIFICATION ]
   then subjectStrTag="F/W Update Available"
   else subjectStrTag="F/W Update Status"
   fi
   if echo "$1" | grep -q '._SCRIPT_UPDATE_.'
   then subjectStrTag="Script Update Status"
   fi
   if [ "$1" = AGGREGATED_UPDATE_NOTIFICATION ]
   then subjectStr="$subjectStrTag for AiMesh Node(s)"
   else subjectStr="$subjectStrTag for $MODEL_ID"
   fi

   if ! "$offlineUpdateTrigger"
   then
        fwNewUpdateVersion="$(_GetLatestFWUpdateVersionFromRouter_ 1)"
   else
        fwNewUpdateVersion="$(Get_Custom_Setting FW_New_Update_Notification_Vers)"
   fi

   fwInstalledVersion="$(_GetCurrentFWInstalledLongVersion_)"
   #-----------------------------------------------------------#
   # Remove "_rog" or "_tuf" or -gHASHVALUES suffix to avoid 
   # version comparison failure. Keep 'Beta' & 'Alpha' tags.
   #-----------------------------------------------------------#
   fwInstalledVersion="$(echo "$fwInstalledVersion" | sed -E 's/(_(rog|tuf)|-g[0-9a-f]{10})$//')"

   case "$1" in
       FW_UPDATE_TEST_EMAIL)
           emailBodyTitle="Testing Email Notification"
           {
             echo "This is a TEST of the F/W Update email notification from the <b>${MODEL_ID}</b> router."
             printf "\nThe F/W version that is currently installed:\n<b>${fwInstalledVersion}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       NEW_FW_UPDATE_STATUS)
           emailBodyTitle="New Firmware Update for ASUS Router"
           {
             echo "A new F/W Update version <b>${fwNewUpdateVersion}</b> is available for the <b>${MODEL_ID}</b> router."
             printf "\nThe F/W version that is currently installed:\n<b>${fwInstalledVersion}</b>\n"
             printf "\nNumber of days to postpone flashing the new F/W Update version: <b>${FW_UpdatePostponementDays}</b>\n"
             printf "\nPlease click here to review the changelog:\n"
             if "$isGNUtonFW"
             then
                 printf "${GnutonChangeLogURL}\n"
             else
                 printf "${MerlinChangeLogURL}\n"
             fi
             [ "$FW_UpdateExpectedRunDate" != "TBD" ] && \
             printf "\nThe firmware update is expected to occur on: <b>${FW_UpdateExpectedRunDate}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       AGGREGATED_UPDATE_NOTIFICATION)
           # A later node may be busy or offline. Use the queued entries only.
           if [ ! -s "$tempNodeEMailList" ]
           then
               Say "Unable to send the AiMesh notification. No nodes were queued."
               return 1
           fi
           emailBodyTitle="New Firmware Update(s) for AiMesh Node(s)"
           {
             echo "The following AiMesh Node(s) have a new F/W Update version available:"
             cat "$tempNodeEMailList"
           } > "$tempEMailBodyMsg" || return 1
           ;;
       START_FW_UPDATE_STATUS)
           emailBodyTitle="New Firmware Flash Started"
           {
             echo "Started flashing the new F/W Update version <b>${fwNewUpdateVersion}</b> on the <b>${MODEL_ID}</b> router."
             printf "\nThe F/W version that is currently installed:\n<b>${fwInstalledVersion}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       FAILED_USB_DRIVE_UNMOUNT)
           emailBodyTitle="USB Drive Unmount Failed"
           {
             echo "Unable to unmount the USB-attached drive before the F/W Update flash was started on the <b>${MODEL_ID}</b> router."
             printf "\nThe USB drive was likely in a busy state.\n"
           } > "$tempEMailBodyMsg"
           ;;
       SUCCESS_SCRIPT_UPDATE_STATUS)
           if [ -s "$SCRIPT_VERPATH" ]
           then
               if verStr="$(_GetDLScriptVersion_ "$SCRIPT_VERPATH")"
               then
                   NEW_SCRIPT_VERSION="$(echo "$verStr" | awk -F '|' '{print $1}')"
               fi
           fi
           emailBodyTitle="MerlinAU Script Update Installed"
           {
             echo "The new MerlinAU Script Update version <b>${DLRepoVersion}</b> has been successfully installed on your <b>${MODEL_ID}</b> router."
             printf "\nThe currently installed script version is: <b>${NEW_SCRIPT_VERSION}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       FAILED_SCRIPT_UPDATE_MIN_FW_STATUS)
           # Use already-known minimum version requirement if available; #
           # otherwise, attempt to compute it again from remote script #
           minFwRequired="$NewMinSupportedFirmwareVers"
           if [ -z "$minFwRequired" ]
           then
               minFwRequired="$(_GetRemoteMinSupportedFirmwareVers_ 2>/dev/null)"
           fi
           [ -z "$minFwRequired" ] && minFwRequired="TBD"

           emailBodyTitle="MerlinAU Script Update Blocked (Unsupported Firmware)"
           {
             echo "MerlinAU did NOT install the new Script Update version <b>${DLRepoVersion}</b> on your <b>${MODEL_ID}</b> router."
             echo "Reason: Your router firmware is below the minimum firmware version supported by the new MerlinAU update."
             printf "\nCurrent router firmware version installed:\n<b>${fwInstalledVersion}</b>\n"
             printf "\nMinimum firmware version supported by MerlinAU v${DLRepoVersion}:\n<b>${minFwRequired}</b>\n"
             printf "\nThe installed script version remains: <b>${SCRIPT_VERSION}</b>\n"
             printf "\nRECOMMENDATION:\nUpdate the router firmware first, then try again to update the MerlinAU script.\n"
           } > "$tempEMailBodyMsg"
           ;;
       FAILED_SCRIPT_UPDATE_STATUS)
           emailBodyTitle="MerlinAU Script Update Failed"
           {
             echo "Failed to install the new MerlinAU Script Update version <b>${DLRepoVersion}</b> on your <b>${MODEL_ID}</b> router."
             printf "\nThe installed script version remains: <b>${SCRIPT_VERSION}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       STOP_FW_UPDATE_APPROVAL)
           emailBodyTitle="WARNING"
           high_risk_regex="$(printf '%s\n' "$high_risk_terms" | sed 's/ /[[:space:]]+/g')"
           if "$isEMailFormatHTML"
           then
               # Highlight high-risk terms using HTML with a yellow background #
               highlighted_changelog_contents="$(
                   printf '%s\n' "$changelog_contents" | \
                   sed -E ":a;N;\$!ba; \
                           s/(${high_risk_regex})/<span style='background-color:yellow;'>\\1<\\/span>/Ig")"
           else
               # Step 1: Enclose matched terms with unique markers that don't conflict with '>' and '<' #
               highlighted_changelog_contents="$(
                   printf '%s\n' "$changelog_contents" | \
                   awk -v regex="$high_risk_regex" '
                   BEGIN { IGNORECASE = 1 }
                   { buf = buf $0 ORS }   # slurp into buf #
                   END {
                       out = ""
                       while (match(buf, regex)) {
                           pre  = substr(buf, 1, RSTART - 1)
                           hit  = substr(buf, RSTART, RLENGTH)
                           buf  = substr(buf, RSTART + RLENGTH)   # delete hit + prefix #
                           out  = out pre ">" toupper(hit) "<"    # grow output #
                       }
                       out = out buf   # tail with no more matches #
                       printf "%s", out
                   }')"
           fi
           {
               echo "Found high-risk phrases in the changelog file while Auto-Updating to version <b>${fwNewUpdateVersion}</b> on the <b>${MODEL_ID}</b> router."
               echo "Changelog contents include the following changes:"
               echo "$highlighted_changelog_contents"
               printf "\nPlease run script interactively to approve this F/W Update from current version:\n<b>${fwInstalledVersion}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       NEW_BM_BACKUP_FAILED)
           emailBodyTitle="WARNING"
           {
             echo "Backup failed during the F/W Update process to version <b>${fwNewUpdateVersion}</b> on the <b>${MODEL_ID}</b> router."
             echo "Flashing the F/W Update on the <b>${MODEL_ID}</b> router is now cancelled."
             printf "\nPlease check <b>backupmon.sh</b> configuration and retry F/W Update from current version:\n<b>${fwInstalledVersion}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       FAILED_FW_UNZIP_STATUS)
           emailBodyTitle="**ERROR**"
           {
             echo "Unable to decompress the F/W Update ZIP file for version <b>${fwNewUpdateVersion}</b> on the <b>${MODEL_ID}</b> router."
             echo "Flashing the F/W Update on the <b>${MODEL_ID}</b> router is now cancelled due to decompress error."
             printf "\nPlease retry F/W Update from current version:\n<b>${fwInstalledVersion}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       FAILED_FW_PGP_STATUS)
           emailBodyTitle="**ERROR**"
           {
             echo "Unable to verify the F/W Update ZIP file for version <b>${fwNewUpdateVersion}</b> on the <b>${MODEL_ID}</b> router."
             echo "Flashing the F/W Update on the <b>${MODEL_ID}</b> router is now cancelled."
             printf "\nPlease check the MerlinAU log for details.\n"
           } > "$tempEMailBodyMsg"
           ;;
       FAILED_FW_CHECKSUM_STATUS)
           emailBodyTitle="**ERROR**"
           {
             echo "Checksum verification failed during the F/W Update process to version <b>${fwNewUpdateVersion}</b> on the <b>${MODEL_ID}</b> router."
             echo "Flashing the F/W Update on the <b>${MODEL_ID}</b> router is now cancelled due to checksum mismatch."
             printf "\nPlease retry F/W Update from current version:\n<b>${fwInstalledVersion}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       FAILED_FW_UPDATE_STATUS)
           emailBodyTitle="**ERROR**"
           {
             echo "Flashing of new F/W Update version <b>${fwNewUpdateVersion}</b> for the <b>${MODEL_ID}</b> router failed."
             printf "\nThe F/W version that is currently installed:\n<b>${fwInstalledVersion}</b>\n"
           } > "$tempEMailBodyMsg"
           ;;
       POST_REBOOT_FW_UPDATE_STATUS)
           if [ ! -s "$saveEMailInfoMsg" ]
           then
               Say "${REDct}**ERROR**${NOct}: Unable to send post-update email notification [No saved info file]."
               return 1
           fi
           savedInstalledVersion="$(grep "^FW_InstalledVersion=" "$saveEMailInfoMsg" | awk -F '=' '{print $2}')"
           savedNewUpdateVersion="$(grep "^FW_NewUpdateVersion=" "$saveEMailInfoMsg" | awk -F '=' '{print $2}')"
           if [ -z "$savedInstalledVersion" ] || [ -z "$savedNewUpdateVersion" ]
           then
               Say "${REDct}**ERROR**${NOct}: Unable to send post-update email notification [Saved info is empty]."
               rm -f "$saveEMailInfoMsg"
               return 1
           fi
           if [ "$savedNewUpdateVersion" = "$fwInstalledVersion" ]
           then
              Update_Custom_Settings FW_New_Update_Notification_Vers TBD
              Update_Custom_Settings FW_New_Update_Expected_Run_Date TBD
              emailBodyTitle="Successful Firmware Update"
              {
                echo "Flashing of new F/W Update version <b>${fwInstalledVersion}</b> for the <b>${MODEL_ID}</b> router was successful."
                printf "\nThe F/W version that was previously installed:\n<b>${savedInstalledVersion}</b>\n"
              } > "$tempEMailBodyMsg"
           else
              emailBodyTitle="**ERROR**"
              {
                echo "Flashing of new F/W Update version <b>${savedNewUpdateVersion}</b> for the <b>${MODEL_ID}</b> router failed."
                printf "\nThe F/W version that is currently installed:\n<b>${fwInstalledVersion}</b>\n"
              } > "$tempEMailBodyMsg"
           fi
           ;;
       *) return 1
           ;;
   esac

   ! "$isEMailFormatHTML" && sed -i 's/[<]b[>]//g ; s/[<]\/b[>]//g' "$tempEMailBodyMsg"

   ## Header-1a ##
   cat <<EOF > "$tempEMailContent"
From: "$FROM_NAME" <$FROM_ADDRESS>
To: "$TO_NAME" <$TO_ADDRESS>
EOF

   [ -n "$CC_ADDRESS_OK" ] && \
   printf "Cc: \"$CC_NAME\" <$CC_ADDRESS>\n" >> "$tempEMailContent"

   # Prefix the subject when a native profile has a custom router name. #
   if [ "$emailConfigSource" = native ] && [ "$FRIENDLY_ROUTER_NAME" != "$MODEL_ID" ]
   then
       subjectStr="[$FRIENDLY_ROUTER_NAME] $subjectStr"
   fi

   ## Header-1b ##
   cat <<EOF >> "$tempEMailContent"
Subject: $subjectStr
Date: $(date -R)
EOF

   if "$isEMailFormatHTML"
   then
       cat <<EOF >> "$tempEMailContent"
MIME-Version: 1.0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

<!DOCTYPE html><html>
<head><meta http-equiv="Content-Type" content="text/html; charset=UTF-8"></head>
<body><h2>${emailBodyTitle}</h2>
<div style="color:black; font-family: sans-serif; font-size:130%;"><pre>
EOF
    else
        cat <<EOF >> "$tempEMailContent"
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

EOF
       [ -n "$emailBodyTitle" ] && \
       printf "%s\n\n" "$emailBodyTitle" >> "$tempEMailContent"
   fi

   ## Email Body ##
   if ! cat "$tempEMailBodyMsg" >> "$tempEMailContent"
   then
       rm -f "$tempEMailBodyMsg" "$tempEMailContent"
       return 1
   fi

   ## Footer ##
   if "$isEMailFormatHTML"
   then
       cat <<EOF >> "$tempEMailContent"

Sent by the "<b>${ScriptFNameTag}</b>" script.
From the "<b>${FRIENDLY_ROUTER_NAME}</b>" router.

$(date +"$theEMailDateTimeFormat")
</pre></div></body></html>
EOF
   else
       cat <<EOF >> "$tempEMailContent"

Sent by the "${ScriptFNameTag}" script.
From the "${FRIENDLY_ROUTER_NAME}" router.

$(date +"$theEMailDateTimeFormat")
EOF
   fi

   rm -f "$tempEMailBodyMsg"
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-10] ##
##----------------------------------------##
_ReadAMTMEMailConfig_()
{
   local profileFile  profileFields  shellFlags="$-"

   # Require both amtm files to be readable and nonempty for an import. #
   if [ "${1:-}" = import ]
   then
       for profileFile in "$amtmMailConfFile" "$amtmMailPswdFile"
       do
           if [ ! -f "$profileFile" ] || [ ! -r "$profileFile" ] || \
              [ ! -s "$profileFile" ]
           then
               return 1
           fi
       done
   fi

   ## Read the amtm settings in a subshell to isolate errors under set -u. ##
   if ! profileFields="$(
       PASSWORD=""

       # Only an import requires a successful exit status from the file. #
       if ! . "$amtmMailConfFile" >/dev/null && [ "${1:-}" = import ]
       then
           exit 1
       fi

       if [ -z "$TO_NAME" ] || [ -z "$USERNAME" ] || \
          [ -z "$FROM_ADDRESS" ] || [ -z "$TO_ADDRESS" ] || \
          [ -z "$SMTP" ] || [ -z "$PORT" ] || [ -z "$PROTOCOL" ] || \
          [ -z "$emailPwEnc" ] || [ "$PASSWORD" = "PUT YOUR PASSWORD HERE" ]
       then
           exit 1
       fi

       printf '%s\034' "$FROM_NAME" "$TO_NAME" "$FROM_ADDRESS" "$TO_ADDRESS" \
           "$USERNAME" "$SMTP" "$PORT" "$PROTOCOL" "$CC_NAME" "$CC_ADDRESS" \
           "$FRIENDLY_ROUTER_NAME" "$SSL_FLAG" "$emailPwEnc"
   )" 2>/dev/null
   then
       return 1
   fi

   # The native settings file stores each field on a single line. #
   if [ "${1:-}" = import ]
   then
       case "$profileFields" in
           *'
'*) return 1 ;;
       esac
   fi

   ## Split on the field separator only, preserving spaces and newlines. ##
   local IFS="$(printf '\034')"

   # Disable pathname expansion while splitting the fields. #
   set -f
   set -- $profileFields

   # Restore the caller's pathname expansion setting. #
   case "$shellFlags" in
       *f*) ;;  # Pathname expansion was already disabled. #
         *) set +f ;;
   esac

   if [ "$#" -ne 13 ]
   then
       return 1
   fi

   FROM_NAME="$1"
   TO_NAME="$2"
   FROM_ADDRESS="$3"
   TO_ADDRESS="$4"

   USERNAME="$5"
   SMTP="$6"
   PORT="$7"
   PROTOCOL="$8"

   CC_NAME="$9"
   CC_ADDRESS="${10}"
   FRIENDLY_ROUTER_NAME="${11}"
   SSL_FLAG="${12}"
   emailPwEnc="${13}"
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_ValidEMailServer_()
{
   # Accept SMTP and SMTPS regardless of letter case. #
   case "$PROTOCOL" in
       [Ss][Mm][Tt][Pp]|[Ss][Mm][Tt][Pp][Ss]) ;;
       *) return 1 ;;
   esac

   # Limit the port to 1-5 digits before checking its numeric range. #
   case "$PORT" in
       ''|*[!0-9]*|??????*) return 1 ;;
   esac

   [ -n "$SMTP" ] && [ "$PORT" -ge 1 ] && [ "$PORT" -le 65535 ]
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_ValidNativeEMail_()
{
   local fieldValue

   # The optional router name must start and end with a letter or digit. #
   case "$FRIENDLY_ROUTER_NAME" in
       ?|[-_]*|*[-_]|*[!a-zA-Z0-9_-]*) return 1 ;;
   esac

   if [ "${#FRIENDLY_ROUTER_NAME}" -gt 16 ]
   then
       return 1
   fi

   ## Check the SMTP server, protocol and port. ##
   if ! _ValidEMailServer_
   then
       return 1
   fi

   case "$SMTP" in
       ''|[!a-zA-Z0-9]*|*[!a-zA-Z0-9.-]*|*..*|*[-.]) return 1 ;;
   esac

   ## Check the sender and recipient addresses and display names. ##
   for fieldValue in "$FROM_ADDRESS" "$TO_ADDRESS"
   do
       case "$fieldValue" in
           *@*@*|*[!a-zA-Z0-9._%+@-]*) return 1 ;;
           ?*@?*) ;;
           *) return 1 ;;
       esac
   done

   case "$FROM_NAME$TO_NAME" in
       *[[:cntrl:]]*|*\"*|*\\*) return 1 ;;
   esac
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_ReadNativeEMailConfig_()
{
   local decoded  canonical

   ## Read the fields in the order returned by Get_Custom_Setting. ##
   if ! {
       IFS= read -r SMTP &&
       IFS= read -r PORT &&
       IFS= read -r PROTOCOL &&
       IFS= read -r FROM_ADDRESS &&
       IFS= read -r FROM_NAME &&
       IFS= read -r TO_ADDRESS &&
       IFS= read -r TO_NAME &&
       IFS= read -r FRIENDLY_ROUTER_NAME &&
       IFS= read -r emailCredsENC
   } <<PROFILE
$1
PROFILE
   then
       return 1
   fi

   TO_NAME="${TO_NAME:-$TO_ADDRESS}"

   if ! _ValidNativeEMail_
   then
       return 1
   fi

   # Reject malformed or partially decoded credentials. #
   if ! decoded="$(printf '%s' "$emailCredsENC" | openssl base64 -d -A)" || \
      ! canonical="$(_EncodeCredentials_ "${decoded%%:*}" "${decoded#*:}")" || \
      [ "$canonical" != "$emailCredsENC" ]
   then
       return 1
   fi

   # A password may contain additional colons. #
   case "$decoded" in
       :*|*[[:cntrl:]]*) return 1 ;;
       ?*:?*) USERNAME="${decoded%%:*}" ;;
       *) return 1 ;;
   esac

   # Only the sender needs the password. Reuse its local variable for this send. #
   if [ "${2:-}" = send ]
   then
       mailpswd="${decoded#*:}"
   fi
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_LoadEMailConfig_()
{
   local profile  action="${2:-}"
   local errorMessage="Email configuration missing or invalid."

   ## Clear the previous profile before selecting an email source. ##
   isEMailConfigReady=false
   hasNativeEMail=false
   emailConfigSource=""

   FROM_NAME=""  FROM_ADDRESS=""
   TO_NAME=""    TO_ADDRESS=""
   CC_NAME=""    CC_ADDRESS=""
   FRIENDLY_ROUTER_NAME=""

   SMTP=""  PORT=""  PROTOCOL=""
   USERNAME=""  SSL_FLAG=""
   emailPwEnc=""  emailCredsENC=""

   if [ "$action" = new ]
   then
       # Manual setup starts with a blank account, even when amtm is active. #
       PROTOCOL=smtp
       FROM_NAME="$ScriptFNameTag"
       return 0
   elif [ "$action" = import ]
   then
       # Older amtm profiles may omit the OpenSSL option. #
       emailPwEnc=legacy
       if _ReadAMTMEMailConfig_ import && _ValidEMailServer_
       then
           emailConfigSource=amtm
       fi
   elif ! profile="$(Get_Custom_Setting email_smtp_profile)"
   then
       # A damaged profile must never silently switch accounts. #
       hasNativeEMail=true
   elif [ -n "$profile" ]
   then
       hasNativeEMail=true
       if _ReadNativeEMailConfig_ "$profile" "$action"
       then
           emailConfigSource=native
       fi
   elif [ ! -f "$amtmMailConfFile" ] || [ ! -f "$amtmMailPswdFile" ]
   then
       errorMessage="Unable to send email notification [No config file]."
   elif _ReadAMTMEMailConfig_
   then
       emailConfigSource=amtm
   else
       errorMessage="Unable to send email notification [Empty variables]."
   fi

   if [ -z "$emailConfigSource" ]
   then
       if [ "${1:-}" = 1 ]
       then
           Say "${REDct}**ERROR**${NOct}: $errorMessage"
       fi
       return 1
   fi

   ## Apply MerlinAU notification and format preferences. ##
   _LoadEMailPreferences_

   # Fill missing CC fields only when both MerlinAU values are configured. #
   if [ -n "$sendEMail_CC_Name" ] && [ "$sendEMail_CC_Name" != "TBD" ] && \
      [ -n "$sendEMail_CC_Address" ] && [ "$sendEMail_CC_Address" != "TBD" ]
   then
       CC_NAME="${CC_NAME:-$sendEMail_CC_Name}"
       CC_ADDRESS="${CC_ADDRESS:-$sendEMail_CC_Address}"
   fi

   isEMailConfigReady=true
   return 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_GetEMailPassword_()
{
   if ! "$isEMailConfigReady"
   then
       return 1
   fi

   local decoded

   case "$emailConfigSource" in
       native)
           # Return everything after the first colon in the saved credentials. #
           if ! decoded="$(printf '%s' "$emailCredsENC" | openssl base64 -d -A)"
           then
               return 1
           fi

           printf '%s' "${decoded#*:}"
           ;;
       amtm)
           # Older amtm profiles use the default OpenSSL options. #
           set -- "$emailPwEnc"

           if [ "$emailPwEnc" = legacy ]
           then
               set --
           fi

           openssl aes-256-cbc "$@" -d -in "$amtmMailPswdFile" \
               -pass pass:ditbabot,isoi
           ;;
       *)
           return 1
           ;;
   esac
}

##----------------------------------------##
## Modified by Martinski W. [2026-Apr-06] ##
##----------------------------------------##
_SendEMailNotification_()
{
   if [ $# -eq 0 ] || [ -z "$1" ]
   then
       return 1
   fi

   local curlFlags="-vLSs"  manualTest=false
   local CC_ADDRESS_OK=""  mailpswd=""
   local curlRetCode  statusCODE  statusSTRx  httpStatusSTR

   # Only an interactive test may bypass disabled notifications. #
   if [ "$1" = FW_UPDATE_TEST_EMAIL ] && [ "${2:-}" = -manual ]
   then
       if ! "$isInteractive"
       then
           return 1
       fi
       manualTest=true
   elif [ "$sendEMailNotificationsFlag" != ENABLED ]
   then
       return 1
   fi

   # Reload once and respect any change to the notification preference. #
   if ! _LoadEMailConfig_ 1 send
   then
       return 1
   fi

   if ! "$manualTest" && [ "$sendEMailNotificationsFlag" != ENABLED ]
   then
       return 1
   fi

   # Use the same CC recipient for the preview and the outgoing message. #
   if [ -n "$CC_NAME" ] && [ -n "$CC_ADDRESS" ]
   then
       CC_ADDRESS_OK=TRUE
   fi

   ## Confirm a Manual Test Email ##
   if "$manualTest"
   then
       printf "\nTest recipient: ${GRNct}%s${NOct}\n" "$TO_ADDRESS"

       if [ -n "$CC_ADDRESS_OK" ]
       then
           printf "CC: ${GRNct}%s${NOct}\n" "$CC_ADDRESS"
       fi

       if ! _WaitForYESorNO_ 'Send a test email now?'
       then
           return 1
       fi
   fi

   ## Prepare the Email Message ##
   FROM_NAME="${FROM_NAME:-$ScriptFNameTag}"
   FRIENDLY_ROUTER_NAME="${FRIENDLY_ROUTER_NAME:-$MODEL_ID}"

   if ! _CreateEMailContent_ "$1"
   then
       return 1
   fi

   if "$isInteractive"
   then
       printf "\nSending email notification [${GRNct}${1}${NOct}]."
       printf "\nPlease wait...\n"
   fi

   _UserTraceLog_ "SENDING email notification [$1]..."

   # Native credentials were decoded during validation. Keep amtm decryption
   # and verbose logging on the original delivery path.
   if [ "$emailConfigSource" = native ]
   then
       curlFlags="-LSs"
   elif ! mailpswd="$(_GetEMailPassword_)"
   then
       mailpswd=""
   fi

   if [ -z "$mailpswd" ]
   then
       rm -f "$tempEMailContent"
       Say "${REDct}**ERROR**${NOct}: Failure to extract email password."
       return 1
   fi

   printf '' > "$curlErrLogFPath"
   printf '' > "$curlTmpLogFPath"

   curl "$curlFlags" --retry 3 --retry-delay 5 --retry-connrefused \
   --connect-timeout 30 --max-time 60 \
   -w "${curlHTTPstatusStr}: %{http_code}\n" \
   --output /dev/null --stderr "$curlErrLogFPath" \
   --url "${PROTOCOL}://${SMTP}:${PORT}" \
   --user "${USERNAME}:$mailpswd" \
   --mail-from "$FROM_ADDRESS" --mail-rcpt "$TO_ADDRESS" \
   ${CC_ADDRESS_OK:+--mail-rcpt "$CC_ADDRESS"} \
   --upload-file "$tempEMailContent" \
   $SSL_FLAG --ssl-reqd --crlf >> "$curlTmpLogFPath"
   curlRetCode="$?"

   statusCODE="$curlRetCode"
   statusSTRx="Curl Status Code: $curlRetCode"
   httpStatusSTR="$(grep -oE "${curlHTTPstatusStr}: [4-5][0-9]{2,}" "$curlTmpLogFPath")"

   if [ "$curlRetCode" -eq 0 ] && [ -z "$httpStatusSTR" ]
   then
       rm -f "$userTraceFile"
       Say "The email notification [${GRNct}${1}${NOct}] was sent successfully."
   else
       if [ "$curlRetCode" -eq 0 ] && [ -n "$httpStatusSTR" ]
       then
           statusCODE="$(echo "$httpStatusSTR" | awk -F' ' '{print $2}')"
           statusSTRx="HTTP Status Code: $statusCODE"
           cat "$curlTmpLogFPath" >> "$userTraceFile"
       fi
       Say "${REDct}**ERROR**${NOct}: Failure to send email notification [${MGNTct}${1}${NOct}] [${REDct}${statusSTRx}${NOct}]."

       if [ -s "$curlErrLogFPath" ] && "$isInteractive"
       then
           echo "======================================================="
           cat "$curlErrLogFPath"
           echo "======================================================="
       fi
   fi
   mailpswd='XXXXXXXXXXXXXXX' ; unset mailpswd
   sleep 2

   rm -f "$tempEMailContent"
   rm -f "$curlErrLogFPath" "$curlTmpLogFPath"
   return "$statusCODE"
}

##----------------------------------------##
## Modified by Martinski W. [2024-Jul-31] ##
##----------------------------------------##
# Directory for downloading & extracting firmware #
_CreateDirectory_()
{
    if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi

    local preserveFiles=false
    [ $# -gt 1 ] && [ "$2" = "preserve" ] && preserveFiles=true

    mkdir -p "$1"
    if [ ! -d "$1" ]
    then
        Say "${REDct}**ERROR**${NOct}: Unable to create directory [$1] to download firmware."
        "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
        return 1
    fi
    if ! "$offlineUpdateTrigger" && ! "$preserveFiles"
    then
        # Clear directory in case any previous files still exist #
        rm -f "${1}"/*
    fi
    return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-17] ##
##----------------------------------------##
_DelPostUpdateEmailNotifyScriptHook_()
{
   local hookScriptFile

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ] ; then return 1 ; fi

   if grep -qE "$POST_UPDATE_EMAIL_SCRIPT_JOB" "$hookScriptFile"
   then
       sed -i -e '/\/'"$ScriptFileName"' postUpdateEmail & /d' "$hookScriptFile"
       if [ $? -eq 0 ]
       then
           Say "Post-update email notification hook was deleted successfully from '$hookScriptFile' script."
       fi
   else
       Say "${GRNct}Post-update email notification hook is not found in '$hookScriptFile' script.${NOct}"
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-17] ##
##----------------------------------------##
_AddPostUpdateEmailNotifyScriptHook_()
{
   local hookScriptFile  jobHookAdded=false

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ]
   then
      jobHookAdded=true
      {
        echo "#!/bin/sh"
        echo "# $hookScriptFName"
        echo "#"
        echo "$POST_UPDATE_EMAIL_SCRIPT_HOOK"
      } > "$hookScriptFile"
   #
   elif ! grep -qE "$POST_UPDATE_EMAIL_SCRIPT_JOB" "$hookScriptFile"
   then
      _EnsureHookNewline_ "$hookScriptFile" || return 1

      jobHookAdded=true
      echo "$POST_UPDATE_EMAIL_SCRIPT_HOOK" >> "$hookScriptFile"
   fi
   chmod 0755 "$hookScriptFile"

   if "$jobHookAdded"
   then Say "Post-update email notification hook was added successfully to '$hookScriptFile' script."
   else Say "Post-update email notification hook already exists in '$hookScriptFile' script."
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-17] ##
##----------------------------------------##
_DelPostRebootRunScriptHook_()
{
   local hookScriptFile

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ] ; then return 1 ; fi

   if grep -qE "$POST_REBOOT_SCRIPT_JOB" "$hookScriptFile"
   then
       sed -i -e '/\/'"$ScriptFileName"' postRebootRun & /d' "$hookScriptFile"
       if [ $? -eq 0 ]
       then
           Say "Post-reboot run hook was deleted successfully from '$hookScriptFile' script."
       fi
   else
       Say "${GRNct}Post-reboot run hook is not found in '$hookScriptFile' script.${NOct}"
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-17] ##
##----------------------------------------##
_AddPostRebootRunScriptHook_()
{
   local hookScriptFile  jobHookAdded=false

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ]
   then
      jobHookAdded=true
      {
        echo "#!/bin/sh"
        echo "# $hookScriptFName"
        echo "#"
        echo "$POST_REBOOT_SCRIPT_HOOK"
      } > "$hookScriptFile"
   #
   elif ! grep -qE "$POST_REBOOT_SCRIPT_JOB" "$hookScriptFile"
   then
      jobHookAdded=true
      echo "$POST_REBOOT_SCRIPT_HOOK" >> "$hookScriptFile"
   fi
   chmod 0755 "$hookScriptFile"

   if "$jobHookAdded"
   then Say "Post-reboot run hook was added successfully to '$hookScriptFile' script."
   else Say "Post-reboot run hook already exists in '$hookScriptFile' script."
   fi
   _WaitForEnterKey_
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-31] ##
##----------------------------------------##
_GetCurrentFWInstalledLongVersion_()
{

##FOR TESTING/DEBUG ONLY##
if false ; then echo "3004.388.6.2" ; return 0 ; fi
##FOR TESTING/DEBUG ONLY##

   local theVersionStr  extVersNum

   extVersNum="$fwInstalledExtendNum"
   echo "$extVersNum" | grep -qiE "^(alpha|beta)" && extVersNum="0_$extVersNum"
   [ -z "$extVersNum" ] && extVersNum=0

   theVersionStr="${fwInstalledBuildVers}.$extVersNum"
   [ -n "$fwInstalledBaseVers" ] && \
   theVersionStr="${fwInstalledBaseVers}.${theVersionStr}"

   echo "$theVersionStr"
}

##----------------------------------------##
## Modified by Martinski W. [2024-Mar-31] ##
##----------------------------------------##
_HasRouterMoreThan256MBtotalRAM_()
{
   local totalRAM_KB
   totalRAM_KB="$(awk -F ' ' '/^MemTotal:/{print $2}' /proc/meminfo)"
   if [ -n "$totalRAM_KB" ] && [ "$totalRAM_KB" -gt 262144 ]
   then return 0
   else return 1
   fi
}

##-------------------------------------##
## Added by Martinski W. [2025-Jun-01] ##
##-------------------------------------##
_HasRouterMoreThan512MBtotalRAM_()
{
   local totalRAM_KB
   totalRAM_KB="$(awk -F ' ' '/^MemTotal:/{print $2}' /proc/meminfo)"
   if [ -n "$totalRAM_KB" ] && [ "$totalRAM_KB" -gt 524288 ]
   then return 0
   else return 1
   fi
}

##-------------------------------------##
## Added by Martinski W. [2025-Jun-01] ##
##-------------------------------------##
#---------------------------------------------------------------------#
# We define TWO main phases for RAM requirement:
# In phase ONE, we ask for more RAM Available BEFORE downloading
# and extracting the F/W image file.
# In phase greater than ONE, we ask for less RAM Available AFTER
# the F/W image file has been downloaded and extracted.
#---------------------------------------------------------------------#
_GetAvailableRAM_PercentOverheadNum_()
{
   local phaseNum=1  availableRAM_PercentOverheadNum

   if [ $# -eq 0 ] || [ -z "$1" ] || \
      ! echo "$1" | grep -qE "^phase#[1-9]$"
   then phaseNum=1
   else phaseNum="$(echo "$1" | awk -F '#' '{print $2}')"
   fi

   if _HasRouterMoreThan512MBtotalRAM_
   then  ##Physical RAM is 1.0GB or more##
       if [ "$phaseNum" -lt 3 ]
       then availableRAM_PercentOverheadNum=50
       else availableRAM_PercentOverheadNum=40
       fi
   elif _HasRouterMoreThan256MBtotalRAM_
   then  ##Physical RAM is 512.0MB##
       if [ "$phaseNum" -lt 3 ]
       then availableRAM_PercentOverheadNum=35
       else availableRAM_PercentOverheadNum=25
       fi
   else  ##Physical RAM is 256.0MB##
       if [ "$phaseNum" -lt 3 ]
       then availableRAM_PercentOverheadNum=35
       else availableRAM_PercentOverheadNum=30
       fi
   fi
   echo "$availableRAM_PercentOverheadNum"
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Apr-01] ##
##----------------------------------------##
#---------------------------------------------------------------------#
# The actual amount of RAM that is available for any new process
# (*without* using the swap file) can be roughly estimated from
# "Free Memory" & "Page Cache" (e.g. Inactive memory pages).
# This estimate must take into account that the overall system
# (kernel + native services + tmpfs) needs a minimum amount of RAM
# to continue to work, and that not all reclaimable Page Cache can
# be reclaimed because some may actually be in used at the time.
# NOTE: [Martinski]
# Since reported "Available RAM" estimates tend to be extremely
# conservative in many cases, we decided to take another approach
# and calculate it based on the reported "Free RAM" plus ~66% of
# reported "Memory Cached" and then take the largest of the two
# values: Reported "Available RAM" vs Calculated "Available RAM"
# While still somewhat conservative, this would provide a better
# estimate, especially at the time when the router is about to
# shut down and terminate all non-critical services/processes
# before the actual F/W flash is performed.
#---------------------------------------------------------------------#
_GetAvailableRAM_KB_()
{
   local theMemAvailable_KB  theMemAvail_KB  theMemCache_KB
   local theMemFree1_KB  theMemFree2_KB  inactivePgs_KB

   _MaxNumber_() { echo "$(($1 < $2 ? $2 : $1))" ; }

   theMemCache_KB="$(awk -F ' ' '/^Cached:/{print $2}' /proc/meminfo)"
   theMemFree1_KB="$(awk -F ' ' '/^MemFree:/{print $2}' /proc/meminfo)"
   theMemAvail_KB="$(awk -F ' ' '/^MemAvailable:/{print $2}' /proc/meminfo)"
   # Assumes that only ~66% of Page Cache can be reclaimed #
   theMemFree2_KB="$((theMemFree1_KB + ((theMemCache_KB * 2) / 3)))"

   if [ -z "$theMemAvail_KB" ]
   then
       inactivePgs_KB="$(awk -F ' ' '/^Inactive:/{print $2}' /proc/meminfo)"
       theMemAvail_KB="$((theMemFree1_KB + inactivePgs_KB))"
   fi
   theMemAvailable_KB="$(_MaxNumber_ "$theMemAvail_KB" "$theMemFree2_KB")"
   echo "$theMemAvailable_KB" ; return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Mar-31] ##
##----------------------------------------##
_GetFreeRAM_KB_()
{
   awk -F ' ' '/^MemFree:/{print $2}' /proc/meminfo
   ##FOR DEBUG ONLY## echo 1000
}

##-------------------------------------##
## Added by Martinski W. [2024-Jun-29] ##
##-------------------------------------##
_GetFileSizeBytes_()
{
    if [ $# -eq 0 ] || [ -z "$1" ] || [ ! -s "$1" ]
    then echo 0 ; return 1 ; fi
    echo "$(ls -1l "$1" | awk -F ' ' '{print $3}')"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jun-29] ##
##----------------------------------------##
theTargetFileSizeKB=0
theTargetFileSizeBytes=0
#--------------------------------------------
# ARG1: "URL=https://link/to/file/..."   OR  
#       "FPATH=/the/local/file/path/..."
#--------------------------------------------
_GetRequiredRAM_KB_()
{
    if [ $# -eq 0 ] || [ -z "$1" ] || \
       ! echo "$1" | grep -qE "^(URL=|FPATH=).+"
    then echo 0 ; return 1 ; fi

    local theURLstr=""  theBINpath=""  thePhase
    local overhead_KB  total_required_KB  overhead_percentage

    if echo "$1" | grep -qE "^URL=.+"
    then
        theURLstr="${1#*=}"
    elif echo "$1" | grep -qE "^FPATH=.+"
    then
        theBINpath="${1#*=}"
    fi

    if [ $# -lt 2 ] || [ -z "$2" ] || \
       ! echo "$2" | grep -qE "^phase#[1-9]$"
    then thePhase='phase#1'
    else thePhase="$2"
    fi
    overhead_percentage="$(_GetAvailableRAM_PercentOverheadNum_ "$thePhase")"

    if [ -z "$theTargetFileSizeBytes" ]    || \
       [ "$theTargetFileSizeBytes" -eq 0 ] || \
       ! echo "$theTargetFileSizeBytes" | grep -qE "^[0-9]+$"
    then
        if [ -n "$theBINpath" ]
        then
            theTargetFileSizeBytes="$(_GetFileSizeBytes_ "$theBINpath")"
        elif [ -n "$theURLstr" ]
        then
            theTargetFileSizeBytes="$(curl -LsI --retry 4 --retry-delay 5 "$theURLstr" | grep -i Content-Length | tail -1 | awk '{print $2}')"
        fi
    fi

    if [ -n "$theTargetFileSizeBytes" ]    && \
       [ "$theTargetFileSizeBytes" -gt 0 ] && \
       [ "$theTargetFileSizeKB" -eq 0 ]
    then
        theTargetFileSizeKB="$((theTargetFileSizeBytes / 1024))"
    fi

    # Calculate overhead based on the percentage #
    overhead_KB="$((theTargetFileSizeKB * overhead_percentage / 100))"

    total_required_KB="$((theTargetFileSizeKB + overhead_KB))"
    echo "$total_required_KB"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Nov-07] ##
##------------------------------------------##
LowMemoryServiceStateSaved=false
LowMemoryNotificationCenterWasRunning=false
LowMemoryStoppedServices=""

_ShutDownNonCriticalServices_()
{
    local procName  procNum  service_name

    # Capture the pre-update state only once. Repeated memory checks must not
    # replace the original state with the already-stopped state.
    if ! "$LowMemoryServiceStateSaved"
    then
        for procName in nt_center nt_monitor nt_actMail
        do
            procNum="$(ps w | grep -w "$procName" | grep -cv "grep -w")"
            if [ "$procNum" -gt 0 ]
            then LowMemoryNotificationCenterWasRunning=true
            fi
        done

        for service_name in conn_diag samba nasapps
        do
            procNum="$(ps w | grep -w "$service_name" | grep -cv "grep -w")"
            if [ "$procNum" -gt 0 ]
            then
                if [ -z "$LowMemoryStoppedServices" ]
                then LowMemoryStoppedServices="$service_name"
                else LowMemoryStoppedServices="$LowMemoryStoppedServices $service_name"
                fi
            fi
        done
        LowMemoryServiceStateSaved=true
    fi

    for procName in nt_center nt_monitor nt_actMail
    do
        procNum="$(ps w | grep -w "$procName" | grep -cv "grep -w")"
        if [ "$procNum" -gt 0 ]
        then
            printf "$procName: [$procNum]\n"
            killall -9 "$procName" && sleep 1
        fi
    done

    for service_name in conn_diag samba nasapps
    do
        procNum="$(ps w | grep -w "$service_name" | grep -cv "grep -w")"
        if [ "$procNum" -gt 0 ]
        then
            printf "$service_name: [$procNum]\n"
            service "stop_$service_name" && sleep 1
        fi
    done
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Nov-07] ##
##---------------------------------------##
_RestoreNonCriticalServices_()
{
    local service_name

    ! "$LowMemoryServiceStateSaved" && return 0

    Say "Restoring services stopped by low-memory handling..."

    # start_notification_center() in Asuswrt starts nt_monitor, which in turn
    # manages the notification-center processes. Invoke nt_monitor directly
    # only when that group was running before MerlinAU stopped it.
    if "$LowMemoryNotificationCenterWasRunning" && \
       ! pidof nt_monitor >/dev/null 2>&1 && \
       [ -n "$(which nt_monitor 2>/dev/null)" ]
    then
        nt_monitor >/dev/null 2>&1 &
        sleep 1
    fi

    for service_name in $LowMemoryStoppedServices
    do
        service "start_$service_name" >/dev/null 2>&1
        sleep 1
    done

    LowMemoryNotificationCenterWasRunning=false
    LowMemoryStoppedServices=""
    LowMemoryServiceStateSaved=false
    return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Nov-07] ##
##------------------------------------------##
#---------------------------------------------------------------------#
# As a last resort, to free more available RAM, we now attempt to
# disable and shutdown existing ASUS/TrendMicro services such as:
# AsusNat Tunnel, AiProtection, Traffic Analyzer/Monitor, and 
# Bandwidth Monitor. These appear to use quite a lot of RAM.
#---------------------------------------------------------------------#

apps_analysis_SAVED=""
bwdpi_db_enable_SAVED=""
aae_disable_force_SAVED=""
wrs_protect_enable_SAVED=""
networkmap_fullscan_SAVED=""
AsusTrendMicroStateSaved=false
AsusTrendMicroNVRAMModified=false
AsusTrendMicroProcsDisabled=false
AsusTrendMicroAAEWasRunning=false
AsusTrendMicroMastiffWasRunning=false
AsusTrendMicroWRSWasRunning=false
AsusTrendMicroNetoolWasRunning=false
LowMemoryEntwareStopped=false

_SaveAsusTrendMicroState_()
{
    local procName

    "$AsusTrendMicroStateSaved" && return 0

    apps_analysis_SAVED="$(nvram get apps_analysis)"
    bwdpi_db_enable_SAVED="$(nvram get bwdpi_db_enable)"
    aae_disable_force_SAVED="$(nvram get aae_disable_force)"
    wrs_protect_enable_SAVED="$(nvram get wrs_protect_enable)"
    networkmap_fullscan_SAVED="$(nvram get networkmap_fullscan)"

    pidof aaews >/dev/null 2>&1 && AsusTrendMicroAAEWasRunning=true
    pidof mastiff >/dev/null 2>&1 && AsusTrendMicroMastiffWasRunning=true
    pidof netool >/dev/null 2>&1 && AsusTrendMicroNetoolWasRunning=true
    for procName in dcd wred bwdpi_wred_alive bwdpi_check hour_monitor
    do
        if pidof "$procName" >/dev/null 2>&1
        then AsusTrendMicroWRSWasRunning=true ; break
        fi
    done

    AsusTrendMicroStateSaved=true
    return 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Nov-07] ##
##---------------------------------------##
_RestoreAsusTrendMicroNVRAMState_()
{
    ! "$AsusTrendMicroStateSaved" && return 0
    ! "$AsusTrendMicroNVRAMModified" && return 0

    Say "Restoring temporary Asus/TrendMicro NVRAM settings..."
    nvram set apps_analysis="$apps_analysis_SAVED"
    nvram set bwdpi_db_enable="$bwdpi_db_enable_SAVED"
    nvram set aae_disable_force="$aae_disable_force_SAVED"
    nvram set wrs_protect_enable="$wrs_protect_enable_SAVED"
    nvram set networkmap_fullscan="$networkmap_fullscan_SAVED"
    AsusTrendMicroNVRAMModified=false
    return 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Nov-07] ##
##---------------------------------------##
_DisableAsusTrendMicroProcesses_()
{
    local procName  procNum

    # Preserve the true pre-update values only on the first low-memory pass.
    # Subsequent memory checks must never save the temporary disabled values.
    _SaveAsusTrendMicroState_

    if [ "$(nvram get apps_analysis)" = "1" ]     || \
       [ "$(nvram get bwdpi_db_enable)" = "1" ]   || \
       [ "$(nvram get aae_disable_force)" = "0" ] || \
       [ "$(nvram get wrs_protect_enable)" = "1" ]
    then
        Say "Temporarily disabling some Asus/TrendMicro services..."
        "$isInteractive" && printf "Please wait.\n"
        AsusTrendMicroNVRAMModified=true
        nvram set apps_analysis=0 ; sleep 1
        nvram set bwdpi_db_enable=0 ; sleep 1
        nvram set aae_disable_force=1 ; sleep 1
        nvram set wrs_protect_enable=0 ; sleep 1
        nvram set networkmap_fullscan=2
        AsusTrendMicroProcsDisabled=true
        sleep 2
    fi

    for procName in aaews mastiff dcd wred bwdpi_wred_alive bwdpi_check hour_monitor netool
    do
        procNum="$(ps w | grep -w "$procName" | grep -cv "grep -w")"
        if [ "$procNum" -gt 0 ]
        then
            printf "$procName: [$procNum]\n"
            AsusTrendMicroProcsDisabled=true
            killall -9 "$procName" && sleep 1
        fi
    done

    if "$isInteractive" && "$AsusTrendMicroProcsDisabled"
    then printf "\nDone.\n" ; fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Nov-07] ##
##------------------------------------------##
_ReEnableAsusTrendMicroProcesses_()
{
    if ! "$AsusTrendMicroStateSaved" && ! "$AsusTrendMicroProcsDisabled"
    then return 0 ; fi

    # A snapshot may exist even when nothing actually needed changing. #
    if "$AsusTrendMicroStateSaved" && \
       ! "$AsusTrendMicroNVRAMModified" && ! "$AsusTrendMicroProcsDisabled"
    then
        AsusTrendMicroStateSaved=false
        return 0
    fi

    Say "Re-enabling existing Asus/TrendMicro services..."
    "$isInteractive" && printf "Please wait.\n"

    _RestoreAsusTrendMicroNVRAMState_

    # Restart only service groups that were actually running before MerlinAU
    # entered the low-memory path. Use Asuswrt's own service actions so each
    # daemon is started with the firmware's expected configuration.
    if "$AsusTrendMicroWRSWasRunning"
    then service restart_wrs >/dev/null 2>&1 ; sleep 2
    fi
    if "$AsusTrendMicroMastiffWasRunning"
    then service start_mastiff >/dev/null 2>&1 ; sleep 1
    fi
    if "$AsusTrendMicroAAEWasRunning"
    then service start_aae >/dev/null 2>&1 ; sleep 1
    fi
    if "$AsusTrendMicroNetoolWasRunning"
    then service start_netool >/dev/null 2>&1 ; sleep 1
    fi

    AsusTrendMicroProcsDisabled=false
    AsusTrendMicroStateSaved=false
    AsusTrendMicroAAEWasRunning=false
    AsusTrendMicroMastiffWasRunning=false
    AsusTrendMicroWRSWasRunning=false
    AsusTrendMicroNetoolWasRunning=false

    "$isInteractive" && printf "\nDone.\n"
    return 0
}

_RestoreLowMemoryState_()
{
    # Restore configuration first, then restart only the services MerlinAU
    # intentionally stopped during the low-memory path. This function is
    # idempotent so cleanup/exit/caller paths can safely invoke it repeatedly.
    _ReEnableAsusTrendMicroProcesses_

    if "$LowMemoryEntwareStopped"
    then
        if ! _EntwareServicesHandler_ start
        then
            Say "${YLWct}*WARNING*${NOct}: Entware service restart failed."
        fi
        LowMemoryEntwareStopped=false
    fi

    _RestoreNonCriticalServices_
    return 0
}

##------------------------------------------##
## Added by ExtremeFiretop [2026-Sep-24]    ##
##------------------------------------------##
_ClearFWUpdateGuard_()
{
   local guardValue

   # Never allow an NVRAM commit used for guard cleanup to persist temporary
   # low-memory TrendMicro settings. Restore the original values first.
   _RestoreAsusTrendMicroNVRAMState_

   guardValue="$(nvram get "$nvramTempFWupdateKey" 2>/dev/null)"
   [ -z "$guardValue" ] && return 0

   if ! nvram unset "$nvramTempFWupdateKey" 2>/dev/null
   then
       Say "${YLWct}*WARNING*${NOct}: Unable to clear the AiMesh F/W-update NVRAM guard [$nvramTempFWupdateKey]."
       return 1
   fi

   # The guard may have been persisted by another NVRAM commit while the
   # update was in progress. Commit its removal so it cannot return after
   # the next reboot. This commit is done only when the guard actually exists.
   if ! nvram commit >/dev/null 2>&1
   then
       Say "${YLWct}*WARNING*${NOct}: Unable to commit removal of the AiMesh F/W-update NVRAM guard [$nvramTempFWupdateKey]."
       return 1
   fi

   Say "Cleared AiMesh F/W-update NVRAM guard [$nvramTempFWupdateKey]."
   return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Sep-24] ##
##------------------------------------------##
_DoCleanUp_()
{
   local delBINfiles=false  keepZIPfile=false  keepWfile=false

   local doTrace=false
   [ $# -gt 0 ] && [ "$1" -eq 0 ] && doTrace=false
   if "$doTrace"
   then
       Say "START _DoCleanUp_"
       _UserTraceLog_ "START _DoCleanUp_"
   fi

   [ $# -gt 0 ] && [ "$1" -eq 1 ] && delBINfiles=true
   [ $# -gt 1 ] && [ "$2" -eq 1 ] && keepZIPfile=true
   [ $# -gt 2 ] && [ "$3" -eq 1 ] && keepWfile=true

   # Clear the AiMesh F/W-update guard and commit its removal in case
   # another firmware component persisted the temporary value.
   _ClearFWUpdateGuard_

   # Restore services/configuration changed only to free RAM if this update
   # attempt is being cleaned up instead of proceeding through a reboot.
   _RestoreLowMemoryState_

   # Stop the LEDs blinking #
   _Reset_LEDs_ 1

   # Check existence of files and preserve based on flags #
   local moveZIPback=false  moveWback=false

   # Move file temporarily to save it from deletion #
   "$keepZIPfile" && [ -f "$FW_ZIP_FPATH" ] && \
   mv -f "$FW_ZIP_FPATH" "${FW_ZIP_BASE_DIR}/$ScriptDirNameD" && moveZIPback=true

   if "$keepWfile" && [ -f "$FW_DL_FPATH" ]; then
       mv -f "$FW_DL_FPATH" "${FW_ZIP_BASE_DIR}/$ScriptDirNameD" && moveWback=true
   fi

   rm -f "${FW_ZIP_DIR:?}"/*
   "$delBINfiles" && rm -f "${FW_BIN_DIR:?}"/*

   # Move files back to their original location if needed #
   "$moveZIPback" && \
   mv -f "${FW_ZIP_BASE_DIR}/${ScriptDirNameD}/${FW_FileName}.zip" "$FW_ZIP_FPATH"

   "$moveWback" && \
   mv -f "${FW_ZIP_BASE_DIR}/${ScriptDirNameD}/${FW_FileName}.${extension}" "$FW_DL_FPATH"

   if "$doTrace"
   then
       Say "EXIT _DoCleanUp_"
       _UserTraceLog_ "EXIT _DoCleanUp_"
   fi
}

##-------------------------------------##
## Added by Martinski W. [2023-Mar-26] ##
##-------------------------------------##
_LogMemoryDebugInfo_()
{
   {
     printf "Uptime\n------\n" ; uptime ; echo
     df -hT | grep -E '(^Filesystem|/jffs$|/tmp$|/var$)' | sort -d -t ' ' -k 1
     echo
     printf "/proc/meminfo\n-------------\n"
     grep -E '^Mem[TFA].*:[[:blank:]]+.*' /proc/meminfo
     grep -E '^(Buffers|Cached):[[:blank:]]+.*' /proc/meminfo
     grep -E '^Swap[TFC].*:[[:blank:]]+.*' /proc/meminfo
     grep -E '^(Active|Inactive)(\([af].*\))?:[[:blank:]]+.*' /proc/meminfo
     grep -E '^(Dirty|Writeback|AnonPages|Unevictable):[[:blank:]]+.*' /proc/meminfo
     echo "------------------------------"
   } > "$userDebugFile"
   "$isInteractive" && cat "$userDebugFile"
   _LogMsgNoTime_ "$(cat "$userDebugFile")"
   rm -f "$userDebugFile"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jun-01] ##
##----------------------------------------##
check_memory_and_prompt_reboot()
{
    local requiredRAM_kb="$1"
    local availableRAM_kb="$2"

    if [ "$availableRAM_kb" -lt "$requiredRAM_kb" ]
    then
        Say "Insufficient RAM available."

        # Attempt to clear PageCache #
        Say "Attempting to free up memory..."
        sync; echo 1 > /proc/sys/vm/drop_caches
        sleep 2

        # Check available memory again #
        availableRAM_kb="$(_GetAvailableRAM_KB_)"
        if [ "$availableRAM_kb" -lt "$requiredRAM_kb" ]
        then
            freeRAM_kb="$(_GetFreeRAM_KB_)"
            Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
            _LogMemoryDebugInfo_

            # Attempt to clear dentries and inodes. #
            Say "Attempting to free up memory again more aggressively..."
            _DisableAsusTrendMicroProcesses_
            sync; echo 2 > /proc/sys/vm/drop_caches
            sleep 2

            # Check available memory again #
            availableRAM_kb="$(_GetAvailableRAM_KB_)"
            if [ "$availableRAM_kb" -lt "$requiredRAM_kb" ]
            then
                freeRAM_kb="$(_GetFreeRAM_KB_)"
                Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
                _LogMemoryDebugInfo_

                # Attempt to clear clears pagecache, dentries, and inodes after shutting down services
                Say "Attempting to free up memory once more even more aggressively..."

                # Stop Entware services to free some memory. Mark the state
                # before starting rc.unslung so rollback still knows Entware
                # needs restoration if a service stop hangs or times out. #
                if [ -x /opt/bin/opkg ] && [ -x /opt/etc/init.d/rc.unslung ]
                then LowMemoryEntwareStopped=true
                fi
                if ! _EntwareServicesHandler_ stop
                then
                    Say "${REDct}**ERROR**${NOct}: Entware service shutdown failed. Cancelling the firmware update."
                    _RestoreLowMemoryState_
                    _DoCleanUp_ 1 "$keepZIPfile" "$keepWfile"
                    _DoExit_ 1
                fi
                _ShutDownNonCriticalServices_

                sync; echo 3 > /proc/sys/vm/drop_caches
                sleep 2

                # Check available memory again #
                availableRAM_kb="$(_GetAvailableRAM_KB_)"
                if [ "$availableRAM_kb" -lt "$requiredRAM_kb" ]
                then
                    _LogMemoryDebugInfo_

                    # In an interactive shell session, ask user to confirm reboot #
                    if "$isInteractive" && _WaitForYESorNO_ "Reboot router now"
                    then
                        freeRAM_kb="$(_GetFreeRAM_KB_)"
                        Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
                        _AddPostRebootRunScriptHook_
                        # Restore temporary NVRAM before reboot in case the
                        # firmware commits pending NVRAM changes on shutdown. #
                        _RestoreAsusTrendMicroNVRAMState_
                        Say "Rebooting router..."
                        _ReleaseLock_
                        /sbin/service reboot
                        exit 1  # Although the reboot command should end the script, it's good practice to exit after.
                    else
                        # Exit script if non-interactive or if user answers NO #
                        freeRAM_kb="$(_GetFreeRAM_KB_)"
                        Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
                        Say "Insufficient memory to continue. Exiting script."
                        _RestoreLowMemoryState_
                        _DoCleanUp_ 1 "$keepZIPfile" "$keepWfile"
                        _DoExit_ 1
                    fi
                else
                    Say "Successfully freed up memory. RAM Available: ${availableRAM_kb} KB."
                fi
            else
                Say "Successfully freed up memory. RAM Available: ${availableRAM_kb} KB."
            fi
        else
            Say "Successfully freed up memory. RAM Available: ${availableRAM_kb} KB."
        fi
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-05] ##
##----------------------------------------##
_CheckForMinimumVersionSupport_()
{
    local numOfFields  current_version  numCurrentVers  numMinimumVers
    current_version="$(_GetCurrentFWInstalledLongVersion_)"

    numOfFields="$(echo "$current_version" | awk -F '.' '{print NF}')"
    numCurrentVers="$(_FWVersionStrToNum_ "$current_version" "$numOfFields")"
    numMinimumVers="$(_FWVersionStrToNum_ "$MinSupportedFirmwareVers" "$numOfFields")"

    # Check if current F/W version is lower than the minimum supported version #
    if [ "$numCurrentVers" -lt "$numMinimumVers" ]
    then MinFirmwareVerCheckFailed=true ; fi

    "$MinFirmwareVerCheckFailed" && return 1 || return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-11] ##
##----------------------------------------##
_CheckForMinimumModelSupport_()
{
    # List of UNSUPPORTED models as a space-separated string #
    local unsupported_models="RT-AC87U RT-AC56U RT-AC66U RT-AC3200 RT-AC88U RT-AC5300 RT-AC3100 RT-AC68U RT-AC66U_B1 RT-AC68UF RT-AC68P RT-AC1900P RT-AC1900 RT-N66U RT-N16 DSL-AC68U"

    # Check if current router is UNSUPPORTED #
    if echo "$unsupported_models" | grep -wq "$PRODUCT_ID"
    then routerModelCheckFailed=true ; fi

    "$routerModelCheckFailed" && return 1 || return 0
}

##----------------------------------------##
## Modified by Martinski W. [2026-Sep-20] ##
##----------------------------------------##
_DoMainRouterLogin_()
{
    if [ $# -lt 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]
    then echo ; return 1
    fi
    local routerURL="$1"  credsENC="$2"  cookieFile="$3"
    local responseFPath="${curlTmpRespFile}.MAIN.LOGIN"
    local curlRetCode  statusCODE  statusSTRx  httpStatusSTR

    printf '' > "$responseFPath"
    printf '' > "$curlErrLogFPath"
    printf '' > "$curlTmpLogFPath"

    curl -kiLSs "${routerURL}/login.cgi" \
    --connect-timeout 10 --max-time 15 \
    --referer "${routerURL}/Main_Login.asp" \
    --user-agent 'Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' \
    -H 'Accept-Language: en-US,en;q=0.5' \
    -H 'Content-Type: application/x-www-form-urlencoded' \
    -H "Origin: ${routerURL}/" \
    -H 'Connection: keep-alive' \
    --data-raw "group_id=&action_mode=&action_script=&action_wait=5&current_page=Main_Login.asp&next_page=index.asp" \
    --data-urlencode "login_authorization=$credsENC" \
    --cookie-jar "$cookieFile" \
    -w "${curlHTTPstatusStr}: %{http_code}\n" --stderr "$curlErrLogFPath" \
    --output "$responseFPath" >> "$curlTmpLogFPath"
    curlRetCode="$?"

    statusCODE="$curlRetCode"
    statusSTRx="Curl Status Code: $curlRetCode"
    httpStatusSTR="$(grep -oE "${curlHTTPstatusStr}: [4-5][0-9]{2,}" "$curlTmpLogFPath")"

    if [ "$curlRetCode" -eq 0 ] && \
       [ -z "$httpStatusSTR" ] && [ -s "$responseFPath" ]
    then
        if ! grep -qE 'url=index[.]asp|url=GameDashboard[.]asp' "$responseFPath"
        then
            statusCODE=777
            statusSTRx="Login Failure Code: $statusCODE"
        fi
    else
        if [ "$curlRetCode" -eq 0 ] && [ -n "$httpStatusSTR" ]
        then
           statusCODE="$(echo "$httpStatusSTR" | awk -F' ' '{print $2}')"
           statusSTRx="HTTP Status Code: $statusCODE"
        fi
    fi

    rm -f "$curlErrLogFPath" "$curlTmpLogFPath" "$responseFPath"
    echo "$statusSTRx"
    return "$statusCODE"
}

##----------------------------------------##
## Modified by Martinski W. [2026-Jan-01] ##
##----------------------------------------##
_TestLoginCredentials_()
{
    local credsENC  routerURL  cookieFile  curlStatus  retCode

    if [ $# -gt 0 ] && [ -n "$1" ]
    then credsENC="$1"
    else credsENC="$(Get_Custom_Setting credentials_base64)"
    fi

    routerURL="$(_GetRouterURL_)"
    cookieFile="/tmp/MerlinAU_LoginCookie.txt"

    printf "\nRestarting web server... Please wait.\n"
    /sbin/service restart_httpd >/dev/null 2>&1
    sleep 4

    if curlStatus="$(_DoMainRouterLogin_ "$routerURL" "$credsENC" "$cookieFile")"
    then
        _UpdateLoginPswdCheckHelper_ SUCCESS
        printf "\n${GRNct}Router Login test passed.${NOct}"
        printf "\nRestarting web server... Please wait.\n"
        /sbin/service restart_httpd >/dev/null 2>&1 &
        sleep 2
        retCode=0
    else
        _UpdateLoginPswdCheckHelper_ FAILURE
        printf "\n${REDct}**ERROR**${NOct}: Router Login test failed [$curlStatus].\n"
        printf "\n${routerLoginFailureMsg}\n\n"
        if _WaitForYESorNO_ "Would you like to try again?"
        then retCode=1  # Indicates failure but with intent to retry #
        else retCode=0  # User chose not to retry so just return #
        fi
    fi

    rm -f "$cookieFile"
    return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2026-May-11] ##
##-------------------------------------##
_ConsumeKeypressBuffer_()
{
   if [ -z "${gSavedSTTY:+xSETOKx}" ]
   then return 1
   fi
   local savedSettings
   local keyPress=''  prevTimeSec
   savedSettings="$(stty -g)"
   prevTimeSec="$(date +%s)"
   read -rs -n1000 -t 1 keyPress < "$(tty 0>&2)"
   while [ "$(date +%s)" -lt "$((prevTimeSec + 1))" ]
   do
      stty -echo -icanon min 0 time 1
      cat - > /dev/null
   done
   stty "$savedSettings"
}

##-------------------------------------##
## Added by Martinski W. [2026-May-11] ##
##-------------------------------------##
_IgnoreKeypresses_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] || \
      [ -z "${gSavedSTTY:+xSETOKx}" ]
   then return 1
   fi
   case "$1" in
        ON) stty -echo ;;
       OFF) stty "$gSavedSTTY" ; stty echo ;;
   esac
}

##----------------------------------------##
## Modified by Martinski W. [2026-May-11] ##
##----------------------------------------##
_GetRawKeypress_() 
{
   # Keep echo off between single-byte reads of the SMTP password. #
   if [ $# -eq 0 ] && [ -n "${gSavedSTTY:+xSETOKx}" ]
   then
       stty "$gSavedSTTY"
       stty echo
   fi

   local savedSettings="$(stty -g)"
   stty -icanon -echo

   dd bs="${1:-64}" count=1 2>/dev/null

   stty "$savedSettings"
   stty -echo
}

##-------------------------------------##
## Added by Martinski W. [2025-Jan-10] ##
##-------------------------------------##
_OfflineKeySeqHandler_()
{
   if [ $# -lt 3 ] || [ -z "$1" ] || \
      [ -z "$2" ] || [ -z "$3" ]
   then return 1 ; fi

   local retCode=1
   local offlineKeySeqNum="27251624"  offlineKeySeqCnt=4

   case "$3" in
       FOUNDOK)
           if [ "$1" -eq "$offlineKeySeqCnt" ] && \
              [ "$2" -eq "$offlineKeySeqNum" ]
           then retCode=0
           else retCode=1
           fi
           ;;
       NOTFOUND)
           if [ "$1" -gt 4 ] || \
              { [ "$1" -eq "$offlineKeySeqCnt" ] && \
                [ "$2" -ne "$offlineKeySeqNum" ] ; }
           then retCode=0
           else retCode=1
           fi
           ;;
       *) retCode=1 ;;
   esac

   return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2025-Jan-10] ##
##-------------------------------------##
_SetReloadKeySeqHandler_()
{
   if [ $# -lt 3 ] || [ -z "$1" ] || \
      [ -z "$2" ] || [ -z "$3" ]
   then return 1 ; fi

   local retCode=1
   local setReloadKeySeqNum="1812"  setReloadKeySeqCnt=2

   case "$3" in
       FOUNDOK)
           if [ "$1" -eq "$setReloadKeySeqCnt" ] && \
              [ "$2" -eq "$setReloadKeySeqNum" ]
           then retCode=0
           else retCode=1
           fi
           ;;
       NOTFOUND)
           if [ "$1" -gt 4 ] || \
              { [ "$1" -eq "$setReloadKeySeqCnt" ] && \
                [ "$2" -ne "$setReloadKeySeqNum" ] ; }
           then retCode=0
           else retCode=1
           fi
           ;;
       *) retCode=1 ;;
   esac

   return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2026-May-11] ##
##----------------------------------------##
_GetKeypressInput_()
{
   local inputStrLenMAX=8  promptStr  numOfChars
   local previousStr  prevxStrLen  keypressCnt
   local charNum  inputStrLen  inputString
   local theKeySeqCnt theKeySeqNum  retCode
   local offlineUpdKeyFlag  execReloadKeyFlag
   local specialKeyCharCodes="12 16 18 24 25 27"

   if [ "$isInteractive" = "false" ]
   then
       theUserInputStr="exit"
       return 0  #Defensive Exit#
   fi

   if [ -n "${offlineUpdTrigger:+xSETx}" ]
   then
       offlineUpdKeyFlag=true
       offlineUpdTrigger=false
   else
       offlineUpdKeyFlag=false
       unset offlineUpdTrigger
   fi

   if [ -n "${execReloadTrigger:+xSETx}" ]
   then
       execReloadKeyFlag=true
       execReloadTrigger=false
   else
       execReloadKeyFlag=false
       unset execReloadTrigger
   fi

   if [ $# -eq 0 ] || [ -z "$1" ]
   then
       printf "\n**ERROR**: NO prompt string was provided.\n"
       return 1
   fi

   _ShowInputString_()
   { printf "\r\033[0K${promptStr}  %s" "$inputString" ; }

   _ClearKeySeqState_()
   { theKeySeqNum=0 ; theKeySeqCnt=0 ; }

   retCode=1
   charNum=""
   promptStr="$1"
   inputString=""
   inputStrLen=0
   keypressCnt=0
   keypressLen=0
   prevxStrLen=0
   _ClearKeySeqState_
   _ShowInputString_

   while true
   do
      theChar="$(_GetRawKeypress_)"
      charNum="$(printf "%d" "'$theChar")"
      keypressLen="${#theChar}"
      keypressCnt="$((keypressCnt + keypressLen))"

      ##<ENTER>##
      if echo "$charNum" | grep -qE "^(0|10|13)$"
      then
          if [ "$inputStrLen" -gt 0 ]
          then retCode=0
          else retCode=1
          fi
          keypressCnt=0
          break
      fi

      ##<BACKSPACE>##
      if echo "$charNum" | grep -qE "^(8|127)$"
      then
          if [ "$keypressCnt" -gt 0 ]
          then keypressCnt="$((keypressCnt - 1))"
          fi
          if [ "$inputStrLen" -gt 0 ]
          then
              inputString="${inputString%?}"
              inputStrLen="${#inputString}"
              keypressCnt="$inputStrLen"
              _ShowInputString_
          fi
          _ClearKeySeqState_
          continue
      fi

      ##<BACKSPACE ALL>##
      if [ "$charNum" -eq 21 ]
      then
          if [ "$inputStrLen" -gt 0 ]
          then
              inputString=""
              inputStrLen=0
              _ShowInputString_
          fi
          keypressCnt=0
          _ClearKeySeqState_
          continue
      fi

      ## ONLY 7-bit ASCII printable characters are VALID ##
      if [ "$charNum" -gt 31 ] && [ "$charNum" -lt 127 ]
      then
          prevxStrLen="$inputStrLen"
          previousStr="$inputString"
          if [ "$inputStrLen" -lt "$inputStrLenMAX" ]
          then
              inputString="${inputString}${theChar}"
              inputStrLen="${#inputString}"
          else
              if [ "$keypressCnt" -gt 0 ]
              then keypressCnt="$((keypressCnt - 1))"
              fi
          fi

          # Make sure to remove extraneous chars #
          if [ "$inputStrLen" -gt "$keypressCnt" ] && \
             [ "$inputStrLen" -gt "$((prevxStrLen + 1))" ]
          then  ## Keep previous input string ##
              inputString="$previousStr"
              inputStrLen="${#inputString}"
          fi
          keypressCnt="$inputStrLen"
          _ShowInputString_
          _ClearKeySeqState_
          continue
      fi

      ## Non-Printable ASCII Codes ##
      if [ "$charNum" -gt 0 ] && [ "$charNum" -lt 32 ] && \
         { "$offlineUpdKeyFlag" || "$execReloadKeyFlag" ; }
      then
          if [ "$keypressCnt" -gt 0 ]
          then keypressCnt="$((keypressCnt - 1))"
          fi
          numOfChars="$(printf "$theChar" | wc -m)"
          if [ "$numOfChars" -gt 1 ] || \
             ! echo "$specialKeyCharCodes" | grep -qw "$charNum"
          then  ##IGNORE##
              _ShowInputString_
              _ClearKeySeqState_
              _ConsumeKeypressBuffer_
              continue
          fi

          "$offlineUpdKeyFlag" && offlineUpdTrigger=false
          "$execReloadKeyFlag" && execReloadTrigger=false

          theKeySeqCnt="$((theKeySeqCnt + 1))"
          if [ "$theKeySeqCnt" -eq 1 ]
          then theKeySeqNum="$charNum"
          else theKeySeqNum="${theKeySeqNum}${charNum}"
          fi

          if "$offlineUpdKeyFlag" && \
             _OfflineKeySeqHandler_ "$theKeySeqCnt" "$theKeySeqNum" FOUNDOK
          then
              _ClearKeySeqState_
              if [ "$inputString" = "offline" ]
              then offlineUpdTrigger=true
              fi
              continue
          fi
          if "$execReloadKeyFlag" && \
             _SetReloadKeySeqHandler_ "$theKeySeqCnt" "$theKeySeqNum" FOUNDOK
          then
              _ClearKeySeqState_
              if [ -z "$inputString" ]
              then execReloadTrigger=true
              fi
              continue
          fi
          if { "$offlineUpdKeyFlag" && \
               _OfflineKeySeqHandler_ "$theKeySeqCnt" "$theKeySeqNum" NOTFOUND ; } && \
             { "$execReloadKeyFlag" && \
               _SetReloadKeySeqHandler_ "$theKeySeqCnt" "$theKeySeqNum" NOTFOUND ; }
          then
              _ShowInputString_
              _ClearKeySeqState_
              _ConsumeKeypressBuffer_
              continue
          fi
      else
          if [ "$keypressCnt" -gt 0 ]
          then keypressCnt="$((keypressCnt - 1))"
          fi
          _ShowInputString_
          _ClearKeySeqState_
          _ConsumeKeypressBuffer_
          continue
      fi
   done

   theUserInputStr="$inputString"
   _IgnoreKeypresses_ OFF
   echo ; return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2026-May-11] ##
##----------------------------------------##
_GetPasswordInput_()
{
   local PSWDstrLenMIN=8  PSWDstrLenMAX=64
   local previousStr  prevxStrLen  keypressCnt
   local newPSWDtmpStr  PSWDprompt  showPSWD
   local retCode  charNum  newPSWDlength
   # For more responsive TAB keypress debounce #
   local tabKeyDebounceSem="${TEMP_DIR}/${ScriptFNameTag}_TabKeySEM.txt"

   if [ $# -eq 0 ] || [ -z "$1" ]
   then
       printf "${REDct}**ERROR**${NOct}: NO prompt string was provided.\n"
       return 1
   fi
   PSWDprompt="$1"

   # SMTP passwords use the same editor with different length and input rules. #
   local smtpPassword=false  invalidKey=false

   if [ "${2:-}" = smtp ]
   then
       smtpPassword=true
   fi

   _TabKeyDebounceWait_()
   {
      touch "$tabKeyDebounceSem"
      usleep 333000   #~0.3 sec#
      rm -f "$tabKeyDebounceSem"
   }

   _ShowAsterisks_()
   {
      if [ $# -eq 0 ] || [ "$1" -eq 0 ]
      then echo ""
      else printf "%*s" "$1" ' ' | tr ' ' '*'
      fi
   }

   _ShowPSWDPrompt_()
   {
      local pswdTemp="$newPSWDtmpStr"  LENct="$GRNct"  LENwd="02"

      if [ "$showPSWD" = "1" ]
      then
          pswdTemp="$newPSWDstring"
      fi

      if [ "$newPSWDlength" -eq 0 ]
      then
          LENwd=""
      fi

      # Only the router password is subject to the firmware length limits. #
      if ! "$smtpPassword" && \
         { [ "$newPSWDlength" -lt "$PSWDstrLenMIN" ] || \
           [ "$newPSWDlength" -gt "$PSWDstrLenMAX" ] ; }
      then
          LENct="$REDct"
      fi

      printf "\033[1A\r\033[0K${PSWDprompt}\n"
      printf "\r\033[0K[Length=${LENct}%${LENwd}d${NOct}]: %s" "$newPSWDlength" "$pswdTemp"
   }

   retCode=1
   charNum=""
   showPSWD=0
   keypressCnt=0
   keypressLen=0
   prevxStrLen=0
   newPSWDstring="$thePWSDstring"
   newPSWDlength="${#newPSWDstring}"
   newPSWDtmpStr="$(_ShowAsterisks_ "$newPSWDlength")"
   echo ; _ShowPSWDPrompt_

   while true
   do
      if "$smtpPassword"
      then
          # Append a marker so the shell preserves Enter as a newline. #
          theChar="$(_GetRawKeypress_ 1 ; printf .)"
          theChar="${theChar%.}"

          # An empty read after removing the marker means end of input. #
          if [ -z "$theChar" ]
          then
              return 2
          fi
      else
          theChar="$(_GetRawKeypress_)"
      fi

      charNum="$(printf "%d" "'$theChar")"
      keypressLen="${#theChar}"
      keypressCnt="$((keypressCnt + keypressLen))"

      case "$charNum" in
      0|10|13)   ## Enter ##
          # SMTP accepts an empty edit to keep the saved password. #
          if "$smtpPassword"
          then
              if "$invalidKey"
              then
                  return 1
              fi
              retCode=0
          elif echo "$newPSWDstring" | grep -qE "^[[:blank:]]+$"
          then
              printf "\n\n${REDct}**ERROR**${NOct}: Password string cannot be all blank spaces.\n"
          elif [ "$newPSWDlength" -lt "$PSWDstrLenMIN" ]
          then
              printf "\n\n${REDct}**ERROR**${NOct}: Password length is less than allowed minimum length "
              printf "[MIN=${GRNct}${PSWDstrLenMIN}${NOct}].\n"
          elif [ "$newPSWDlength" -gt "$PSWDstrLenMAX" ]
          then
              printf "\n\n${REDct}**ERROR**${NOct}: Password length is greater than allowed maximum length "
              printf "[MAX=${GRNct}${PSWDstrLenMAX}${NOct}].\n"
          else
              retCode=0
          fi

          if [ "$retCode" -eq 0 ]
          then
              echo
          else
              newPSWDstring=""
          fi
          break
          ;;

      8|127|21)  ## Backspace, Delete and Ctrl+U ##
          if [ "$newPSWDlength" -gt 0 ]
          then
              if [ "$charNum" -eq 21 ]
              then
                  newPSWDstring=""
              else
                  newPSWDstring="${newPSWDstring%?}"
              fi

              newPSWDlength="${#newPSWDstring}"
              newPSWDtmpStr="$(_ShowAsterisks_ "$newPSWDlength")"
              _ShowPSWDPrompt_
          fi
          keypressCnt="$newPSWDlength"
          continue
          ;;
      esac

      ##<ESC>: Cancel SMTP setup or restore the router password ##
      if [ "$charNum" -eq 27 ] && { "$smtpPassword" || [ -n "$thePWSDstring" ] ; }
      then
          if "$smtpPassword"
          then
              return 2
          fi

          if [ "$keypressCnt" -gt 0 ]
          then keypressCnt="$((keypressCnt - 1))"
          fi
          if [ "$theChar" = $'\033' ]
          then
              retCode=0
              newPSWDstring="$thePWSDstring"
              break
          fi

          _ShowPSWDPrompt_
          _ConsumeKeypressBuffer_
          continue
      fi

      ##<TAB>: show/hide password with debounce##
      if [ "$charNum" -eq 9 ]
      then
          if [ "$keypressCnt" -gt 0 ]
          then keypressCnt="$((keypressCnt - 1))"
          fi
          if [ ! -f "$tabKeyDebounceSem" ]
          then
              showPSWD="$((! showPSWD))"
              _ShowPSWDPrompt_
              _TabKeyDebounceWait_ &
          fi
          continue
      fi

      ## Router passwords accept only printable 7-bit ASCII. ##
      if [ "$charNum" -gt 31 ] && { [ "$charNum" -lt 127 ] || "$smtpPassword" ; }
      then
          prevxStrLen="$newPSWDlength"
          previousStr="$newPSWDstring"

          if "$smtpPassword" || [ "$newPSWDlength" -lt "$PSWDstrLenMAX" ]
          then
              newPSWDstring="${newPSWDstring}${theChar}"
              newPSWDlength="${#newPSWDstring}"
              newPSWDtmpStr="$(_ShowAsterisks_ "$newPSWDlength")"
          else
              if [ "$keypressCnt" -gt 0 ]
              then keypressCnt="$((keypressCnt - 1))"
              fi
          fi

          # Make sure to remove extraneous chars #
          if [ "$newPSWDlength" -gt "$keypressCnt" ] && \
             [ "$newPSWDlength" -gt "$((prevxStrLen + 1))" ]
          then  ## Keep previous input string ##
              newPSWDstring="$previousStr"
              newPSWDlength="${#newPSWDstring}"
          fi
          keypressCnt="$newPSWDlength"
          _ShowPSWDPrompt_
          continue
      fi

      # Remember an unsupported control character until the user presses Enter. #
      if "$smtpPassword"
      then
          invalidKey=true
      fi
   done

   if [ "$retCode" -ne 0 ]
   then
       _WaitForEnterKey_
       _GetPasswordInput_ "$1"
   fi

   thePWSDstring="$newPSWDstring"
   _IgnoreKeypresses_ OFF
   return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2025-May-31] ##
##----------------------------------------##
_CIDR_IPaddrBlockContainsIPaddr_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then return 1 ; fi

   local cidrNetIPaddr="${1%/*}"
   local mainLANIPaddr="$2"

   ## If FIRST octet does NOT match, LAN IP address is NOT included ##
   if [ "${mainLANIPaddr%%.*}" -ne "${cidrNetIPaddr%%.*}" ]
   then return 1 ; fi

   awk -v cidr="$1" -v lanip="$2" '
      function ip2int(s, a){split(s,a,".");return a[1]*16777216+a[2]*65536+a[3]*256+a[4]}
      BEGIN{
         split(cidr,c,"/"); netip=c[1]; bits=c[2]+0
         mask = bits==0 ? 0 : and(0xffffffff, lshift(0xffffffff,32-bits))
         exit and(ip2int(lanip),mask)==and(ip2int(netip),mask) ? 0 : 1
      }'
}

##----------------------------------------##
## Modified by Martinski W. [2025-May-31] ##
##----------------------------------------##
# Router LAN IP address MUST have access to WebGUI,
# and MUST be within a 24-bit IP address subnet block.
#------------------------------------------------------#
_CheckWebGUILoginAccessOK_()
{
   local accessRestriction  restrictRuleList
   local lanIPaddrRegEx1 lanIPaddrRegEx2 lanIPaddrRegEx3
   local cidrIPaddrEntry  cidrIPaddrBlock  cidrIPaddrRegEx
   local mainLANIPaddrRegEx  netwkIPv4addrRegEx
   local netwkIPaddr1stOctet  netwkIPv4addrX
   local mainLANIPaddrRegEx  netwkIPv4addrRegEx  ruleTailFlag

   accessRestriction="$(nvram get enable_acc_restriction)"
   if [ -z "$accessRestriction" ] || [ "$accessRestriction" -eq 0 ]
   then return 0 ; fi

   ruleTailFlag='>[13]'  ##[only WebUI or ALL]##
   restrictRuleList="$(nvram get restrict_rulelist)"

   if [ -n "$mainNET_IPaddr" ]
   then netwkIPaddr1stOctet="${mainNET_IPaddr%%.*}"
   else netwkIPaddr1stOctet="${mainLAN_IPaddr%%.*}"
   fi

   ## 24-bit IP address subnet block for network CIDR ##
   netwkIPv4addrX="${netwkIPaddr1stOctet}.${IPv4octet_RegEx}.${IPv4octet_RegEx}.${IPv4octet_RegEx}"
   netwkIPv4addrRegEx="$(echo "$netwkIPv4addrX" | sed 's/\./\\./g')"
   cidrIPaddrRegEx="${netwkIPv4addrRegEx}/([89]|[12][0-9]|3[01])"
   lanIPaddrRegEx3=">${cidrIPaddrRegEx}${ruleTailFlag}"

   ## 8-bit IP address subnet block with private LAN IP ##
   mainLANIPaddrRegEx="$(echo "$mainLAN_IPaddr" | sed 's/\./\\./g')"
   lanIPaddrRegEx1=">${mainLANIPaddrRegEx}${ruleTailFlag}"
   lanIPaddrRegEx2=">${mainLANIPaddrRegEx}/(2[4-9]|3[0-2])${ruleTailFlag}"

   ## Look for a rule with the private LAN IP address ##
   if echo "$restrictRuleList" | grep -qE "$lanIPaddrRegEx1|$lanIPaddrRegEx2"
   then return 0 ; fi

   ## Look for the private LAN IP address within a network CIDR block ##
   cidrIPaddrEntry="$(echo "$restrictRuleList" | grep -oE "$lanIPaddrRegEx3")"
   if [ -n "$cidrIPaddrEntry" ]
   then
       cidrIPaddrBlock="$(echo "$cidrIPaddrEntry" | grep -oE "$cidrIPaddrRegEx")"
       for cidrIPblock in $cidrIPaddrBlock
       do
           if _CIDR_IPaddrBlockContainsIPaddr_ "$cidrIPblock" "$mainLAN_IPaddr"
           then return 0 ; fi
       done
   fi

   printf "\n${REDct}*WARNING*: The WebUI \"Enable Access Restrictions\" option is currently active.${NOct}"
   printf "\nTo allow WebUI login access you must add the router IP address \"${GRNct}${mainLAN_IPaddr}${NOct}\""
   printf "\nwith the \"${GRNct}Web UI${NOct}\" access type on the \"Access restriction list\" panel, or add a"
   printf "\nCIDR IP address subnet that includes the router IP address \"${GRNct}${mainLAN_IPaddr}${NOct}\" and"
   printf "\nmake sure to assign at least the \"${GRNct}Web UI${NOct}\" access type to the CIDR entry."
   printf "\n[See router WebUI: ${GRNct}'Administration -> System -> Access restriction list'${NOct}]"
   printf "\nAn alternative method would be to disable the \"Enable Access Restrictions\" option.\n"

   return 1
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-09] ##
##----------------------------------------##
_GetLoginCredentials_()
{
    local retry="yes"  userName  savedMsgStr
    local loginCredsENC  loginCredsDEC
    local oldPWSDstring  newPSWDstring  thePWSDstring

    # Check if WebGUI access is NOT restricted #
    if ! _CheckWebGUILoginAccessOK_
    then
        _WaitForEnterKey_ "$mainMenuReturnPromptStr"
        _UpdateLoginPswdCheckHelper_ NoACCESS
        return 1
    fi

    # Get the Username from NVRAM #
    userName="$(nvram get http_username)"

    loginCredsENC="$(Get_Custom_Setting credentials_base64)"
    if [ -z "$loginCredsENC" ] || [ "$loginCredsENC" = "TBD" ]
    then
        thePWSDstring=""
        _UpdateLoginPswdCheckHelper_ InitPWD
    else
        loginCredsDEC="$(echo "$loginCredsENC" | openssl base64 -d)"
        thePWSDstring="$(echo "$loginCredsDEC" | sed "s/${userName}://")"
    fi
    oldPWSDstring="$thePWSDstring"
    newPSWDstring="$thePWSDstring"

    while [ "$retry" = "yes" ]
    do
        printf "==== Router Login Password ====\n"
        printf "[${MGNTct}<TAB>${NOct} key to show/hide, ${MGNTct}<ESC>${NOct} key to exit]\n\n"
        _GetPasswordInput_ "Enter password for user ${GRNct}${userName}${NOct}"

        if [ -z "$thePWSDstring" ]
        then
            printf "\nPassword string is ${REDct}NOT${NOct} valid. Credentials were not saved.\n"
            _WaitForEnterKey_
            continue
        fi

        # Encode the Username and Password in Base64 #
        loginCredsENC="$(echo -n "${userName}:${thePWSDstring}" | openssl base64 -A)"

        Update_Custom_Settings credentials_base64 "$loginCredsENC"

        if [ "$thePWSDstring" != "$oldPWSDstring" ]
        then
            _UpdateLoginPswdCheckHelper_ NewPSWD
            savedMsgStr="Login credentials are saved."
            oldPWSDstring="$thePWSDstring"
        else
            _UpdateLoginPswdCheckHelper_ OldPSWD
            savedMsgStr="Credentials remain unchanged."
        fi
        printf "\n\n${GRNct}${savedMsgStr}${NOct}\n"
        printf "\nEncoded Credentials:\n"
        printf "${GRNct}${loginCredsENC}${NOct}\n"

        if _WaitForYESorNO_ "\nWould you like to test the current login credentials?"
        then
            _TestLoginCredentials_ "$loginCredsENC" || continue
        fi

        # Stop the loop if test passes or if user chooses not to test #
        retry="no"
    done

    _WaitForEnterKey_ "$mainMenuReturnPromptStr"
    return 0
}

##-------------------------------------------##
## Modified by ExtremeFiretop [2025-June-06] ##
##-------------------------------------------##
_GetNodeIPv4List_()
{
    local NODE_ROLE="2"  # keep only nodes whose last field == 2 #
    local device_list  ip_addresses

    device_list="$(nvram get asus_device_list)"

    if [ -z "$device_list" ]
    then
        Say "NVRAM asus_device_list is NOT populated. No Mesh Nodes were found."
        return 1
    fi

    ip_addresses="$(
        printf '%s\n' "$device_list" | tr '<' '\n' | \
        awk -F'>' \
            -v role="$NODE_ROLE" \
            -v exclude="$mainLAN_IPaddr" '
            NF >= 4 && $3 != exclude && $NF == role { print $3 }')"

    if [ -n "$ip_addresses" ]
    then
        printf '%s\n' "$ip_addresses"
        return 0
    fi

    # nothing matched #
    return 1
}

##----------------------------------------##
## Modified by Martinski W. [2024-Apr-06] ##
##----------------------------------------##
_NodeActiveStatus_()
{
    # Get the value of cfg_device_list #
    local ip_addresses
    local node_online_status="$(nvram get cfg_device_list)"

    # Check if cfg_device_list is not empty #
    if [ -n "$node_online_status" ]
    then
        # Split the device list into records and extract the IP addresses, excluding Main Router LAN IP address #
        ip_addresses="$(echo "$node_online_status" | tr '<' '\n' | awk -v exclude="$mainLAN_IPaddr" -F'>' '{if (NF>=3 && $2 != exclude) print $2}')"

        # Check if IP addresses are not empty #
        if [ -n "$ip_addresses" ]; then
            # Print each IP address on a separate line
            printf "%s\n" "$ip_addresses"
        else
            return 1
        fi
    else
        Say "NVRAM cfg_device_list is NOT populated. No Mesh Nodes were found."
        return 1
    fi
    return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Apr-30] ##
##----------------------------------------##
_Populate_Node_Settings_()
{
    # Each group contains MAC, hostname, notification date and firmware version.
    # Replace the settings once so a failed write cannot advance only some nodes.
    local stageDir  stagedFile  updatedSettings  attempt  result=1
    [ "$#" -gt 0 ] && [ $(( $# % 4 )) -eq 0 ] || return 1
    updatedSettings="$(awk -F '=' '
        function save(key, value) {
            if (!(key in updates)) keys[++total] = key
            updates[key] = sprintf("%s=%c%s%c", key, 39, value, 39)
        }
        BEGIN {
            # Keep values literal, including spaces, apostrophes and equals signs.
            for (idx = 1; idx < ARGC; idx += 4) {
                prefix = "Node_" ARGV[idx] "_"
                if (ARGV[idx + 1] != "") save(prefix "Model_NameID", ARGV[idx + 1])
                save(prefix "New_Notification_Date", ARGV[idx + 2])
                save(prefix "New_Notification_Vers", ARGV[idx + 3])
            }
            ARGC = 1
        }
        $1 in updates {
            if (!written[$1]++) print updates[$1]
            next
        }
        { print }
        END {
            for (idx = 1; idx <= total; idx++)
                if (!(keys[idx] in written)) print updates[keys[idx]]
            # Protect trailing newlines from command substitution.
            printf "."
        }' "$@" < "$CONFIG_FILE")" || return 1

    # BusyBox awk can return success on a short write. Check the shell write
    # before replacing the original, retaining its permissions and ownership.
    case "$updatedSettings" in *.) ;; *) return 1 ;; esac
    # Stage beside the settings for a single rename, even without mktemp.
    for attempt in 0 1 2 3 4 5 6 7 8 9
    do
        stageDir="${CONFIG_FILE}.nodes.$$.$attempt"
        mkdir -m 700 "$stageDir" 2>/dev/null || continue
        stagedFile="$stageDir/settings"
        if cp -p "$CONFIG_FILE" "$stagedFile" &&
           printf '%s' "${updatedSettings%.}" > "$stagedFile" &&
           mv -f "$stagedFile" "$CONFIG_FILE"
        then
            result=0
        fi
        rm -rf "$stageDir"
        return "$result"
    done
    return 1
}

##---------------------------------------##
## Added by ExtremeFiretop [2025-Dec-30] ##
##---------------------------------------##
# Make an ID safe for filenames #
_MeshSafeID_()
{ printf "%s" "$1" | tr '.:' '__' ; }

##---------------------------------------##
## Added by ExtremeFiretop [2024-Mar-26] ##
##---------------------------------------##
_GetNodeURL_()
{
    local nodeIPv4addr="$1"
    local urlProto  urlDomain  urlPort

    if [ "$(nvram get http_enable)" = "1" ]; then
        urlProto="https"
    else
        urlProto="http"
    fi

    urlPort="$(nvram get "${urlProto}_lanport")"
    if [ "$urlPort" -eq 80 ] || [ "$urlPort" -eq 443 ]; then
        urlPort=""
    else
        urlPort=":$urlPort"
    fi

    echo "${urlProto}://${nodeIPv4addr}${urlPort}"
}

##----------------------------------------##
## Modified by Martinski W. [2026-Sep-21] ##
##----------------------------------------##
_DoMeshNodeLogin_()
{
    if [ $# -lt 4 ] || [ -z "$1" ] || \
       [ -z "$2" ] || [ -z "$3" ] || [ -z "$4" ]
    then echo ; return 1
    fi
    local nodeURL="$1"  credsENC="$2"  cookieFile="$3"
    local responseFPath="${curlTmpRespFile}.${4}.NODE.LOGIN"
    local curlErrLogFile="${curlErrLogFPath}.${4}.NODE.LOGIN"
    local curlTmpLogFile="${curlTmpLogFPath}.${4}.NODE.LOGIN"
    local curlRetCode  statusCODE  statusSTRx  httpStatusSTR

    printf '' > "$responseFPath"
    printf '' > "$curlErrLogFile"
    printf '' > "$curlTmpLogFile"

    curl -kiLSs "${nodeURL}/login.cgi" \
    --connect-timeout 10 --max-time 15 \
    --referer "${nodeURL}/Main_Login.asp" \
    --user-agent 'Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' \
    -H 'Accept-Language: en-US,en;q=0.5' \
    -H 'Content-Type: application/x-www-form-urlencoded' \
    -H "Origin: ${nodeURL}" \
    -H 'Connection: keep-alive' \
    --data-raw "group_id=&action_mode=&action_script=&action_wait=5&current_page=Main_Login.asp&next_page=index.asp" \
    --data-urlencode "login_authorization=$credsENC" \
    --cookie-jar "$cookieFile" \
    -w "${curlHTTPstatusStr}: %{http_code}\n" --stderr "$curlErrLogFile" \
    --output "$responseFPath" >> "$curlTmpLogFile"
    curlRetCode="$?"

    statusCODE="$curlRetCode"
    statusSTRx="Curl Status Code: $curlRetCode"
    httpStatusSTR="$(grep -oE "${curlHTTPstatusStr}: [4-5][0-9]{2,}" "$curlTmpLogFile")"

    if [ "$curlRetCode" -eq 0 ] && \
       [ -z "$httpStatusSTR" ] && [ -s "$responseFPath" ]
    then
        ## MUST check & verify *IF* this is TRUE for AiMesh Nodes ##
        if ! grep -qE 'url=index[.]asp|url=GameDashboard[.]asp' "$responseFPath"
        then
            statusCODE=788
            statusSTRx="Login Failure Code: $statusCODE"
        fi
    else
        if [ "$curlRetCode" -eq 0 ] && [ -n "$httpStatusSTR" ]
        then
           statusCODE="$(echo "$httpStatusSTR" | awk -F' ' '{print $2}')"
           statusSTRx="HTTP Status Code: $statusCODE"
        fi
    fi

    rm -f "$curlErrLogFile" "$curlTmpLogFile" "$responseFPath"
    echo "$statusSTRx"
    return "$statusCODE"
}

##----------------------------------------##
## Modified by Martinski W. [2026-Sep-21] ##
##----------------------------------------##
_GetNVRAM_FromWebUI_()
{
    if [ $# -lt 4 ] || [ -z "$1" ] || \
       [ -z "$2" ] || [ -z "$3" ] || [ -z "$4" ]
    then echo ; return 1
    fi
    local webUIcURL="$1"  cookieFile="$2"  nvramKey="$3"
    local responseFPath="${curlTmpRespFile}.${4}.NVRAM.TMP"
    local curlErrLogFile="${curlErrLogFPath}.${4}.NVRAM.TMP"
    local curlTmpLogFile="${curlTmpLogFPath}.${4}.NVRAM.TMP"
    local curlRetCode  statusCODE  statusSTRx  httpStatusSTR
    local nvramKeyValPair=""

    printf '' > "$responseFPath"
    printf '' > "$curlErrLogFile"
    printf '' > "$curlTmpLogFile"

    curl -kiLSs "${webUIcURL}/appGet.cgi?hook=nvram_get($nvramKey)" \
    --connect-timeout 10 --max-time 15 \
    -H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' \
    -H 'Accept: application/json,text/plain,*/*' \
    -H 'Accept-Language: en-US,en;q=0.5' \
    -H 'Connection: keep-alive' \
    -H "Referer: ${webUIcURL}/index.asp" \
    --cookie "$cookieFile" \
    -w "${curlHTTPstatusStr}: %{http_code}\n" --stderr "$curlErrLogFile" \
    --output "$responseFPath" >> "$curlTmpLogFile"
    curlRetCode="$?"

    statusCODE="$curlRetCode"
    statusSTRx="Curl Status Code: $curlRetCode"
    httpStatusSTR="$(grep -oE "${curlHTTPstatusStr}: [4-5][0-9]{2,}" "$curlTmpLogFile")"

    if [ "$curlRetCode" -eq 0 ] && \
       [ -z "$httpStatusSTR" ] && [ -s "$responseFPath" ]
    then
        if grep -Eq "href='/Main_Login[.]asp'|login[.]cgi" "$responseFPath"
        then
            statusCODE=799
            statusSTRx="WebUI Session Failure Code: $statusCODE"
        else
            nvramKeyValPair="$(grep -oE "\"$nvramKey\":\"[^\"]*\"" "$responseFPath")"
        fi
    else
        if [ "$curlRetCode" -eq 0 ] && [ -n "$httpStatusSTR" ]
        then
            statusCODE="$(echo "$httpStatusSTR" | awk -F' ' '{print $2}')"
            statusSTRx="HTTP Status Code: $statusCODE"
        fi
    fi
    [ -z "$nvramKeyValPair" ] && nvramKeyValPair="$statusSTRx"

    rm -f "$curlErrLogFile" "$curlTmpLogFile" "$responseFPath"
    echo "$nvramKeyValPair"
    return "$statusCODE"
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Sep-24] ##
##---------------------------------------##
_DoMeshNodeLogout_()
{
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
    then return 1
    fi

    local nodeURL="$1"  cookieFile="$2"

    # Best-effort only: AiMesh nodes normally run with re_mode=1, which intercepts            #
    # Logout.asp and returns message.htm instead. In that normal state this request           #
    # does NOT clear the server-side session owner, even when curl itself succeeds.           #
    # It is only useful when the node UI restriction has been manually disabled               #
    # (for example re_mode=0). Callers should not depend on this request releasing the WebUI. #
    curl -s -k "${nodeURL}/Logout.asp" \
    --referer "${nodeURL}/Main_Login.asp" \
    --user-agent 'Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' \
    -H 'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,*/*;q=0.8' \
    -H 'Accept-Language: en-US,en;q=0.5' \
    -H 'Accept-Encoding: gzip, deflate' \
    -H 'Connection: keep-alive' \
    -H 'Upgrade-Insecure-Requests: 0' \
    --cookie "$cookieFile" \
    --max-time 3 >/dev/null 2>&1
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Sep-24] ##
##------------------------------------------##
# Trigger the node "Check for updates" (no waiting here) #
_MeshNodeTriggerFWCheck_()
{
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
    then echo "**ERROR** **NO_PARAMS**" ; return 1
    fi

    local nodeIPv4addr="$1"  runID="$2"
    local safeID="$(_MeshSafeID_ "$nodeIPv4addr")"
    local nodeURL="$(_GetNodeURL_ "$nodeIPv4addr")"
    local cookieFile="/tmp/${runID}.${safeID}.cookie"
    local busyFile="/tmp/${runID}.${safeID}.busy"
    local curlStatus  nvramKeyPair

    # Check for Login Credentials #
    credsENC="$(Get_Custom_Setting credentials_base64)"
    if [ -z "$credsENC" ] || [ "$credsENC" = "TBD" ]
    then
        _UpdateLoginPswdCheckHelper_ InitPWD
        Say "${REDct}**ERROR**${NOct}: No login credentials have been saved. Use the Main Menu to save login credentials."
        "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
        return 1
    fi

    if curlStatus="$(_DoMeshNodeLogin_ "$nodeURL" "$credsENC" "$cookieFile" "${runID}.${safeID}")"
    then
        Say "${GRNct}Successful Login for AiMesh Node [$nodeIPv4addr].${NOct}"
    else
        rm -f "$cookieFile"
        Say "${REDct}Failed Login for AiMesh Node [$nodeIPv4addr] [$curlStatus].${NOct}"
        return 1
    fi

    #-----------------------------------------------------------------------#
    # Check if the AiMesh node is already performing a MerlinAU F/W update 
    # *BEFORE* triggering the built-in firmware update check.
    #-----------------------------------------------------------------------#
    if nvramKeyPair="$(_GetNVRAM_FromWebUI_ "$nodeURL" "$cookieFile" "$nvramTempFWupdateKey" "${runID}.${safeID}")"
    then
        if echo "$nvramKeyPair" | grep -qE "\"$nvramTempFWupdateKey\"[[:blank:]]*:[[:blank:]]*\"1\""
        then
            # Tell the parent process not to query this node again during this run. #
            touch "$busyFile"
            Say "AiMesh Node [$nodeIPv4addr] entered an active MerlinAU F/W update before start_webs_update. Skipping firmware check and attempting to release WebUI session."

            # Best-effort only; usually a no-op while normal AiMesh re_mode=1 is active. #
            _DoMeshNodeLogout_ "$nodeURL" "$cookieFile"
            rm -f "$cookieFile"
            return 0
        fi
    fi

    #-----------------------------------------------------#
    # Trigger firmware check (mimic WebUI "Check" button) #
    #-----------------------------------------------------#
    curl -sk "${nodeURL}/start_apply.htm" \
    --referer "${nodeURL}/Advanced_FirmwareUpgrade_Content.asp" \
    --user-agent 'Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' \
    -H 'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8' \
    -H 'Accept-Language: en-US,en;q=0.5' \
    -H 'Content-Type: application/x-www-form-urlencoded' \
    -H "Origin: ${nodeURL}" \
    -H 'Connection: keep-alive' \
    --data "current_page=Advanced_FirmwareUpgrade_Content.asp" \
    --data "next_page=Advanced_FirmwareUpgrade_Content.asp" \
    --data "flag=liveUpdate" \
    --data "action_mode=apply" \
    --data "action_script=start_webs_update" \
    --data "action_wait=webs_update_trigger" \
    --cookie "$cookieFile" \
    --max-time 3 >/dev/null 2>&1

    return "$?"
}

##----------------------------------------##
## Modified by Martinski W. [2026-Jan-01] ##
##----------------------------------------##
_GetNodeInfo_()
{
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
    then echo "**ERROR** **NO_PARAMS**" ; return 1
    fi

    local curlCode  htmlContent  curlStatus=''
    local nodeIPv4addr="$1"  runID="$2"
    local safeID="$(_MeshSafeID_ "$nodeIPv4addr")"
    local nodeURL="$(_GetNodeURL_ "$nodeIPv4addr")"
    local cookieFile="/tmp/${runID}.${safeID}.cookie"
    local varsFile="/tmp/${runID}.${safeID}.vars"

    # Shell-safe single-quote wrapper for writing vars files #
    _sh_quote_()
    {   # prints a single-quoted literal that can be safely "sourced" #
        printf "'%s'" "$(printf "%s" "$1" | sed "s/'/'\\\\''/g")"
    }

    # Default values for specific variables #
    node_productid="Unreachable"
    Node_combinedVer="Unreachable"
    node_firmver="Unreachable"
    node_buildno="Unreachable"
    node_extendno="Unreachable"
    node_webs_state_flag=""
    node_webs_state_info=""
    node_lan_hostname="Unreachable"
    node_label_mac="Unreachable"
    NodeGNUtonFW=false

    # Check for Login Credentials #
    credsENC="$(Get_Custom_Setting credentials_base64)"
    if [ -z "$credsENC" ] || [ "$credsENC" = "TBD" ]
    then
        _UpdateLoginPswdCheckHelper_ InitPWD
        Say "${REDct}**ERROR**${NOct}: No login credentials have been saved. Use the Main Menu to save login credentials."
        "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
        return 1
    fi

    # If already created a cookie, reuse it (skip login), else perform login request #
    if [ ! -s "$cookieFile" ] && \
       ! curlStatus="$(_DoMeshNodeLogin_ "$nodeURL" "$credsENC" "$cookieFile" "${runID}.${safeID}")"
    then
        rm -f "$cookieFile"
        Say "${REDct}Failed Login for AiMesh Node [$nodeIPv4addr] [$curlStatus].${NOct}"
        return 1
    fi

    # Retrieve Info #
    htmlContent="$(curl -s -k "${nodeURL}/appGet.cgi?hook=nvram_get(productid)%3bnvram_get(firmver)%3bnvram_get(buildno)%3bnvram_get(extendno)%3bnvram_get(webs_state_flag)%3bnvram_get(lan_hostname)%3bnvram_get(webs_state_info)%3bnvram_get(label_mac)" \
    -H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' \
    -H 'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,*/*;q=0.8' \
    -H 'Accept-Language: en-US,en;q=0.5' \
    -H 'Accept-Encoding: gzip, deflate' \
    -H 'Connection: keep-alive' \
    -H "Referer: ${nodeURL}/index.asp" \
    -H 'Upgrade-Insecure-Requests: 0' \
    --cookie "$cookieFile" \
    --max-time 2 2>/dev/null)"
    curlCode="$?"

    if [ "$curlCode" -ne 0 ] || [ -z "$htmlContent" ]
    then
        # Logout best-effort; usually a no-op while normal AiMesh re_mode=1 is active. #
        _DoMeshNodeLogout_ "$nodeURL" "$cookieFile"
        printf "\n${REDct}Failed to get information for AiMesh Node [$nodeIPv4addr].${NOct}\n"
        rm -f "$cookieFile"
        return 1
    fi

    # Extract values #
    node_productid="$(echo "$htmlContent" | grep -o '"productid":"[^"]*' | sed 's/"productid":"//')"
    node_firmver="$(echo "$htmlContent" | grep -o '"firmver":"[^"]*' | sed 's/"firmver":"//' | tr -d '.')"
    node_buildno="$(echo "$htmlContent" | grep -o '"buildno":"[^"]*' | sed 's/"buildno":"//')"
    node_extendno="$(echo "$htmlContent" | grep -o '"extendno":"[^"]*' | sed 's/"extendno":"//')"
    node_webs_state_flag="$(echo "$htmlContent" | grep -o '"webs_state_flag":"[^"]*' | sed 's/"webs_state_flag":"//')"
    node_webs_state_info="$(echo "$htmlContent" | grep -o '"webs_state_info":"[^"]*' | sed 's/"webs_state_info":"//')"
    node_lan_hostname="$(echo "$htmlContent" | grep -o '"lan_hostname":"[^"]*' | sed 's/"lan_hostname":"//')"
    node_label_mac="$(echo "$htmlContent" | grep -o '"label_mac":"[^"]*' | sed 's/"label_mac":"//')"

    # Check if installed F/W NVRAM vars contain "gnuton" #
    if echo "$node_extendno" | grep -iq "gnuton"
    then NodeGNUtonFW=true ; fi
    # Combine extracted information into one string #
    Node_combinedVer="${node_firmver}.${node_buildno}.$node_extendno"

    # Logout best-effort; usually a no-op while normal AiMesh re_mode=1 is active. #
    _DoMeshNodeLogout_ "$nodeURL" "$cookieFile"
    curlCode="$?"

    # Write a vars file the parent shell can source safely #
    {
        printf "node_productid=%s\n"       "$(_sh_quote_ "$node_productid")"
        printf "node_firmver=%s\n"         "$(_sh_quote_ "$node_firmver")"
        printf "node_buildno=%s\n"         "$(_sh_quote_ "$node_buildno")"
        printf "node_extendno=%s\n"        "$(_sh_quote_ "$node_extendno")"
        printf "node_webs_state_flag=%s\n" "$(_sh_quote_ "$node_webs_state_flag")"
        printf "node_webs_state_info=%s\n" "$(_sh_quote_ "$node_webs_state_info")"
        printf "node_lan_hostname=%s\n"    "$(_sh_quote_ "$node_lan_hostname")"
        printf "node_label_mac=%s\n"       "$(_sh_quote_ "$node_label_mac")"
        printf "Node_combinedVer=%s\n"     "$(_sh_quote_ "$Node_combinedVer")"
        printf "NodeGNUtonFW=%s\n"         "$NodeGNUtonFW"
    } > "$varsFile"

    rm -f "$cookieFile"
    return "$curlCode"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-Dec-30] ##
##------------------------------------------##
_GetLatestFWUpdateVersionFromNode_()
{
    local retCode=0  webState  newVersionStr

    webState="${node_webs_state_flag:-}"

    # Treat missing/non-numeric/zero as "no update info"
    case "$webState" in
        ""|*[!0-9]*|0) retCode=1 ;;
    esac

    if [ -n "${node_webs_state_info:-}" ]
    then
        newVersionStr="$(printf "%s" "$node_webs_state_info" | sed 's/_/./g')"
        if [ -z "$1" ]
        then
            newVersionStr="$(printf "%s" "$newVersionStr" | awk -F '-' '{print $1}')"
        fi
    else
        newVersionStr=""
    fi

    [ -z "$newVersionStr" ] && retCode=1
    echo "$newVersionStr"
    return "$retCode"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Dec-09] ##
##------------------------------------------##
_GetLatestFWUpdateVersionFromWebsite_()
{
    local theURL="$1"
    local releaseHTML  latest  linkStr  versionStr  releaseHrefs  releaseStatus
    local releaseDir="${theURL%/}/"

    if ! releaseHTML="$(curl -q -fLs --proto '=https' --proto-redir '=https' \
         --retry 4 --retry-delay 5 -w '\n%{http_code} %{url_effective}' "$theURL")"
    then echo "**ERROR** **NO_URL**" ; return 1
    fi
    releaseStatus="${releaseHTML##*
}"
    if [ "$releaseStatus" != "200 $theURL" ]
    then echo "**ERROR** **NO_URL**" ; return 1
    fi

    # Read the complete href before testing the file extension. A detached
    # .zip.asc signature (or other sidecar) is never a firmware archive.
    # Accept the release directory's relative/absolute links and /download
    # suffix, then return the same bare archive URL used by the downloader.
    # Feed the HTML via stdin, not an argv element: large release listings
    # can exceed the native shell/executable's per-argument size limit.
    releaseHrefs="$(grep -oE '(^|[[:space:]])href="[^"]*"' <<EOF | \
        sed 's/^[[:space:]]*href="//; s/"$//; s/[?#].*//; s@/download$@@; s@^/projects/@https://sourceforge.net/projects/@'
$releaseHTML
EOF
    )"
    unset releaseHTML
    latest="$(LC_ALL=C awk -v dir="$releaseDir" -v model="$PRODUCT_ID" '
        {
            url = $0
            if (index(url, dir) != 1) next
            name = substr(url, length(dir) + 1)
            prefix = model "_"
            if (index(name, prefix) != 1) next
            ver = substr(name, length(prefix) + 1)
            if (ver !~ /^[0-9]+[_.][0-9]+[_.][0-9]+([_.][0-9]+)?([-][A-Za-z0-9]+)*[.]zip$/) next
            sub(/[.]zip$/, "", ver)
            if (seen[url]++) next
            split(ver, v, /[_.]/)
            # Rank from the filename, not the URL or model identifier.
            printf "%d.%d.%d.%d %s %s\n", v[1], v[2], v[3], v[4], ver, url
        }' <<EOF | LC_ALL=C sort -t. -k1,1n -k2,2n -k3,3n -k4,4n | tail -n 1
$releaseHrefs
EOF
    )"

    if [ -z "$latest" ]
    then echo "**ERROR** **NO_URL**" ; return 1
    fi

    versionStr="$(printf '%s\n' "$latest" | cut -d' ' -f2 | sed 's/_/./g')"
    linkStr="$(printf '%s\n' "$latest" | cut -d' ' -f3-)"

    if [ -z "$versionStr" ] || [ -z "$linkStr" ]
    then echo "**ERROR** **NO_URL**" ; return 1
    fi

    ## Make sure "386.xx" versions have '3004.' prefix ##
    if echo "$versionStr" | grep -qE '^386[.][0-9]+'
    then versionStr="3004.$versionStr"
    fi

    echo "$versionStr"
    echo "$linkStr"
    if [ "${2:-}" = "pgp" ]
    then
        if printf '%s\n' "$releaseHrefs" | grep -Fxq -- "$linkStr.asc"
        then echo present
        else echo absent
        fi
    fi
    return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Aug-02] ##
##----------------------------------------##
_GetLatestFWUpdateVersionFromGitHub_()
{
    local routerVersion  searchType  releaseData
    local theGitURL="$1"  # GitHub URL for the latest F/W release #
    local firmware_type="$2"  # "tuf", "rog" or "pure" #
    local grepPattern  theFW_URLs  fw_URL  urlVersion
    local FW_FileExtRegExp  FW_BinTypeRegExp

    FW_FileExtRegExp="(w|pkgtb)"
    FW_BinTypeRegExp="(nand_squashfs|puresqubi|pureubi|ubi|squashfs|pure)"

    searchType="$firmware_type"  # Default to the input firmware_type #

    # If firmware_type is "pure", include all F/W image types #
    if [ "$firmware_type" = "pure" ]
    then
        searchType="$FW_BinTypeRegExp"
    fi

    if ! "$offlineUpdateTrigger"
    then
        routerVersion="$(_GetLatestFWUpdateVersionFromRouter_ 1)"
    else
        routerVersion="$(Get_Custom_Setting FW_New_Update_Notification_Vers)"
    fi
    if [ -z "$routerVersion" ]
    then
        echo "**ERROR** **NO_ROUTER_VERSION**"
        return 1
    fi

    # Fetch the latest release data from GitHub #
    releaseData="$(curl -Ls "$theGitURL")"

    # grep search pattern #
    grepPattern="\"browser_download_url\": \".*${PRODUCT_ID}.*${searchType}.*\.${FW_FileExtRegExp}\""

    # Extract all matched download URLs #
    theFW_URLs="$(echo "$releaseData" | grep -oE "$grepPattern" | \
                  grep -oE "https://[^ ]*\.${FW_FileExtRegExp}")"

    if [ -z "$theFW_URLs" ]
    then
        echo "**ERROR** **NO_GITHUB_URL**"
        return 1
    else
        for fw_URL in $theFW_URLs
        do
            # Extract the version portion from the URL #
            urlVersion="$(echo "$fw_URL" | grep -oE "${PRODUCT_ID}_[^ ]*\.${FW_FileExtRegExp}" | \
                          sed -E "s/${PRODUCT_ID}_//;s/\.${FW_FileExtRegExp}$//;s/_${FW_BinTypeRegExp}$//;s/_/./g" | head -n1)"

            if [ "$urlVersion" = "$routerVersion" ]
            then
                echo "$urlVersion"
                echo "$fw_URL"
                return 0
            fi
        done
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Aug-02] ##
##----------------------------------------##
GetLatestFirmwareMD5URL()
{
    local routerVersion  searchType  releaseData
    local theGitURL="$1"  # GitHub URL for the latest F/W release #
    local firmware_type="$2"  # "tuf", "rog" or "pure" #
    local grepPattern  theMD5_URLs  md5_URL  md5Version
    local FW_FileExtRegExp  FW_BinTypeRegExp

    FW_FileExtRegExp="(w|pkgtb)"
    FW_BinTypeRegExp="(nand_squashfs|puresqubi|pureubi|ubi|squashfs|pure)"

    searchType="$firmware_type"  # Default to the input firmware_type #

    # If firmware_type is "pure", include all F/W image types #
    if [ "$firmware_type" = "pure" ]
    then
        searchType="$FW_BinTypeRegExp"
    fi

    if ! "$offlineUpdateTrigger"
    then
        routerVersion="$(_GetLatestFWUpdateVersionFromRouter_ 1)"
    else
        routerVersion="$(Get_Custom_Setting FW_New_Update_Notification_Vers)"
    fi
    if [ -z "$routerVersion" ]
    then
        echo "**ERROR** **NO_ROUTER_VERSION**"
        return 1
    fi

    # Fetch the latest release data from GitHub #
    releaseData="$(curl -Ls "$theGitURL")"

    # grep search pattern #
    grepPattern="\"browser_download_url\": \".*${PRODUCT_ID}.*${searchType}.*\.${FW_FileExtRegExp}\.md5\""

    # Extract all matched download URLs #
    theMD5_URLs="$(echo "$releaseData" | grep -oE "$grepPattern" | \
                   grep -oE "https://[^ ]*\.${FW_FileExtRegExp}\.md5")"

    if [ -z "$theMD5_URLs" ]
    then
        echo "**ERROR** **NO_MD5_FILE_URL_FOUND**"
        return 1
    else
        for md5_URL in $theMD5_URLs
        do
            # Extract the version portion from the URL #
            md5Version="$(echo "$md5_URL" | grep -oE "${PRODUCT_ID}_[^ ]*\.${FW_FileExtRegExp}\.md5" | \
                          sed -E "s/${PRODUCT_ID}_//;s/\.${FW_FileExtRegExp}\.md5$//;s/_${FW_BinTypeRegExp}$//;s/_/./g" | head -n1)"

            if [ "$md5Version" = "$routerVersion" ]
            then
                echo "$md5_URL"
                return 0
            fi
        done
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-Mar-27] ##
##----------------------------------------##
GetLatestChangelogURL()
{
    local theGitURL="$1"  # GitHub URL for the latest F/W release #
    local changelogURL

    # Fetch the latest release data from GitHub #
    local releaseData="$(curl -Ls "$theGitURL")"

    # Parse the release data to find the download URL of the CHANGELOG file
    # Directly find the URL without matching a specific model number
    changelogURL="$(echo "$releaseData" | grep -o "\"browser_download_url\": \".*CHANGELOG.*\"" | grep -o "https://[^ ]*\"" | tr -d '"' | head -n1)"

    if [ -z "$changelogURL" ]
    then
        echo "**ERROR** **NO_CHANGELOG_FILE_URL_FOUND**"
        return 1
    else
        echo "$changelogURL"
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-18] ##
##----------------------------------------##
_DownloadForGnuton_()
{
    # Follow redirects and capture the effective URL
    local effective_url="$(curl -Ls -o /dev/null -w %{url_effective} "$release_link")"

    # Use the effective URL to capture the Content-Disposition header
    local original_filename="$(curl -sI "$effective_url" | grep -i content-disposition | sed -n 's/.*filename=["]*\([^";]*\).*/\1/p')"

    # Sanitize filename by removing problematic characters
    local sanitized_filename="$(echo "$original_filename" | sed 's/[^a-zA-Z0-9._-]//g')"

    # Extract the file extension
    extension="${sanitized_filename##*.}"   

    # Combine path, custom file name, and extension before download
    FW_DL_FPATH="${FW_ZIP_DIR}/${FW_FileName}.${extension}"
    FW_MD5_GITHUB="${FW_ZIP_DIR}/${FW_FileName}.md5"
    FW_Changelog_GITHUB="${FW_ZIP_DIR}/${FW_FileName}_Changelog.txt"

    # Download the firmware using the release link #
    wget --tries=5 --waitretry=5 --retry-connrefused \
         -O "$FW_DL_FPATH" "$release_link"
    if [ ! -s "$FW_DL_FPATH" ]
    then return 1 ; fi

    # Download the latest MD5 checksum #
    Say "Downloading latest MD5 checksum ${GRNct}${md5_url}${NOct}"
    wget --tries=5 --waitretry=5 --retry-connrefused \
         -O "$FW_MD5_GITHUB" "$md5_url"
    if [ ! -s "$FW_MD5_GITHUB" ]
    then return 1 ; fi

    # Download the latest changelog #
    Say "Downloading latest Changelog ${GRNct}${GnutonChangeLogURL}${NOct}"
    wget --tries=5 --waitretry=5 --retry-connrefused \
         -O "$FW_Changelog_GITHUB" "$GnutonChangeLogURL"
    if [ ! -s "$FW_Changelog_GITHUB" ]
    then return 1
    else return 0
    fi
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-09] ##
##---------------------------------------##
_PGP_PrivateDir_()
(
    umask 077
    local dir  i=0
    while [ "$i" -lt 32 ]
    do
        dir="/tmp/merlinau-pgp.$$.$i"
        if mkdir "$dir" 2>/dev/null
        then printf '%s\n' "$dir" ; exit 0
        fi
        i=$((i+1))
    done
    exit 1
)

_PGP_SHA256_()
(
    PATH=/bin:/usr/bin:/sbin:/usr/sbin
    export PATH
    [ -f "$1" ] && [ ! -L "$1" ] && [ -s "$1" ] || exit 1

    out="$(openssl dgst -sha256 "$1")" || exit 1
    digest="${out##* }"
    [ "${#digest}" -eq 64 ] || exit 1
    case "$digest" in
        *[!0-9a-f]*) exit 1 ;;
    esac
    printf '%s\n' "$digest"
)

_PGP_Fail_()
{
    Say "${REDct}**ERROR**${NOct}: $1. F/W Update cancelled."
    _SendEMailNotification_ FAILED_FW_PGP_STATUS
    return 1
}

_PGP_ReleaseIdentity_()
{
    case "$release_link" in
        "$FW_SFURL_RELEASE""$PRODUCT_ID"_*.zip) ;;
        *) return 1 ;;
    esac
    local archiveName="${release_link##*/}"  archiveStem  versionPart  normalized
    archiveStem="${archiveName%.zip}"
    versionPart="${archiveStem#"${PRODUCT_ID}_"}"

    case "$versionPart" in
        *[!A-Za-z0-9_.-]*) return 1 ;;
    esac
    printf '%s\n' "$versionPart" | LC_ALL=C grep -Eq '^[0-9]+[_.][0-9]+[_.][0-9]+([_.][0-9]+)?([-][A-Za-z0-9]+)*$' || return 1
    [ "$release_link" = "${FW_SFURL_RELEASE}${archiveName}" ] || return 1
    normalized="$(printf '%s\n' "$versionPart" | tr '_' '.')" || return 1
    case "$normalized" in
        386.*) normalized="3004.$normalized" ;;
    esac
    [ "$normalized" = "$release_version" ]
}

_PGP_FetchSidecar_()
(
    PATH=/bin:/usr/bin:/sbin:/usr/sbin
    export PATH
    umask 077
    side="$1/firmware.asc"
    err="$1/firmware.asc.err"
    url="$release_link.asc/download"

    # Bound disk use even on older curl builds. #
    if meta="$( (
        ulimit -f 64 || exit 1
        curl -q -fLsS --proto '=https' --proto-redir '=https' \
            --retry 3 --retry-delay 5 --connect-timeout 30 --max-time 60 \
            --max-filesize 16384 -o "$side" -w '%{http_code} %{url_effective}' "$url"
    ) 2> "$err" )"
    then rc=0
    else rc=$?
    fi

    case "$rc:$meta" in
        '0:200 https://'* )
            [ -f "$side" ] && [ ! -L "$side" ] && [ -s "$side" ] || exit 1
            n="$(wc -c < "$side")" || exit 1
            [ "$n" -le 16384 ] || exit 1
            printf '%s\n' present
            ;;
        # Older curl may return 63 for a large 404 error page. #
        "22:404 $url"|"22:404 $release_link.asc"|"63:404 $url"|"63:404 $release_link.asc")
            rm -f "$side" || exit 1
            if [ "$releaseSignature" != absent ]
            then
                cat "$err" >&2
                exit 1
            fi
            printf '%s\n' absent
            ;;
        *)
            status="${meta%% *}"
            case "$status" in
                [0-9][0-9][0-9]) ;;
                *) status=unknown ;;
            esac
            case "$meta" in
                "$status $url"|"$status $release_link.asc") official=yes ;;
                *) official=no ;;
            esac
            cat "$err" >&2
            printf 'Unable to download the PGP signature file [curl: %s, HTTP Status Code: %s, Official URL: %s]\n' "$rc" "$status" "$official" >&2
            exit 1
            ;;
    esac
)

_PGP_AuthenticateArchive_()
{
    local state  decision  rc  pgpWorkDir
    pgpArchiveVerified=false
    pgpLegacyUnsigned=false

    if [ ! -f "$FW_ZIP_FPATH" ] || [ ! -s "$FW_ZIP_FPATH" ] || [ -L "$FW_ZIP_FPATH" ]
    then
        _PGP_Fail_ 'F/W Update ZIP file NOT found or invalid'
        return 1
    fi
    if ! pgpWorkDir="$(_PGP_PrivateDir_)"
    then _PGP_Fail_ 'Unable to create the PGP temporary directory' ; return 1 ; fi

    rc=0
    (
        trap 'rm -rf -- "$pgpWorkDir"; exit 1' HUP INT QUIT TERM
        state="$(_PGP_FetchSidecar_ "$pgpWorkDir")" || state=error
        if ! decision="$(_PGP_GetDecision_ "$release_version" "$state")"
        then
            case "$state" in
                absent) _PGP_Fail_ 'Required PGP signature file NOT found' ;;
                error) _PGP_Fail_ 'Unable to retrieve or confirm the PGP signature file' ;;
                *) _PGP_Fail_ 'PGP signature verification not permitted for this F/W Update' ;;
            esac
            exit 1
        fi

        case "$decision" in
            VERIFY_PGP)
                if _PGP_RunEmbeddedVerifier_ "$FW_ZIP_FPATH" "$pgpWorkDir/firmware.asc" "$pgpWorkDir"
                then
                    Say 'PGP signature verification for F/W Update ZIP file passed successfully.'
                else
                    rc=$?
                    case "$rc" in
                        1) _PGP_Fail_ 'PGP signature verification failed for the F/W Update ZIP file' ;;
                        2|3) _PGP_Fail_ 'Invalid or unsupported PGP signature file' ;;
                        4|6) _PGP_Fail_ 'Unable to verify the PGP signature file' ;;
                        5) _PGP_Fail_ 'Invalid PGP signing key or router date/time' ;;
                        *) _PGP_Fail_ 'Unexpected PGP signature verification error' ;;
                    esac
                    exit 1
                fi
                ;;
            CHECK_INDEPENDENT_SHA256)
                Say 'No PGP signature file available for this older F/W version. Continuing with SHA256 checksum verification.'
                exit 10
                ;;
            *)
                _PGP_Fail_ 'Unable to determine the PGP signature verification requirements'
                exit 1
                ;;
        esac
        exit 0
    ) || rc=$?
    if ! rm -rf -- "$pgpWorkDir"
    then _PGP_Fail_ 'Unable to remove the PGP temporary directory' ; return 1 ; fi

    case "$rc" in
        0) pgpArchiveVerified=true ;;
        10) pgpArchiveVerified=true ; pgpLegacyUnsigned=true ;;
        *) return 1 ;;
    esac
    return 0
}

_UnzipUnsignedMerlin_()
{
    local workDir  rc=0
    workDir="$(_PGP_PrivateDir_)" || return 1
    (
        trap 'rm -rf -- "$workDir"; exit 1' HUP INT QUIT TERM
        local archiveStem="${release_link##*/}"  name  size  actual
        archiveStem="${archiveStem%.zip}"
        local list="$workDir/members.list"  selected="$workDir/members.safe"

        (
            PATH=/bin:/usr/bin:/sbin:/usr/sbin
            export PATH
            ulimit -f 64 || exit 1
            LC_ALL=C unzip -l "$FW_ZIP_FPATH" > "$list"
        ) || exit 1
        [ -f "$list" ] && [ ! -L "$list" ] || exit 1

        # Accept only bounded, flat archive entries for the selected release. #
        LC_ALL=C awk -v stem="$archiveStem" '
            /^Archive: / && !header {header = 1; next}
            /^[[:space:]]*Length[[:space:]]+Date[[:space:]]+Time[[:space:]]+Name[[:space:]]*$/ && header && !columns {columns = 1; next}
            /^[[:space:]-]+$/ && columns && !rows {rows = 1; next}
            /^[[:space:]-]+$/ && rows && !footer {footer = 1; next}
            rows && !footer {
                if (NF != 4 || $1 !~ /^[0-9]+$/ || $2 !~ /^[0-9-]+$/ ||
                    $3 !~ /^[0-9:]+$/ || $4 !~ /^[A-Za-z0-9_.-]+$/ || seen[$4]++ || ++count > 16) {
                    bad = 1
                    next
                }
                n = $4
                sz = $1 + 0
                total += sz
                if (n ~ /^README[A-Za-z0-9_.-]*$/) {
                    if (sz > 4194304) bad = 1
                    next
                }
                if (n == "sha256sum.sha256" || n ~ /^Changelog-(NG|386|3006)[.]txt$/) {
                    if (sz < 1 || sz > 4194304) bad = 1
                }
                else if ((index(n, stem "_") == 1 || n == stem ".w" || n == stem ".pkgtb") && n ~ /[.](w|pkgtb)$/) {
                    if (sz < 1 || sz > 536870912 || ++images > 2) bad = 1
                }
                else {
                    bad = 1
                    next
                }
                printf "%s %.0f\n", n, sz
                next
            }
            footer && !summary {
                if (NF != 3 || $1 + 0 != total || $2 + 0 != count || $3 !~ /^files?$/) bad = 1
                summary = 1
                next
            }
            {bad = 1}
            END {
                if (bad || !header || !columns || !footer || !summary || images < 1 || total > 1073741824) exit 1
            }
        ' "$list" > "$selected" || exit 1
        [ -f "$selected" ] && [ ! -L "$selected" ] || exit 1

        # Extract into our own files, never archive-specified paths. #
        while read -r name size
        do
            [ ! -e "$FW_BIN_DIR/$name" ] && [ ! -L "$FW_BIN_DIR/$name" ] || exit 1
            (
                PATH=/bin:/usr/bin:/sbin:/usr/sbin
                export PATH
                umask 077
                ulimit -f "$((size / 512 + 2))" || exit 1
                unzip -p "$FW_ZIP_FPATH" "$name" > "$FW_BIN_DIR/$name"
            ) || exit 1
            actual="$(wc -c < "$FW_BIN_DIR/$name")" || exit 1
            [ "$actual" -eq "$size" ] && [ -f "$FW_BIN_DIR/$name" ] && [ ! -L "$FW_BIN_DIR/$name" ] || exit 1
        done < "$selected"

        exit 0
    ) || rc=$?
    rm -rf -- "$workDir" || return 1
    return "$rc"
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-09] ##
##---------------------------------------##
# NORMALIZED_VERSION #
_PGP_GetRequirement_()
(
    [ "$#" -eq 1 ] || exit 2

    local minVersion  releaseNum  minNum

    # Only recognized stable versions can be exempt from PGP verification. #
    case "$1" in
        *[!0-9.]*|'') printf '%s\n' PGP_REQUIRED; exit 0 ;;
        3004.386.*) minVersion="$RMERLIN_PGP_MIN_FW_386" ;;
        3004.388.*) minVersion="$RMERLIN_PGP_MIN_FW_388" ;;
        3006.102.*) minVersion="$RMERLIN_PGP_MIN_FW_3006" ;;
        *) printf '%s\n' PGP_REQUIRED; exit 0 ;;
    esac

    # Compare without basecode, build suffix or alpha/beta rank. #
    if printf '%s\n' "$1" | grep -Eq '^[0-9]+[.][0-9]+[.](0|[1-9][0-9]?)[.](0|[1-9][0-9]?)$' && \
       releaseNum="$(_FWVersionStrToNum_ "${1#*.}" 3)" && \
       minNum="$(_FWVersionStrToNum_ "${minVersion#*.}" 3)" && \
       [ "${releaseNum%???}" -lt "${minNum%???}" ]
    then printf '%s\n' LEGACY_ONLINE_SHA256
    else printf '%s\n' PGP_REQUIRED
    fi
)
# NORMALIZED_VERSION SIDECAR_STATE #
_PGP_GetDecision_()
(
    [ "$#" -eq 2 ] || exit 2
    case "$2" in
        present|absent|error|not-checked) ;;
        *) exit 2 ;;
    esac
    local req
    req="$(_PGP_GetRequirement_ "$1")" || exit "$?"

    case "$req:$2" in
        PGP_REQUIRED:present|LEGACY_ONLINE_SHA256:present) printf '%s\n' VERIFY_PGP ;;
        LEGACY_ONLINE_SHA256:absent) printf '%s\n' CHECK_INDEPENDENT_SHA256 ;;
        *) exit 5 ;;
    esac
)

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-09] ##
##---------------------------------------##
# Verify RMerlin's PGP signature #
_PGP_RunEmbeddedVerifier_()
(
    [ "$#" -eq 3 ] || exit 2
    PATH=/bin:/usr/bin:/sbin:/usr/sbin
    LC_ALL=C
    export PATH LC_ALL
    umask 077
    # Match the standalone verifier's shell options. #
    set +u
    set +e
    set -f
    IFS="$(printf ' \t\n_')"
    IFS="${IFS%_}"
    trap 'exit 4' HUP INT QUIT TERM
    local now
    [ -d "$3" ] && [ ! -L "$3" ] || exit 4
    [ "$RMERLIN_PGP_KEY_STATE" = active ] || exit 5
    now="$(date +%s)" || exit 4
    case "$now" in ''|*[!0-9]*) exit 5 ;; esac
    [ "${#now}" -le 10 ] && [ "$now" -ge "$RMERLIN_PGP_KEY_CREATED" ] || exit 5
    if [ "$RMERLIN_PGP_KEY_EXPIRES" -ne 0 ] && [ "$now" -ge "$RMERLIN_PGP_KEY_EXPIRES" ]
    then exit 5 ; fi
    fail() { code=$1; shift; printf 'pgpverify: %s\n' "$*" >&2; exit "$code"; }
    FILE=$1 SIG=$2 T=$3
    PIN="$RMERLIN_PGP_KEY_SHA256"
    FP="$RMERLIN_PGP_FINGERPRINT"
    case "$PIN" in *[!0-9a-f]*|'') fail 5 'invalid PEM pin (lowercase hex required)';; esac
    case "$FP" in *[!0-9A-F]*|'') fail 5 'invalid signer fingerprint (uppercase hex required)';; esac
    [ "${#PIN}" -eq 64 ] && [ "${#FP}" -eq 40 ] || fail 5 'invalid trust pin length'
    for util in which awk hexdump dd wc cat mkdir rm openssl date; do
        which "$util" >/dev/null 2>&1 || fail 6 "missing utility: $util"
    done
    for path in "$FILE" "$SIG"; do
        [ -f "$path" ] && [ -r "$path" ] || fail 4 'input not a readable regular file'
    done
    size() { wc -c < "$1"; }
    expect_size() {
        actual=$(size "$1") || fail 4 'cannot measure intermediate'
        [ "$actual" -eq "$2" ] || fail 4 'unexpected intermediate size'
    }
    # Stage the embedded key and bound the signature size. #
    printf '%s\n' "$RMERLIN_PGP_PUBLIC_KEY" > "$T/key.pem" || fail 4 'cannot write key'
    n=$(size "$T/key.pem") || fail 4 'cannot measure key'
    [ "$n" -gt 0 ] && [ "$n" -le 8192 ] || fail 5 'key size outside policy'
    dd if="$SIG" of="$T/input" bs=1 count=16385 2>/dev/null || fail 4 'cannot read signature'
    n=$(size "$T/input") || fail 4 'cannot measure signature'
    [ "$n" -gt 0 ] && [ "$n" -le 16384 ] || fail 2 'signature size outside policy'
    # Verify the public key pin. #
    openssl dgst -sha256 -binary -out "$T/keyhash" "$T/key.pem" || fail 4 'cannot hash key'
    expect_size "$T/keyhash" 32
    hexdump -v -e '1/1 "%02x\n"' "$T/keyhash" > "$T/keyhex" || fail 4 'cannot read key digest'
    actual=$(awk '{for(i=1;i<=NF;i++)printf "%s",$i}' "$T/keyhex") || fail 4 'cannot format key digest'
    [ "$actual" = "$PIN" ] || fail 5 'PEM SHA-256 pin mismatch'
    openssl rsa -pubin -in "$T/key.pem" -noout -text > "$T/keytext" 2>/dev/null || fail 5 'not a readable RSA public key'
    awk '/^(RSA )?Public-Key: \(4096 bit\)/ {n++} END{exit(n==1?0:1)}' "$T/keytext" || fail 5 'RSA key must be 4096 bits'
    NOW=$(date +%s) || fail 4 'cannot read clock'
    case "$NOW" in *[!0-9]*|'') fail 5 'invalid clock';; esac
    [ "${#NOW}" -le 10 ] && [ "$NOW" -ge 1577836800 ] || fail 5 'clock not plausible'
    hexdump -n 1 -v -e '1/1 "%u\n"' "$T/input" > "$T/first" || fail 4 'cannot inspect signature'
    first=$(awk '{print $1}' "$T/first") || fail 4 'cannot inspect signature'
    if [ "$first" = 45 ]; then
        # Validate ASCII armor and canonical Base64. #
        awk '
        {sub(/\r$/, ""); if ($0 ~ /[\r]/) {bad=1;next}}
        NR==1 {if($0!="-----BEGIN PGP SIGNATURE-----")bad=1;next}
        state==0 {if($0=="")state=1; else if($0 !~ /^[A-Za-z][A-Za-z0-9-]*: [ -~]*$/)bad=1;next}
        state==1 || state==2 {
          if($0=="-----END PGP SIGNATURE-----"){state=3;next}
          if(state==2){bad=1;next}
          if($0 ~ /^=[A-Za-z0-9+\/][A-Za-z0-9+\/][A-Za-z0-9+\/][A-Za-z0-9+\/]$/){state=2;next}
          if($0 !~ /^[A-Za-z0-9+\/]+=?=?$/ || length($0)>76 || length($0)%4 || padded){bad=1;next}
          if($0 ~ /=/)padded=1
          printf "%s",$0; total+=length($0);next
        }
        {if($0!="")bad=1}
        END{if(bad || state!=3 || total==0)exit 1}
        ' "$T/input" > "$T/b64" || fail 2 'invalid signature armor'
        openssl base64 -d -A -in "$T/b64" -out "$T/packet" || fail 2 'base64 decoding failed'
        openssl base64 -A -in "$T/packet" -out "$T/roundtrip" || fail 4 'base64 encoding failed'

        a=$(cat "$T/b64") || fail 4 'cannot read armor'
        b=$(cat "$T/roundtrip") || fail 4 'cannot read encoded signature'
        [ "$a" = "$b" ] || fail 2 'noncanonical base64'
    else
        cat "$T/input" > "$T/packet" || fail 4 'cannot stage packet'
    fi
    n=$(size "$T/packet") || fail 4 'cannot measure packet'
    [ "$n" -gt 0 ] && [ "$n" -le 16384 ] || fail 2 'packet size outside policy'
    hexdump -v -e '1/1 "%u\n"' "$T/packet" > "$T/bytes" || fail 4 'cannot decode packet bytes'
    # Parse one bounded OpenPGP v4 signature packet. #
    parsed=$(awk -v fp="$FP" -v now="$NOW" -v expected="$n" '
    function err(c,s){print "ERR",c,s;exit}
    function u16(i){return b[i]*256+b[i+1]}
    function u32(i){return ((b[i]*256+b[i+1])*256+b[i+2])*256+b[i+3]}
    function hex(i,len, j,s){s="";for(j=i;j<i+len;j++)s=s sprintf("%02X",b[j]);return s}
    function subpackets(start,end,hashed, i,x,l,h,t,crit,k,v){
      i=start
      while(i<end){
        x=b[i++];if(x<192)l=x;else if(x<255){if(i>=end)err(2,"subpacket length");l=(x-192)*256+b[i++]+192}
        else{if(end-i<4)err(2,"subpacket length");l=u32(i);i+=4}
        if(l<1 || l>end-i)err(2,"subpacket bounds")
        h=b[i];t=h%128;crit=(h>=128);k=i+1;v=l-1
        if(t==2){if(!hashed || v!=4 || seen_time++)err(2,"creation time structure");created=u32(k)}
        else if(t==3){if(!hashed || v!=4 || seen_exp++)err(2,"expiration structure");duration=u32(k)}
        else if(t==33){if(v!=21 || b[k]!=4)err(3,"issuer fingerprint format");if(hex(k+1,20)!=fp)err(5,"issuer fingerprint mismatch");if(hashed){if(seen_fp++)err(2,"duplicate hashed issuer")}else if(seen_ufp++)err(2,"duplicate unhashed issuer")}
        else if(t==16){if(v!=8)err(2,"issuer ID structure");if(hex(k,8)!=substr(fp,25,16))err(5,"issuer ID mismatch");if(hashed){if(seen_id++)err(2,"duplicate hashed issuer ID")}else if(seen_uid++)err(2,"duplicate unhashed issuer ID")}
        else if(crit)err(3,"unsupported critical subpacket")
        i+=l
      }
      if(i!=end)err(2,"subpacket region")
    }
    {for(i=1;i<=NF;i++)b[n++]=$i+0}
    END{
      if(n!=expected || n<2)err(2,"short packet")
      c=b[0];if(c<128)err(2,"packet header")
      if(int(c/64)%2){tag=c%64;l=b[1];if(l<192){p=2;len=l}else if(l<224){if(n<3)err(2,"short header");p=3;len=(l-192)*256+b[2]+192}else if(l==255){if(n<6)err(2,"short header");p=6;len=u32(2)}else err(3,"partial packet length")}
      else{tag=int(c/4)%16;lt=c%4;if(lt==0){p=2;len=b[1]}else if(lt==1){if(n<3)err(2,"short header");p=3;len=u16(1)}else if(lt==2){if(n<5)err(2,"short header");p=5;len=u32(1)}else err(3,"indeterminate packet length")}
      if(tag!=2)err(3,"not a signature packet")
      if(len!=n-p || len<10)err(2,"packet length mismatch")
      if(b[p]!=4 || b[p+1]!=0 || (b[p+2]!=1 && b[p+2]!=3))err(3,"signature version/type/algorithm")
      ha=b[p+3];if(ha!=8 && ha!=9 && ha!=10)err(3,"hash algorithm")
      hl=u16(p+4);q=p+6+hl;if(q+2>n)err(2,"hashed region bounds")
      ul=u16(q);r=q+2+ul;if(r+4>n)err(2,"unhashed region bounds")
      subpackets(p+6,q,1);subpackets(q+2,r,0)
      if(seen_time!=1 || seen_fp!=1)err(5,"required authenticated issuer/time missing")
      if(created<1 || created>now+300)err(5,"signature creation time outside policy")
      if(duration>0 && created+duration<=now)err(5,"signature expired")
      bits=u16(r+2);ml=int((bits+7)/8);m=r+4
      if(bits<1 || bits>4096 || ml!=n-m || b[m]==0)err(2,"RSA MPI length")
      x=b[m];top=0;while(x>0){top++;x=int(x/2)}
      if(bits!=(ml-1)*8+top)err(2,"noncanonical RSA MPI")
      print "OK",p,6+hl,ha,m,ml,hex(r,2)
    }' "$T/bytes") || fail 4 'signature parser failed'
    set -- $parsed
    case ${1:-} in ERR) code=$2; shift 2; fail "$code" "$*";; OK) [ "$#" -eq 7 ] || fail 4 'parser result';; *) fail 4 'parser result';; esac
    HSTART=$2 N=$3 HALGO=$4 MSTART=$5 MLEN=$6 PREFIX=$7
    case "$HALGO" in 8) MD=sha256; DLEN=32;; 9) MD=sha384; DLEN=48;; 10) MD=sha512; DLEN=64;; *) fail 3 'unsupported hash';; esac
    dd if="$T/packet" of="$T/trailer" bs=1 skip="$HSTART" count="$N" 2>/dev/null || fail 4 'cannot extract hashed data'
    expect_size "$T/trailer" "$N"
    # Append the OpenPGP v4 hash trailer. #
    hi=$(printf '%03o' "$((N / 256))") || fail 4 'trailer encoding'
    lo=$(printf '%03o' "$((N % 256))") || fail 4 'trailer encoding'
    printf "\004\377\000\000\\$hi\\$lo" >> "$T/trailer" || fail 4 'cannot write trailer'
    expect_size "$T/trailer" "$((N+6))"
    PAD=$((512-MLEN))
    : > "$T/rsasig" || fail 4 'cannot create RSA signature'
    if [ "$PAD" -gt 0 ]; then dd if=/dev/zero of="$T/rsasig" bs=1 count="$PAD" 2>/dev/null || fail 4 'RSA padding'; fi
    dd if="$T/packet" bs=1 skip="$MSTART" count="$MLEN" 2>/dev/null >> "$T/rsasig" || fail 4 'cannot extract RSA MPI'
    expect_size "$T/rsasig" 512
    # Hash the archive and trailer; check both input reads completed. #
    ( cat < "$FILE" && cat < "$T/trailer" && printf 'complete\n' > "$T/producer.ok" ) |
        openssl dgst -"$MD" -binary > "$T/digest" || fail 4 'hashing failed'
    [ -f "$T/producer.ok" ] || fail 4 'archive/trailer read failed'
    expect_size "$T/digest" "$DLEN"
    hexdump -n 2 -v -e '1/1 "%02x\n"' "$T/digest" > "$T/prefix" || fail 4 'cannot inspect digest'
    actual=$(awk '{for(i=1;i<=NF;i++)printf "%s",toupper($i)}' "$T/prefix") || fail 4 'cannot format digest'
    [ "$actual" = "$PREFIX" ] || fail 1 'digest prefix mismatch'
    # Verify the precomputed digest with RSA PKCS#1 v1.5. #
    openssl pkeyutl -verify -pubin -inkey "$T/key.pem" -pkeyopt "digest:$MD" -pkeyopt rsa_padding_mode:pkcs1 -in "$T/digest" -sigfile "$T/rsasig" >/dev/null 2>&1 || fail 1 'RSA verification rejected or unavailable'
    printf 'Good signature (%s; signer %s)\n' "$MD" "$FP"
    exit 0
)

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-18] ##
##----------------------------------------##
_DownloadForMerlin_()
{
    if ! _PGP_ReleaseIdentity_
    then _PGP_Fail_ 'Unable to verify the F/W release URL' ; return 1
    fi
    # Never follow an existing symlink when downloading the firmware. #
    rm -f "$FW_ZIP_FPATH" || return 1
    if ! (umask 077 ; wget --tries=5 --waitretry=5 --retry-connrefused \
         -O "$FW_ZIP_FPATH" "$release_link")
    then rm -f "$FW_ZIP_FPATH" ; return 1 ; fi
    if ! _PGP_AuthenticateArchive_
    then rm -f "$FW_ZIP_FPATH" ; return 1 ; fi
    return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Oct-05] ##
##------------------------------------------##
_UnzipMerlin_()
{
    if ! "$offlineUpdateTrigger" && [ "${pgpArchiveVerified:-false}" != true ]
    then
        Say "${REDct}**ERROR**${NOct}: F/W Update ZIP file has NOT been verified."
        return 1
    fi
    unzipOutputFile="${TEMP_DIR}/MerlinAU_unzip_$$.log"

    Say "-----------------------------------------------------------"
    # List & log the contents of the ZIP file
    unzip -l "$FW_ZIP_FPATH" 2>&1 | \
    while IFS= read -r uzLINE ; do Say "$uzLINE" ; done
    Say "-----------------------------------------------------------"

    # Extracting the firmware binary image
    if ! "$offlineUpdateTrigger" && [ "${pgpLegacyUnsigned:-false}" = true ]
    then _UnzipUnsignedMerlin_ > "$unzipOutputFile" 2>&1
    else unzip -o "$FW_ZIP_FPATH" -d "$FW_BIN_DIR" -x 'README*' > "$unzipOutputFile" 2>&1
    fi
    unzipStatus=$?

    while IFS= read -r line
    do
        Say "$line"
    done < "$unzipOutputFile"

    rm -f "$unzipOutputFile"

    if [ "$unzipStatus" -eq 0 ]
    then
        Say "-----------------------------------------------------------"
        #---------------------------------------------------------------#
        # Check if ZIP file was downloaded to a USB-attached drive.
        # Take into account special case for Entware "/opt/" paths.
        #---------------------------------------------------------------#
        if ! echo "$FW_ZIP_FPATH" | grep -qE "^(/tmp/mnt/|/tmp/opt/|/opt/)"
        then
            # It's not on a USB drive, so it's safe to delete it
            rm -f "$FW_ZIP_FPATH"
        elif ! _ValidateUSBMountPoint_ "$FW_ZIP_BASE_DIR" 1
        then
            #-------------------------------------------------------------#
            # This should not happen because we already checked for it
            # at the very beginning of this function, but just in case
            # it does (drive going bad suddenly?) we'll report it here.
            #-------------------------------------------------------------#
            Say "Expected directory path $FW_ZIP_BASE_DIR is NOT found."
            Say "${REDct}**ERROR**${NOct}: Required USB storage device is not connected or not mounted correctly."
            return 1
            # Consider how to handle this error. For now, we'll not delete the ZIP file.
        else
            keepZIPfile=1
        fi
    else
        #------------------------------------------------------------#
        # Remove ZIP file here because it may have been corrupted.
        # Better to download it again and start all over, instead
        # of trying to figure out why uncompressing it failed.
        #------------------------------------------------------------#
        rm -f "$FW_ZIP_FPATH"
        _SendEMailNotification_ FAILED_FW_UNZIP_STATUS
        Say "${REDct}**ERROR**${NOct}: Unable to decompress the firmware ZIP file [$FW_ZIP_FPATH]."
        return 1
    fi
    return 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2024-Apr-18] ##
##---------------------------------------##
_CopyGnutonFiles_()
{
   Say "Checking if file management is required"

   local copy_success=true
   local copy_attempted=false

   # Check and copy the firmware file if different from destination
   if [ "$FW_DL_FPATH" != "${FW_BIN_DIR}/${FW_FileName}.${extension}" ]
   then
       Say "File management is required"
       copy_attempted=true
       cp "$FW_DL_FPATH" "$FW_BIN_DIR" && Say "Copying firmware file..." || copy_success=false
   else
       Say "File management is not required"
   fi

   if ! "$offlineUpdateTrigger"
   then
       # Check and copy the MD5 file if different from destination
       if [ "$FW_MD5_GITHUB" != "${FW_BIN_DIR}/${FW_FileName}.md5" ]
       then
           copy_attempted=true
           mv -f "$FW_MD5_GITHUB" "$FW_BIN_DIR" && Say "Moving MD5 file..." || copy_success=false
       fi

       # Check and copy the Changelog file if different from destination
       if [ "$FW_Changelog_GITHUB" != "${FW_BIN_DIR}/${FW_FileName}_Changelog.txt" ]
       then
           copy_attempted=true
           mv -f "$FW_Changelog_GITHUB" "$FW_BIN_DIR" && Say "Moving changelog file..." || copy_success=false
       fi
   fi

   if "$copy_attempted" && "$copy_success"
   then
       #---------------------------------------------------------------#
       # Check if Gnuton file was downloaded to a USB-attached drive.
       # Take into account special case for Entware "/opt/" paths.
       #---------------------------------------------------------------#
       if ! echo "$FW_DL_FPATH" | grep -qE "^(/tmp/mnt/|/tmp/opt/|/opt/)"
       then
           # It's not on a USB drive, so it's safe to delete it #
           rm -f "$FW_DL_FPATH"
           rm -f "$FW_Changelog_GITHUB"
           rm -f "$FW_MD5_GITHUB"
       elif ! _ValidateUSBMountPoint_ "$FW_ZIP_BASE_DIR" 1
       then
          #-------------------------------------------------------------#
           # This should not happen because we already checked for it
           # at the very beginning of this function, but just in case
           # it does (drive going bad suddenly?) we'll report it here.
           #-------------------------------------------------------------#
           Say "Expected directory path $FW_ZIP_BASE_DIR is NOT found."
           Say "${REDct}**ERROR**${NOct}: Required USB storage device is not connected or not mounted correctly."
           return 1
           # Consider how to handle this error. For now, we'll not delete the firmware file.
       else
           keepWfile=1
       fi
   fi
   return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Aug-24] ##
##------------------------------------------##
_GetFirmwareSHA256FromList_()
{
    local checksumList="$1"
    local firmwareName="$2"

    #-------------------------------------------------------------------#
    # Return a checksum ONLY when there is exactly one filename match
    # and its digest is a valid SHA256 value. Using awk avoids
    # treating the firmware image filenames as regular expressions.
    #-------------------------------------------------------------------#
    printf '%s\n' "$checksumList" | awk -v firmwareName="$firmwareName" '
        $2 == firmwareName && length($1) == 64 && $1 !~ /[^0-9A-Fa-f]/ {
            matchCount++
            checksum = tolower($1)
        }
        END {
            if (matchCount == 1)
                print checksum
        }'
}

##-------------------------------------##
## Added by Martinski W. [2026-Sep-03] ##
##-------------------------------------##
_GetChecksumsFromRMerlinWebsite_()
{
   local curlRetCode  returnCODE  statusSTRx  httpStatusSTR
   local outTempFPathDL="${TEMP_DIR}/SHA256_SIGS_DL_$$.TMP"

   theChecksums=""
   rm -f "$outTempFPathDL"
   printf '' > "$curlErrLogFPath"
   printf '' > "$curlTmpLogFPath"

   curl -q -LSs --proto '=https' --proto-redir '=https' --retry 3 --retry-delay 5 --retry-connrefused \
   --connect-timeout 30 --max-time 60 \
   -w "${curlHTTPstatusStr}: %{http_code}\n" --stderr "$curlErrLogFPath" \
   "$FW_SHA256_URL" --output "$outTempFPathDL" >> "$curlTmpLogFPath"
   curlRetCode="$?"

   returnCODE="$curlRetCode"
   statusSTRx="Curl Status Code: $curlRetCode"
   httpStatusSTR="$(grep -oE "${curlHTTPstatusStr}: [4-5][0-9]{2,}" "$curlTmpLogFPath")"

   if [ "$curlRetCode" -eq 0 ] && \
      [ -z "$httpStatusSTR" ] && [ -s "$outTempFPathDL" ]
   then
       theChecksums="$(cat "$outTempFPathDL" | \
                       sed -n '/<.*>SHA256 signatures:<\/.*>/,/<\/pre>/p' | \
                       sed -n '/<pre[^>]*>/,/<\/pre>/p'          | \
                       sed -e 's/^.*<pre[^>]*>// ; s/<[^>]*>//g' | \
                       sed -e 's/^[[:space:]]*//g' | \
                       sed -e 's/[[:space:]]*$//g' | \
                       sed -e '/^[[:space:]]*$/d' | tr -d '\r')"
   else
       if [ "$curlRetCode" -eq 0 ] && [ -n "$httpStatusSTR" ]
       then
           returnCODE="$(echo "$httpStatusSTR" | awk -F' ' '{print $2}')"
           statusSTRx="HTTP Status Code: $returnCODE"
       fi
       if [ -s "$curlErrLogFPath" ] && "$isInteractive"
       then echo ; cat "$curlErrLogFPath"
       fi
       Say "${MGNTct}*WARNING*${NOct}: Unable to download the SHA256 checksum signature list from the ASUSWRT-Merlin website [${MGNTct}${statusSTRx}${NOct}]"
   fi

   rm -f "$curlErrLogFPath" "$curlTmpLogFPath" "$outTempFPathDL"
   return "$returnCODE"
}

##----------------------------------------##
## Modified by Martinski W. [2026-Sep-03] ##
##----------------------------------------##
_CheckOnlineFirmwareSHA256_()
{
    local fw_name  fw_sig  dl_sig=""
    local theChecksums=""  checksumSource=""

    if [ ! -f "$firmware_file" ]
    then
        Say "${REDct}**ERROR**${NOct}: Firmware image file NOT found!"
        _DoCleanUp_ 1
        return 1
    fi

    fw_name="$(basename "$firmware_file")"
    if ! fw_sig="$(_PGP_SHA256_ "$firmware_file")"
    then
        Say "${REDct}**ERROR**${NOct}: Unable to calculate the SHA256 checksum of the firmware image file."
        _SendEMailNotification_ FAILED_FW_CHECKSUM_STATUS
        _DoCleanUp_ 1
        return 1
    fi

    #-----------------------------------------------------------------------#
    # PRIMARY SOURCE: Fetch directly from ASUSWRT-Merlin official website.
    # RMerlin's website host has a tendency to ban whole countries from 
    # accessing the server so we'll do more error checking & reporting 
    # to show when that happens so users become aware of the situation.
    #-----------------------------------------------------------------------#
    _GetChecksumsFromRMerlinWebsite_

    if [ -n "$theChecksums" ]
    then
        dl_sig="$(_GetFirmwareSHA256FromList_ "$theChecksums" "$fw_name")"
    fi

    if [ -n "$dl_sig" ]
    then
        checksumSource="ASUSWRT-Merlin website"
    else
        Say "${MGNTct}*WARNING*${NOct}: Independently published checksum signature could NOT be retrieved from the ASUSWRT-Merlin website."

        #-----------------------------------------------------------------------#
        # SECONDARY SOURCE: Use the official mirror ONLY when the Merlin Website
        # source did NOT yield a usable checksum. Never use a checksum bundled
        # with the firmware image in the ZIP archive for an online F/W update.
        #-----------------------------------------------------------------------#
        if ! theChecksums="$(curl -q -Lfs --proto '=https' --proto-redir '=https' --retry 3 --retry-delay 5 --retry-connrefused \
            --connect-timeout 30 --max-time 60 \
            "$FW_SHA256_MIRROR_URL" 2>/dev/null)"
        then theChecksums="" ; fi

        if [ -n "$theChecksums" ]
        then
            dl_sig="$(_GetFirmwareSHA256FromList_ "$theChecksums" "$fw_name")"
        fi

        if [ -z "$dl_sig" ]
        then
            Say "${REDct}**ERROR**${NOct}: Unable to retrieve a valid SHA256 checksum signature for ${fw_name} from the ASUSWRT-Merlin website or mirror."
            Say "F/W Update cancelled."
            _DoCleanUp_ 1
            _SendEMailNotification_ FAILED_FW_CHECKSUM_STATUS
            return 1
        fi

        checksumSource="RMerlin's F/W Update VPS mirror"
        Say "${MGNTct}*WARNING*${NOct}: Using RMerlin's F/W Update VPS checksum mirror for verification."
    fi

    #--------------------------------------------------------------------------#
    # If the PRIMARY source supplied a checksum but it's a mismatch, it fails
    # immediately. The mirror must NOT be used to bypass a checksum mismatch.
    #--------------------------------------------------------------------------#
    if [ "$fw_sig" != "$dl_sig" ]
    then
        Say "${REDct}**ERROR**${NOct}: SHA256 signature from extracted firmware file does NOT match the SHA256 signature from the ${checksumSource}."
        _DoCleanUp_ 1
        _SendEMailNotification_ FAILED_FW_CHECKSUM_STATUS
        return 1
    fi

    Say "SHA256 signature check for firmware image file passed successfully [source: ${checksumSource}]"
    return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-17] ##
##----------------------------------------##
_CheckOfflineFirmwareSHA256_()
{
    if [ -f "sha256sum.sha256" ] && [ -f "$firmware_file" ]
    then
        fw_sig="$(openssl sha256 "$firmware_file" | awk -F ' ' '{print $2}')"
        dl_sig="$(grep "$firmware_file" sha256sum.sha256 | awk -F ' ' '{print $1}')"
        if [ "$fw_sig" != "$dl_sig" ]
        then
            echo
            Say "${REDct}**ERROR**${NOct}: SHA256 signature from firmware file does NOT have a matching SHA256 signature."
            _SendEMailNotification_ FAILED_FW_CHECKSUM_STATUS
            printf "\nOffline update was aborted. Exiting.\n"
            _DoCleanUp_ 1
            return 1
        else
            Say "SHA256 signature check for firmware image file passed successfully."
            return 0
        fi
    else
        echo
        Say "${REDct}**ERROR**${NOct}: SHA256 signature file NOT found."
        printf "\nOffline update was aborted. Exiting.\n"
        _DoCleanUp_ 1
        return 1
    fi
}

##---------------------------------------##
## Added by ExtremeFiretop [2024-Apr-18] ##
##---------------------------------------##
_CheckFirmwareMD5_()
{
    # Check if both the MD5 checksum file and the firmware file exist
    if [ -f "${FW_BIN_DIR}/${FW_FileName}.md5" ] && [ -f "$firmware_file" ]
    then
        # Extract the MD5 checksum from the downloaded .md5 file #
        # Assuming the .md5 file contains a single line with the checksum followed by the filename
        local md5_expected="$(cut -d' ' -f1 "${FW_BIN_DIR}/${FW_FileName}.md5")"
    
        # Calculate the MD5 checksum of the firmware file #
        local md5_actual="$(md5sum "$firmware_file" | cut -d' ' -f1)"
    
        # Compare the calculated MD5 checksum with the expected MD5 checksum #
        if [ "$md5_actual" != "$md5_expected" ]
        then
            Say "${REDct}**ERROR**${NOct}: Extracted firmware does not match the MD5 checksum!"
            _DoCleanUp_ 1
            _SendEMailNotification_ FAILED_FW_CHECKSUM_STATUS
            return 1
        else
            Say "Firmware MD5 checksum verified successfully."
        fi
    else
        Say "${REDct}**ERROR**${NOct}: MD5 checksum file not found or firmware file is missing!"
        _DoCleanUp_ 1
        return 1
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-27] ##
##----------------------------------------##
_toggle_change_log_check_()
{
    local currentSetting="$(Get_Custom_Setting CheckChangeLog)"

    if [ "$currentSetting" = "ENABLED" ]
    then
        printf "${REDct}*WARNING*${NOct}\n"
        printf "Disabling the changelog verification check may risk unanticipated firmware changes.\n"
        printf "The advice is to proceed only if you review the latest firmware changelog file manually.\n"

        if _WaitForYESorNO_ "\nProceed to ${REDct}DISABLE${NOct}?"
        then
            Update_Custom_Settings "CheckChangeLog" "DISABLED"
            Delete_Custom_Settings "FW_New_Update_Changelog_Approval"
            printf "Changelog verification check is now ${REDct}DISABLED.${NOct}\n"
        else
            printf "Changelog verification check remains ${GRNct}ENABLED.${NOct}\n"
        fi
    else
        printf "Confirm to enable the changelog verification check."
        if _WaitForYESorNO_ "\nProceed to ${GRNct}ENABLE${NOct}?"
        then
            Update_Custom_Settings "CheckChangeLog" "ENABLED"
            Update_Custom_Settings "FW_New_Update_Changelog_Approval" "TBD"
            printf "Changelog verification check is now ${GRNct}ENABLED.${NOct}\n"
        else
            printf "Changelog verification check remains ${REDct}DISABLED.${NOct}\n"
        fi
    fi
    _WaitForEnterKey_
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-07] ##
##----------------------------------------##
_Toggle_VPN_Access_()
{
    local currentSetting="$(Get_Custom_Setting "Allow_Updates_OverVPN")"

    if [ "$currentSetting" = "ENABLED" ]
    then
        printf "\n${REDct}*NOTICE*${NOct}\n"
        printf "Disabling this feature will shut down Tailscale/ZeroTier VPN access during updates.\n"
        printf "Proceed if you do not need remote VPN access during firmware updates.\n"

        if _WaitForYESorNO_ "\nProceed to ${REDct}DISABLE${NOct}?"
        then
            Update_Custom_Settings "Allow_Updates_OverVPN" "DISABLED"
            printf "VPN access will now be ${REDct}DISABLED.${NOct}\n"
        else
            printf "VPN access during updates remains ${GRNct}ENABLED.${NOct}\n"
        fi
    else
        printf "\n${REDct}*WARNING*${NOct}\n"
        printf "Enabling this feature will keep Tailscale/ZeroTier VPN access active during updates.\n"
        printf "Proceed only if you require Tailscale/ZeroTier to connect remotely via an SSH session during firmware updates.\n"
        if _WaitForYESorNO_ "\nProceed to ${GRNct}ENABLE${NOct}?"
        then
            Update_Custom_Settings "Allow_Updates_OverVPN" "ENABLED"
            printf "VPN access will now be ${GRNct}ENABLED.${NOct}\n"
        else
            printf "VPN access during updates remains ${REDct}DISABLED.${NOct}\n"
        fi
    fi
    _WaitForEnterKey_
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-27] ##
##----------------------------------------##
_Toggle_FW_UpdatesFromBeta_()
{
    local currentSetting="$(Get_Custom_Setting "FW_Allow_Beta_Production_Up")"

    if [ "$currentSetting" = "ENABLED" ]
    then
        printf "${REDct}*WARNING*${NOct}\n"
        printf "Disabling firmware updates from beta to production releases may limit access to new features and fixes.\n"
        printf "Keep this option ENABLED if you prefer to stay up-to-date with the latest production releases.\n"

        if _WaitForYESorNO_ "\nProceed to ${REDct}DISABLE${NOct}?"
        then
            Update_Custom_Settings "FW_Allow_Beta_Production_Up" "DISABLED"
            printf "Firmware updates from beta to production releases are now ${REDct}DISABLED.${NOct}\n"
        else
            printf "Firmware updates from beta to production releases remain ${GRNct}ENABLED.${NOct}\n"
        fi
    else
        printf "Confirm to enable firmware updates from beta to production."
        if _WaitForYESorNO_ "\nProceed to ${GRNct}ENABLE${NOct}?"
        then
            Update_Custom_Settings "FW_Allow_Beta_Production_Up" "ENABLED"
            printf "Firmware updates from beta to production releases are now ${GRNct}ENABLED.${NOct}\n"
        else
            printf "Firmware updates from beta to production releases remain ${REDct}DISABLED.${NOct}\n"
        fi
    fi
    _WaitForEnterKey_
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-27] ##
##----------------------------------------##
_Toggle_Auto_Backups_()
{
    local currentSetting="$(Get_Custom_Setting "FW_Auto_Backupmon")"

    if [ "$currentSetting" = "ENABLED" ]
    then
        printf "${REDct}*WARNING*${NOct}\n"
        printf "Disabling automatic backups may risk data loss or inconsistency.\n"
        printf "The advice is to proceed only if you're sure you want to disable auto backups.\n"

        if _WaitForYESorNO_ "\nProceed to ${REDct}DISABLE${NOct}?"
        then
            Update_Custom_Settings "FW_Auto_Backupmon" "DISABLED"
            printf "Automatic backups are now ${REDct}DISABLED.${NOct}\n"
        else
            printf "Automatic backups remain ${GRNct}ENABLED.${NOct}\n"
        fi
    else
        printf "Confirm to enable automatic backups before firmware flash."
        if _WaitForYESorNO_ "\nProceed to ${GRNct}ENABLE${NOct}?"
        then
            Update_Custom_Settings "FW_Auto_Backupmon" "ENABLED"
            printf "Automatic backups are now ${GRNct}ENABLED.${NOct}\n"
        else
            printf "Automatic backups remain ${REDct}DISABLED.${NOct}\n"
        fi
    fi
    _WaitForEnterKey_
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-16] ##
##----------------------------------------##
_ChangeBuildType_TUF_()
{
   local doReturnToMenu  buildtypechoice

   # Use Get_Custom_Setting to retrieve the previous choice
   previous_choice="$(Get_Custom_Setting "TUFBuild")"

   # If the previous choice is not set, default to 'DISABLED' #
   if [ "$previous_choice" = "TBD" ]; then
       previous_choice="DISABLED"
   fi

   # Convert previous choice to a descriptive text #
   if [ "$previous_choice" = "ENABLED" ]; then
       display_choice="TUF Build"
   else
       display_choice="Pure Build"
   fi
   printf "\nCurrent Build Type: ${GRNct}${display_choice}${NOct}.\n"

   doReturnToMenu=false
   while true
   do
       printf "\n${SEPstr}"
       printf "\nChoose your preferred option for the build type to flash:\n"
       printf "\n  ${GRNct}1${NOct}. Original ${REDct}TUF${NOct} themed user interface"
       printf "\n     ${REDct}(Applies only if TUF F/W is available)${NOct}\n"
       printf "\n  ${GRNct}2${NOct}. Pure ${GRNct}Non-TUF${NOct} themed user interface"
       printf "\n     ${GRNct}(Recommended)${NOct}\n"
       printf "\n  ${GRNct}e${NOct}. Exit to Advanced Menu\n"
       printf "${SEPstr}\n"
       printf "[${GRNct}${display_choice}${NOct}] Enter selection:  "
       read -r choice

       if [ -z "$choice" ] || echo "$choice" | grep -qE "^(e|exit|Exit)$"
       then doReturnToMenu=true ; break ; fi

       case $choice in
           1) buildtypechoice="ENABLED"
              printf "\n${InvBYLWct} NOTE: ${NOct}\n"
              printf "${CYANct}The TUF build will apply only if a compatible TUF firmware image is available."
              printf " Otherwise, the Pure ${GRNct}Non-TUF${NOct}${CYANct} build will be used instead.${NOct}\n"
              break
              ;;
           2) buildtypechoice="DISABLED" ; break
              ;;
           *) echo ; _InvalidMenuSelection_
              ;;
       esac
   done

   "$doReturnToMenu" && return 0

   Update_Custom_Settings "TUFBuild" "$buildtypechoice"
   printf "\nThe build type to flash was updated successfully.\n"

   _WaitForEnterKey_ "$advnMenuReturnPromptStr"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-16] ##
##----------------------------------------##
_ChangeBuildType_ROG_()
{
   local doReturnToMenu  buildtypechoice

   # Use Get_Custom_Setting to retrieve the previous choice
   previous_choice="$(Get_Custom_Setting "ROGBuild")"

   # If the previous choice is not set, default to 'DISABLED' #
   if [ "$previous_choice" = "TBD" ]; then
       previous_choice="DISABLED"
   fi

   # Convert previous choice to a descriptive text #
   if [ "$previous_choice" = "ENABLED" ]; then
       display_choice="ROG Build"
   else
       display_choice="Pure Build"
   fi
   printf "\nCurrent Build Type: ${GRNct}${display_choice}${NOct}.\n"

   doReturnToMenu=false
   while true
   do
       printf "\n${SEPstr}"
       printf "\nChoose your preferred option for the build type to flash:\n"
       printf "\n  ${GRNct}1${NOct}. Original ${REDct}ROG${NOct} themed user interface"
       printf "\n     ${REDct}(Applies only if ROG F/W is available)${NOct}\n"
       printf "\n  ${GRNct}2${NOct}. Pure ${GRNct}Non-ROG${NOct} themed user interface"
       printf "\n     ${GRNct}(Recommended)${NOct}\n"
       printf "\n  ${GRNct}e${NOct}. Exit to Advanced Menu\n"
       printf "${SEPstr}\n"
       printf "[${GRNct}${display_choice}${NOct}] Enter selection:  "
       read -r choice

       if [ -z "$choice" ] || echo "$choice" | grep -qE "^(e|exit|Exit)$"
       then doReturnToMenu=true ; break ; fi

       case $choice in
           1) buildtypechoice="ENABLED"
              printf "\n${InvBYLWct} NOTE: ${NOct}\n"
              printf "${CYANct}The ROG build will apply only if a compatible ROG firmware image is available."
              printf " Otherwise, the Pure ${GRNct}Non-ROG${NOct}${CYANct} build will be used instead.${NOct}\n"
              break
              ;;
           2) buildtypechoice="DISABLED" ; break
              ;;
           *) echo ; _InvalidMenuSelection_
              ;;
       esac
   done

   "$doReturnToMenu" && return 0

   Update_Custom_Settings "ROGBuild" "$buildtypechoice"
   printf "\nThe build type to flash was updated successfully.\n"

   _WaitForEnterKey_ "$advnMenuReturnPromptStr"
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-27] ##
##----------------------------------------##
_Approve_FW_Update_()
{
    local currentSetting="$(Get_Custom_Setting "FW_New_Update_Changelog_Approval")"

    if [ "$currentSetting" = "BLOCKED" ]
    then
        printf "${REDct}*WARNING*${NOct}: Found high-risk phrases in the changelog file.\n"
        printf "The advice is to approve if you've read the firmware changelog and you want to proceed with the update.\n"

        if _WaitForYESorNO_ "Do you want to ${GRNct}APPROVE${NOct} the latest firmware update?"
        then
            Update_Custom_Settings "FW_New_Update_Changelog_Approval" "APPROVED"
            printf "The latest firmware update is now ${GRNct}APPROVED.${NOct}\n"
        else
            Update_Custom_Settings "FW_New_Update_Changelog_Approval" "BLOCKED"
            printf "The latest firmware update remain ${REDct}BLOCKED.${NOct}\n"
        fi
    else
        printf "${REDct}*WARNING*${NOct}: Found high-risk phrases in the changelog file.\n"
        if _WaitForYESorNO_ "Do you want to ${REDct}BLOCK${NOct} the latest firmware update?"
        then
            Update_Custom_Settings "FW_New_Update_Changelog_Approval" "BLOCKED"
            printf "The latest firmware update is now ${REDct}BLOCKED.${NOct}\n"
        else
            Update_Custom_Settings "FW_New_Update_Changelog_Approval" "APPROVED"
            printf "The latest firmware update remain ${GRNct}APPROVED.${NOct}\n"
        fi
    fi
    _WaitForEnterKey_
}

##----------------------------------------##
## Modified by Martinski W. [2024-Feb-22] ##
##----------------------------------------##
translate_schedule()
{
   minute="$(echo "$1" | cut -d' ' -f1)"
   hour="$(echo "$1" | cut -d' ' -f2)"
   day_of_month="$(echo "$1" | cut -d' ' -f3)"
   month="$(echo "$1" | cut -d' ' -f4)"
   day_of_week="$(echo "$1" | cut -d' ' -f5)"

   # Function to add ordinal suffix to day
   get_ordinal()
   {
      case $1 in
          1? | *[04-9]) echo "$1"th ;;
          *1) echo "$1"st ;;
          *2) echo "$1"nd ;;
          *3) echo "$1"rd ;;
      esac
   }

   # Helper function to translate each field
   translate_field()
   {
      local field="$1"
      local type="$2"
      case "$field" in
          '*') echo "every $type" ;;
          */*) echo "every $(echo "$field" | cut -d'/' -f2) $type(s)" ;;
          *-*) echo "from $(echo "$field" | cut -d'-' -f1) to $(echo "$field" | cut -d'-' -f2) $type(s)" ;;
          *,*) echo "$(echo "$field" | sed 's/,/, /g') $type(s)" ;;
            *) if [ "$type" = "day of the month" ]; then
                   echo "$(get_ordinal "$field") $type"
               else
                   echo "$type $field"
               fi ;;
      esac
   }

   minute_text="$(translate_field "$minute" "Minute")"
   hour_text="$(translate_field "$hour" "Hour")"
   day_of_month_text="$(translate_field "$day_of_month" "day of the month")"
   month_text="$(translate_field "$month" "month")"
   # Check specifically for "day_of_week" being "*" #
   if [ "$day_of_week" = "*" ]; then
       day_of_week_text="Any day of the week"
   else
       day_of_week_text="$(translate_field "$day_of_week" "week day")"
   fi

   # Special handling for "month" to map short abbreviations to long full names #
   month_text="$(echo "$month_text" | tr 'A-Z' 'a-z')"
   month_map1="jan:January feb:February mar:March apr:April may:May jun:June jul:July aug:August sep:September oct:October nov:November dec:December"
   for month_pair in $month_map1
   do
       month_stName="$(echo "$month_pair" | cut -d':' -f1)"
       month_lnName="$(echo "$month_pair" | cut -d':' -f2)"
       month_text="$(echo "$month_text" | sed "s/\b${month_stName}\b/$month_lnName/g")"
   done

   # Special handling for "month" to map month numbers to long full names #
   month_map2="1:January 2:February 3:March 4:April 5:May 6:June 7:July 8:August 9:September 10:October 11:November 12:December"
   for month_pair in $month_map2
   do
       month_number="$(echo "$month_pair" | cut -d':' -f1)"
       month_lnName="$(echo "$month_pair" | cut -d':' -f2)"
       month_text="$(echo "$month_text" | sed "s/\b${month_number}\b/$month_lnName/g")"
   done

   if [ "$day_of_week_text" != "Any day of the week" ]
   then
       # Special handling for "day of the week" to map short abbreviations to long full names #
       day_of_week_text="$(echo "$day_of_week_text" | tr 'A-Z' 'a-z')"
       dow_map1="sun:Sunday mon:Monday tue:Tuesday wed:Wednesday thu:Thursday fri:Friday sat:Saturday"
       for dow_pair in $dow_map1
       do
           dow_stName="$(echo "$dow_pair" | cut -d':' -f1)"
           dow_lnName="$(echo "$dow_pair" | cut -d':' -f2)"
           day_of_week_text="$(echo "$day_of_week_text" | sed "s/\b${dow_stName}\b/$dow_lnName/g")"
       done

       # Special handling for "day of the week" to map day numbers to long full names #
       dow_map2="0:Sunday 1:Monday 2:Tuesday 3:Wednesday 4:Thursday 5:Friday 6:Saturday"
       for dow_pair in $dow_map2
       do
           dow_number="$(echo "$dow_pair" | cut -d':' -f1)"
           dow_lnName="$(echo "$dow_pair" | cut -d':' -f2)"
           day_of_week_text="$(echo "$day_of_week_text" | sed "s/\b${dow_number}\b/$dow_lnName/g")"
       done
   fi

   echo "At $hour_text, and $minute_text."
   echo "$day_of_week_text, $day_of_month_text, in $month_text."
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-May-04] ##
##------------------------------------------##
_IncrementDay_()
{
    local day="$1"
    local month="$2"
    local year="$3"

    # Define number of days in each month considering leap year
    local leap_year=0
    if [ "$((year % 4))" -eq 0 ]
    then
        if [ "$((year % 100))" -ne 0 ] || [ "$((year % 400))" -eq 0 ]; then
            leap_year=1
        fi
    fi

    local days_in_feb="$((28 + leap_year))"
    local days_in_month=31

    case $month in
        4|6|9|11) days_in_month=30 ;;
        2) days_in_month="$days_in_feb" ;;
    esac

    day="$((day + 1))"
    if [ "$day" -gt "$days_in_month" ]
    then
        day=1
        month="$((month + 1))"
    fi
    if [ "$month" -gt 12 ]
    then
        month=1
        year="$((year + 1))"
    fi

    echo "$day $month $year"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Nov-26] ##
##------------------------------------------##
matches_day_of_month()
{
    local curr_dom="$1"
    local dom_expr="$2"
    local domStart  domEnd  expanded_days

    if [ "$dom_expr" = "*" ]
    then  # Matches any day of the month #
        return 0
    elif echo "$dom_expr" | grep -q '/'
    then
        # Handle step values like '*/5' or '1-15/3' #
        expanded_days="$(expand_cron_field "$dom_expr" 1 31)"
        for day in $expanded_days
        do
            if [ "$day" -eq "$curr_dom" ]
            then  # Current day matches one in the expanded list #
                return 0
            fi
        done
    elif echo "$dom_expr" | grep -q '-'
    then
        domStart="$(echo "$dom_expr" | cut -d'-' -f1)"
        domEnd="$(echo "$dom_expr" | cut -d'-' -f2)"

        if [ "$domStart" -le "$domEnd" ] && \
           [ "$curr_dom" -ge "$domStart" ] && \
           [ "$curr_dom" -le "$domEnd" ]
        then  # Current day is within the range #
            return 0
        fi
    else
        for day in $(echo "$dom_expr" | tr ',' ' ')
        do
            if [ "$day" -eq "$curr_dom" ]
            then  # Current day matches one in the list #
                return 0
            fi
        done
    fi
    return 1  # No match #
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-18] ##
##----------------------------------------##
matches_month()
{
    local curr_month="$1"
    local month_expr="$2"
    local monthStart  monthEnd  monthStartNum  monthEndNum

    _MonthNameToNumber_()
    {
        if echo "$1" | grep -qE "^([1-9]|1[0-2])$"
        then echo "$1" ; return 0 ; fi

        local monthNum="$1"
        case "$1" in
            [Jj][Aa][Nn]) monthNum=1 ;;
            [Ff][Ee][Bb]) monthNum=2 ;;
            [Mm][Aa][Rr]) monthNum=3 ;;
            [Aa][Pp][Rr]) monthNum=4 ;;
            [Mm][Aa][Yy]) monthNum=5 ;;
            [Jj][Uu][Nn]) monthNum=6 ;;
            [Jj][Uu][Ll]) monthNum=7 ;;
            [Aa][Uu][Gg]) monthNum=8 ;;
            [Ss][Ee][Pp]) monthNum=9 ;;
            [Oo][Cc][Tt]) monthNum=10 ;;
            [Nn][Oo][Vv]) monthNum=11 ;;
            [Dd][Ee][Cc]) monthNum=12 ;;
            *) ;;
        esac
        echo "$monthNum" ; return 0
    }

    if [ "$month_expr" = "*" ]
    then  # Matches any month #
        return 0
    elif echo "$month_expr" | grep -q '-'
    then
        monthStart="$(echo "$month_expr" | cut -d'-' -f1)"
        monthEnd="$(echo "$month_expr" | cut -d'-' -f2)"
        monthStartNum="$(_MonthNameToNumber_ "$monthStart")"
        monthEndNum="$(_MonthNameToNumber_ "$monthEnd")"

        if [ "$monthStartNum" -le "$monthEndNum" ] && \
           [ "$curr_month" -ge "$monthStartNum" ] && \
           [ "$curr_month" -le "$monthEndNum" ]
        then  # Current month is within the range #
            return 0
        fi
    else
        for month in $(echo "$month_expr" | tr ',' ' ')
        do
            if [ "$(_MonthNameToNumber_ "$month")" -eq "$curr_month" ]
            then  # Current month matches one in the list #
                return 0
            fi
        done
    fi
    return 1  # No match #
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Nov-26] ##
##------------------------------------------##
matches_day_of_week()
{
    local curr_dow="$1"
    local dow_expr="$2"
    local dowStart  dowEnd  dowStartNum  dowEndNum  expanded_dows

    _DayOfWeekNameToNumber_()
    {
        if echo "$1" | grep -qE "^[0-6]$"
        then echo "$1" ; return 0 ; fi

        local dowNum="$1"
        case "$1" in
            [Ss][Uu][Nn]) dowNum=0 ;;
            [Mm][Oo][Nn]) dowNum=1 ;;
            [Tt][Uu][Ee]) dowNum=2 ;;
            [Ww][Ee][Dd]) dowNum=3 ;;
            [Tt][Hh][Uu]) dowNum=4 ;;
            [Ff][Rr][Ii]) dowNum=5 ;;
            [Ss][Aa][Tt]) dowNum=6 ;;
            *) ;;
        esac
        echo "$dowNum" ; return 0
    }

    if [ "$dow_expr" = "*" ]
    then  # Matches any day of the week #
        return 0
    elif echo "$dow_expr" | grep -q '/'
    then
        # Handle step values like '*/2' or '1-5/2' #
        expanded_dows="$(expand_cron_field "$dow_expr" 0 6)"
        for dow in $expanded_dows
        do
            if [ "$dow" -eq "$curr_dow" ]
            then  # Current day of the week matches one in the expanded list #
                return 0
            fi
        done
    elif echo "$dow_expr" | grep -q '-'
    then
        dowStart="$(echo "$dow_expr" | cut -d'-' -f1)"
        dowEnd="$(echo "$dow_expr" | cut -d'-' -f2)"
        dowStartNum="$(_DayOfWeekNameToNumber_ "$dowStart")"
        dowEndNum="$(_DayOfWeekNameToNumber_ "$dowEnd")"
        if [ "$dowStartNum" -gt "$dowEndNum" ]
        then
            dow_expr="$dowStartNum"
            while true
            do
                dowStartNum="$((dowStartNum + 1))"
                [ "$dowStartNum" -ge 7 ] && dowStartNum=0
                dow_expr="${dow_expr},$dowStartNum"
                [ "$dowStartNum" -eq "$dowEndNum" ] && break
            done
            if matches_day_of_week "$curr_dow" "$dow_expr"
            then return 0
            else return 1
            fi
        elif [ "$dowStartNum" -le "$dowEndNum" ] && \
             [ "$curr_dow" -ge "$dowStartNum" ] && \
             [ "$curr_dow" -le "$dowEndNum" ]
        then  # Current day of the week is within the range #
            return 0
        fi
    else
        for day in $(echo "$dow_expr" | tr ',' ' ')
        do
            if [ "$(_DayOfWeekNameToNumber_ "$day")" -eq "$curr_dow" ]
            then  # Current day of the week matches one in the list #
                return 0
            fi
        done
    fi
    return 1  # No match #
}

expand_cron_field()
{
    local field="$1"
    local min="$2"
    local max="$3"
    local range_part  step  start  end  num

    if echo "$field" | grep -q '/'
    then
        range_part="${field%/*}"
        step="${field##*/}"
        start="$min"
        end="$max"

        if echo "$range_part" | grep -q '-'
        then
            start="${range_part%-*}"
            end="${range_part#*-}"
        fi

        num="$start"
        while [ "$num" -le "$end" ]
        do
            echo "$num"
            num="$((num + step))"
        done
    elif echo "$field" | grep -q '-'
    then
        start="${field%-*}"
        end="${field#*-}"
        num="$start"
        while [ "$num" -le "$end" ]
        do
            echo "$num"
            num="$((num + 1))"
        done
    elif [ "$field" = "*" ]
    then
        num="$min"
        while [ "$num" -le "$max" ]
        do
            echo "$num"
            num="$((num + 1))"
        done
    else
        echo "$field"
    fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Jun-10] ##
##------------------------------------------##
_EstimateNextCronTimeAfterDate_()
{
    local post_date_secs="$1"
    local cron_schedule="$2"
    local minute_field="$(echo "$cron_schedule" | awk '{print $1}')"
    local hour_field="$(echo "$cron_schedule" | awk '{print $2}')"
    local dom_field="$(echo "$cron_schedule" | awk '{print $3}')"
    local month_field="$(echo "$cron_schedule" | awk '{print $4}')"
    local dow_field="$(echo "$cron_schedule" | awk '{print $5}')"
    local day  month  year  hour  minute  dow

    eval $(date '+day=%d month=%m year=%Y hour=%H minute=%M dow=%u' -d "@$post_date_secs")
    local current_day="$(echo "$day" | sed 's/^0*\([0-9]\)/\1/')"
    local current_month="$(echo "$month" | sed 's/^0*\([0-9]\)/\1/')"
    local current_year="$year"
    local current_hour="$(echo "$hour" | sed 's/^0*\([0-9]\)/\1/')"
    local current_minute="$(echo "$minute" | sed 's/^0*\([0-9]\)/\1/')"
    local current_dow="$((dow % 7))"  # Adjusting so Sunday is 0

    # Apply default values if variables are empty
    current_day="${current_day:-0}"
    current_month="${current_month:-0}"
    current_hour="${current_hour:-0}"
    current_minute="${current_minute:-0}"

    local found=false  loopCount=0  maxLoopCount=120

    while [ "$found" = "false" ]
    do
        loopCount="$((loopCount + 1))"

        if matches_month "$current_month" "$month_field" && \
           matches_day_of_month "$current_day" "$dom_field" && \
           matches_day_of_week "$current_dow" "$dow_field"
        then
            for this_hour in $(expand_cron_field "$hour_field" 0 23)
            do
                if [ "$this_hour" -gt "$current_hour" ]
                then
                    for this_min in $(expand_cron_field "$minute_field" 0 59)
                    do
                        echo "$(date -d "@$(date '+%s' -d "$current_year-$current_month-$current_day $this_hour:$this_min")" '+%Y-%m-%d %H:%M:%S')"
                        found=true
                        return 0
                    done
                elif [ "$this_hour" -eq "$current_hour" ]
                then
                    for this_min in $(expand_cron_field "$minute_field" 0 59)
                    do
                        if [ "$this_min" -ge "$current_minute" ]
                        then
                            echo "$(date -d "@$(date '+%s' -d "$current_year-$current_month-$current_day $this_hour:$this_min")" '+%Y-%m-%d %H:%M:%S')"
                            found=true
                            return 0
                        fi
                    done
                fi
            done
        fi
        if [ "$loopCount" -gt "$maxLoopCount" ]
        then  # Avoid possible endless loop at this point #
            echo "$CRON_UNKNOWN_DATE"
            return 1
        fi
        # Increment the day and check again #
        set -- $(_IncrementDay_ "$current_day" "$current_month" "$current_year")
        current_day="$1"
        current_month="$2"
        current_year="$3"
        current_dow="$(date '+%u' -d "$current_year-$current_month-$current_day" | awk '{print $1%7}')"  # Recalculate day of the week
        current_hour=0  # Reset hours and minutes for the new day
        current_minute=0
    done
}

_Calculate_DST_()
{
   local notifyTimeStrn notifyTimeSecs currentTimeSecs dstAdjustSecs dstAdjustDays
   local postponeTimeSecs fwNewUpdatePostponementDays

   notifyTimeStrn="$1"

   currentTimeSecs="$(date +%s)"
   notifyTimeSecs="$(date +%s -d "$notifyTimeStrn")"

   # Adjust for DST discrepancies
   if [ "$(date -d @$currentTimeSecs +'%Z')" = "$(date -d @$notifyTimeSecs +'%Z')" ]
   then dstAdjustSecs=86400  # 24-hour day is same as always
   else dstAdjustSecs=82800  # 23-hour day only when DST happens
   fi

   fwNewUpdatePostponementDays="$(Get_Custom_Setting FW_New_Update_Postponement_Days)"
   dstAdjustDays="$((fwNewUpdatePostponementDays - 1))"
   if [ "$dstAdjustDays" -eq 0 ]
   then postponeTimeSecs="$dstAdjustSecs"
   else postponeTimeSecs="$(((dstAdjustDays * 86400) + dstAdjustSecs))"
   fi

   echo "$((notifyTimeSecs + postponeTimeSecs))"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-21] ##
##------------------------------------------##
_Calculate_NextRunTime_()
{
    local force_recalc=false
    local fwNewUpdateVersion  fwNewUpdateNotificationDate
    local upfwDateTimeSecs  nextCronTimeSecs

    if [ $# -eq 1 ] && [ "$1" = "recal" ]
    then
        force_recalc=true
    fi

    # Check for available firmware update #
    if ! fwNewUpdateVersion="$(_GetLatestFWUpdateVersionFromRouter_ 1)"
    then
        fwNewUpdateVersion="NONE FOUND"
    fi

    ExpectedFWUpdateRuntime="$(Get_Custom_Setting FW_New_Update_Expected_Run_Date)"

    # Determine appropriate messaging based on the firmware update availability and check state
    if [ "$FW_UpdateCheckState" -eq 0 ]
    then
        ExpectedFWUpdateRuntime="${REDct}NO CRON JOB${NOct}"
    elif [ "$fwNewUpdateVersion" = "NONE FOUND" ]
    then
        ExpectedFWUpdateRuntime="${REDct}NONE FOUND${NOct}"
    elif [ "$force_recalc" = "true" ] || \
         [ -z "$ExpectedFWUpdateRuntime" ] || \
         [ "$ExpectedFWUpdateRuntime" = "TBD" ]
    then
        # If conditions are met (cron job enabled and update available), calculate the next runtime
        fwNewUpdateNotificationDate="$(Get_Custom_Setting FW_New_Update_Notification_Date)"
        if [ -z "$fwNewUpdateNotificationDate" ] || \
           [ "$fwNewUpdateNotificationDate" = "TBD" ]
        then
            fwNewUpdateNotificationDate="$(date +"$FW_UpdateNotificationDateFormat")"
        fi

        upfwDateTimeSecs="$(_Calculate_DST_ "$(echo "$fwNewUpdateNotificationDate" | sed 's/_/ /g')")"
        ExpectedFWUpdateRuntime="$(_EstimateNextCronTimeAfterDate_ "$upfwDateTimeSecs" "$FW_UpdateCronJobSchedule")"
        if [ "$ExpectedFWUpdateRuntime" = "$CRON_UNKNOWN_DATE" ]
        then
            Update_Custom_Settings FW_New_Update_Expected_Run_Date "TBD"
            ExpectedFWUpdateRuntime="${REDct}UNKNOWN${NOct}"
        else
            Update_Custom_Settings FW_New_Update_Expected_Run_Date "$ExpectedFWUpdateRuntime"
            ExpectedFWUpdateRuntime="${GRNct}$ExpectedFWUpdateRuntime${NOct}"
        fi
    else
        ExpectedFWUpdateRuntime="${GRNct}$ExpectedFWUpdateRuntime${NOct}"
    fi
}

##-------------------------------------##
## Added by Martinski W. [2025-Sep-01] ##
##-------------------------------------##
_CheckFWAutoUpdateCronJobExists_()
{
   local fullCheck=true  cronSchedule  grepSchedStr

   if [ $# -gt 0 ] && [ "$1" = "ANY" ]
   then fullCheck=false
   fi

   if ! "$fullCheck"
   then
       if eval $cronListCmd | grep -qE "$CRON_JOB_RUN #${CRON_JOB_TAG}#$"
       then return 0
       else return 1
       fi
   fi

   cronSchedule="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
   if [ -z "$cronSchedule" ] || [ "$cronSchedule" = "TBD" ]
   then
       cronSchedule="$FW_Update_CRON_DefaultSchedule"
   fi
   grepSchedStr="$(_EscapeChars_ "$cronSchedule")"

   if eval $cronListCmd | grep -qE "^$grepSchedStr $CRON_JOB_RUN #${CRON_JOB_TAG}#$"
   then return 0
   else return 1
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Sep-01] ##
##----------------------------------------##
_AddFWAutoUpdateCronJob_()
{
   local newSchedule  newSetting  grepSchedStr  retCode=1
   if [ $# -gt 0 ] && [ -n "$1" ]
   then
       newSetting=true
       newSchedule="$1"
   else
       newSetting=false
       newSchedule="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
   fi
   if [ -z "$newSchedule" ] || [ "$newSchedule" = "TBD" ]
   then
       newSetting=true
       newSchedule="$FW_Update_CRON_DefaultSchedule"
   fi
   grepSchedStr="$(_EscapeChars_ "$newSchedule")"

   if eval $cronListCmd | grep -qE "^$grepSchedStr $CRON_JOB_RUN #${CRON_JOB_TAG}#$"
   then
       return 0  #Already exists#
   fi

   cru a "$CRON_JOB_TAG" "$newSchedule $CRON_JOB_RUN"
   sleep 1
   if eval $cronListCmd | grep -qE "^$grepSchedStr $CRON_JOB_RUN #${CRON_JOB_TAG}#$"
   then
       retCode=0
       "$newSetting" && \
       Update_Custom_Settings FW_New_Update_Cron_Job_Schedule "$newSchedule"
       _Calculate_NextRunTime_ recal
   fi
   return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2023-Nov-19] ##
##-------------------------------------##
_DelFWAutoUpdateCronJob_()
{
   local retCode
   if _CheckFWAutoUpdateCronJobExists_ ANY
   then
       cru d "$CRON_JOB_TAG" ; sleep 1
       if _CheckFWAutoUpdateCronJobExists_ ANY
       then
           retCode=1
           DoPrintf "${REDct}**ERROR**${NOct}: Failed to remove cron job [${GRNct}${CRON_JOB_TAG}${NOct}].\n"
       else
           retCode=0
           DoPrintf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was removed successfully.\n"
       fi
   else
       retCode=0
       DoPrintf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' does not exist.\n"
   fi
   return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-27] ##
##----------------------------------------##
_GetScriptAutoUpdateCronSchedule_()
{
   local fwCronSchedule  scriptSchedDays
   local cronMINS  cronHOUR  updtMINS  updtHOUR  cronDAYM  cronDAYW

   fwCronSchedule="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
   scriptSchedDays="$(Get_Custom_Setting Script_Update_Cron_Job_SchedDays)"

   if [ -z "$fwCronSchedule" ] || [ "$fwCronSchedule" = "TBD" ]
   then
       echo "$ScriptAU_CRON_DefaultSchedule"
       return 1
   fi
   if [ -z "$scriptSchedDays" ] || [ "$scriptSchedDays" = "TBD" ]
   then scriptSchedDays="$SW_Update_CRON_DefaultSchedDays" ; fi

   updtHOUR=0 ; updtMINS=45
   cronMINS="$(echo "$fwCronSchedule" | awk -F ' ' '{print $1}')"
   cronHOUR="$(echo "$fwCronSchedule" | awk -F ' ' '{print $2}')"
   cronDAYM="$(echo "$scriptSchedDays" | awk -F ' ' '{print $1}')"
   cronDAYW="$(echo "$scriptSchedDays" | awk -F ' ' '{print $3}')"

   if [ "$cronDAYM" != "*" ] && [ "$cronDAYW" != "*" ]
   then
       cronDAYM="*" ; cronDAYW="*"
       Update_Custom_Settings Script_Update_Cron_Job_SchedDays "$SW_Update_CRON_DefaultSchedDays"
   fi

   if echo "$cronHOUR" | grep -qE "^${CRON_HOUR_RegEx}$"
   then updtHOUR="$cronHOUR"
   fi
   if echo "$cronMINS" | grep -qE "^${CRON_MINS_RegEx}$"
   then
       if  [ "$cronMINS" -ge 15 ]
       then
           updtMINS="$((cronMINS - 15))"
       else
           updtMINS="$((45 + cronMINS))"
           if [ "$updtHOUR" -eq 0 ]
           then updtHOUR=23
           else updtHOUR="$((updtHOUR - 1))"
           fi
       fi
   fi

   echo "$updtMINS $updtHOUR $cronDAYM * $cronDAYW"
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Sep-01] ##
##----------------------------------------##
_AddScriptAutoUpdateCronJob_()
{
   local newSchedule  grepSchedStr  retCode=1

   newSchedule="$(_GetScriptAutoUpdateCronSchedule_)"
   if [ -z "$newSchedule" ] || [ "$newSchedule" = "TBD" ]
   then
       newSchedule="$ScriptAU_CRON_DefaultSchedule"
   fi
   grepSchedStr="$(_EscapeChars_ "$newSchedule")"

   if eval $cronListCmd | grep -qE "^$grepSchedStr $SCRIPT_UP_CRON_JOB_RUN #${SCRIPT_UP_CRON_JOB_TAG}#$"
   then
       return 0  #Already exists#
   fi

   cru a "$SCRIPT_UP_CRON_JOB_TAG" "$newSchedule $SCRIPT_UP_CRON_JOB_RUN"
   sleep 1
   if eval $cronListCmd | grep -qE "^$grepSchedStr $SCRIPT_UP_CRON_JOB_RUN #${SCRIPT_UP_CRON_JOB_TAG}#$"
   then
       retCode=0
   fi
   return "$retCode"
}

##---------------------------------------##
## Added by ExtremeFiretop [2024-Nov-18] ##
##---------------------------------------##
_DelScriptAutoUpdateCronJob_()
{
   local retCode
   if eval $cronListCmd | grep -qE "$SCRIPT_UP_CRON_JOB_RUN #${SCRIPT_UP_CRON_JOB_TAG}#$"
   then
       cru d "$SCRIPT_UP_CRON_JOB_TAG" ; sleep 1
       if eval $cronListCmd | grep -qE "$SCRIPT_UP_CRON_JOB_RUN #${SCRIPT_UP_CRON_JOB_TAG}#$"
       then
           retCode=1
           DoPrintf "${REDct}**ERROR**${NOct}: Failed to remove cron job [${GRNct}${SCRIPT_UP_CRON_JOB_TAG}${NOct}].\n"
       else
           retCode=0
           DoPrintf "Cron job '${GRNct}${SCRIPT_UP_CRON_JOB_TAG}${NOct}' was removed successfully.\n"
       fi
   else
       retCode=0
       DoPrintf "Cron job '${GRNct}${SCRIPT_UP_CRON_JOB_TAG}${NOct}' does not exist.\n"
   fi
   return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2023-Oct-12] ##
##-------------------------------------##
_CheckPostponementDays_()
{
   local retCode  newPostponementDays
   newPostponementDays="$(Get_Custom_Setting FW_New_Update_Postponement_Days TBD)"
   if [ -z "$newPostponementDays" ] || [ "$newPostponementDays" = "TBD" ]
   then retCode=1 ; else retCode=0 ; fi
   return "$retCode"
}

##----------------------------------------##
## Modified by Martinski W. [2024-Aug-06] ##
##----------------------------------------##
_Set_FW_UpdatePostponementDays_()
{
   local validNumRegExp="([0-9]|[1-9][0-9]|1[0-9][0-9])"
   local oldPostponementDays  newPostponementDays  postponeDaysStr  userInput

   oldPostponementDays="$(Get_Custom_Setting FW_New_Update_Postponement_Days TBD)"
   if [ -z "$oldPostponementDays" ] || [ "$oldPostponementDays" = "TBD" ]
   then
       newPostponementDays="$FW_UpdateDefaultPostponementDays"
       postponeDaysStr="Default Value: ${GRNct}${newPostponementDays}${NOct}"
   else
       newPostponementDays="$oldPostponementDays"
       postponeDaysStr="Current Value: ${GRNct}${newPostponementDays}${NOct}"
   fi

   while true
   do
       printf "\nEnter the number of days to postpone the update once a new firmware notification is made.\n"
       printf "[${theExitStr}] "
       printf "[Min=${GRNct}${FW_UpdateMinimumPostponementDays}${NOct}, Max=${GRNct}${FW_UpdateMaximumPostponementDays}${NOct}] "
       printf "[${postponeDaysStr}]:  "
       read -r userInput

       if [ -z "$userInput" ] || echo "$userInput" | grep -qE "^(e|exit|Exit)$"
       then break ; fi

       if echo "$userInput" | grep -qE "^${validNumRegExp}$" && \
          [ "$userInput" -ge "$FW_UpdateMinimumPostponementDays" ] && \
          [ "$userInput" -le "$FW_UpdateMaximumPostponementDays" ]
       then newPostponementDays="$userInput" ; break ; fi

       printf "\n${REDct}INVALID input.${NOct}\n"
       _WaitForEnterKey_
       clear
   done

   if [ "$newPostponementDays" != "$oldPostponementDays" ]
   then
       Update_Custom_Settings FW_New_Update_Postponement_Days "$newPostponementDays"
       echo "The number of days to postpone F/W Update was updated successfully."
       _Calculate_NextRunTime_ recal
       _WaitForEnterKey_ "$mainMenuReturnPromptStr"
   fi
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-29] ##
##----------------------------------------##
_TranslateCronSchedHR_()
{
   if [ $# -eq 0 ] || [ -z "$1" ]
   then echo "ERROR" ; return 1 ; fi

   local theCronMINS  theCronHOUR  theCronDAYW  theCronDAYM
   local freqNumMINS  freqNumHOUR  freqNumDAYW  freqNumDAYM
   local hasFreqMINS  hasFreqHOUR  hasFreqDAYW  hasFreqDAYM
   local infoStrDAYS  schedInfoStr

   _IsValidNumber_()
   {
      if echo "$1" | grep -qE "^[0-9]+$"
      then return 0 ; else return 1 ; fi
   }

   _Get12HourAmPm_()
   {
      if [ $# -eq 0 ] || [ -z "$1" ]
      then echo ; return 1 ; fi
      local theHour  theMins=""  ampmTag="AM"
      theHour="$1"
      if [ $# -eq 2 ] && [ -n "$2" ]
      then theMins="$2"
      fi
      if [ "$theHour" -eq 0 ]
      then theHour=12
      elif [ "$theHour" -eq 12 ]
      then ampmTag="PM"
      elif [ "$theHour" -gt 12 ]
      then
          ampmTag="PM" ; theHour="$((theHour - 12))"
      fi
      if [ -z "$theMins" ]
      then printf "%d $ampmTag" "$theHour"
      else printf "%d:%02d $ampmTag" "$theHour" "$theMins"
      fi
   }

   theCronMINS="$(echo "$1" | awk -F ' ' '{print $1}')"
   theCronHOUR="$(echo "$1" | awk -F ' ' '{print $2}')"
   theCronDAYM="$(echo "$1" | awk -F ' ' '{print $3}')"
   theCronDAYW="$(echo "$1" | awk -F ' ' '{print $5}')"
   theCronDAYW="$(_ConvertDayOfWeekToHR_ "$theCronDAYW")"

   if [ "$theCronDAYW" = "*" ] && [ "$theCronDAYM" = "*" ]
   then
       infoStrDAYS="every day, every month"
   elif [ "$theCronDAYW" != "*" ]
   then
       if echo "$theCronDAYW" | grep -qE "^[*]/.*"
       then
           freqNumDAYW="$(echo "$theCronDAYW" | cut -f2 -d'/')"
           infoStrDAYS="every $freqNumDAYW days of the week, every month"
       elif echo "$theCronDAYW" | grep -qE "[,-]"
       then
           infoStrDAYS="on ${theCronDAYW}, every month"
       else
           infoStrDAYS="on ${theCronDAYW}, every month"
       fi
   elif [ "$theCronDAYM" != "*" ]
   then
       if echo "$theCronDAYM" | grep -qE "^[*]/.*"
       then
           freqNumDAYM="$(echo "$theCronDAYM" | cut -f2 -d'/')"
           infoStrDAYS="every $freqNumDAYM days of the month, every month"
       elif echo "$theCronDAYM" | grep -qE "[,-]"
       then
           infoStrDAYS="days ${theCronDAYM} of the month, every month"
       else
           infoStrDAYS="day ${theCronDAYM} of the month, every month"
       fi
   fi

   if echo "$theCronHOUR" | grep -qE "^[*]/.*"
   then
       hasFreqHOUR=true
       freqNumHOUR="$(echo "$theCronHOUR" | cut -f2 -d'/')"
   else
       hasFreqHOUR=false ; freqNumHOUR=""
   fi
   if echo "$theCronMINS" | grep -qE "^[*]/.*"
   then
       hasFreqMINS=true
       freqNumMINS="$(echo "$theCronMINS" | cut -f2 -d'/')"
   else
       hasFreqMINS=false ; freqNumMINS=""
   fi
   if [ "$theCronHOUR" = "*" ] && [ "$theCronMINS" = "0" ]
   then
       schedInfoStr="Every hour"
   elif [ "$theCronHOUR" = "*" ] && [ "$theCronMINS" = "*" ]
   then
       schedInfoStr="Every minute"
   elif [ "$theCronHOUR" = "*" ] && _IsValidNumber_ "$theCronMINS"
   then
       schedInfoStr="Every hour at minute $theCronMINS"
   elif "$hasFreqHOUR" && [ "$theCronMINS" = "0" ]
   then
       schedInfoStr="Every $freqNumHOUR hours"
   elif "$hasFreqHOUR" && [ "$theCronMINS" = "*" ]
   then
       schedInfoStr="Every minute, every $freqNumHOUR hours"
   elif "$hasFreqHOUR" && _IsValidNumber_ "$theCronMINS"
   then
       schedInfoStr="Every $freqNumHOUR hours at minute $theCronMINS"
   elif "$hasFreqMINS" && [ "$theCronHOUR" = "*" ]
   then
       schedInfoStr="Every $freqNumMINS minutes"
   elif "$hasFreqHOUR" && "$hasFreqMINS"
   then
       schedInfoStr="Every $freqNumMINS minutes, every $freqNumHOUR hours"
   elif "$hasFreqMINS" && _IsValidNumber_ "$theCronHOUR"
   then
       schedInfoStr="$(_Get12HourAmPm_ "$theCronHOUR"), every $freqNumMINS minutes"
   elif _IsValidNumber_ "$theCronHOUR" && _IsValidNumber_ "$theCronMINS"
   then
       schedInfoStr="$(_Get12HourAmPm_ "$theCronHOUR" "$theCronMINS")"
   elif "$hasFreqHOUR"
   then
       schedInfoStr="Every $freqNumHOUR hours, Minutes: $theCronMINS"
   elif "$hasFreqMINS"
   then
       schedInfoStr="$theCronHOUR, every $freqNumMINS minutes"
   elif [ "$theCronHOUR" = "*" ]
   then
       schedInfoStr="Every hour, Minutes: $theCronMINS"
   elif [ "$theCronMINS" = "*" ]
   then
       schedInfoStr="$theCronHOUR, every minute"
   else
       schedInfoStr="$theCronHOUR, Minutes: $theCronMINS"
   fi
   echo "${schedInfoStr}, $infoStrDAYS"
}

##-------------------------------------##
## Added by Martinski W. [2024-Feb-22] ##
##-------------------------------------##
_CapitalizeFirstChar_()
{
   if [ $# -eq 0 ] && [ -z "$1" ]
   then echo "$1" ; return 1; fi

   local upperChar  capWord  origStr="$1"
   local prevIFS="$IFS"

   IFS="/,-$IFS"
   for origWord in $1
   do
       upperChar="$(echo "${origWord:0:1}" | tr 'a-z' 'A-Z')"
       if [ -n "$upperChar" ]
       then
           capWord="${upperChar}${origWord:1}"
           origStr="$(echo "$origStr" | sed "s/\b${origWord}\b/$capWord/g")"
       fi
   done
   IFS="$prevIFS"
   echo "$origStr"
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
#---------------------------------------------------#
# Allow ONLY full numbers within the range [0-59].
# All intervals, lists and ranges are INVALID for
# the purposes of checking for F/W Updates.
#---------------------------------------------------#
_ValidateCronScheduleMINS_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   if echo "$1" | grep -qE "^${CRON_MINS_RegEx}$" && \
      [ "$1" -ge 0 ] && [ "$1" -lt 60 ]
   then return 0
   fi
   printf "\n${REDct}INVALID cron value for 'MINUTE' [$1]${NOct}\n"
   printf "${REDct}NOTE${NOct}: Only numbers within the range [0-59] are valid.\n"
   printf "All other intervals, lists, and ranges are INVALID.\n"
   return 1
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
#---------------------------------------------------#
# Allow ONLY full numbers within the range [0-23]
# and specific intervals [ */4  */6  */8  */12]
# for the purposes of doing F/W Updates.
# All other intervals, lists & ranges are INVALID.
#---------------------------------------------------#
_ValidateCronScheduleHOUR_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   if echo "$1" | grep -qE "^[*]/(4|6|8|12)$"
   then return 0 ; fi
   if echo "$1" | grep -qE "^${CRON_HOUR_RegEx}$" && \
      [ "$1" -ge 0 ] && [ "$1" -lt 24 ]
   then return 0
   fi
   printf "\n${REDct}INVALID cron value for 'HOUR' [$1]${NOct}\n"
   printf "${REDct}NOTE${NOct}: Only numbers within the range [0-23] and\n"
   printf "specific intervals (*/4 */6 */8 */12) are valid.\n"
   printf "All other intervals, lists, and ranges are INVALID.\n"
   return 1
}

##-------------------------------------##
## Added by Martinski W. [2025-Mar-29] ##
##-------------------------------------##
_ConvertDAYW_NumberToName_()
{ echo "$1" | sed 's/0/Sun/g;s/1/Mon/g;s/2/Tue/g;s/3/Wed/g;s/4/Thu/g;s/5/Fri/g;s/6/Sat/g' ; }

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
_ConvertDAYW_NameToNumber_()
{
   if [ $# -eq 0 ] && [ -z "$1" ] ; then echo ; return 1; fi
   echo "$1" | sed 's/[Ss]un/0/g;s/[Mm]on/1/g;s/[Tt]ue/2/g;s/[Ww]ed/3/g;s/[Tt]hu/4/g;s/[Ff]ri/5/g;s/[Ss]at/6/g'
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-29] ##
##----------------------------------------##
_ConvertDAYW_NumToName_()
{
   if [ $# -eq 0 ] && [ -z "$1" ] ; then echo ; return 1; fi
   local daysOfWeek  rangeDays  rangeFreq

   if ! echo "$1" | grep -q "/" && \
      echo "$1" | grep -q "[0-6]"
   then
       daysOfWeek="$(_ConvertDAYW_NumberToName_ "$1")"
       echo "$daysOfWeek"
       return 0
   fi

   rangeDays="$(echo "$1" | awk -F '/' '{print $1}')"
   rangeFreq="$(echo "$1" | awk -F '/' '{print $2}')"
   rangeDays="$(_ConvertDAYW_NumberToName_ "$rangeDays")"
   if [ -z "$rangeFreq" ]
   then echo "$rangeDays"
   else echo "${rangeDays}/$rangeFreq"
   fi
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2025-Mar-29] ##
##-------------------------------------##
_ConvertDayOfWeekToHR_()
{
   if [ $# -eq 0 ] && [ -z "$1" ] ; then echo ; return 1; fi
   local daysOfWeek="$1"
   if echo "$1" | grep -qE "^[fmstw]"
   then
       daysOfWeek="$(_CapitalizeFirstChar_ "$1")"
   elif ! echo "$1" | grep -q '[*/]' && \
        echo "$1" | grep -q "[0-6]"
   then
       daysOfWeek="$(_ConvertDAYW_NumToName_ "$1")"
   fi
   echo "$daysOfWeek"
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
_ValidateCronNumOrderDAYW_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local numDAYS  numDays1  numDays2
   if ! echo "$1" | grep -qE "[a-zA-Z]"
   then numDAYS="$1"
   else numDAYS="$(_ConvertDAYW_NameToNumber_ "$1")"
   fi
   numDays1="$(echo "$numDAYS" | awk -F '[-/]' '{print $1}')"
   numDays2="$(echo "$numDAYS" | awk -F '[-/]' '{print $2}')"
   if [ "$numDays1" -lt "$numDays2" ]
   then return 0
   else return 1
   fi
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
#---------------------------------------------------#
# Allow ONLY full numbers within the range [0-6]
# specific intervals [ *  */2  */3 ], lists and
# ranges for the purposes of doing F/W Updates.
#---------------------------------------------------#
_ValidateCronScheduleDAYofWEEK_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   if [ "$1" = "*" ] || echo "$1" | grep -qE "^[*]/(2|3)$"
   then return 0 ; fi
   if echo "$1" | grep -qE "^${CRON_DAYofWEEK_RegEx}$"
   then
       if echo "$1" | grep -q '-'
       then
           if _ValidateCronNumOrderDAYW_ "$1"
           then return 0 ; fi
       else
           return 0
       fi
   fi
   printf "\n${REDct}INVALID cron value for 'DAY of WEEK' [$1]${NOct}\n"
   printf "${REDct}NOTE${NOct}: Only numbers within the range [0-6], some\n"
   printf "specific intervals (* */2 */3), day abbreviations,\n"
   printf "lists of days, and single ranges are valid.\n"
   return 1
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-30] ##
##----------------------------------------##
#----------------------------------------------------------#
# Allow ONLY full numbers within the range [1-31]
# some intervals [ *  */[2-9]  */10  */12  */14  */15 ],
# lists and ranges for the purposes of doing F/W Updates.
#----------------------------------------------------------#
_ValidateCronScheduleDAYofMONTH_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   if [ "$1" = "*" ] || \
      echo "$1" | grep -qE "^[*]/([2-9]|10|12|14|15)$"
   then return 0 ; fi
   if echo "$1" | grep -qE "^${CRON_DAYofMONTH_RegEx}$"
   then
       if echo "$1" | grep -q '-'
       then
           local numDays1  numDays2
           numDays1="$(echo "$1" | awk -F '[-/]' '{print $1}')"
           numDays2="$(echo "$1" | awk -F '[-/]' '{print $2}')"
           if [ "$numDays1" -lt "$numDays2" ]
           then return 0 ; fi
       else
           return 0
       fi
   fi
   printf "\n${REDct}INVALID cron value for 'DAY of MONTH' [$1]${NOct}\n"
   printf "${REDct}NOTE${NOct}: Only numbers within the range [1-31], some\n"
   printf "specific intervals (* */[2-9] */10 */12 */14 */15),\n"
   printf "lists of numbers, and single ranges are valid.\n"
   return 1
}

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-26] ##
##----------------------------------------##
_ValidateCronJobSchedule_()
{
   local cronSchedStr  cronSchedDAYW  cronSchedDAYM  cronSchedMNTH

   if [ $# -eq 0 ] || [ -z "$1" ]
   then
       printf "${REDct}INVALID cron schedule string: [EMPTY].${NOct}\n"
       return 1
   fi
   cronSchedStr="$(echo "$1" | awk -F ' ' '{print NF}')"
   if [ "$cronSchedStr" -ne 5 ]
   then
       printf "${REDct}INVALID cron schedule string [$1]. Incorrect number of parameters.${NOct}\n"
       return 1
   fi
   cronSchedStr="$(echo "$1" | awk -F ' ' '{print $1}')"
   if ! _ValidateCronScheduleMINS_ "$cronSchedStr"
   then return 1
   fi
   cronSchedStr="$(echo "$1" | awk -F ' ' '{print $2}')"
   if ! _ValidateCronScheduleHOUR_ "$cronSchedStr"
   then return 1
   fi
   cronSchedDAYM="$(echo "$1" | awk -F ' ' '{print $3}')"
   if ! _ValidateCronScheduleDAYofMONTH_ "$cronSchedDAYM"
   then return 1
   fi
   cronSchedMNTH="$(echo "$1" | awk -F ' ' '{print $4}')"
   if ! echo "$cronSchedMNTH" | grep -qiE "^(${CRON_MONTH_RegEx})$"
   then
       printf "\n${REDct}INVALID cron value for 'MONTH' [$cronSchedMNTH]${NOct}\n"
       return 1
   fi
   cronSchedDAYW="$(echo "$1" | awk -F ' ' '{print $5}')"
   if ! _ValidateCronScheduleDAYofWEEK_ "$cronSchedDAYW"
   then return 1
   fi
   if [ "$cronSchedDAYW" != "*" ] && [ "$cronSchedDAYM" != "*" ]
   then
       printf "\n${REDct}INVALID cron value for 'DAY of WEEK' [$cronSchedDAYW] or 'DAY of MONTH' [$cronSchedDAYM]${NOct}\n"
       printf "One of them MUST be set to a 'daily' value [${GRNct}*${NOct}=daily].\n"
       return 1
   fi
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-24] ##
##----------------------------------------##
_Set_FW_UpdateCronScheduleCustom_()
{
    printf "\nChanging Firmware Auto Update Schedule...\n"

    local currCronSchedule  nextCronSchedule  userInput  retCode=1

    currCronSchedule="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
    if [ -z "$currCronSchedule" ] || [ "$currCronSchedule" = "TBD" ]
    then
        nextCronSchedule=""
        currCronSchedule="$FW_UpdateCronJobSchedule"
    else
        nextCronSchedule="$currCronSchedule"
        # Translate the current schedule to English (human readable form) #
        current_schedule_english="$(translate_schedule "$currCronSchedule")"
        printf "Current Schedule: ${GRNct}${current_schedule_english}${NOct}\n"
    fi

    while true
    do
        printf "\nEnter new cron job schedule (e.g. '${GRNct}0 0 * * Sun${NOct}' for every Sunday at midnight)"
        if [ -z "$currCronSchedule" ]
        then printf "\n[${theADExitStr}]\n[Default Schedule: ${GRNct}${nextCronSchedule}${NOct}]:  "
        else printf "\n[${theADExitStr}]\n[Current Schedule: ${GRNct}${currCronSchedule}${NOct}]:  "
        fi
        read -r userInput

        # If the user enters 'e', break out of the loop and return to the main menu
        if [ -z "$userInput" ] || echo "$userInput" | grep -qE "^(e|exit|Exit)$"
        then
            ! _ValidateCronJobSchedule_ "$currCronSchedule" && continue

            # Capitalize 1st char of any abbreviated short names #
            currCronSchedule="$(_CapitalizeFirstChar_ "$currCronSchedule")"
            currCronSchedule="$(echo "$currCronSchedule" | awk -F ' ' '{print $1, $2, $3, $4, $5}')"
            break
        fi

        if _ValidateCronJobSchedule_ "$userInput"
        then
            # Capitalize 1st char of any abbreviated short names #
            nextCronSchedule="$(_CapitalizeFirstChar_ "$userInput")"
            nextCronSchedule="$(echo "$nextCronSchedule" | awk -F ' ' '{print $1, $2, $3, $4, $5}')"
            break
        fi
    done

    [ "$nextCronSchedule" = "$currCronSchedule" ] && return 1

    FW_UpdateCheckState="$(nvram get firmware_check_enable)"
    [ -z "$FW_UpdateCheckState" ] && FW_UpdateCheckState=0
    if [ "$FW_UpdateCheckState" -eq 1 ]
    then
        # Add/Update cron job ONLY if "F/W Update Check" is enabled #
        printf "Updating '${GRNct}${CRON_JOB_TAG}${NOct}' cron job...\n"
        if _AddFWAutoUpdateCronJob_ "$nextCronSchedule"
        then
            retCode=0
            printf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was updated successfully.\n"
            current_schedule_english="$(translate_schedule "$nextCronSchedule")"
            printf "Job Schedule: ${GRNct}${current_schedule_english}${NOct}\n"
        else
            retCode=1
            printf "${REDct}**ERROR**${NOct}: Failed to add/update the cron job [${CRON_JOB_TAG}].\n"
        fi
    else
        retCode=0
        Update_Custom_Settings FW_New_Update_Cron_Job_Schedule "$nextCronSchedule"
        printf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was configured but not added.\n"
        printf "Firmware Update Check is currently ${REDct}DISABLED${NOct}.\n"
    fi

    if [ "$ScriptAutoUpdateSetting" = "ENABLED" ]
    then
        _AddScriptAutoUpdateCronJob_
    fi

    _WaitForEnterKey_ "$advnMenuReturnPromptStr"
    return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
_CheckForSavedThenExitMenu_()
{ if echo "$1" | grep -qE "^([Ss]|se|save)$" ; then return 0 ; else return 1 ; fi ; }
   
_CheckForCancelAndExitMenu_()
{ if echo "$1" | grep -qE "^([Ee]|ce|exit)$" ; then return 0 ; else return 1 ; fi ; }

_CheckForReturnToBeginMenu_()
{ if echo "$1" | grep -qE "^([Bb]|be|begin)$" ; then return 0 ; else return 1 ; fi ; }

_ShowCronMenuHeader_()
{
   clear
   _ShowLogo_
   printf "================ F/W Update Check Schedule ===============\n"
   printf "${SEPstr}\n"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-29] ##
##----------------------------------------##
_GetCronScheduleInputDAYofMONTH_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local oldSchedDAYM  newSchedDAYM  oldSchedDAYHR

   _GetSchedDayOfMonthHR_()
   {
      local cruDAYS="$1"
      [ "$1" = "*" ] && cruDAYS="Every day"
      echo "$cruDAYS"
   }

   newSchedDAYM=""
   oldSchedDAYM="$1"
   oldSchedDAYHR="$(_GetSchedDayOfMonthHR_ "$1")"

   while true
   do
       _ShowCronMenuHeader_
       printf "\nCurrent Schedule: ${GRNct}\"${cronSchedTmpStr}\"${NOct}"
       printf "\n[${GRNct}${cronSchedStrHR}${NOct}]\n"
       printf "\nThe DAYS of the MONTH when to run the cron job for Automatic F/W Updates.\n"
       printf "\nExamples:\n"
       printf "   ${GRNct}*${NOct}=Every day   ${GRNct}*/3${NOct}=Every 3 days   ${GRNct}*/5${NOct}=Every 5 days\n"
       printf "   ${GRNct}*/7${NOct}=Every 7 days   ${GRNct}*/10${NOct}=Every 10 days  ${GRNct}*/15${NOct}=Every 15 days\n"

       printf "\n[${menuCancelAndExitStr}]\n"
       printf "\nEnter ${GRNct}DAYS of the MONTH${NOct} [1-31] ${GRNct}${oldSchedDAYHR}${NOct}?: "
       read -r newSchedDAYM
       if [ -z "$newSchedDAYM" ]
       then
           newSchedDAYM="$oldSchedDAYM"
           if _ValidateCronScheduleDAYofMONTH_ "$oldSchedDAYM"
           then break  #Keep Current Value#
           fi
       elif _CheckForCancelAndExitMenu_ "$newSchedDAYM" || \
            _ValidateCronScheduleDAYofMONTH_ "$newSchedDAYM"
       then break
       fi
       _WaitForEnterKey_
   done
   nextSchedDAYM="$newSchedDAYM"
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Mar-29] ##
##----------------------------------------##
_GetCronScheduleInputDAYofWEEK_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local oldSchedDAYW  newSchedDAYW  oldSchedDAYHR

   _DayOfWeekNumToDayName_()
   { echo "$1" | sed 's/0/Sun/;s/1/Mon/;s/2/Tue/;s/3/Wed/;s/4/Thu/;s/5/Fri/;s/6/Sat/;' ; }

   _GetSchedDayOfWeekHR_()
   {
      local cruDAYS="$1"
      if [ "$1" = "*" ]
      then cruDAYS="Every day"
      elif ! echo "$1" | grep -qE "^[*]/.*"
      then cruDAYS="$(_DayOfWeekNumToDayName_ "$1")" 
      fi
      echo "$cruDAYS"
   }

   newSchedDAYW=""
   oldSchedDAYW="$1"
   oldSchedDAYHR="$(_GetSchedDayOfWeekHR_ "$1")"

   while true
   do
       _ShowCronMenuHeader_
       printf "\nCurrent Schedule: ${GRNct}\"${cronSchedTmpStr}\"${NOct}"
       printf "\n[${GRNct}${cronSchedStrHR}${NOct}]\n"
       printf "\nThe DAYS of the WEEK when to run the cron job for Automatic F/W Updates.\n"
       printf "\nExamples:\n"
       printf "   ${GRNct}*${NOct}=Every day   ${GRNct}*/2${NOct}=Every 2 days   ${GRNct}*/3${NOct}=Every 3 days\n"
       printf "   ${GRNct}0${NOct}=Sun, ${GRNct}1${NOct}=Mon, ${GRNct}2${NOct}=Tue, "
       printf "${GRNct}3${NOct}=Wed, ${GRNct}4${NOct}=Thu, ${GRNct}5${NOct}=Fri, ${GRNct}6${NOct}=Sat\n"
       printf "   ${GRNct}6,0${NOct}=Sat,Sun   ${GRNct}1,3,5${NOct}=Mon,Wed,Fri   ${GRNct}2,4${NOct}=Tue,Thu\n"

       printf "\n[${menuCancelAndExitStr}] [${menuSavedThenExitStr}] [${menuReturnToBeginStr}]\n"
       printf "\nEnter ${GRNct}DAYS of the WEEK${NOct} [0-6] ${GRNct}${oldSchedDAYHR}${NOct}?: "
       read -r newSchedDAYW
       if [ -z "$newSchedDAYW" ]
       then
           newSchedDAYW="$oldSchedDAYW"
           if _ValidateCronScheduleDAYofWEEK_ "$oldSchedDAYW"
           then  #Keep Current Value#
               newSchedDAYW="$(_ConvertDayOfWeekToHR_ "$oldSchedDAYW")"
               break
           fi
       elif _CheckForCancelAndExitMenu_ "$newSchedDAYW" || \
            _CheckForReturnToBeginMenu_ "$newSchedDAYW" || \
            _CheckForSavedThenExitMenu_ "$newSchedDAYW"
       then break
       elif _ValidateCronScheduleDAYofWEEK_ "$newSchedDAYW"
       then
           newSchedDAYW="$(_ConvertDayOfWeekToHR_ "$newSchedDAYW")"
           break
       fi
       _WaitForEnterKey_
   done
   nextSchedDAYW="$newSchedDAYW"
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
#---------------------------------------------------#
# Allow ONLY full numbers within the range: [0-23]
# and specific intervals [ */4  */6  */8  */12 ]
# for the purposes of doing F/W Updates.
# All other intervals, lists & ranges are INVALID.
#---------------------------------------------------#
_GetCronScheduleInputHOUR_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local oldSchedHOUR="$1"  newSchedHOUR

   newSchedHOUR=""
   while true
   do
       _ShowCronMenuHeader_
       printf "\nCurrent Schedule: ${GRNct}\"${cronSchedTmpStr}\"${NOct}"
       printf "\n[${GRNct}${cronSchedStrHR}${NOct}]\n"
       printf "\nThe HOUR when to run the cron job for Automatic F/W Updates.\n"
       printf "\nExamples:\n"
       printf "   ${GRNct}0${NOct}=12:00AM   ${GRNct}23${NOct}=11:00PM"
       printf "   ${GRNct}*/8${NOct}=Every 8 hours   ${GRNct}*/12${NOct}=Every 12 hours\n"

       printf "\n[${menuCancelAndExitStr}] [${menuSavedThenExitStr}] [${menuReturnToBeginStr}]\n"
       printf "\nEnter ${GRNct}HOUR${NOct} [0-23] ${GRNct}${oldSchedHOUR}${NOct}?: "
       read -r newSchedHOUR
       if [ -z "$newSchedHOUR" ]
       then
           newSchedHOUR="$oldSchedHOUR"
           if _ValidateCronScheduleHOUR_ "$oldSchedHOUR"
           then break  #Keep Current Value#
           fi
       elif _CheckForCancelAndExitMenu_ "$newSchedHOUR" || \
            _CheckForReturnToBeginMenu_ "$newSchedHOUR" || \
            _CheckForSavedThenExitMenu_ "$newSchedHOUR" || \
            _ValidateCronScheduleHOUR_  "$newSchedHOUR"
       then break
       fi
       _WaitForEnterKey_
   done
   nextSchedHOUR="$newSchedHOUR"
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
#---------------------------------------------------#
# Allow ONLY full numbers within the range [0-59].
# All intervals, lists and ranges are INVALID for
# the purposes of checking for F/W Updates.
#---------------------------------------------------#
_GetCronScheduleInputMINS_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local oldSchedMINS="$1"  newSchedMINS

   newSchedMINS=""
   while true
   do
       _ShowCronMenuHeader_
       printf "\nCurrent Schedule: ${GRNct}\"${cronSchedTmpStr}\"${NOct}"
       printf "\n[${GRNct}${cronSchedStrHR}${NOct}]\n"
       printf "\nThe MINUTE when to run the cron job for Automatic F/W Updates.\n"

       printf "\n[${menuCancelAndExitStr}] [${menuSavedThenExitStr}] [${menuReturnToBeginStr}]\n"
       printf "\nEnter ${GRNct}MINUTE${NOct} [0-59] ${GRNct}${oldSchedMINS}${NOct}?: "
       read -r newSchedMINS
       if [ -z "$newSchedMINS" ]
       then
           newSchedMINS="$oldSchedMINS"
           if _ValidateCronScheduleMINS_ "$oldSchedMINS"
           then break  #Keep Current Value#
           fi
       elif _CheckForCancelAndExitMenu_ "$newSchedMINS" || \
            _CheckForReturnToBeginMenu_ "$newSchedMINS" || \
            _CheckForSavedThenExitMenu_ "$newSchedMINS" || \
            _ValidateCronScheduleMINS_  "$newSchedMINS"
       then break
       fi
       _WaitForEnterKey_
   done
   nextSchedMINS="$newSchedMINS"
   return 0
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
_Set_FW_UpdateCronScheduleGuided_()
{
   local cronSchedInfo  currCronSched  nextCronSched
   local cronSchedMINS  cronSchedHOUR  cronSchedDAYW  cronSchedDAYM  cronSchedMNTH
   local nextSchedMINS  nextSchedHOUR  nextSchedDAYW  nextSchedDAYM  nextSchedMNTH
   local savedThenExit  cronSchedStrHR  cronSchedTmpStr  retCode=1

   currCronSched="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
   if [ -z "$currCronSched" ] || [ "$currCronSched" = "TBD" ]
   then
       currCronSched="$FW_UpdateCronJobSchedule"
   fi

   cronSchedMINS="$(echo "$currCronSched" | awk -F ' ' '{print $1}')"
   cronSchedHOUR="$(echo "$currCronSched" | awk -F ' ' '{print $2}')"
   cronSchedDAYM="$(echo "$currCronSched" | awk -F ' ' '{print $3}')"
   cronSchedDAYW="$(echo "$currCronSched" | awk -F ' ' '{print $5}')"

   ## MONTH is FIXED to "Every Month" for F/W Update Purposes ##
   cronSchedMNTH="*" ; nextSchedMNTH="*"

   _ClearCronSchedValues_()
   {
      nextSchedMINS=""
      nextSchedHOUR=""
      nextSchedDAYM=""
      nextSchedDAYW=""
   }

   _ResetCronSchedValues_()
   {
      nextSchedMINS="$cronSchedMINS"
      nextSchedHOUR="$cronSchedHOUR"
      nextSchedDAYM="$cronSchedDAYM"
      nextSchedDAYW="$cronSchedDAYW"
   }

   nextCronSched=""
   savedThenExit=false
   _ResetCronSchedValues_

   while true
   do
       cronSchedTmpStr="$nextSchedMINS $nextSchedHOUR $nextSchedDAYM $nextSchedMNTH $nextSchedDAYW"
       cronSchedStrHR="$(_TranslateCronSchedHR_ "$cronSchedTmpStr")"
       _GetCronScheduleInputDAYofMONTH_ "$cronSchedDAYM"
       if _CheckForCancelAndExitMenu_ "$nextSchedDAYM"
       then _ClearCronSchedValues_ ; break
       fi

       if [ "$nextSchedDAYM" = "*" ]
       then
           cronSchedTmpStr="$nextSchedMINS $nextSchedHOUR $nextSchedDAYM $nextSchedMNTH $nextSchedDAYW"
           cronSchedStrHR="$(_TranslateCronSchedHR_ "$cronSchedTmpStr")"
           _GetCronScheduleInputDAYofWEEK_ "$cronSchedDAYW"
           if _CheckForCancelAndExitMenu_ "$nextSchedDAYW"
           then _ClearCronSchedValues_ ; break
           fi
           if _CheckForReturnToBeginMenu_ "$nextSchedDAYW"
           then _ResetCronSchedValues_ ; continue
           fi
           if _CheckForSavedThenExitMenu_ "$nextSchedDAYW"
           then
               savedThenExit=true
               nextSchedDAYW="$cronSchedDAYW"
               break
           fi
       else
           nextSchedDAYW="*"
       fi

       cronSchedTmpStr="$nextSchedMINS $nextSchedHOUR $nextSchedDAYM $nextSchedMNTH $nextSchedDAYW"
       cronSchedStrHR="$(_TranslateCronSchedHR_ "$cronSchedTmpStr")"
       _GetCronScheduleInputHOUR_ "$cronSchedHOUR"
       if _CheckForCancelAndExitMenu_ "$nextSchedHOUR"
       then _ClearCronSchedValues_ ; break
       fi
       if _CheckForReturnToBeginMenu_ "$nextSchedHOUR"
       then _ResetCronSchedValues_ ; continue
       fi
       if _CheckForSavedThenExitMenu_ "$nextSchedHOUR"
       then
           savedThenExit=true
           nextSchedHOUR="$cronSchedHOUR"
           break
       fi

       cronSchedTmpStr="$nextSchedMINS $nextSchedHOUR $nextSchedDAYM $nextSchedMNTH $nextSchedDAYW"
       cronSchedStrHR="$(_TranslateCronSchedHR_ "$cronSchedTmpStr")"
       _GetCronScheduleInputMINS_ "$cronSchedMINS"
       if _CheckForCancelAndExitMenu_ "$nextSchedMINS"
       then _ClearCronSchedValues_ ; break
       fi
       if _CheckForReturnToBeginMenu_ "$nextSchedMINS"
       then _ResetCronSchedValues_ ; continue
       fi
       if _CheckForSavedThenExitMenu_ "$nextSchedMINS"
       then
           savedThenExit=true
           nextSchedMINS="$cronSchedMINS"
           break
       fi

       if [ -n "$nextSchedMINS" ] || \
          [ -n "$nextSchedHOUR" ] || \
          [ -n "$nextSchedDAYM" ] || \
          [ -n "$nextSchedDAYW" ]
       then savedThenExit=true
       else savedThenExit=false
       fi
       break
   done

   if "$savedThenExit" && \
      { [ "$nextSchedMINS" != "$cronSchedMINS" ] || \
        [ "$nextSchedHOUR" != "$cronSchedHOUR" ] || \
        [ "$nextSchedDAYM" != "$cronSchedDAYM" ] || \
        [ "$nextSchedDAYW" != "$cronSchedDAYW" ]
      }
   then
       if [ -n "$nextSchedMINS" ]
       then nextCronSched="$nextSchedMINS"
       else nextCronSched="$cronSchedMINS"
       fi
       if [ -n "$nextSchedHOUR" ]
       then nextCronSched="$nextCronSched $nextSchedHOUR"
       else nextCronSched="$nextCronSched $cronSchedHOUR"
       fi
       if [ -n "$nextSchedDAYM" ]
       then nextCronSched="$nextCronSched $nextSchedDAYM"
       else nextCronSched="$nextCronSched $cronSchedDAYM"
       fi
       ## MONTH is FIXED for F/W Update Purposes ##
       nextCronSched="$nextCronSched $nextSchedMNTH"
       ##
       if [ -n "$nextSchedDAYW" ]
       then nextCronSched="$nextCronSched $nextSchedDAYW"
       else nextCronSched="$nextCronSched $cronSchedDAYW"
       fi
       cronSchedStrHR="$(_TranslateCronSchedHR_ "$nextCronSched")"
       printf "\nNew Schedule: ${GRNct}\"${nextCronSched}\"${NOct}"
       printf "\n[${GRNct}${cronSchedStrHR}${NOct}]\n"
       _WaitForEnterKey_
   else
       nextCronSched="$currCronSched"
   fi

   [ "$nextCronSched" = "$currCronSched" ] && return 1

   FW_UpdateCheckState="$(nvram get firmware_check_enable)"
   [ -z "$FW_UpdateCheckState" ] && FW_UpdateCheckState=0
   if [ "$FW_UpdateCheckState" -eq 1 ]
   then
       # Add/Update cron job ONLY if "F/W Update Check" is enabled #
       printf "Updating '${GRNct}${CRON_JOB_TAG}${NOct}' cron job...\n"
       if _AddFWAutoUpdateCronJob_ "$nextCronSched"
       then
           retCode=0
           printf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was updated successfully.\n"
           cronSchedStrHR="$(_TranslateCronSchedHR_ "$nextCronSched")"
           printf "Job Schedule: ${GRNct}${cronSchedStrHR}${NOct}\n"
       else
           retCode=1
           printf "${REDct}**ERROR**${NOct}: Failed to add/update the cron job [${CRON_JOB_TAG}].\n"
       fi
   else
       retCode=0
       Update_Custom_Settings FW_New_Update_Cron_Job_Schedule "$nextCronSched"
       printf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was configured but not added.\n"
       printf "Firmware Update Check is currently ${REDct}DISABLED${NOct}.\n"
   fi

   if [ "$ScriptAutoUpdateSetting" = "ENABLED" ]
   then
       _AddScriptAutoUpdateCronJob_
   fi

   _WaitForEnterKey_ "$advnMenuReturnPromptStr"
   return "$retCode"
}

##-------------------------------------##
## Added by Martinski W. [2024-Nov-24] ##
##-------------------------------------##
_Set_FW_AutoUpdateCronSchedule_()
{
   local doReturnToMenu=false

   while true
   do
       printf "\n${SEPstr}"
       printf "\nChoose the method to input the cron schedule for F/W Updates:\n"
       printf "\n  ${GRNct}1${NOct}. Menu-Guided Entry\n"
       printf "\n  ${GRNct}2${NOct}. Custom Input/Entry\n"
       printf "\n  ${GRNct}e${NOct}. Exit to Advanced Menu\n"
       printf "${SEPstr}\n"
       printf "Enter selection:  " ; read -r userInput
       if [ -z "$userInput" ] || \
          echo "$userInput" | grep -qE "^(e|exit|Exit)$"
       then break ; fi

       case $userInput in
           1) if _Set_FW_UpdateCronScheduleGuided_
              then break ; fi
              ;;
           2) if _Set_FW_UpdateCronScheduleCustom_
              then break ; fi
              ;;
           *) echo ; _InvalidMenuSelection_
           ;;
       esac

       "$doReturnToMenu" && break
   done
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-18] ##
##----------------------------------------##
_Toggle_ScriptAutoUpdate_Config_()
{
    local currentSetting  scriptUpdateCronSched  cronSchedStrHR
    local keepOptionDisabled=false  retCode=1

    currentSetting="$(Get_Custom_Setting "Allow_Script_Auto_Update")"

    if [ "$currentSetting" = "DISABLED" ]
    then
        printf "\n${InvMGNct} *NOTICE* ${NOct}\n"
        printf "Enabling this feature allows the MerlinAU script to self-update automatically\n"
        printf "without user action when a newer version becomes available. This means both the\n"
        printf "script and the firmware updates become fully automatic. Proceed with caution.\n"
        printf "The recommendation is to always read the changelogs on SNBForums or Github.\n"

        if _WaitForYESorNO_ "\nProceed to ${MGNTct}ENABLE${NOct}?"
        then
            scriptUpdateCronSched="$(_GetScriptAutoUpdateCronSchedule_)"
            cronSchedStrHR="$(_TranslateCronSchedHR_ "$scriptUpdateCronSched")"
            printf "\nCurrent Schedule: ${GRNct}${scriptUpdateCronSched}${NOct}\n"
            printf "[${GRNct}${cronSchedStrHR}${NOct}]\n"

            printf "\n${BOLDct}Confirm the above schedule to check for automatic script updates${NOct}"
            if _WaitForYESorNO_ YES
            then
                if _ValidateCronJobSchedule_ "$scriptUpdateCronSched"
                then
                    Update_Custom_Settings "Allow_Script_Auto_Update" "ENABLED"
                    printf "MerlinAU automatic script updates are now ${MGNTct}ENABLED${NOct}.\n"
                    printf "Adding '${GRNct}${SCRIPT_UP_CRON_JOB_TAG}${NOct}' cron job for automatic script updates...\n"
                    if _AddScriptAutoUpdateCronJob_
                    then
                        retCode=0
                        printf "Cron job '${GRNct}${SCRIPT_UP_CRON_JOB_TAG}${NOct}' was added successfully.\n"
                        printf "Job Schedule: ${GRNct}${cronSchedStrHR}${NOct}\n"
                        _AddScriptAutoUpdateHook_
                    else
                        retCode=1
                        printf "${REDct}**ERROR**${NOct}: Failed to add the cron job [${SCRIPT_UP_CRON_JOB_TAG}].\n"
                    fi
                else
                    retCode=1 ; keepOptionDisabled=true
                    printf "${REDct}**ERROR**${NOct}: Invalid cron schedule for automatic script updates.\n"
                fi
            else
                retCode=1 ; keepOptionDisabled=true
            fi
        else
            retCode=1 ; keepOptionDisabled=true
        fi
    else
        printf "\n${InvREDct} *NOTICE* ${NOct}\n"
        printf "Disabling this feature will require user action to update the MerlinAU script\n"
        printf "when a newer version becomes available. This is the default setting.\n"
        if _WaitForYESorNO_ "\nProceed to ${MGNTct}DISABLE${NOct}?"
        then
            Update_Custom_Settings "Allow_Script_Auto_Update" "DISABLED"
            printf "MerlinAU automatic script updates are now ${MGNTct}DISABLED${NOct}.\n"
            printf "Removing '${GRNct}${SCRIPT_UP_CRON_JOB_TAG}${NOct}' cron job for automatic script updates...\n"
            _DelScriptAutoUpdateHook_
            if _DelScriptAutoUpdateCronJob_
            then
                retCode=0
                # Successful removal message is printed within function #
            else
                retCode=1
                # Error message is printed within function call #
            fi
        else
            printf "MerlinAU automatic script updates remain ${MGNTct}ENABLED${NOct}.\n"
        fi
    fi

    if "$keepOptionDisabled"
    then
        printf "MerlinAU automatic script updates remain ${MGNTct}DISABLED.${NOct}\n"
    fi
    _WaitForEnterKey_
    return "$retCode"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-21] ##
##------------------------------------------##
_high_risk_phrases_interactive_()
{
    local changelog_contents="$1"
    local changelog_flat

    changelog_flat="$(printf '%s' "$changelog_contents" | \
                      tr '\n' ' ' | tr -s ' ')"

    if echo "$changelog_flat" | grep -Eiq "$high_risk_terms"
    then
        ChangelogApproval="$(Get_Custom_Setting "FW_New_Update_Changelog_Approval")"

        if [ "$ChangelogApproval" = "APPROVED" ]
        then
            Say "Changelog review is pre-approved!"
        #
        elif [ -z "$ChangelogApproval" ] || \
             [ "$ChangelogApproval" = "TBD" ] || \
             [ "$ChangelogApproval" = "BLOCKED" ]
        then
            if [ "$inMenuMode" = true ]
            then
                printf "\n ${REDct}*WARNING*: Found high-risk phrases in the changelog file.${NOct}"
                printf "\n ${REDct}Would you like to continue with the firmware update anyway?${NOct}"
                if ! _WaitForYESorNO_
                then
                    Say "Exiting for changelog review."
                    Update_Custom_Settings "FW_New_Update_Changelog_Approval" "BLOCKED"
                    _DoCleanUp_ 1
                    return 1
                else
                    Update_Custom_Settings "FW_New_Update_Changelog_Approval" "APPROVED"
                fi
            else
                Say "*WARNING*: Found high-risk phrases in the changelog file."
                Say "Please run script interactively to approve the firmware update."
                Update_Custom_Settings "FW_New_Update_Changelog_Approval" "BLOCKED"
                _DoCleanUp_ 1
                return 1
            fi
        fi
    else
        Say "No high-risk phrases found in the changelog file."
    fi
    return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-21] ##
##------------------------------------------##
_high_risk_phrases_nointeractive_()
{
    local changelog_contents="$1"
    local changelog_flat

    changelog_flat="$(printf '%s' "$changelog_contents" | \
                      tr '\n' ' ' | tr -s ' ')"

    if echo "$changelog_flat" | grep -Eiq "$high_risk_terms"
    then
        _SendEMailNotification_ STOP_FW_UPDATE_APPROVAL
        Update_Custom_Settings "FW_New_Update_Changelog_Approval" "BLOCKED"
        if [ "$inMenuMode" = true ]
        then
            printf "\n${REDct}*WARNING*${NOct}: Found high-risk phrases in the changelog file."
            printf "\nPlease approve the update by selecting ${GRNct}'Toggle F/W Update Changelog Approval'${NOct}\n"
            _WaitForEnterKey_ "$mainMenuReturnPromptStr"
        else
            Say "Please run script interactively to approve the firmware update."
            Say "To approve the update, select 'Toggle F/W Update Changelog Approval'"
        fi
        return 1
    else
        return 0
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-May-31] ##
##----------------------------------------##
_ChangelogVerificationCheck_()
{
    local mode="$1"  # Mode should be 'auto' or 'interactive' #
    local current_version  formatted_current_version
    local release_version  formatted_release_version
    local checkChangeLogSetting="$(Get_Custom_Setting CheckChangeLog)"
    local changeLogFName  changeLogFPath  changeLogTag
    local matchNum1  matchNum2  lineNum1  lineNum2

    if [ "$checkChangeLogSetting" = "ENABLED" ]
    then
        current_version="$(_GetCurrentFWInstalledLongVersion_)"
        release_version="$(Get_Custom_Setting FW_New_Update_Notification_Vers)"

        if "$isGNUtonFW"
        then
            changeLogFName="${FW_FileName}_Changelog.txt"
            changeLogFPath="${FW_BIN_DIR}/$changeLogFName"
        else
            # Get the correct Changelog filename: "Changelog-[3006|386|NG].txt" #
            if echo "$release_version" | grep -qE "^3006[.]"
            then
                changeLogTag="3006"
            elif echo "$release_version" | grep -q "386[.]"
            then
                changeLogTag="386"
            else
                changeLogTag="NG"
            fi

            # force 3006 changelog if tag is NG but $release_version says 3006 #
            if [ "$changeLogTag" = "NG" ] && \
               echo "$release_version" | grep -qE "^3006[.]"
            then
                changeLogTag="3006"
            fi

            changeLogFName="Changelog-${changeLogTag}.txt"
            changeLogFPath="$(/usr/bin/find -L "${FW_BIN_DIR}" -name "$changeLogFName" -print)"
        fi

        if [ ! -f "$changeLogFPath" ]
        then
            Say "Changelog file [${FW_BIN_DIR}/${changeLogFName}] does NOT exist."
            _DoCleanUp_
            return 1
        else
            # Define regex patterns for both versions #
            local date_pattern='[0-9]{1,2}-[A-Za-z]+-[0-9]{4}'

            if "$isGNUtonFW"
            then
                # For Gnuton, the whole file is relevant as it only contains the current version #
                changelog_contents="$(cat "$changeLogFPath")"
            else
                # find the first two matching line numbers #
                matchNum1="$(grep -nE "$date_pattern" "$changeLogFPath" | head -1)"
                matchNum2="$(grep -nE "$date_pattern" "$changeLogFPath" | head -2 | tail -1)"

                # split on the first colon #
                lineNum1="${matchNum1%%:*}"
                lineNum2="${matchNum2%%:*}"

                if [ -n "$lineNum1" ] && \
                   [ -n "$lineNum2" ] && \
                   [ "$lineNum1" -le "$lineNum2" ]
                then
                    changelog_contents="$(sed -n "${lineNum1},${lineNum2}p" "$changeLogFPath")"
                else
                    Say "Could not find two date markers in changelog. Using entire file"
                    changelog_contents="$(cat "$changeLogFPath")"
                fi            
            fi

            if [ "$mode" = "interactive" ]
            then
                if _high_risk_phrases_interactive_ "$changelog_contents"
                then return 0
                else return 1
                fi
            else
                if _high_risk_phrases_nointeractive_ "$changelog_contents"
                then return 0
                else return 1
                fi
            fi
        fi
    else
        [ "$mode" = "interactive" ] && Say "Changelog check is DISABLED."
        return 0
    fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-18] ##
##------------------------------------------##
_ManageChangelogMerlin_()
{
    if [ $# -eq 0 ] || [ -z "$1" ]
    then echo "**ERROR** **NO_PARAMS**" ; return 1 ; fi

    local mode="$1"  # Mode should be 'download' or 'view' #
    local newUpdateVerStr=""
    local wgetLogFile  changeLogFile  changeLogTag

    # Create directory to download changelog if missing #
    if ! _CreateDirectory_ "$FW_BIN_DIR" preserve ; then return 1 ; fi

    if [ "$mode" = "view" ] || [ "$mode" = "webuidownload" ]
    then
        if [ "$fwInstalledBaseVers" -eq 3006 ]
        then
            changeLogTag="3006"
            MerlinChangeLogURL="${CL_URL_3006}"
        elif echo "$fwInstalledBuildVers" | grep -qE "^386[.]"
        then
            changeLogTag="386"
            MerlinChangeLogURL="${CL_URL_386}"
        else
            changeLogTag="NG"
            MerlinChangeLogURL="${CL_URL_NG}"
        fi
    elif [ "$mode" = "download" ]
    then
        [ $# -gt 1 ] && [ -n "$2" ] && newUpdateVerStr="$2"
        if echo "$newUpdateVerStr" | grep -qE "^3006[.]"
        then
            changeLogTag="3006"
            MerlinChangeLogURL="${CL_URL_3006}"
        elif echo "$newUpdateVerStr" | grep -q "386[.]"
        then
            changeLogTag="386"
            MerlinChangeLogURL="${CL_URL_386}"
        else
            changeLogTag="NG"
            MerlinChangeLogURL="${CL_URL_NG}"
        fi 
    fi

    release_version="$(Get_Custom_Setting FW_New_Update_Notification_Vers)"
    # force 3006 changelog if tag is NG but $release_version says 3006 #
    if [ "$changeLogTag" = "NG" ] && \
       echo "$release_version" | grep -qE "^3006[.]"
    then
        changeLogTag="3006"
        MerlinChangeLogURL="${CL_URL_3006}"
    fi

    wgetLogFile="${FW_BIN_DIR}/${ScriptFNameTag}.WGET.LOG"
    changeLogFile="${FW_BIN_DIR}/Changelog-${changeLogTag}.txt"

    if [ "$mode" = "view" ]; then
        printf "\nRetrieving ${GRNct}Changelog-${changeLogTag}.txt${NOct} ...\n"
    fi

    wget --tries=5 --waitretry=5 --retry-connrefused \
         -O "$changeLogFile" -o "$wgetLogFile" "${MerlinChangeLogURL}"

    if [ ! -s "$changeLogFile" ]
    then
        Say "Changelog file [$changeLogFile] does NOT exist."
        echo ; [ -s "$wgetLogFile" ] && cat "$wgetLogFile"
    else
        if [ "$mode" = "download" ]
        then
           if ! "$FlashStarted"
           then
               _ChangelogVerificationCheck_ "auto"
           else
               if ! _ChangelogVerificationCheck_ "interactive"
               then
                   _SendEMailNotification_ STOP_FW_UPDATE_APPROVAL
                   return 1
               fi
           fi
        elif [ "$mode" = "view" ]
        then
            clear
            printf "\n${GRNct}Changelog file is ready to review!${NOct}\n"
            printf "\nPress '${REDct}q${NOct}' to quit when finished.\n"
            dos2unix "$changeLogFile"
            _WaitForEnterKey_
            less "$changeLogFile"
            "$inMenuMode" && _WaitForEnterKey_ "$logsMenuReturnPromptStr"
        fi
    fi
    cp -fp "$changeLogFile" "$CHANGELOG_PATH"
    rm -f "$changeLogFile" "$wgetLogFile"
    ln -sf "$CHANGELOG_PATH" "${SCRIPT_WEB_DIR}/changelog.htm" 2>/dev/null
    return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-05] ##
##------------------------------------------##
_ManageChangelogGnuton_()
{
    if [ $# -eq 0 ] || [ -z "$1" ]
    then echo "**ERROR** **NO_PARAMS**" ; return 1 ; fi

    local mode="$1"  # Mode should be 'download' or 'view' #
    local wgetLogFile  FW_Changelog_GITHUB

    # Create directory to download changelog if missing
    if ! _CreateDirectory_ "$FW_BIN_DIR" preserve ; then return 1 ; fi

    GnutonChangeLogURL="$(GetLatestChangelogURL "$FW_GITURL_RELEASE")"

    # Follow redirects and capture the effective URL
    local effective_url="$(curl -Ls -o /dev/null -w %{url_effective} "$GnutonChangeLogURL")"

    # Use the effective URL to capture the Content-Disposition header
    local original_filename="$(curl -sI "$effective_url" | grep -i content-disposition | sed -n 's/.*filename=["]*\([^";]*\).*/\1/p')"

    # Sanitize filename by removing problematic characters
    local sanitized_filename="$(echo "$original_filename" | sed 's/[^a-zA-Z0-9._-]//g')"

    FW_Changelog_GITHUB="${FW_BIN_DIR}/${FW_FileName}_Changelog.txt"

    wgetLogFile="${FW_BIN_DIR}/${ScriptFNameTag}.WGET.LOG"

    if [ "$mode" = "view" ]; then
        printf "\nRetrieving ${GRNct}${FW_Changelog_GITHUB}${NOct} ...\n"
    fi

    wget --tries=5 --waitretry=5 --retry-connrefused \
         -O "$FW_Changelog_GITHUB" -o "$wgetLogFile" "${GnutonChangeLogURL}"

    if [ ! -s "$FW_Changelog_GITHUB" ]
    then
        Say "Changelog file [$FW_Changelog_GITHUB] does NOT exist."
        echo ; [ -s "$wgetLogFile" ] && cat "$wgetLogFile"
    else
        if [ "$mode" = "download" ]
        then
           if ! "$FlashStarted"
           then
               _ChangelogVerificationCheck_ "auto"
           else
               if ! _ChangelogVerificationCheck_ "interactive"
               then
                   _SendEMailNotification_ STOP_FW_UPDATE_APPROVAL
                   return 1
               fi
           fi
        elif [ "$mode" = "view" ]
        then
            clear
            printf "\n${GRNct}Changelog file is ready to review!${NOct}\n"
            printf "\nPress '${REDct}q${NOct}' to quit when finished.\n"
            dos2unix "$FW_Changelog_GITHUB"
            _WaitForEnterKey_
            less "$FW_Changelog_GITHUB"
        fi
    fi
    cp -fp "$FW_Changelog_GITHUB" "$CHANGELOG_PATH"
    rm -f "$FW_Changelog_GITHUB" "$wgetLogFile"
    ln -sf "$CHANGELOG_PATH" "${SCRIPT_WEB_DIR}/changelog.htm" 2>/dev/null
    return 0
}

##----------------------------------------##
## Modified by Martinski W. [2026-May-06] ##
##----------------------------------------##
_CheckNewUpdateFirmwareNotification_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then echo "**ERROR** **NO_PARAMS**" ; return 1 ; fi

   local numOfFields  fwNewUpdateVersNum
   local sendNewUpdateStatusEmail=false
   local currentVersionStr="$1"  releaseVersionStr="$2"

   numOfFields="$(echo "$currentVersionStr" | awk -F '.' '{print NF}')"
   currentVersionNum="$(_FWVersionStrToNum_ "$currentVersionStr" "$numOfFields")"
   releaseVersionNum="$(_FWVersionStrToNum_ "$releaseVersionStr" "$numOfFields")"

   if [ "$currentVersionNum" -ge "$releaseVersionNum" ]
   then
       Say "Current firmware version '${currentVersionStr}' is up to date."
       Update_Custom_Settings FW_New_Update_Notification_Date TBD
       Update_Custom_Settings FW_New_Update_Notification_Vers TBD
       Update_Custom_Settings FW_New_Update_Expected_Run_Date TBD
       local currentChangelogValue="$(Get_Custom_Setting CheckChangeLog)"
       if [ "$currentChangelogValue" = "ENABLED" ]
       then
           Update_Custom_Settings FW_New_Update_Changelog_Approval TBD
       fi
       return 1
   fi

   fwNewUpdateNotificationVers="$(Get_Custom_Setting FW_New_Update_Notification_Vers TBD)"
   if [ -z "$fwNewUpdateNotificationVers" ] || [ "$fwNewUpdateNotificationVers" = "TBD" ]
   then
       fwNewUpdateNotificationVers="$releaseVersionStr"
       Update_Custom_Settings FW_New_Update_Notification_Vers "$fwNewUpdateNotificationVers"
       # Reset for newer F/W version updates #
       Update_Custom_Settings FW_New_Update_Notification_Date TBD
   else
       numOfFields="$(echo "$fwNewUpdateNotificationVers" | awk -F '.' '{print NF}')"
       fwNewUpdateVersNum="$(_FWVersionStrToNum_ "$fwNewUpdateNotificationVers" "$numOfFields")"
       if [ "$releaseVersionNum" -gt "$fwNewUpdateVersNum" ]
       then
           fwNewUpdateNotificationVers="$releaseVersionStr"
           fwNewUpdateNotificationDate="$(date +"$FW_UpdateNotificationDateFormat")"
           Update_Custom_Settings FW_New_Update_Notification_Vers "$fwNewUpdateNotificationVers"
           Update_Custom_Settings FW_New_Update_Notification_Date "$fwNewUpdateNotificationDate"
           "$mountWebGUI_OK" && sendNewUpdateStatusEmail=true
           if "$isGNUtonFW"
           then
               _ManageChangelogGnuton_ "download"
           else
               _ManageChangelogMerlin_ "download" "$fwNewUpdateNotificationVers"
           fi
       fi
   fi

   fwNewUpdateNotificationDate="$(Get_Custom_Setting FW_New_Update_Notification_Date)"
   if [ -z "$fwNewUpdateNotificationDate" ] || \
      [ "$fwNewUpdateNotificationDate" = "TBD" ]
   then
       fwNewUpdateNotificationDate="$(date +"$FW_UpdateNotificationDateFormat")"
       Update_Custom_Settings FW_New_Update_Notification_Date "$fwNewUpdateNotificationDate"
       "$mountWebGUI_OK" && sendNewUpdateStatusEmail=true
       if "$isGNUtonFW"
       then
           _ManageChangelogGnuton_ "download"
       else
           _ManageChangelogMerlin_ "download" "$fwNewUpdateNotificationVers"
       fi
   fi

   fwNewUpdateNotificationDate="$(Get_Custom_Setting FW_New_Update_Notification_Date)"
   upfwDateTimeSecs="$(_Calculate_DST_ "$(echo "$fwNewUpdateNotificationDate" | sed 's/_/ /g')")"
   nextCronTimeSecs="$(_EstimateNextCronTimeAfterDate_ "$upfwDateTimeSecs" "$FW_UpdateCronJobSchedule")"

   if [ "$nextCronTimeSecs" = "$CRON_UNKNOWN_DATE" ]
   then Update_Custom_Settings FW_New_Update_Expected_Run_Date TBD
   else Update_Custom_Settings FW_New_Update_Expected_Run_Date "$nextCronTimeSecs"
   fi

   "$sendNewUpdateStatusEmail" && _SendEMailNotification_ NEW_FW_UPDATE_STATUS
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-Nov-27] ##
##----------------------------------------##
_CheckNodeFWUpdateNotification_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then echo "**ERROR** **NO_PARAMS**" ; return 1 ; fi

   local currentVersionStr="$1"  releaseVersionStr="$2"
   local nodeNumOfFields  currentNum  releaseNum  notifiedNum=0
   local notifiedVersion  notifiedDate  changelogURL  nodeName  nodeLine  scheduleNote

   [ -n "$node_label_mac" ] || return 1
   nodeNumOfFields="$(echo "$currentVersionStr" | awk -F '.' '{print NF}')"
   currentNum="$(_FWVersionStrToNum_ "$currentVersionStr" "$nodeNumOfFields")"
   releaseNum="$(_FWVersionStrToNum_ "$releaseVersionStr" "$nodeNumOfFields")"
   notifiedVersion="$(_GetAllNodeSettings_ "$node_label_mac" New_Notification_Vers)"
   notifiedDate="$(_GetAllNodeSettings_ "$node_label_mac" New_Notification_Date)"

   if [ -n "$notifiedVersion" ] && [ "$notifiedVersion" != TBD ]
   then
       nodeNumOfFields="$(echo "$notifiedVersion" | awk -F '.' '{print NF}')"
       notifiedNum="$(_FWVersionStrToNum_ "$notifiedVersion" "$nodeNumOfFields")"
   fi

   if [ "$currentNum" -ge "$releaseNum" ]
   then
       # A stale response is not proof that the notified release was installed.
       [ "$currentNum" -lt "$notifiedNum" ] && return 1
       if [ "$notifiedVersion" != TBD ] || [ "$notifiedDate" != TBD ]
       then
           _Populate_Node_Settings_ "$node_label_mac" "$node_lan_hostname" TBD TBD ||
               return 2
       fi
       return 1
   fi

   # Suppress only releases already covered by a successful notification.
   if [ -n "$notifiedDate" ] && [ "$notifiedDate" != TBD ]
   then
       [ "$releaseNum" -gt "$notifiedNum" ] || return 1
   fi

   nodeName="${node_lan_hostname:-$node_label_mac}"
   if "$NodeGNUtonFW"
   then
       changelogURL="$(GetLatestChangelogURL "$(_GetGnutonReleaseURL_ "$node_firmver")")"
   elif [ "$node_firmver" -eq 3006 ]
   then changelogURL="$CL_URL_3006"
   elif echo "$node_buildno" | grep -qE "^386[.]"
   then changelogURL="$CL_URL_386"
   else changelogURL="$CL_URL_NG"
   fi

   # Return success only when this node has been added to this scan's email.
   nodeLine="AiMesh Node <b>$nodeName</b> with MAC address <b>$node_label_mac</b>"
   nodeLine="$nodeLine requires update from <b>$currentVersionStr</b>"
   scheduleNote="Automated update will be scheduled <b>only if</b>"
   printf '%s\n' "" "$nodeLine to <b>$releaseVersionStr</b> version." \
       "(<b>$currentVersionStr</b> --> <b>$releaseVersionStr</b>)" \
       "Please click here to review the latest changelog:" "$changelogURL" \
       "$scheduleNote MerlinAU is installed on the node." >> "$tempNodeEMailList" ||
       return 2
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-22] ##
##----------------------------------------##
_CheckTimeToUpdateFirmware_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then echo "**ERROR** **NO_PARAMS**" ; return 1 ; fi

   local upfwDateTimeSecs nextCronTimeSecs upfwDateTimeStrn
   local fwNewUpdatePostponementDays  fwNewUpdateNotificationDate  fwNewUpdateNotificationVers

   _CheckNewUpdateFirmwareNotification_ "$1" "$2"

   if [ "$currentVersionNum" -ge "$releaseVersionNum" ]
   then return 1 ; fi

   fwNewUpdatePostponementDays="$(Get_Custom_Setting FW_New_Update_Postponement_Days TBD)"
   if [ -z "$fwNewUpdatePostponementDays" ] || [ "$fwNewUpdatePostponementDays" = "TBD" ]
   then
       fwNewUpdatePostponementDays="$FW_UpdateDefaultPostponementDays"
       Update_Custom_Settings FW_New_Update_Postponement_Days "$fwNewUpdatePostponementDays"
   fi

   if [ "$fwNewUpdatePostponementDays" -eq 0 ]
   then return 0 ; fi

   upfwDateTimeSecs="$(_Calculate_DST_ "$(echo "$fwNewUpdateNotificationDate" | sed 's/_/ /g')")"

   local currentTimeSecs="$(date +%s)"
   if [ "$((currentTimeSecs - upfwDateTimeSecs))" -ge 0 ]
   then return 0 ; fi

   Say "The firmware update to ${GRNct}${2}${NOct} version is currently postponed for ${GRNct}${fwNewUpdatePostponementDays}${NOct} day(s)."

   nextCronTimeSecs="$(_EstimateNextCronTimeAfterDate_ "$upfwDateTimeSecs" "$FW_UpdateCronJobSchedule")"
   if [ "$nextCronTimeSecs" = "$CRON_UNKNOWN_DATE" ]
   then
       upfwDateTimeStrn="$(date -d @$upfwDateTimeSecs +"%A, %Y-%b-%d %I:%M %p")"
       Say "The firmware update is expected to occur on or after ${GRNct}${upfwDateTimeStrn}${NOct}, depending on when your cron job is scheduled to check again."
       return 1
   else
       Say "The firmware update is expected to occur on ${GRNct}${nextCronTimeSecs}${NOct}."
   fi

   "$isInteractive" && \
   printf "\n${BOLDct}Would you like to proceed with the update now${NOct}"
   if _WaitForYESorNO_ "$("$bypassPostponedDays" && echo YES || echo NO)"
   then return 0
   else return 1
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Dec-21] ##
##------------------------------------------##
_RunEMailNotificationTest_()
{
   [ "$sendEMailNotificationsFlag" != "ENABLED" ] && return 1
   local retCode=1

   if _WaitForYESorNO_ "\nWould you like to run a test of the email notification?"
   then
       retCode=0
       _SendEMailNotification_ FW_UPDATE_TEST_EMAIL
   fi
   return "$retCode"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Dec-21] ##
##------------------------------------------##
_Toggle_FW_UpdateEmailNotifications_()
{
   local emailNotificationEnabled  emailNotificationNewStateStr

   if [ "$sendEMailNotificationsFlag" = "ENABLED" ]
   then
       emailNotificationEnabled="ENABLED"
       emailNotificationNewStateStr="${REDct}DISABLE${NOct}"
   else
       emailNotificationEnabled="DISABLED"
       emailNotificationNewStateStr="${GRNct}ENABLE${NOct}"
   fi

   if ! _WaitForYESorNO_ "Do you want to ${emailNotificationNewStateStr} F/W Update email notifications?"
   then
       _RunEMailNotificationTest_ && _WaitForEnterKey_ "$advnMenuReturnPromptStr"
       return 1
   fi

   if [ "$emailNotificationEnabled" = "ENABLED" ];
   then
       sendEMailNotificationsFlag="DISABLED"
       emailNotificationNewStateStr="${REDct}DISABLED${NOct}"
   else
       sendEMailNotificationsFlag="ENABLED"
       emailNotificationNewStateStr="${GRNct}ENABLED${NOct}"
   fi

   Update_Custom_Settings FW_New_Update_EMail_Notification "$sendEMailNotificationsFlag"
   printf "F/W Update email notifications are now ${emailNotificationNewStateStr}.\n"

   _RunEMailNotificationTest_
   _WaitForEnterKey_ "$advnMenuReturnPromptStr"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-21] ##
##------------------------------------------##
_Toggle_FW_UpdateCheckSetting_()
{
   local fwUpdateCheckEnabled  fwUpdateCheckNewStateStr
   local runfwUpdateCheck=false

   if [ "$FW_UpdateCheckState" -eq 0 ]
   then
       fwUpdateCheckEnabled=false
       fwUpdateCheckNewStateStr="${GRNct}ENABLE${NOct}"
   else
       fwUpdateCheckEnabled=true
       fwUpdateCheckNewStateStr="${REDct}DISABLE${NOct}"
   fi

   if ! _WaitForYESorNO_ "Do you want to ${fwUpdateCheckNewStateStr} the built-in F/W Update Check?"
   then return 1 ; fi

   if "$fwUpdateCheckEnabled"
   then
       runfwUpdateCheck=false
       FW_UpdateCheckState=0
       fwUpdateCheckNewStateStr="${REDct}DISABLED${NOct}"
       Update_Custom_Settings "FW_Update_Check" "DISABLED"
       Update_Custom_Settings FW_New_Update_Expected_Run_Date "TBD"
       _DelFWAutoUpdateHook_
       _DelFWAutoUpdateCronJob_
   else
       [ -x "$FW_UpdateCheckScript" ] && runfwUpdateCheck=true
       FW_UpdateCheckState=1
       fwUpdateCheckNewStateStr="${GRNct}ENABLED${NOct}"
       Update_Custom_Settings "FW_Update_Check" "ENABLED"
       if _AddFWAutoUpdateCronJob_
       then
           printf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was added successfully.\n"
           _AddFWAutoUpdateHook_
       else
           printf "${REDct}**ERROR**${NOct}: Failed to add the cron job [${CRON_JOB_TAG}].\n"
       fi
   fi

   nvram set firmware_check_enable="$FW_UpdateCheckState"
   printf "Router's built-in Firmware Update Check is now ${fwUpdateCheckNewStateStr}.\n"
   nvram commit

   if "$runfwUpdateCheck"
   then
       printf "\nChecking for new F/W Updates... Please wait.\n"
       sh "$FW_UpdateCheckScript" 2>&1
   fi
   _WaitForEnterKey_ "$mainMenuReturnPromptStr"
}

##----------------------------------------##
## Modified by Martinski W. [2026-Jul-30] ##
##----------------------------------------##
_RemoveCronJobsFromAddOns_()
{
   eval $cronListCmd | grep -E "$cronJobsRegEx1|$cronJobsRegEx2|$cronJobsRegEx3|$cronJobsRegEx4|$cronJobsRegEx5|$cronJobsRegEx6" > "$addonCronJobList"
   if [ ! -s "$addonCronJobList" ]
   then
       rm -f "$addonCronJobList"
       Say "Cron jobs from 3rd-party add-ons were not found."
       return 1
   fi

   _RemoveCronJobWithTimeout_()
   {
      local cruProcID  cruProcOK=false
      local waitSecsMAX=10  waitSecsCNT=0

      cru d "$1" & cruProcID="$!"

      while [ "$waitSecsCNT" -lt "$waitSecsMAX" ]
      do
          sleep 1
          waitSecsCNT="$((waitSecsCNT + 1))"
          if ! kill -EXIT "$cruProcID" 2>/dev/null
          then cruProcOK=true ; break
          fi
      done

      if kill -EXIT "$cruProcID" 2>/dev/null
      then
          kill -9 "$cruProcID"
          Say "Wait Timeout [$waitSecsMAX secs] for CRU command expired."
      fi
   }

   local cronJobCount=0  cronJobIDx  cronJobCMD

   while read -r cronJobLINE
   do
      if [ -z "$cronJobLINE" ] || echo "$cronJobLINE" | grep -qE "^[[:blank:]]*#"
      then continue
      fi
      cronJobCount="$((cronJobCount + 1))"

      [ "$cronJobCount" -eq 1 ] && \
      Say "---------------------------------------------------------------"
      Say "Cron job #${cronJobCount}: [$cronJobLINE]"

      cronJobIDx="$(echo "$cronJobLINE" | awk -F '#' '{print $2}')"
      cronJobCMD="$(echo "$cronJobLINE" | awk -F '#' '{print $1}' | sed 's/[[:blank:]]*$//')"

      if [ -n "$cronJobIDx" ]
      then
          _RemoveCronJobWithTimeout_ "$cronJobIDx"
          if eval $cronListCmd | grep -qE "#${cronJobIDx}#$"
          then Say "**ERROR**: Failed to remove cron job [$cronJobIDx]."
          else Say "Cron job [$cronJobIDx] was removed successfully."
          fi
      fi
   done < "$addonCronJobList"

   rm -f "$addonCronJobList"
   Say "Cron jobs [$cronJobCount] from 3rd-party add-ons were found."
   Say "---------------------------------------------------------------"

   "$isInteractive" && \
   printf "\nPlease wait to allow already started cron jobs to complete execution..."
   sleep 15
   "$isInteractive" && printf "\nDone.\n"
   return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Nov-07] ##
##------------------------------------------##
_EntwareServicesHandler_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi
   local AllowVPN="$(Get_Custom_Setting Allow_Updates_OverVPN)"

   local actionStr=""  retCode=0
   local servicesList  servicesCnt=0
   local entwOPT_init  entwOPT_unslung
   local entwProcID=0  waitSecsCNT=0
   local waitSecsMAX=120  killGraceSecs=5
   local procTreePIDs=""  procID
   # space-delimited list of services to skip #
   local skipServiceList="tailscaled zerotier-one sshd"
   local skippedService  skippedServiceFile  skippedServiceName
   local theSkippedServiceList=""

   entwOPT_init="/opt/etc/init.d"
   entwOPT_unslung="${entwOPT_init}/rc.unslung"

   case "$1" in
       stop) actionStr="Stopping" ;;
      start) actionStr="Restarting" ;;
          *) return 1 ;;
   esac

   # Check if *NOT* skipping any services #
   [ $# -gt 1 ] && [ "$2" = "-noskip" ] && skipServiceList=""

   _RenameSkippedService_()
   {
       [ -z "$theSkippedServiceList" ] && return 1
       for skippedServiceName in $theSkippedServiceList
       do  # Rename service file back to original state #
           skippedServiceFile="${entwOPT_init}/$skippedServiceName"
           if mv -f "${entwOPT_init}/OFF.${skippedServiceName}.OFF" "$skippedServiceFile"
           then Say "Skipped $skippedServiceFile $1 call." ; fi
       done
       return 0
   }

   _CollectProcTreePIDs_()
   {
       local parentPID="$1"  procPath  childPID  childPPID

       # /proc/<pid>/status is available on older Asuswrt kernels and avoids
       # depending on optional BusyBox ps features or the proc children file. #
       for procPath in /proc/[0-9]*
       do
           [ -r "${procPath}/status" ] || continue
           childPID="${procPath##*/}"
           childPPID="$(awk '/^PPid:/{print $2; exit}' "${procPath}/status" 2>/dev/null)"
           [ "$childPPID" = "$parentPID" ] || continue
           _CollectProcTreePIDs_ "$childPID"
       done
       echo "$parentPID"
   }

   _RunEntwareActionWithTimeout_()
   {
       local retCode=0
       waitSecsCNT=0
       "$entwOPT_unslung" "$1" &
       entwProcID="$!"

       while kill -0 "$entwProcID" 2>/dev/null
       do
           if [ "$waitSecsCNT" -ge "$waitSecsMAX" ]
           then
               Say "${YLWct}*WARNING*${NOct}: Entware ${1} action exceeded ${waitSecsMAX} seconds. Terminating the stalled rc.unslung process tree..."

               procTreePIDs="$(_CollectProcTreePIDs_ "$entwProcID")"

               # Stop the rc.unslung parent first so it cannot advance to
               # another service while its existing descendants are stopped. #
               kill -TERM "$entwProcID" 2>/dev/null
               for procID in $procTreePIDs
               do
                   [ "$procID" = "$entwProcID" ] && continue
                   kill -TERM "$procID" 2>/dev/null
               done
               sleep "$killGraceSecs"

               for procID in $procTreePIDs
               do
                   if kill -0 "$procID" 2>/dev/null
                   then kill -KILL "$procID" 2>/dev/null
                   fi
               done
               wait "$entwProcID" 2>/dev/null
               return 1
           fi

           sleep 1
           waitSecsCNT="$((waitSecsCNT + 1))"
       done

       wait "$entwProcID" 2>/dev/null
       retCode="$?"
       if [ "$retCode" -ne 0 ]
       then Say "${YLWct}*WARNING*${NOct}: Entware ${1} action returned exit code $retCode."
       fi
       return 0
   }

   if [ ! -x /opt/bin/opkg ] || [ ! -x "$entwOPT_unslung" ]
   then
       Say "Entware is not found. Skipping check for services."
       return 0
   fi

   servicesList="$(/usr/bin/find -L "$entwOPT_init" -name "*" -print 2>/dev/null | /bin/grep -E "(${entwOPT_init}/S[0-9]+|${entwOPT_init}/.*[.]sh$)")"
   [ -z "$servicesList" ] && return 0

   Say "Searching for Entware services to ${1}..."

   # Filter out services to skip and add a "skip message" #
   if [ "$AllowVPN" = "ENABLED" ] && [ -n "$skipServiceList" ]
   then
      for skipService in $skipServiceList
      do
          skippedService="$(echo "$servicesList" | /bin/grep -E "/S[0-9]+.*${skipService}([.]sh)?$")"
          if [ -n "$skippedService" ]
          then
              for skippedServiceFile in $skippedService
              do
                  skippedServiceName="$(basename "$skippedServiceFile")"
                  Say "Skipping $skippedServiceFile $1 call..."
                  # Rename service file so it's skipped by Entware #
                  if mv -f "$skippedServiceFile" "${entwOPT_init}/OFF.${skippedServiceName}.OFF"
                  then
                      [ -z "$theSkippedServiceList" ] && \
                      theSkippedServiceList="$skippedServiceName" || \
                      theSkippedServiceList="$theSkippedServiceList $skippedServiceName"
                      servicesList="$(echo "$servicesList" | /bin/grep -vE "${skippedServiceFile}$")"
                  fi
              done
          fi
      done
   fi

   [ -n "$servicesList" ] && servicesCnt="$(echo "$servicesList" | wc -l)"
   if [ "$servicesCnt" -eq 0 ]
   then
       Say "No Entware services to ${1}."
       _RenameSkippedService_ "$1" && echo
       return 0
   fi

   Say "${actionStr} Entware services..."
   "$isInteractive" && printf "Please wait.\n"
   Say "-----------------------------------------------------------"
   # List the Entware services found to stop/start #
   echo "$servicesList" | while IFS= read -r servLine ; do Say "$servLine" ; done
   Say "-----------------------------------------------------------"

   if ! _RunEntwareActionWithTimeout_ "$1"
   then retCode=1
   else sleep 5
   fi
   _RenameSkippedService_ "$1" && echo
   "$isInteractive" && printf "\nDone.\n"
   return "$retCode"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-Jun-28] ##
##------------------------------------------##
_GetOfflineFirmwareVersion_()
{
    local zip_file="$1"
    local extract_version_regex='[0-9]+_[0-9]+\.[0-9]+_[0-9a-zA-Z]+(-gnuton[0-9a-zA-Z_]+)?'
    local validate_version_regex='[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+([_-][0-9a-zA-Z_]+)?'
    local fwVersionFormat  firmware_version  formatted_version

    # Extract the version number using regex #
    firmware_version="$(echo "$zip_file" | grep -oE "$extract_version_regex")"
    firmware_version="${firmware_version%_ubi*}"

    if [ -n "$firmware_version" ]
    then
        if echo "$firmware_version" | grep -qE '^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9]+)$'
        then
            # Numeric patch (Merlin) #
            formatted_version="$(echo "$firmware_version" | sed -E 's/^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9]+)/\1.\2.\3.\4/')"

        elif echo "$firmware_version" | grep -qE '^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9]+-gnuton[0-9]+)$'
        then
            # Stable Gnuton build – keep the "-gnutonN" suffix #
            formatted_version="$(echo "$firmware_version" | sed -E 's/^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9]+-gnuton[0-9]+)/\1.\2.\3.\4/')"

        elif echo "$firmware_version" | grep -qE '^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9]+-gnuton[0-9]+_(alpha|beta)[0-9a-zA-Z]*)$'
        then
            # Gnuton beta/alpha – keep the "-gnuton…_beta/alpha" suffix #
            formatted_version="$(echo "$firmware_version" | sed -E 's/^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9]+-gnuton[0-9]+_[a-zA-Z]+[0-9a-zA-Z]*)/\1.\2.\3.\4/')"

        elif echo "$firmware_version" | grep -qE '^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9a-zA-Z]+)$'
        then
            # Alphanumeric suffix (Merlin "_beta3", "_alpha1", etc.) #
            formatted_version="$(echo "$firmware_version" | sed -E 's/^([0-9]+)_([0-9]+)\.([0-9]+)_([0-9a-zA-Z]+)/\1.\2.\3.0_\4/')"
        else
            printf "\nFailed to parse firmware version from the ZIP file name.\n"
            firmware_version=""
            formatted_version="UNKNOWN"
        fi
        printf "\nIdentified firmware version: ${GRNct}$formatted_version${NOct}\n"
        printf "\n---------------------------------------------------\n"

        # Ask the user to confirm the detected firmware version #
        if _WaitForYESorNO_ "\nIs this firmware version correct?"
        then
            printf "\n---------------------------------------------------\n"
        else
            # Set firmware_version to empty to trigger manual entry #
            firmware_version=""
        fi
    fi

    if [ -z "$firmware_version" ]
    then
        fwVersionFormat="${BLUEct}BASE${WHITEct}.${CYANct}MAJOR${WHITEct}.${MGNTct}MINOR${WHITEct}.${YLWct}PATCH${NOct}"
        # Prompt user for the firmware version if extraction fails #
        printf "\n${REDct}*WARNING*${NOct}\n"
        if "$isGNUtonFW"
        then
            printf "\nFailed to identify firmware version from the update file name."
        else
            printf "\nFailed to identify firmware version from the ZIP file name."
        fi
        printf "\nPlease enter the firmware version number in the format ${fwVersionFormat}\n"
        if "$isGNUtonFW"
        then
            printf "\n(Examples: 3004.388.8.0 or 3004.388.8.0-gnuton0_beta3). Enter 'e' to exit:  "
        else
            printf "\n(Examples: 3004.388.8.0 or 3004.388.8.0_beta1). Enter 'e' to exit:  "
        fi
        read -r formatted_version

        # Validate user input #
        while ! echo "$formatted_version" | grep -qE "^${validate_version_regex}$"
        do
            if echo "$formatted_version" | grep -qE "^(e|E|exit|Exit)$"
            then
                return 1
            fi
            printf "\n${REDct}*WARNING*${NOct}: Invalid format detected!\n"
            printf "\nPlease enter the firmware version number in the format ${fwVersionFormat}\n"
            if "$isGNUtonFW"
            then
                printf "\n(Examples: 3004.388.8.0 or 3004.388.8.0-gnuton0_beta3). Enter 'e' to exit:  "
            else
                printf "\n(Examples: 3004.388.8.0 or 3004.388.8.0_beta1). Enter 'e' to exit:  "
            fi
            read -r formatted_version
        done
        printf "\nThe user-provided firmware version: ${GRNct}$formatted_version${NOct}\n"
    fi

    export release_version="$formatted_version"
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Nov-15] ##
##------------------------------------------##
_SelectOfflineUpdateFile_()
{
    local selection fileList fileCount

    # Check if the directory is empty or no valid files are found #
    if "$isGNUtonFW"
    then
        if [ -z "$(ls -A "$FW_ZIP_DIR"/*.w "$FW_ZIP_DIR"/*.pkgtb 2>/dev/null)" ]
        then
            printf "\nNo valid update files found in the directory. Exiting.\n"
            printf "\n---------------------------------------------------\n"
            return 1
        fi
    else
        if [ -z "$(ls -A "$FW_ZIP_DIR"/*.zip 2>/dev/null)" ]
        then
            printf "\nNo valid ZIP files found in the directory. Exiting.\n"
            printf "\n---------------------------------------------------\n"
            return 1
        fi
    fi

    while true
    do
        if "$isGNUtonFW"
        then
            fileList="$(ls -A1 "$FW_ZIP_DIR"/*.w "$FW_ZIP_DIR"/*.pkgtb 2>/dev/null)"
            printf "\nAvailable update files in the directory: [${GRNct}${FW_ZIP_DIR}${NOct}]:\n\n"
        else
            fileList="$(ls -A1 "$FW_ZIP_DIR"/*.zip 2>/dev/null)"
            printf "\nAvailable ZIP files in the directory: [${GRNct}${FW_ZIP_DIR}${NOct}]:\n\n"
        fi
        fileCount=1
        for file in $fileList
        do
            printf "${GRNct}%d${NOct}) %s\n" "$fileCount" "$file"
            fileCount="$((fileCount + 1))"
        done

        # Prompt user to select a file #
        printf "\n---------------------------------------------------\n"
        if "$isGNUtonFW"
        then
            printf "\n[${theMUExitStr}] Enter the number of the update file you want to select:  "
        else
            printf "\n[${theMUExitStr}] Enter the number of the ZIP file you want to select:  "
        fi

        read -r selection
        if [ -z "$selection" ]
        then
            printf "\n${REDct}Invalid selection${NOct}. Please try again.\n"
            _WaitForEnterKey_
            clear
            continue
        fi

        if echo "$selection" | grep -qE "^(e|E|exit|Exit)$"
        then
            printf "Update process was cancelled. Exiting.\n"
            return 1
        fi

        # Validate selection #
        selected_file="$(echo "$fileList" | awk "NR==$selection")"
        if [ -z "$selected_file" ]
        then
            printf "\n${REDct}Invalid selection${NOct}. Please try again.\n"
            _WaitForEnterKey_
            clear
            continue
        else
            clear
            printf "\n---------------------------------------------------\n"
            printf "\nYou have selected:\n${GRNct}$selected_file${NOct}\n"
            break
        fi
    done

    # Extract or prompt for firmware version #
    if ! _GetOfflineFirmwareVersion_ "$selected_file"
    then
        printf "Operation was cancelled by user. Exiting.\n"
        return 1
    fi

    # Confirm selection #
    if _WaitForYESorNO_ "\nDo you want to continue with the selected file?"
    then
        printf "\n---------------------------------------------------\n"
        printf "\nStarting firmware update with the selected file.\n"
        # Rename the selected file #
        new_file_name="${PRODUCT_ID}_firmware.${selected_file##*.}"
        mv -f "$selected_file" "${FW_ZIP_DIR}/$new_file_name"
        if [ $? -eq 0 ]
        then
            printf "\nFile packaged to ${GRNct}${new_file_name}${NOct}"
            printf "\nRelease version: ${GRNct}${release_version}${NOct}\n"
            printf "\n---------------------------------------------------\n"
            _WaitForEnterKey_
            Update_Custom_Settings FW_New_Update_Notification_Vers "$release_version"
            Update_Custom_Settings FW_New_Update_Notification_Date "$(date +"$FW_UpdateNotificationDateFormat")"
            clear
            return 0
        else
            printf "\nFailed to rename the file. Exiting.\n"
            return 1
        fi
    else
        printf "Operation was cancelled by user. Exiting.\n"
        return 1
    fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Dec-21] ##
##------------------------------------------##
_GnutonBuildSelection_()
{
   # Check if PRODUCT_ID is for a TUF model and requires user choice
   if echo "$PRODUCT_ID" | grep -q "^TUF-"
   then
        # Fetch the previous choice from the settings file
        local previous_choice="$(Get_Custom_Setting "TUFBuild")"

        if [ "$previous_choice" = "ENABLED" ]
        then
            Say "TUF build selected for flashing"
            firmware_choice="tuf"
        elif [ "$previous_choice" = "DISABLED" ]
        then
            Say "Pure build selected for flashing"
            firmware_choice="pure"
        elif [ "$inMenuMode" = true ]
        then
            printf "${REDct}Found TUF build for: $PRODUCT_ID.${NOct}\n"
            printf "${REDct}Would you like to use the TUF build?${NOct}\n"
            printf "Enter your choice (y/n): "
            read -r choice
            if [ "$choice" = "y" ] || [ "$choice" = "Y" ]
            then
                Say "TUF build selected for flashing"
                firmware_choice="tuf"
                Update_Custom_Settings "TUFBuild" "ENABLED"
            else
                Say "Pure build selected for flashing"
                firmware_choice="pure"
                Update_Custom_Settings "TUFBuild" "DISABLED"
            fi
        else
            Say "Defaulting to Pure build due to non-interactive mode."
            firmware_choice="pure"
            Update_Custom_Settings "TUFBuild" "DISABLED"
        fi
   elif echo "$PRODUCT_ID" | grep -q "^GT-"
   then
        # Fetch the previous choice from the settings file
        local previous_choice="$(Get_Custom_Setting "ROGBuild")"

        if [ "$previous_choice" = "ENABLED" ]
        then
            Say "ROG build selected for flashing"
            firmware_choice="rog"
        elif [ "$previous_choice" = "DISABLED" ]
        then
            Say "Pure build selected for flashing"
            firmware_choice="pure"
        elif [ "$inMenuMode" = true ]
        then
            printf "${REDct}Found ROG build for: $PRODUCT_ID.${NOct}\n"
            printf "${REDct}Would you like to use the ROG build?${NOct}\n"
            printf "Enter your choice (y/n): "
            read -r choice
            if [ "$choice" = "y" ] || [ "$choice" = "Y" ]
            then
                Say "ROG build selected for flashing"
                firmware_choice="rog"
                Update_Custom_Settings "ROGBuild" "ENABLED"
            else
                Say "Pure build selected for flashing"
                firmware_choice="pure"
                Update_Custom_Settings "ROGBuild" "DISABLED"
            fi
        else
            Say "Defaulting to Pure build due to non-interactive mode."
            firmware_choice="pure"
            Update_Custom_Settings "ROGBuild" "DISABLED"
        fi
   else
        # If not a TUF model, process as usual
        firmware_choice="pure"
   fi
   return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Jul-23] ##
##------------------------------------------##
_RunBackupmon_()
{
    # Check for the presence of backupmon.sh script
    if [ -f "/jffs/scripts/backupmon.sh" ]
    then
        local current_backup_settings="$(Get_Custom_Setting "FW_Auto_Backupmon")"

        # Default to ENABLED if the setting is empty
        if [ "$current_backup_settings" = "TBD" ]
        then
            Update_Custom_Settings "FW_Auto_Backupmon" "ENABLED"
            current_backup_settings="ENABLED"
        fi

        if [ "$current_backup_settings" = "ENABLED" ]
        then
            # Extract version number from backupmon.sh
            local BM_VERSION="$(grep "^Version=" /jffs/scripts/backupmon.sh | awk -F'"' '{print $2}')"

            # Adjust version format from 1.46 to 1.4.6 if needed
            local DOT_COUNT="$(echo "$BM_VERSION" | tr -cd '.' | wc -c)"
            if [ "$DOT_COUNT" -eq 0 ]
            then
                # If there's no dot, it's a simple version like "1" (unlikely but let's handle it)
                BM_VERSION="${BM_VERSION}.0.0"
            elif [ "$DOT_COUNT" -eq 1 ]
            then
                # For versions like 1.46, insert a dot before the last two digits
                BM_VERSION="$(echo "$BM_VERSION" | sed 's/\.\([0-9]\)\([0-9]\)/.\1.\2/')"
            fi

            # Convert version strings to comparable numbers
            local currentBM_version="$(_ScriptVersionStrToNum_ "$BM_VERSION")"
            local requiredBM_version="$(_ScriptVersionStrToNum_ "1.5.3")"

            # Check if BACKUPMON version is greater than or equal to 1.5.3
            if [ "$currentBM_version" -ge "$requiredBM_version" ]
            then
                # Execute the backup script if it exists #
                echo ""
                Say "Backup Started (by BACKUPMON)"
                sh /jffs/scripts/backupmon.sh -backup >/dev/null
                BE=$?
                Say "Backup Finished"
                echo ""
                if [ $BE -eq 0 ]
                then
                    Say "Backup Completed Successfully"
                    echo ""
                else
                    Say "Backup Failed"
                    echo ""
                    _SendEMailNotification_ NEW_BM_BACKUP_FAILED
                    _DoCleanUp_ 1
                    return 1
                fi
            else
                # BACKUPMON version is not sufficient
                echo ""
                Say "${REDct}**IMPORTANT NOTICE**:${NOct}"
                echo ""
                Say "Backup script (BACKUPMON) is installed; but version $BM_VERSION does not meet the minimum required version of 1.5.3."
                Say "Skipping backup. Please update your version of BACKUPMON."
                echo ""
            fi
        else
            Say "Backup script (BACKUPMON) is disabled in the advanced options. Skipping backup."
            echo ""
        fi
    else
        local current_backup_settings="$(Get_Custom_Setting "FW_Auto_Backupmon")"
        if [ "$current_backup_settings" != "TBD" ]
        then
            Delete_Custom_Settings "FW_Auto_Backupmon"
        fi
        Say "Backup script (BACKUPMON) is not installed. Skipping backup."
        echo ""
    fi
    return 0
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-Jun-30] ##
##------------------------------------------##
_RunOfflineUpdateNow_()
{
    local retCode
    "$isInteractive" && "$inMenuMode" || return 2
    local offlineConfigFile="${SETTINGS_DIR}/offline_updates.txt"

    _ClearOfflineUpdateState_()
    {
        offlineUpdateTrigger=false
        theMenuReturnPromptMsg="$mainMenuReturnPromptStr"
        if [ $# -eq 0 ] || [ -z "$1" ] ; then return 0 ; fi
        [ "$1" != "1" ] && printf "$1"
        _WaitForEnterKey_ "$advnMenuReturnPromptStr"
    }

    [ ! -s "$offlineConfigFile" ] && return 2

    # Source configuration file #
    . "$offlineConfigFile"

    # Check required parameter #
    if [ -z "${FW_OFFLINE_UPDATE_IS_ALLOWED:+xSETx}" ] || \
       [ "$FW_OFFLINE_UPDATE_IS_ALLOWED" != "true" ]
    then return 2
    fi

    # Reset FW_OFFLINE_UPDATE_ACCEPT_RISK to false #
    if grep -q "^FW_OFFLINE_UPDATE_ACCEPT_RISK=" "$offlineConfigFile"
    then
        sed -i "s/^FW_OFFLINE_UPDATE_ACCEPT_RISK=.*/FW_OFFLINE_UPDATE_ACCEPT_RISK=false/" "$offlineConfigFile"
    fi

    clear
    printf "\n${REDct}***WARNING***${NOct}"
    printf "\nYou are about to initiate an ${REDct}offline${NOct} firmware update."
    printf "\nThe firmware image to be flashed is ${REDct}unvetted${NOct} and of ${REDct}unknown${NOct} origin.\n"
    printf "\n1. This feature is intended for developers and advanced users only."    
    printf "\n2. No support will be offered when flashing firmware offline."
    printf "\n3. This offline feature is excluded from documentation on purpose.\n"
    printf "\nDo you acknowledge the risk and wish to proceed?"
    printf "\nYou must type '${REDct}YES${NOct}' to continue."
    printf "\n---------------------------------------------------\n"

    read -r response
    if [ "$response" = "YES" ]
    then
        # Add or update the setting to true #
        if grep -q "^FW_OFFLINE_UPDATE_ACCEPT_RISK=" "$offlineConfigFile"
        then
            sed -i "s/^FW_OFFLINE_UPDATE_ACCEPT_RISK=.*/FW_OFFLINE_UPDATE_ACCEPT_RISK=true/" "$offlineConfigFile"
        else
            # Ensure the new setting is added on a new line #
            echo >> "$offlineConfigFile"
            echo "FW_OFFLINE_UPDATE_ACCEPT_RISK=true" >> "$offlineConfigFile"
        fi
    else
        # Add or update the setting to false #
        if grep -q "^FW_OFFLINE_UPDATE_ACCEPT_RISK=" "$offlineConfigFile"
        then
            sed -i "s/^FW_OFFLINE_UPDATE_ACCEPT_RISK=.*/FW_OFFLINE_UPDATE_ACCEPT_RISK=false/" "$offlineConfigFile"
        else
            # Ensure the new setting is added on a new line #
            echo >> "$offlineConfigFile"
            echo "FW_OFFLINE_UPDATE_ACCEPT_RISK=false" >> "$offlineConfigFile"
        fi
        _ClearOfflineUpdateState_ "Offline update was aborted. Exiting.\n"
        return 1
    fi
    clear
    _ShowLogo_
    printf "\n---------------------------------------------------\n"

    offlineUpdateTrigger=true
    theMenuReturnPromptMsg="$advnMenuReturnPromptStr"

    clear
    # Create directory for downloading & extracting firmware #
    if ! _CreateDirectory_ "$FW_ZIP_DIR"
    then
        _ClearOfflineUpdateState_ 1 ; return 1
    fi
    printf "\n---------------------------------------------------\n"
    if "$isGNUtonFW"
    then
        printf "\nPlease copy your firmware update file (.w or .pkgtb) using the *original* filename to this directory:"
    else
        printf "\nPlease copy your firmware ZIP file (using the *original* ZIP filename) to this directory:"
    fi
    printf "\n[${GRNct}$FW_ZIP_DIR${NOct}]\n"
    printf "\nPress '${GRNct}Y${NOct}' when completed, or '${REDct}N${NOct}' to cancel.\n"
    printf "\n---------------------------------------------------\n"
    if _WaitForYESorNO_
    then
        clear
        printf "\n---------------------------------------------------\n"
        printf "\nContinuing to the update file selection process.\n"
        if _SelectOfflineUpdateFile_
        then
            if "$isGNUtonFW"
            then
                # Extract the filename from the path #
                original_filename="$(basename "$selected_file")"
                # Sanitize filename by removing problematic characters (if necessary) #
                sanitized_filename="$(echo "$original_filename" | sed 's/[^a-zA-Z0-9._-]//g')"
                # Extract the file extension #
                extension="${sanitized_filename##*.}"
                FW_DL_FPATH="${FW_ZIP_DIR}/${FW_FileName}.${extension}"
                _GnutonBuildSelection_
            fi
            if _AcquireLock_ cliFileLock && \
               _AcquireMutexFLock_
            then
                _RunFirmwareUpdateNow_
                _RestoreLowMemoryState_
            else
                _WaitForEnterKey_
            fi
            _ReleaseLock_ cliFileLock
            _ReleaseMutexFLock_ checkLockOK
            _ClearOfflineUpdateState_
        else
            _ClearOfflineUpdateState_ 1
            return 1
        fi
    else
        _ClearOfflineUpdateState_ "Offline update process was cancelled. Exiting.\n"
        return 1
    fi
}

##-------------------------------------##
## Added by Martinski W. [2025-Nov-09] ##
##-------------------------------------##
_Unmount_Eject_USB_Drives_()
{
    local maxWaitDelaySecs=240  #4 mins#
    local theWaitDelaySecs=5  curWaitDelaySecs=0
    local ejectUSB_OK=false  ejectUSB_PID=""  usbMountPoint=""
    local logMsg="Unmount/Eject USB Drive"

    _MsgToSysLog_ "START of ${logMsg}..."

    /sbin/ejusb -1 0 -u 1 2>/dev/null & ejectUSB_PID=$!

    while [ "$curWaitDelaySecs" -lt "$maxWaitDelaySecs" ]
    do
        ## If unmount succeeded, then exit loop ##
        if [ -n "$ejectUSB_PID" ] && \
           ! kill -EXIT "$ejectUSB_PID" 2>/dev/null && \
           ! usbMountPoint="$(_GetDefaultUSBMountPoint_)"
        then
            ejectUSB_OK=true ; break
        fi

        ## If USB drive is no longer mounted, exit loop ##
        if ! usbMountPoint="$(_GetDefaultUSBMountPoint_)"
        then
            _MsgToSysLog_ "${logMsg}: No USB drives are mounted."
            ejectUSB_OK=true ; break
        fi

        ## If USB drive is still mounted, try again ##
        if [ -n "$ejectUSB_PID" ] && \
           ! kill -EXIT "$ejectUSB_PID" 2>/dev/null && \
           usbMountPoint="$(_GetDefaultUSBMountPoint_)"
        then
            /sbin/ejusb -1 0 -u 1 2>/dev/null & ejectUSB_PID=$!
        fi

        if [ "$curWaitDelaySecs" -gt 0 ] && \
           [ "$((curWaitDelaySecs % 10))" -eq 0 ]
        then _MsgToSysLog_ "$logMsg Wait Timeout [$curWaitDelaySecs secs]..."
        fi

        sleep "$theWaitDelaySecs"
        curWaitDelaySecs="$((curWaitDelaySecs + theWaitDelaySecs))"
    done

    # The loop condition exits once the timeout is reached, so any final
    # eject-process cleanup must happen here rather than inside the loop. #
    if ! "$ejectUSB_OK" && \
       [ "$curWaitDelaySecs" -ge "$maxWaitDelaySecs" ]
    then
        # Check once more in case the drive unmounted at the timeout boundary. #
        if ! usbMountPoint="$(_GetDefaultUSBMountPoint_)"
        then
            ejectUSB_OK=true
        elif [ -n "$ejectUSB_PID" ] && \
             kill -EXIT "$ejectUSB_PID" 2>/dev/null
        then
            kill -KILL "$ejectUSB_PID" 2>/dev/null
            wait "$ejectUSB_PID" 2>/dev/null
        fi
    fi

    if "$ejectUSB_OK"
    then
        _MsgToSysLog_ "$logMsg succeeded [$curWaitDelaySecs secs]"
    else
        _MsgToSysLog_ "$logMsg Wait Timeout [$maxWaitDelaySecs secs] expired."
        _MsgToSysLog_ "Unable to unmount USB drive. Device is likely busy."
        _SendEMailNotification_ FAILED_USB_DRIVE_UNMOUNT
    fi
    _MsgToSysLog_ "END of ${logMsg}."

    "$ejectUSB_OK" && return 0 || return 1
}

##----------------------------------------##
## Modified by Martinski W. [2026-Sep-21] ##
##----------------------------------------##
_RunFirmwareUpdateNow_()
{
    local fwUploadResponseFile="/tmp/upload_response.txt"
    local fwUploadDiagFile="${SETTINGS_DIR}/last_fw_upload_response.txt"
    local curlRC=0  uploadHTTPcode=""
    local releaseSignature=""  pgpArchiveVerified=false  pgpLegacyUnsigned=false
    if "$offlineUpdateTrigger" && { ! "$isInteractive" || ! "$inMenuMode" ; }
    then return 1 ; fi
    if ! "$offlineUpdateTrigger" && ! "$isGNUtonFW"
    then
        # Keep temporary USB/RAM fallback paths scoped to this update. #
        local FW_BIN_DIR="$FW_BIN_DIR"  FW_ZIP_BASE_DIR="$FW_ZIP_BASE_DIR"
        local FW_ZIP_DIR="$FW_ZIP_DIR"  FW_ZIP_FPATH="$FW_ZIP_FPATH"
        keepZIPfile=0
    fi

    _WaitForFirmwareUpload_()
    {
        local uploadPID="$1"  procState=""

        # Do not use a single blocking wait here. A trapped SIGINT/SIGTERM can
        # interrupt wait(1) while Curl remains alive, which would let the
        # parent continue and release its update locks too early. Poll /proc
        # until the child exits (or becomes a zombie), then reap it once.
        while [ -r "/proc/${uploadPID}/status" ]
        do
            procState="$(awk '/^State:/{print $2; exit}' "/proc/${uploadPID}/status" 2>/dev/null)"
            [ "$procState" = "Z" ] && break
            sleep 1
        done

        wait "$uploadPID"
    }

    _WaitForFirmwareRebootWindow_()
    {
        local waitUntil
        waitUntil="$(( $(date +%s) + $1 ))"

        # Keep the full reboot grace period even if a trapped signal interrupts
        # an individual sleep command.
        while [ "$(date +%s)" -lt "$waitUntil" ]
        do sleep 5
        done
    }

    # Double-check the directory exists before using it #
    [ ! -d "$FW_LOG_DIR" ] && mkdir -p -m 755 "$FW_LOG_DIR"

    # Set up the custom log file #
    userLOGFile="${FW_LOG_DIR}/${MODEL_ID}_FW_Update_$(date '+%Y-%m-%d_%H_%M_%S').log"
    touch "$userLOGFile"  ## Must do this to indicate custom log file is enabled ##

    # Check if the router model is supported OR if
    # it has the minimum firmware version supported.
    if "$routerModelCheckFailed"
    then
        Say "${REDct}*WARNING*${NOct}: The current router model is not supported by this script."
        if "$inMenuMode"
        then
            printf "\nWould you like to uninstall the script now?"
            if _WaitForYESorNO_
            then
                _DoUnInstallation_
                return 0
            else
                Say "Uninstallation cancelled. Exiting script."
                _WaitForEnterKey_ "$theMenuReturnPromptMsg"
                return 0
            fi
        else
            Say "Exiting script due to unsupported router model."
            _DoExit_ 1
        fi
    fi
    if "$MinFirmwareVerCheckFailed" && ! "$offlineUpdateTrigger"
    then
        Say "${REDct}*WARNING*${NOct}: The current firmware version is below the minimum supported.
Please manually update to version ${GRNct}${MinSupportedFirmwareVers}${NOct} or higher to use this script.\n"
        "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
        return 1
    fi

    echo
    Say "${GRNct}MerlinAU${NOct} v$SCRIPT_VERSION"
    Say "Running the update task now. Checking for F/W updates..."
    FlashStarted=true

    #---------------------------------------------------------------#
    # Check if an expected USB-attached drive is still mounted.
    # Make a special case when USB drive has Entware installed.
    #---------------------------------------------------------------#
    if echo "$FW_ZIP_BASE_DIR" | grep -qE "^(/tmp/mnt/|/tmp/opt/|/opt/)" && \
       ! _ValidateUSBMountPoint_ "$FW_ZIP_BASE_DIR" 1
    then
        Say "Expected directory path $FW_ZIP_BASE_DIR is NOT found."
        Say "${REDct}**ERROR**${NOct}: Required USB storage device is not connected or not mounted correctly."
        "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
        return 1
    fi

    #---------------------------------------------------------#
    # If the expected directory path for the ZIP file is not
    # found, we select the $HOME path instead as a temporary
    # fallback. This should work if free RAM is >= ~150MB.
    #---------------------------------------------------------#
    if [ ! -d "$FW_ZIP_BASE_DIR" ]
    then
        Say "Expected directory path $FW_ZIP_BASE_DIR is NOT found."
        Say "Using temporary fallback directory: /home/root"
        "$inMenuMode" && { _WaitForYESorNO_ "Continue?" || return 1 ; }
        # Continue #
        _SetUp_FW_UpdateZIP_DirectoryPaths_ "/home/root"
    fi

    if ! node_online_status="$(_NodeActiveStatus_)"
    then node_online_status="" 
    else _ProcessMeshNodes_ false
    fi

    local retCode  credsENC=""
    local currentVersionNum=""  releaseVersionNum=""
    local current_version=""  loginOwner=""  curlStatus=""

    # Create directory for downloading & extracting firmware #
    if ! _CreateDirectory_ "$FW_ZIP_DIR" ; then return 1 ; fi

    # In case ZIP directory is different from BIN directory #
    if [ "$FW_ZIP_DIR" != "$FW_BIN_DIR" ] && \
       ! _CreateDirectory_ "$FW_BIN_DIR" ; then return 1 ; fi

    # Get current firmware version #
    current_version="$(_GetCurrentFWInstalledLongVersion_)"

    #---------------------------------------------------------#
    # If the "F/W Update Check" in the WebGUI is disabled
    # return without further actions. This allows users to
    # control the "F/W Auto-Update" feature from one place.
    # However, when running in "Menu Mode" the assumption
    # is that the user wants to do a MANUAL Update Check
    # regardless of the state of the "F/W Update Check."
    #---------------------------------------------------------#
    if ! "$offlineUpdateTrigger"
    then
        FW_UpdateCheckState="$(nvram get firmware_check_enable)"
        [ -z "$FW_UpdateCheckState" ] && FW_UpdateCheckState=0

        if [ "$FW_UpdateCheckState" -eq 0 ]
        then
            Say "Automatic F/W update checks are currently ${REDct}DISABLED${NOct}."
            if ! "$inMenuMode" && ! "$webguiMode"
            then return 1
            fi
            if [ -x "$FW_UpdateCheckScript" ]
            then
                # Prompt the user to confirm and proceed IFF in Interactive Mode #
                "$isInteractive" && \
                printf "\n${BOLDct}Would you like to proceed with a manual F/W update check now${NOct}"
                ! _WaitForYESorNO_ && return 1

                sh "$FW_UpdateCheckScript" 2>&1
                sleep 2
            fi
        fi

        #------------------------------------------------------
        # If the "New F/W Update" flag has been set get the
        # "New F/W Release Version" from the router itself.
        # If no new F/W version update is available return.
        #------------------------------------------------------
        if ! release_version="$(_GetLatestFWUpdateVersionFromRouter_ 1)" || \
           ! _CheckNewUpdateFirmwareNotification_ "$current_version" "$release_version"
        then
            Say "No new firmware version update is found for [$MODEL_ID] router model."
            "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
            return 1
        fi

        # Use set to read the output of the function into variables #
        if "$isGNUtonFW"
        then
            Say "Using release information for Gnuton Firmware."
            _GnutonBuildSelection_
            md5_url="$(GetLatestFirmwareMD5URL "$FW_GITURL_RELEASE" "$firmware_choice")"
            GnutonChangeLogURL="$(GetLatestChangelogURL "$FW_GITURL_RELEASE")"
            set -- $(_GetLatestFWUpdateVersionFromGitHub_ "$FW_GITURL_RELEASE" "$firmware_choice")
            retCode="$?"
        else
            Say "Using release information for Merlin Firmware."
            local releaseInfo
            releaseInfo="$(_GetLatestFWUpdateVersionFromWebsite_ "$FW_SFURL_RELEASE" pgp)"
            retCode="$?"
            set -- $releaseInfo
            if [ "$#" -eq 3 ]
            then
                releaseSignature="$3"
                set -- "$1" "$2"
            else retCode=1
            fi
        fi
        if [ "$retCode" -eq 0 ] && [ $# -eq 2 ] && \
           [ "$1" != "**ERROR**" ] && [ "$2" != "**NO_URL**" ]
        then
            release_version="$1"
            release_link="$2"
        else
            Say "${REDct}**ERROR**${NOct}: No firmware release URL was found for [$MODEL_ID] router model."
            "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
            return 1
        fi

        if ! _CheckTimeToUpdateFirmware_ "$current_version" "$release_version"
        then
            "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
            return 1
        fi
    fi

    if ! "$offlineUpdateTrigger"
    then
        NewUpdate_VersionVerify="$(_GetLatestFWUpdateVersionFromRouter_ 1)"
        if [ "$NewUpdate_VersionVerify" != "$release_version" ]
        then
            Say "*WARNING*: The release version found by MerlinAU [$release_version] does NOT match the F/W update version from the router [$NewUpdate_VersionVerify]."
            "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
            return 1
        fi
    fi

    # Extracting the F/W Update codebase number #
    fwUpdateBaseNum="$(echo "$release_version" | cut -d'.' -f1)"
    # Inserting dots between each number #
    dottedVersion="$(echo "$fwUpdateBaseNum" | sed 's/./&./g' | sed 's/.$//')"

    ## Check for Login Credentials ##
    credsENC="$(Get_Custom_Setting credentials_base64)"
    if [ -z "$credsENC" ] || [ "$credsENC" = "TBD" ]
    then
        _UpdateLoginPswdCheckHelper_ InitPWD
        Say "${REDct}**ERROR**${NOct}: No login credentials have been saved. Use the Main Menu to save login credentials."
        "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
        return 1
    fi

    ##------------------------------------------##
    ## Modified by ExtremeFiretop [2025-Jun-30] ##
    ##------------------------------------------##
    # Get the required memory for the firmware download and extraction
    if ! "$offlineUpdateTrigger"
    then requiredRAM_kb="$(_GetRequiredRAM_KB_ "URL=$release_link" 'phase#1')"
    else
        if "$isGNUtonFW"
        then requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_DL_FPATH" 'phase#1')"
        else requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_ZIP_FPATH" 'phase#1')"
        fi
    fi
    if ! _HasRouterMoreThan256MBtotalRAM_ && [ "$requiredRAM_kb" -gt 51200 ]
    then
        if ! _ValidateUSBMountPoint_ "$FW_ZIP_BASE_DIR" 1
        then
            Say "${REDct}**ERROR**${NOct}: A USB drive is required for the F/W update due to limited RAM."
            "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
            return 1
        fi
    fi

    freeRAM_kb="$(_GetFreeRAM_KB_)"
    availableRAM_kb="$(_GetAvailableRAM_KB_)"
    Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
    check_memory_and_prompt_reboot "$requiredRAM_kb" "$availableRAM_kb"

    ##----------------------------------------##
    ## Modified by Martinski W. [2024-Jul-29] ##
    ##----------------------------------------##
    _RunBackupmon_
    retCode="$?"

    if [ "$retCode" -ne 0 ]
    then
        Say "\n${REDct}**IMPORTANT NOTICE**:${NOct}\n"
        Say "The firmware flash has been ${REDct}CANCELLED${NOct} due to a failed backup from BACKUPMON.\n"
        Say "Please fix the BACKUPMON configuration, or consider uninstalling it to proceed flash.\n"
        Say "Resolving the BACKUPMON configuration is HIGHLY recommended for safety of the upgrade.\n"
        "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
        return 1
    fi

    # Background function to create a blinking LED effect #
    _Toggle_LEDs_ 2 & Toggle_LEDs_PID=$!

    # Compare versions before deciding to download #
    if ! "$offlineUpdateTrigger" && \
       [ "$releaseVersionNum" -gt "$currentVersionNum" ]
    then
        Say "Latest release version is ${GRNct}${release_version}${NOct}."
        Say "Downloading ${GRNct}${release_link}${NOct}"
        echo

        ##------------------------------------------##
        ## Modified by ExtremeFiretop [2024-Apr-24] ##
        ##------------------------------------------##
        # Avoid error message about HSTS database #
        wgetHstsFile="/tmp/home/root/.wget-hsts"
        [ -s "$wgetHstsFile" ] && chmod 0644 "$wgetHstsFile"

        if "$isGNUtonFW"
        then
            _DownloadForGnuton_
            retCode="$?"
        else
            _DownloadForMerlin_
            retCode="$?"
        fi
        if [ "$retCode" -ne 0 ]
        then
            Say "${REDct}**ERROR**${NOct}: Firmware files were not downloaded successfully."
            "$inMenuMode" && _WaitForEnterKey_ "$mainMenuReturnPromptStr"
            _Reset_LEDs_
            return 1
        fi
    fi

    ##------------------------------------------##
    ## Modified by ExtremeFiretop [2025-Jun-30] ##
    ##------------------------------------------##
    freeRAM_kb="$(_GetFreeRAM_KB_)"
    availableRAM_kb="$(_GetAvailableRAM_KB_)"
    if ! "$offlineUpdateTrigger"
    then requiredRAM_kb="$(_GetRequiredRAM_KB_ "URL=$release_link" 'phase#2')"
    else
        if "$isGNUtonFW"
        then requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_DL_FPATH" 'phase#2')"
        else requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_ZIP_FPATH" 'phase#2')"
        fi
    fi
    Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
    check_memory_and_prompt_reboot "$requiredRAM_kb" "$availableRAM_kb"

    ##------------------------------------------##
    ## Modified by ExtremeFiretop [2024-Apr-21] ##
    ##------------------------------------------##
    if "$isGNUtonFW"
    then
        _CopyGnutonFiles_
        retCode="$?"
    else
        _UnzipMerlin_
        retCode="$?"
    fi
    if [ "$retCode" -ne 0 ]
    then
        "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
        _Reset_LEDs_
        return 1
    fi

    freeRAM_kb="$(_GetFreeRAM_KB_)"
    availableRAM_kb="$(_GetAvailableRAM_KB_)"
    if ! "$offlineUpdateTrigger"
    then requiredRAM_kb="$(_GetRequiredRAM_KB_ "URL=$release_link" 'phase#3')"
    else
        if "$isGNUtonFW"
        then requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_DL_FPATH" 'phase#3')"
        else requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_ZIP_FPATH" 'phase#3')"
        fi
    fi
    Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
    check_memory_and_prompt_reboot "$requiredRAM_kb" "$availableRAM_kb"

    # Navigate to the firmware directory
    if ! "$offlineUpdateTrigger" && ! "$isGNUtonFW"
    then
        if ! cd "$FW_BIN_DIR"
        then
            _PGP_Fail_ 'Unable to access the firmware image directory'
            _Reset_LEDs_
            return 1
        fi
    else
        cd "$FW_BIN_DIR"
    fi

    ##------------------------------------------##
    ## Modified by ExtremeFiretop [2024-Aug-11] ##
    ##------------------------------------------##
    if ! { "$isGNUtonFW" && "$offlineUpdateTrigger" ; }
    then
        if ! _ChangelogVerificationCheck_ "interactive"
        then
            "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
            _Reset_LEDs_
            return 1
        fi
    fi

    freeRAM_kb="$(_GetFreeRAM_KB_)"
    availableRAM_kb="$(_GetAvailableRAM_KB_)"
    if ! "$offlineUpdateTrigger"
    then requiredRAM_kb="$(_GetRequiredRAM_KB_ "URL=$release_link" 'phase#4')"
    else
        if "$isGNUtonFW"
        then requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_DL_FPATH" 'phase#4')"
        else requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_ZIP_FPATH" 'phase#4')"
        fi
    fi
    Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
    check_memory_and_prompt_reboot "$requiredRAM_kb" "$availableRAM_kb"

    ##------------------------------------------##
    ## Modified by ExtremeFiretop [2026-Dec-22] ##
    ##------------------------------------------##
    # Detect Pure and ROG firmware files #
    pure_file="$(ls -1 | grep -iE '.*[.](w|pkgtb)$' | grep -iE '[_-]nonrog[_-]')"
    rog_file="$(ls -1 | grep -iE '.*[.](w|pkgtb)$' | grep -iE '[_-]rog[_-]')"
    if [ -n "$pure_file" ]
    then
        if [ -z "$rog_file" ]
        then rog_file="$(ls -1 | grep -iE '.*[.](w|pkgtb)$' | grep -ivE '[_-]nonrog[_-]')" ; fi
    else
        pure_file="$(ls -1 | grep -iE '.*[.](w|pkgtb)$' | grep -ivE '[_-]rog[_-]')"
    fi

    # Check if a ROG build is present or Pure is explicitly marked #
    if [ -n "$rog_file" ] || printf '%s\n' "$pure_file" | grep -iqE '[_-]nonrog[_-]'
    then
        # Fetch the previous choice from the settings file
        previous_choice="$(Get_Custom_Setting "ROGBuild")"
        # Use the previous choice if it exists and valid, else prompt the user for their choice in interactive mode
        if [ "$previous_choice" = "ENABLED" ]
        then
            Say "ROG build selected for flashing"
            firmware_file="$rog_file"
        elif [ "$previous_choice" = "DISABLED" ]
        then
            Say "Pure build selected for flashing"
            firmware_file="$pure_file"
        elif [ "$inMenuMode" = true ]
        then
            printf "${REDct}Found ROG build: $rog_file.${NOct}\n"
            printf "${REDct}Would you like to use the ROG build?${NOct}\n"
            printf "Enter your choice (y/n): "
            read -r choice
            if [ "$choice" = "y" ] || [ "$choice" = "Y" ]
            then
                Say "ROG build selected for flashing"
                firmware_file="$rog_file"
                Update_Custom_Settings "ROGBuild" "ENABLED"
            else
                Say "Pure build selected for flashing"
                firmware_file="$pure_file"
                Update_Custom_Settings "ROGBuild" "DISABLED"
            fi
        else
            # Default to pure_file in non-interactive mode if no previous choice
            Say "Defaulting to Pure build for flashing"
            Update_Custom_Settings "ROGBuild" "DISABLED"
            firmware_file="$pure_file"
        fi
    else
        # No ROG build found, use the pure build
        Say "No ROG build found. Skipping."
        firmware_file="$pure_file"
    fi

    if [ ! -f "$firmware_file" ] || [ -L "$firmware_file" ]
    then
        Say "**ERROR**: Unable to identify the selected firmware image."
        "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
        _Reset_LEDs_
        return 1
    fi

    ##------------------------------------------##
    ## Modified by ExtremeFiretop [2024-Aug-11] ##
    ##------------------------------------------##
    if "$offlineUpdateTrigger"
    then
        if ! "$isGNUtonFW"
        then
            _CheckOfflineFirmwareSHA256_
            retCode="$?"
        elif [ -f "${FW_BIN_DIR}/${FW_FileName}.md5" ]
        then
            _CheckFirmwareMD5_
            retCode="$?"
        else
            retCode=0  # Skip if the MD5 file does NOT exist #
        fi
    else
        if "$isGNUtonFW"
        then
            _CheckFirmwareMD5_
            retCode="$?"
        else
            case "$firmware_file" in
                ''|*[!A-Za-z0-9_.-]*) retCode=1 ;;
                *)
                    firmware_file="$FW_BIN_DIR/$firmware_file"
                    _CheckOnlineFirmwareSHA256_
                    retCode="$?"
                    ;;
            esac
        fi
    fi
    if [ "$retCode" -ne 0 ]
    then
        "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
        _Reset_LEDs_
        return 1
    fi

    ##------------------------------------------##
    ## Modified by ExtremeFiretop [2025-Jun-30] ##
    ##------------------------------------------##
    freeRAM_kb="$(_GetFreeRAM_KB_)"
    availableRAM_kb="$(_GetAvailableRAM_KB_)"
    if ! "$offlineUpdateTrigger"
    then requiredRAM_kb="$(_GetRequiredRAM_KB_ "URL=$release_link" 'phase#5')"
    else
        if "$isGNUtonFW"
        then requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_DL_FPATH" 'phase#5')"
        else requiredRAM_kb="$(_GetRequiredRAM_KB_ "FPATH=$FW_ZIP_FPATH" 'phase#5')"
        fi
    fi
    Say "Required RAM: ${requiredRAM_kb} KB - RAM Free: ${freeRAM_kb} KB - RAM Available: ${availableRAM_kb} KB"
    check_memory_and_prompt_reboot "$requiredRAM_kb" "$availableRAM_kb"

    routerURL="$(_GetRouterURL_)"
    Say "Router Web URL is: ${routerURL}"
    cookieFile="/tmp/MerlinAU_FW_UpgradeCookie.txt"

    if "$isInteractive"
    then
        printf "${GRNct}**IMPORTANT**:${NOct}\nThe firmware flash is about to start.\n"
        printf "Press <Enter> to stop now, or type ${GRNct}Y${NOct} to continue.\n"
        printf "Once started, the flashing process CANNOT be interrupted.\n"
        if ! _WaitForYESorNO_ "Continue?"
        then
            Say "F/W Update was cancelled by user."
            _DoCleanUp_ 1 "$keepZIPfile" "$keepWfile"
            return 1
        fi
    fi

    # Restore any temporary TrendMicro NVRAM values before the flash path
    # can perform or trigger an NVRAM commit. Keep the RAM-heavy processes
    # stopped; the router reboot will restore their normal runtime state.
    _RestoreAsusTrendMicroNVRAMState_

    #-------------------------------------------------------------------#
    # NVRAM key guard set BEFORE restarting/logging into the WebGUI.
    # Primary routers running MerlinAU can query this NVRAM value and
    # avoid triggering 'start_webs_update' on AiMesh nodes mid-flash.
    # Do *NOT* commit this key here. Cleanup & startup explicitly clear
    # and commit its removal so a stale guard cannot survive reboot.
    #-------------------------------------------------------------------#
    nvram set "$nvramTempFWupdateKey"=1
    rm -f "$fwUploadResponseFile" "$fwUploadDiagFile"

    # Send last email notification before F/W flash #
    _SendEMailNotification_ START_FW_UPDATE_STATUS

    ## To handle stopping and restarting Diversion when needed ##
    local DIVER_VERSION  currentDIVER_version=""  requiredDIVER_version=""
    if [ -f /opt/bin/diversion ]
    then
        DIVER_VERSION="$(grep "^VERSION=" /opt/bin/diversion | awk -F'=' '{print $2}' | tr -d ' ')"

        # Adjust version format from 1.46 to 1.4.6 if needed #
        local DDOT_COUNT="$(echo "$DIVER_VERSION" | tr -cd '.' | wc -c)"
        if [ "$DDOT_COUNT" -eq 0 ]
        then
            # If there's no dot, it's a simple version like "1" (unlikely but let's handle it) #
            DIVER_VERSION="${DIVER_VERSION}.0.0"
        elif [ "$DDOT_COUNT" -eq 1 ]
        then
            # Check if there is only one character after the dot #
            if echo "$DIVER_VERSION" | grep -qE '^[0-9]+\.[0-9]{1}$'
            then
                # If the version is like 5.2, convert it to 5.2.0 #
                DIVER_VERSION="${DIVER_VERSION}.0"
            else
                # For versions like 5.26, insert a dot between the last two digits #
                DIVER_VERSION="$(echo "$DIVER_VERSION" | sed 's/\.\([0-9]\)\([0-9]\)/.\1.\2/')"
            fi
        fi

        # Convert version strings to numeric values #
        currentDIVER_version="$(_ScriptVersionStrToNum_ "$DIVER_VERSION")"
        requiredDIVER_version="$(_ScriptVersionStrToNum_ "5.2.0")"
    fi

    #------------------------------------------------------------#
    # Restart the WebGUI to make sure nobody else is logged in
    # so that the F/W Update can start *without* interruptions.
    #------------------------------------------------------------#
    "$isInteractive" && printf "\nRestarting web server... Please wait.\n"
    /sbin/service restart_httpd >/dev/null 2>&1 &
    sleep 3

    ##----------------------------------------##
    ## Modified by Martinski W. [2026-Jan-01] ##
    ##----------------------------------------##
    if curlStatus="$(_DoMainRouterLogin_ "$routerURL" "$credsENC" "$cookieFile")"
    then
        _UpdateLoginPswdCheckHelper_ SUCCESS

        # From this point forward MerlinAU begins deliberately stopping
        # services and removing scheduled jobs in preparation for the flash.
        # A terminating signal must reboot instead of simply exiting.
        fwUpdateSignalPhase="preflash"

        if [ -f /opt/bin/diversion ]
        then
            # Diversion unmount command also unloads entware services #
            Say "Stopping Diversion service..."
            if [ "$currentDIVER_version" -ge "$requiredDIVER_version" ]
            then
                /opt/bin/diversion temp_disable &
            else
                local AllowVPN="$(Get_Custom_Setting Allow_Updates_OverVPN)"
                if [ "$AllowVPN" = "DISABLED" ]
                then
                    /opt/bin/diversion unmount &
                fi
            fi
            sleep 5
        fi

        #-------------------------------------------------------
        # Stop toggling LEDs during the F/W flash to avoid
        # modifying NVRAM during the actual flash process.
        #-------------------------------------------------------
        _Reset_LEDs_

        ##----------------------------------------##
        ## Modified by Martinski W. [2024-Jul-24] ##
        ##----------------------------------------##
        # Remove SIGHUP to allow script to continue #
        trap '' HUP

        ##-------------------------------------##
        ## Added by Martinski W. [2024-Sep-15] ##
        ##-------------------------------------##
        # Remove cron jobs from 3rd-party Add-Ons #
        _RemoveCronJobsFromAddOns_

        # Stop Entware services WITHOUT exceptions BEFORE the F/W flash #
        if ! _EntwareServicesHandler_ stop -noskip
        then
            _MsgToSysLog_ "**ERROR**: Entware service shutdown failed before F/W flash." "$pLogERROR"
            _MsgToSysLog_ "*WARNING*: F/W update was cancelled. Router will be rebooted to restore stopped services."
            _DoCleanUp_ 1 "$keepZIPfile" "$keepWfile"
            _ReleaseLock_ ; sleep 2
            /sbin/service reboot
            return 1
        fi

        _Do_PostReboot_FWUpdate_Setup_

        # Avoid persistent logging from this point during the normal flash path. #
        # Failure diagnostics are written only if the router does not reboot. #
        sync ; sleep 2 ; echo 3 > /proc/sys/vm/drop_caches ; sleep 3

        ##-------------------------------------##
        ## Added by Martinski W. [2025-Nov-09] ##
        ##-------------------------------------##
        # Unmount the USB drives. If "busy" let's wait until "idle" state. #
        #------------------------------------------------------------------#
        if ! _Unmount_Eject_USB_Drives_
        then
            _MsgToSysLog_ "**ERROR**: Unable to safely unmount USB drive before F/W flash." "$pLogERROR"
            _MsgToSysLog_ "*WARNING*: F/W update was cancelled. Router will be rebooted to restore stopped services."
            _DoCleanUp_ 1 "$keepZIPfile" "$keepWfile"
            _ReleaseLock_ ; sleep 2
            /sbin/service reboot
            return 1
        fi

        #-------------------------------------------------------------------#
        # Double-check IF the existing Cookie is still valid. If it's not,
        # attempt to get a NEW login session Cookie by logging in again.
        # If this login fails now then we have to abort here and reboot.
        # Modified by ExtremeFiretop [2026-Sep-25]
        #-------------------------------------------------------------------#
        if ! nvramKeyPair="$(_GetNVRAM_FromWebUI_ "$routerURL" "$cookieFile" "$nvramTempFWupdateKey" "$$")"
        then
            rm -f "$cookieFile"

            #-----------------------------------------------------------------#
            # AiMesh nodes can reject Logout.asp before http_logout() runs,
            # leaving the primary router recorded as the WebUI session owner.
            # If any stale owner remains after our Cookie fails validation,
            # reset httpd locally to release that server-side session before
            # attempting to acquire a new login Cookie.
            #-----------------------------------------------------------------#
            curlStatus=""
            loginOwner="$(nvram get login_ip_str 2>/dev/null)"
            if [ -n "$loginOwner" ] && [ "$loginOwner" != "0.0.0.0" ]
            then
                _MsgToSysLog_ "*WARNING*: WebUI owner [$loginOwner] is holding the session. Restarting web server."
                /sbin/service restart_httpd >/dev/null 2>&1
                sleep 3
            fi

            if ! curlStatus="$(_DoMainRouterLogin_ "$routerURL" "$credsENC" "$cookieFile")"
            then
                rm -f "$cookieFile"
                _MsgToSysLog_ "**ERROR**: Router Login 2nd Attempt Failed [$curlStatus]." "$pLogERROR"
                _MsgToSysLog_ "*WARNING*: Router will be rebooted at this point."
                _SendEMailNotification_ FAILED_FW_UPDATE_STATUS
                _DoCleanUp_ 1 "$keepZIPfile" "$keepWfile"
                _ReleaseLock_ ; sleep 2
                /sbin/service reboot
                return 1
            fi
        fi

        echo
        Say "Flashing ${GRNct}${firmware_file}${NOct}...\n${REDct}Please wait for reboot in about 4 minutes or less.${NOct}"
        echo

        #----------------------------------------------------------------------------------#
        # **IMPORTANT NOTE**:
        # Once the upload starts, termination signals are deferred until the Curl child
        # has really exited so the firmware-update locks cannot be released underneath it.
        #----------------------------------------------------------------------------------#
        fwUpdateSignalPhase="upload"
        fwUploadPID=0
        fwUploadWatchdogPID=0

        nohup curl -sS -k "${routerURL}/upgrade.cgi" \
        --referer "${routerURL}/Advanced_FirmwareUpgrade_Content.asp" \
        --user-agent 'Mozilla/5.0 (X11; Linux x86_64; rv:109.0) Gecko/20100101 Firefox/115.0' \
        -H 'Accept-Language: en-US,en;q=0.5' \
        -H "Origin: ${routerURL}/" \
        -F 'current_page=Advanced_FirmwareUpgrade_Content.asp' \
        -F 'next_page=' \
        -F 'action_mode=' \
        -F 'action_script=' \
        -F 'action_wait=' \
        -F 'preferred_lang=EN' \
        -F "firmver=${dottedVersion}" \
        -F "file=@${firmware_file}" \
        --cookie "$cookieFile" \
        --write-out '\nMERLINAU_HTTP_CODE:%{http_code}\n' \
        > "$fwUploadResponseFile" 2>&1 &
        fwUploadPID=$!

        #----------------------------------------------------------#
        # In the rare case that the F/W Update gets "stuck" for
        # some reason & the "Curl" cmd never returns, we create
        # a background child process that sleeps for 3 minutes
        # and then kills the "Curl" process if it still exists.
        # Otherwise, this child process does nothing & returns.
        # NORMALLY the "Curl" command returns almost instantly
        # once the upload is complete.
        #----------------------------------------------------------#
        (
           sleep 180
           if [ "$fwUploadPID" -gt 0 ]
           then
               kill -EXIT "$fwUploadPID" 2>/dev/null || return
               kill -TERM "$fwUploadPID" 2>/dev/null
               sleep 5
               kill -EXIT "$fwUploadPID" 2>/dev/null && \
               kill -KILL "$fwUploadPID" 2>/dev/null
           fi
        ) &
        fwUploadWatchdogPID=$!

        # Preserve Curl's actual result without allowing a trapped signal to
        # make the parent stop waiting while the upload child is still alive. #
        _WaitForFirmwareUpload_ "$fwUploadPID"
        curlRC=$?

        # The upload child has been reaped, so its watchdog must not survive
        # long enough to act on a future process that reuses the same PID. #
        if [ "$fwUploadWatchdogPID" -gt 0 ] && \
           kill -0 "$fwUploadWatchdogPID" 2>/dev/null
        then
            kill -TERM "$fwUploadWatchdogPID" 2>/dev/null
            wait "$fwUploadWatchdogPID" 2>/dev/null
        fi
        fwUploadWatchdogPID=0
        fwUploadPID=0
        uploadHTTPcode="$(sed -n 's/^MERLINAU_HTTP_CODE://p' "$fwUploadResponseFile" 2>/dev/null | tail -n 1)"

        #----------------------------------------------------------#
        # Let's wait for 3 minutes here. If the router does not
        # reboot by itself after the process returns, 
        # preserve any diagnostics then reboot.
        # A successful flash reboots before this step.
        #----------------------------------------------------------#
        _WaitForFirmwareRebootWindow_ 180

        {
            echo "MerlinAU v$SCRIPT_VERSION firmware upload diagnostics"
            echo "Timestamp: $(date '+%Y-%m-%d %H:%M:%S %Z')"
            echo "Router: $MODEL_ID"
            echo "Firmware image: $firmware_file"
            echo "Curl exit code: $curlRC"
            echo "HTTP status: ${uploadHTTPcode:-UNKNOWN}"
            echo "------------------------------------------------------------"
            [ -s "$fwUploadResponseFile" ] && cat "$fwUploadResponseFile"
        } > "$fwUploadDiagFile"
        chmod 600 "$fwUploadDiagFile"

        _MsgToSysLog_ "F/W upload did not cause the router to reboot within 180 seconds. Curl exit code [$curlRC], HTTP status [${uploadHTTPcode:-UNKNOWN}]."
        _MsgToSysLog_ "F/W upload diagnostics saved to [$fwUploadDiagFile]."

        _ReleaseLock_
        /sbin/service reboot
    else
         _UpdateLoginPswdCheckHelper_ FAILURE
        Say "${REDct}**ERROR**${NOct}: Router Login failed [$curlStatus]."
        if "$inMenuMode" || "$isInteractive"
        then
            printf "\n${routerLoginFailureMsg}\n\n"
            _WaitForEnterKey_
        fi
        rm -f "$cookieFile"
        _SendEMailNotification_ FAILED_FW_UPDATE_STATUS
        _DoCleanUp_ 1 "$keepZIPfile" "$keepWfile"
        _EntwareServicesHandler_ start

        if [ -f /opt/bin/diversion ]
        then
            Say "Restarting Diversion service..."
            if [ "$currentDIVER_version" -ge "$requiredDIVER_version" ]
            then
                /opt/bin/diversion enable &
            else
                AllowVPN="$(Get_Custom_Setting Allow_Updates_OverVPN)"
                if [ "$AllowVPN" = "DISABLED" ]
                then
                    Say "Unable to Restart Diversion. Please reboot to restart Entware services."
                fi
            fi
            sleep 5
        fi
    fi

    "$inMenuMode" && _WaitForEnterKey_ "$theMenuReturnPromptMsg"
}

##-------------------------------------##
## Added by Martinski W. [2026-Oct-11] ##
##-------------------------------------##
_CheckInternetConnectionWithPings_()
{
   local pingTarget  pingStatus
   local pingWaitSecs=10  pingTestCount=5
   local pingAttemptNUM=0  pingAttemptMAX=8
   local pingTargetList="8.8.8.8  9.9.9.9  1.1.1.1"   pingTestOK=false
   local pingStatsRegEx="[0-9]+ packets transmitted, [0-9]+ packets received, [0-9]+[%] packet loss"

   while true
   do
       for pingTarget in $pingTargetList
       do
           pingStatus="$(ping -c "$pingTestCount" -w "$pingWaitSecs" "$pingTarget" 2>/dev/null | grep -E "$pingStatsRegEx")"
           if echo "$pingStatus" | grep -q ", 0% packet loss"
           then
               pingTestOK=true
               Say "Successful ping tests to $pingTarget target."
               break
           fi
           pingAttemptNUM="$((pingAttemptNUM + 1))"
           Say "Ping tests to $pingTarget target failed."
           sleep 5
       done

       if "$pingTestOK" || [ "$pingAttemptNUM" -ge "$pingAttemptMAX" ]
       then break
       fi
       sleep 10
   done

   if "$pingTestOK"
   then
       return 0
   else
       Say "**ALERT**: All ping tests failed to reach targets."
       return 1
   fi
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Oct-13] ##
##---------------------------------------##
_CheckDNSResolutionForHost_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi

   local dnsHost="$1"
   local dnsWaitSecs=5  dnsAttemptNUM=0  dnsAttemptMAX=12

   # Literal IPv4/IPv6 addresses do not require DNS resolution. #
   if echo "$dnsHost" | grep -qE '^([0-9]{1,3}[.]){3}[0-9]{1,3}$|^[0-9A-Fa-f:]+$'
   then return 0
   fi

   while [ "$dnsAttemptNUM" -lt "$dnsAttemptMAX" ]
   do
       if nslookup "$dnsHost" >/dev/null 2>&1
       then
           if [ "${2:-}" != "quiet" ] || [ "$dnsAttemptNUM" -gt 0 ]
           then Say "DNS resolution for $dnsHost succeeded." ; fi
           return 0
       fi

       dnsAttemptNUM="$((dnsAttemptNUM + 1))"
       Say "DNS resolution for $dnsHost failed [Attempt: $dnsAttemptNUM/$dnsAttemptMAX]."
       [ "$dnsAttemptNUM" -lt "$dnsAttemptMAX" ] && sleep "$dnsWaitSecs"
   done

   Say "${YLWct}**WARNING**${NOct}: DNS resolution for $dnsHost is not ready."
   return 1
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Oct-13] ##
##------------------------------------------##
_PostUpdateEmailNotification_()
{
   # Startup may have discarded a disabled or incomplete notification. #
   if [ ! -s "$saveEMailInfoMsg" ]
   then
       return 1
   fi

   if [ "$(Get_Custom_Setting CheckChangeLog)" = "ENABLED" ]
   then
      Update_Custom_Settings "FW_New_Update_Changelog_Approval" "TBD"
   fi

   local theWaitDelaySecs=10
   local maxWaitDelaySecs=600  #10 minutes#
   local curWaitDelaySecs=0  sleepWaitSecs
   local logMsg="Post-Reboot Update Email Notification Wait Timeout"

   #---------------------------------------------------------------------#
   # The top-level command dispatcher acquires cliOptsLock before calling
   # this function. Do not hold that global options lock while waiting up
   # to 10 minutes for the router/network to finish booting.
   #---------------------------------------------------------------------#
   _ReleaseLock_ cliOptsLock

   Say "START of ${logMsg}."

   #--------------------------------------------------------------
   # Wait until all services are started, including WAN & NTP
   # so the system clock is updated/synced with correct time.
   #--------------------------------------------------------------
   while [ "$curWaitDelaySecs" -lt "$maxWaitDelaySecs" ]
   do
      if [ "$(nvram get ntp_ready)" -eq 1 ] && \
         [ "$(nvram get start_service_ready)" -eq 1 ] && \
         [ "$(nvram get success_start_service)" -eq 1 ]
      then break ; fi

      if [ "$curWaitDelaySecs" -gt 0 ] && \
         [ "$((curWaitDelaySecs % 30))" -eq 0 ]
      then Say "$logMsg [$curWaitDelaySecs secs.]..." ; fi

      sleep "$theWaitDelaySecs"
      curWaitDelaySecs="$((curWaitDelaySecs + theWaitDelaySecs))"
   done

   if [ "$curWaitDelaySecs" -lt "$maxWaitDelaySecs" ]
   then Say "$logMsg [$curWaitDelaySecs sec.] succeeded."
   else Say "$logMsg [$maxWaitDelaySecs sec.] expired."
   fi

   Say "END of $logMsg [$curWaitDelaySecs sec.]"

   #-----------------------------------------------------------#
   # Let's wait a bit and then proceed to check the internet
   # connection with ping tests before sending the email.
   # This is an attempt to give the router enough time to
   # initialize and establish a valid internet connection.
   #-----------------------------------------------------------#
   if "$inMainRouterMode"
   then sleepWaitSecs=30
   else sleepWaitSecs=60   #Allow AiMesh Nodes more time#
   fi
   sleep "$sleepWaitSecs"

   Say "Checking internet connection before attempting to send email..."
   _CheckInternetConnectionWithPings_

   # Load the active profile before checking its SMTP hostname. #
   if ! _LoadEMailConfig_ 1
   then
       Say "${YLWct}**WARNING**${NOct}: Email configuration is not ready. Post-update email state was preserved for retry."
       return 1
   fi

   if ! _CheckDNSResolutionForHost_ "$SMTP"
   then
       Say "${YLWct}**WARNING**${NOct}: SMTP DNS is not ready. Post-update email state was preserved for retry."
       return 1
   fi

   # Reacquire the short-lived options lock only when MerlinAU is ready
   # to perform the state-changing notification/cleanup work.
   if ! _AcquireLock_ cliOptsLock
   then
       Say "${YLWct}**WARNING**${NOct}: Unable to reacquire cliOptsLock. Post-update email state was preserved for retry."
       return 1
   fi

   # Another sender may have finished while this one waited for the network. #
   if [ ! -s "$saveEMailInfoMsg" ]
   then
       return 1
   fi

   if _SendEMailNotification_ POST_REBOOT_FW_UPDATE_STATUS
   then
       _DelPostUpdateEmailNotifyScriptHook_
       rm -f "$saveEMailInfoMsg"
       return 0
   fi

   Say "${YLWct}**WARNING**${NOct}: Post-update email delivery failed. Post-update email state was preserved for retry."
   return 1
}

##----------------------------------------##
## Modified by Martinski W. [2024-Jan-05] ##
##----------------------------------------##
_PostRebootRunNow_()
{
   _DelPostRebootRunScriptHook_

   local theWaitDelaySecs=10
   local maxWaitDelaySecs=600  #10 minutes#
   local curWaitDelaySecs=0
   local logMsg="Post-Reboot F/W Update Run Wait Timeout"

   #---------------------------------------------------------------------#
   # The top-level command dispatcher acquires cliOptsLock before calling
   # this function. Release it during the potentially long readiness wait
   # so normal startup/other MerlinAU option handling is not blocked.
   #---------------------------------------------------------------------#
   _ReleaseLock_ cliOptsLock

   Say "START of ${logMsg}."

   #--------------------------------------------------------------
   # Wait until all services are started, including WAN & NTP
   # so the system clock is updated/synced with correct time.
   # Wait for "F/W ZIP BASE" directory to be mounted as well.
   #--------------------------------------------------------------
   while [ "$curWaitDelaySecs" -lt "$maxWaitDelaySecs" ]
   do
      if [ -d "$FW_ZIP_BASE_DIR" ] && \
         [ "$(nvram get ntp_ready)" -eq 1 ] && \
         [ "$(nvram get start_service_ready)" -eq 1 ] && \
         [ "$(nvram get success_start_service)" -eq 1 ]
      then break ; fi

      if [ "$curWaitDelaySecs" -gt 0 ] && \
         [ "$((curWaitDelaySecs % 30))" -eq 0 ]
      then Say "$logMsg [$curWaitDelaySecs secs.]..." ; fi

      sleep "$theWaitDelaySecs"
      curWaitDelaySecs="$((curWaitDelaySecs + theWaitDelaySecs))"
   done

   if [ "$curWaitDelaySecs" -lt "$maxWaitDelaySecs" ]
   then Say "$logMsg [$curWaitDelaySecs sec.] succeeded."
   else Say "$logMsg [$maxWaitDelaySecs sec.] expired."
   fi

   Say "END of $logMsg [$curWaitDelaySecs sec.]"
   sleep 30  ## Let's wait a bit & proceed ##

   if ! _AcquireLock_ cliOptsLock
   then
       Say "${REDct}**ERROR**${NOct}: Unable to reacquire cliOptsLock for post-reboot F/W Update run."
       return 1
   fi

   if _AcquireLock_ cliFileLock && \
      _AcquireMutexFLock_
   then
       _RunFirmwareUpdateNow_
       _RestoreLowMemoryState_
       _ReleaseLock_ cliFileLock
       _ReleaseMutexFLock_
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-17] ##
##----------------------------------------##
_DelFWAutoUpdateHook_()
{
   local hookScriptFile

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ] ; then return 1 ; fi

   if grep -qE "$CRON_SCRIPT_JOB" "$hookScriptFile"
   then
       sed -i -e '/\/'"$ScriptFileName"' addCronJob & /d' "$hookScriptFile"
       if [ $? -eq 0 ]
       then
           Say "F/W Update cron job hook was deleted successfully from '$hookScriptFile' script."
       fi
   else
       DoPrintf "F/W Update cron job hook does not exist in '$hookScriptFile' script.\n"
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Aug-24] ##
##------------------------------------------##
_AddFWAutoUpdateHook_()
{
   local hookScriptFile  jobHookAdded=false

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ]
   then
      jobHookAdded=true
      {
        echo "#!/bin/sh"
        echo "# $hookScriptFName"
        echo "#"
        echo "$CRON_SCRIPT_HOOK"
      } > "$hookScriptFile"
   #
   elif ! grep -qE "$CRON_SCRIPT_JOB" "$hookScriptFile"
   then
      jobHookAdded=true
      echo "$CRON_SCRIPT_HOOK" >> "$hookScriptFile"
   fi
   chmod 0755 "$hookScriptFile"

   if "$jobHookAdded"
   then Say "Cron job hook was added successfully to '$hookScriptFile' script."
   else DoPrintf "Cron job hook already exists in '$hookScriptFile' script.\n"
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Aug-24] ##
##------------------------------------------##
_AddScriptAutoUpdateHook_()
{
   local hookScriptFile  jobHookAdded=false

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ]
   then
      jobHookAdded=true
      {
        echo "#!/bin/sh"
        echo "# $hookScriptFName"
        echo "#"
        echo "$DAILY_SCRIPT_UPDATE_CHECK_HOOK"
      } > "$hookScriptFile"
   #
   elif ! grep -qE "$DAILY_SCRIPT_UPDATE_CHECK_JOB" "$hookScriptFile"
   then
      jobHookAdded=true
      echo "$DAILY_SCRIPT_UPDATE_CHECK_HOOK" >> "$hookScriptFile"
   fi
   chmod 0755 "$hookScriptFile"

   if "$jobHookAdded"
   then Say "Cron job hook was added successfully to '$hookScriptFile' script."
   else DoPrintf "Cron job hook already exists in '$hookScriptFile' script.\n"
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2024-Nov-18] ##
##------------------------------------------##
_DelScriptAutoUpdateHook_()
{
   local hookScriptFile

   hookScriptFile="$hookScriptFPath"
   if [ ! -f "$hookScriptFile" ] ; then return 1 ; fi

   if grep -qE "$DAILY_SCRIPT_UPDATE_CHECK_JOB" "$hookScriptFile"
   then
       sed -i -e '/\/'"$ScriptFileName"' scriptAUCronJob & /d' "$hookScriptFile"
       if [ $? -eq 0 ]
       then
           Say "ScriptAU cron job hook was deleted successfully from '$hookScriptFile' script."
       fi
   else
       DoPrintf "ScriptAU cron job hook does not exist in '$hookScriptFile' script.\n"
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-11] ##
##----------------------------------------##
_CheckForMinimumRequirements_()
{
   local requirementsCheckOK=true

   if [ "$(uname -o)" != "ASUSWRT-Merlin" ]
   then
       requirementsCheckOK=false
       Say "\n${CRITct}*WARNING*${NOct}: The current firmware installed is NOT ASUSWRT-Merlin.\n"
   fi

   if ! nvram get rc_support | grep -qwoF "am_addons"
   then
       requirementsCheckOK=false
       Say "\n${CRITct}*WARNING*${NOct}: The current firmware installed does NOT support add-ons.\n"
   fi

   if ! _CheckForMinimumModelSupport_
   then
       requirementsCheckOK=false
       Say "\n${CRITct}*WARNING*${NOct}: The current router model ${REDct}${FW_RouterModelID}${NOct} is NOT supported by this script.\n"
   fi

   if ! _CheckForMinimumVersionSupport_
   then
       requirementsCheckOK=false
       Say "\n${CRITct}*WARNING*${NOct}: The current firmware version is below the minimum supported by this script."
       printf "\nCurrent F/W version found: ${REDct}${FW_InstalledVersion}${NOct}"
       printf "\nMinimum version supported: ${GRNct}${MinSupportedFirmwareVers}${NOct}\n"
   fi

   jffsScriptOK="$(nvram get jffs2_scripts)"
   if [ -n "$jffsScriptOK" ] && [ "$jffsScriptOK" -ne 1 ] && "$requirementsCheckOK"
   then
       nvram set jffs2_scripts=1
       nvram commit
       mkdir -p "$SCRIPTS_PATH"
       chmod 755 "$SCRIPTS_PATH"
       Say "\nThe NVRAM Custom JFFS Scripts option was ${GRNct}ENABLED${NOct}.\n"
   fi

   "$requirementsCheckOK" && return 0

   return 1
}

##-------------------------------------##
## Added by Martinski W. [2025-Jan-15] ##
##-------------------------------------##
_DoStartupInit_()
{
   Say "$SCRIPT_NAME $SCRIPT_VERSION starting up"

   # A successful firmware flash reboots before _DoCleanUp_ can run.
   # Any update guard still present during services-start is therefore
   # stale and must be removed persistently before normal operation resumes.
   _ClearFWUpdateGuard_

   _CreateDirPaths_
   _InitCustomDefaultsConfig_
   _InitCustomUserSettings_
   _CreateSymLinks_
   _InitHelperJSFile_
   _Check_PostReboot_FWUpdate_Setup_
   _SetVersionSharedSettings_ local "$SCRIPT_VERSION"

   _AutoStartupHook_ create 2>/dev/null
   if "$mountWebGUI_OK"
   then
       _Mount_WebUI_
       _AutoServiceEvent_ create 2>/dev/null
   fi
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-07] ##
##----------------------------------------##
_DoInstallation_()
{
   local webguiOK=true

   if ! _AcquireLock_ cliFileLock ; then return 1 ; fi

   _CreateDirPaths_
   _InitCustomDefaultsConfig_
   _InitCustomUserSettings_
   _CreateSymLinks_
   _InitHelperJSFile_
   _SetVersionSharedSettings_ local "$SCRIPT_VERSION"
   _SetVersionSharedSettings_ server "$SCRIPT_VERSION"
   if ! _DownloadScriptFiles_ install "${1:-}"
   then
       Say "${REDct}**ERROR**${NOct}: Unable to download all required $SCRIPT_NAME installation files."
       Say "Installation aborted."
       _DoExit_ 1
   fi
   _CheckAndSetBackupOption_
   _SetDefaultBuildType_

   _AutoStartupHook_ create 2>/dev/null
   if "$mountWebGUI_OK"
   then
       ! _Mount_WebUI_ && webguiOK=false
       _AutoServiceEvent_ create 2>/dev/null
   fi
   ! "$webguiOK" && _DoExit_ 1

   _ReleaseLock_ cliFileLock
   _ReleaseLock_ cliOptsLock

   if ! _AcquireLock_ cliMenuLock
   then Say "Exiting..." ; exit 1 ; fi
   _ConfirmCronJobForFWAutoUpdates_
   _MainMenu_
}

##----------------------------------------##
## Modified by Martinski W. [2025-Aug-13] ##
##----------------------------------------##
_DoUnInstallation_()
{
   "$isInteractive" && \
   printf "\n${BOLDct}Are you sure you want to uninstall $ScriptFileName now${NOct}"
   ! _WaitForYESorNO_ && return 0

   if ! _AcquireLock_ cliFileLock ; then return 1 ; fi

   local savedCFGPath="${SCRIPTS_PATH}/${SCRIPT_NAME}_CFG.SAVED.TXT"

   if [ -f "$CONFIG_FILE" ]
   then
       printf "\n${BOLDct}Do you want to keep/save the $SCRIPT_NAME configuration file${NOct}"
       if _WaitForYESorNO_ "$("$keepConfigFile" && echo YES || echo NO)"
       then
           keepConfigFile=true
           mv -f "$CONFIG_FILE" "$savedCFGPath"
       fi
   fi

   _DelFWAutoUpdateHook_
   _DelFWAutoUpdateCronJob_
   _DelScriptAutoUpdateHook_
   _DelScriptAutoUpdateCronJob_
   _DelPostRebootRunScriptHook_
   _DelPostUpdateEmailNotifyScriptHook_
   _SetVersionSharedSettings_ delete

   _AutoStartupHook_ delete 2>/dev/null
   if "$mountWebGUI_OK"
   then
       _Unmount_WebUI_
       _AutoServiceEvent_ delete 2>/dev/null 
   fi

   "$isGNUtonFW" && umount "$FW_UpdateCheckScript" 2>/dev/null

   if rm -fr "${SETTINGS_DIR:?}" && \
      rm -fr "${SCRIPT_WEB_DIR:?}" && \
      rm -fr "${FW_BIN_BASE_DIR:?}/$ScriptDirNameD" && \
      rm -fr "${FW_LOG_BASE_DIR:?}/$ScriptDirNameD" && \
      rm -fr "${FW_ZIP_BASE_DIR:?}/$ScriptDirNameD" && \
      rm -f "$ScriptFilePath"
   then
       Say "${GRNct}Successfully Uninstalled.${NOct}"
   else
       Say "${CRITct}**ERROR**: Uninstallation failed.${NOct}"
   fi

   if "$keepConfigFile"
   then
       if mkdir -p "$SETTINGS_DIR"
       then
           chmod 755 "$SETTINGS_DIR"
           mv -f "$savedCFGPath" "$CONFIG_FILE"
       fi
   fi
   _DoExit_ 0
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_EMailPrompt_()
{
   local label="$1"  current="$2"  example="$3"  explanation="$4"
   local fieldType="${5:-text}"  answer

   # Send the prompts to stderr so the caller captures only the answer. #
   {
       printf '\n%s\n' "$explanation"

       if [ "$fieldType" = router ]
       then
           printf 'Use 2-16 letters or digits. You can use - or _ between them.\n'
           printf 'Leave unset to use the router model (%s).\n' "$MODEL_ID"
       fi

       printf "Example: ${GRNct}%s${NOct}\n" "$example"

       # The password editor handles masking, Tab and Esc. #
       if [ "$fieldType" = password ]
       then
           printf "[${MGNTct}<TAB>${NOct} key to show/hide, "
           printf "${MGNTct}<ESC>${NOct} key to exit to Email Settings]"

           if [ -n "$emailCredsENC" ]
           then
               printf ' [<Enter> to keep]'
           fi
           printf '\n\n'

           _GetPasswordInput_ "${BOLDct}${label}${NOct}" smtp
           return $?
       fi

       # Only the optional router name can be cleared. #
       printf "[${GRNct}e${NOct}=Exit to Email Settings]"

       if [ -n "$current" ]
       then
           printf ' [<Enter> to keep]'

           if [ "$fieldType" = router ]
           then
               printf " [${GRNct}C${NOct}=Clear]"
           fi
       fi

       printf "\n${BOLDct}%s${NOct}" "$label"

       if [ -n "$current" ]
       then
           printf " [${GRNct}%s${NOct}]" "$current"
       fi
       printf ':  '
   } >&2

   # Return 2 on cancellation so the menu can skip the save prompt. #
   if ! IFS= read -r answer
   then
       return 2
   fi

   case "$answer" in
       e|E|exit|Exit)
           return 2
           ;;
       c|C)
           if [ "$fieldType" = router ]
           then
               return 0
           fi
           ;;
       *[[:cntrl:]]*)
           return 1
           ;;
   esac

   # Keep the displayed value when the user presses Enter. #
   printf '%s' "${answer:-$current}"
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_EditEMailProfile_()
(
   local password  profile
   local previousAccount=""  previousProtocol=""  defaultPort=587

   # Work in a subshell so cancellation discards the pending changes. #
   if [ "$1" = 4 ]
   then
       ## Import amtm Email Settings ##
       if "$hasNativeEMail"
       then
           printf "\n${YLWct}This will replace your MerlinAU SMTP profile.${NOct}\n"
       fi

       if ! _LoadEMailConfig_ 1 import
       then
           printf "${REDct}Cannot load the amtm profile.${NOct} "
           printf "Use option ${GRNct}1${NOct} for manual setup.\n"
           exit 1
       fi

       printf "Copy ${GRNct}amtm${NOct} settings and password into MerlinAU.\n"
       printf 'MerlinAU keeps its own CC, format and notification preferences.\n'

       if [ -n "$SSL_FLAG" ]
       then
           printf "${YLWct}The amtm SSL override will not be copied.${NOct}\n"
       fi

       FROM_NAME="${FROM_NAME:-$ScriptFNameTag}"

   elif [ "$1" = 1 ]
   then
       ## Configure MerlinAU Email Settings ##
       if [ "$emailConfigSource" = native ]
       then
           # Remember which account owns the saved password. #
           previousAccount="$PROTOCOL://$SMTP:$PORT:$USERNAME"
           previousProtocol="$PROTOCOL"
       else
           # Start with the manual defaults, never the active amtm account. #
           _LoadEMailConfig_ 0 new
       fi

       # An input error returns 1. A cancellation returns 2 to the menu. #
       SMTP="$(_EMailPrompt_ 'SMTP hostname' "$SMTP" 'smtp.gmail.com' \
           'Enter the outgoing mail server without a port or protocol.')" || exit $?

       PROTOCOL="$(_EMailPrompt_ 'SMTP protocol' "$PROTOCOL" 'smtp' \
           'Use smtp for STARTTLS or smtps for implicit TLS.')" || exit $?

       # Keep the saved port unless the protocol changes. #
       if [ "$PROTOCOL" = smtps ]
       then
           defaultPort=465
       elif [ "$PROTOCOL" != smtp ] && [ "$PROTOCOL" != "$previousProtocol" ]
       then
           printf "${REDct}Invalid SMTP protocol.${NOct}\n"
           exit 1
       fi

       if [ "$PROTOCOL" != "$previousProtocol" ]
       then
           PORT="$defaultPort"
       fi

       PORT="$(_EMailPrompt_ 'SMTP port' "$PORT" "$defaultPort" \
           "Enter the port your provider lists for $PROTOCOL.")" || exit $?

       USERNAME="$(_EMailPrompt_ 'SMTP username' "$USERNAME" 'alex@gmail.com' \
           'Enter the account login, usually your full email address.')" || exit $?

       ## Sender and recipient details ##
       FROM_ADDRESS="$(_EMailPrompt_ 'Sender address' "$FROM_ADDRESS" \
           'alex@gmail.com' \
           'Use an address this account can send mail from.')" || exit $?

       FROM_NAME="$(_EMailPrompt_ 'Sender name' "$FROM_NAME" 'Home Router' \
           'This name appears beside the sender address in your inbox.')" || exit $?

       TO_ADDRESS="$(_EMailPrompt_ 'Recipient address' "$TO_ADDRESS" \
           'sam@example.com' \
           'Choose where to send alerts. You can use your own address.')" || exit $?

       TO_NAME="$(_EMailPrompt_ 'Recipient name' "$TO_NAME" 'Sam Lee' \
           'The To field shows this name. It defaults to the address.')" || exit $?

       FRIENDLY_ROUTER_NAME="$(_EMailPrompt_ 'Router name' "$FRIENDLY_ROUTER_NAME" \
           'Home-Office' 'This optional name identifies the router in email alerts.' \
           router)" || exit $?
   else
       exit 1
   fi

   ## Validate the Imported or Manually Entered Settings ##
   # The colon separates the username from the password. #
   case "$USERNAME" in
       ''|*:*|*[[:cntrl:]]*)
           printf "${REDct}Invalid SMTP username.${NOct}\n"
           exit 1
           ;;
   esac

   if ! _ValidNativeEMail_
   then
       printf "${REDct}Invalid SMTP server, port, name or address.${NOct}\n"
       exit 1
   fi

   ## SMTP Password Entry ##
   if [ "$1" = 1 ]
   then
       local thePWSDstring=""  newPSWDstring=""

       # Preload only if the host, protocol, port and username are unchanged. #
       if [ "$PROTOCOL://$SMTP:$PORT:$USERNAME" != "$previousAccount" ]
       then
           emailCredsENC=""
       elif [ -n "$emailCredsENC" ]
       then
           if ! thePWSDstring="$(_GetEMailPassword_)"
           then
               exit 1
           fi
       fi

       # Restore terminal echo if the user cancels or the read is interrupted. #
       trap 'exit 1' HUP INT TERM
       trap '_IgnoreKeypresses_ OFF ; echo' EXIT

       if ! _IgnoreKeypresses_ ON
       then
           exit 1
       fi

       _EMailPrompt_ 'SMTP password' '' 'abcdefghijklmnop' \
           'Enter the account password or the required app password.' \
           password || exit $?
       trap - EXIT HUP INT TERM

       # An empty entry keeps the saved credentials for the same account. #
       if [ -n "$thePWSDstring" ]
       then
           if ! emailCredsENC="$(_EncodeCredentials_ "$USERNAME" "$thePWSDstring")"
           then
               exit 1
           fi
       fi
       unset thePWSDstring newPSWDstring

       if [ -z "$emailCredsENC" ]
       then
           printf "${REDct}SMTP password required.${NOct}\n"
           exit 1
       fi
   fi

   ## Review the Email Settings ##
   printf "\n${SEPstr}\n"
   printf "Server: ${GRNct}%s://%s:%s${NOct}\n" "$PROTOCOL" "$SMTP" "$PORT"
   printf "From:   ${GRNct}%s${NOct} <%s>\n" "$FROM_NAME" "$FROM_ADDRESS"

   if [ -z "$TO_NAME" ] || [ "$TO_NAME" = "$TO_ADDRESS" ]
   then
       printf "To:     ${GRNct}%s${NOct}\n" "$TO_ADDRESS"
   else
       printf "To:     ${GRNct}%s${NOct} <%s>\n" "$TO_NAME" "$TO_ADDRESS"
   fi

   printf "Router: ${GRNct}%s${NOct}\n" "${FRIENDLY_ROUTER_NAME:-$MODEL_ID}"
   printf "${SEPstr}\n"

   if ! _WaitForYESorNO_ 'Save and use this MerlinAU SMTP profile?'
   then
       exit 2
   fi

   # Read the amtm password only after the user confirms the import. #
   if [ "$1" = 4 ]
   then
       if ! password="$(_GetEMailPassword_ 2>/dev/null)"
       then
           printf "${REDct}Unable to read the amtm password.${NOct}\n"
           exit 1
       fi

       case "$password" in
           ''|*[[:cntrl:]]*)
               exit 1
               ;;
       esac

       if ! emailCredsENC="$(_EncodeCredentials_ "$USERNAME" "$password")"
       then
           exit 1
       fi
       unset password
   fi

   ## Save the Complete Profile in One Settings Update ##
   # Omit the router name when the model is used as the default. #
   profile="$(printf '%s\n' \
       "email_smtp_host $SMTP" \
       "email_smtp_port $PORT" \
       "email_smtp_protocol $PROTOCOL" \
       "email_smtp_from $FROM_ADDRESS" \
       "email_smtp_from_name \"$FROM_NAME\"" \
       "email_smtp_to $TO_ADDRESS" \
       "email_smtp_to_name \"$TO_NAME\"" \
       "email_credentials_base64 $emailCredsENC" \
       ${FRIENDLY_ROUTER_NAME:+"email_smtp_router $FRIENDLY_ROUTER_NAME"})"

   Update_Custom_Settings email_smtp_profile "$profile"
)

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_ShowEMailSource_()
{
   local sourceLabel=unavailable  sourceColor="$REDct"

   # Identify a damaged native profile in the menu so it can be repaired. #
   if "$isEMailConfigReady"
   then
       sourceLabel="$emailConfigSource"
       sourceColor="$GRNct"
   elif [ "${1:-}" != result ] && "$hasNativeEMail"
   then
       sourceLabel="invalid native profile"
   fi

   # Use the full source label on the results screen. #
   if [ "${1:-}" = result ]
   then
       printf "\nEmail source: ${sourceColor}%s${NOct}\n" "$sourceLabel"
   else
       printf "${padStr}[Current Source: ${sourceColor}%s${NOct}]\n" "$sourceLabel"
   fi
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Dec-26] ##
##---------------------------------------##
_EMailProfileMenu_()
{
   local choice  availableOptions
   local showResult=false

   if ! "$isInteractive"
   then
       return 1
   fi

   while true
   do
       # A save, import or removal may have changed the active profile. #
       _RefreshEMailConfig_

       if "$showResult"
       then
           _ShowEMailSource_ result
           _WaitForEnterKey_ "$emailMenuReturnPromptStr"
           showResult=false
       fi

       # Record the available choices as the menu is displayed. #
       availableOptions="1 3"

       ## Email Settings Menu ##
       clear
       _ShowLogo_
       printf "===================== Email Settings =====================\n"
       printf '%s\n\n' "$SEPstr"
       _ShowEMailSource_

       printf "\n  ${GRNct}1${NOct}.  Configure MerlinAU Email Settings\n"

       if "$isEMailConfigReady"
       then
           availableOptions="$availableOptions 2"
           printf "  ${GRNct}2${NOct}.  Send a Test Email\n"
       fi

       printf "  ${GRNct}3${NOct}.  Common SMTP Server Settings\n"

       if [ -s "$amtmMailConfFile" ] && [ -s "$amtmMailPswdFile" ]
       then
           availableOptions="$availableOptions 4"
           printf "  ${GRNct}4${NOct}.  Import amtm Email Settings\n"
       fi

       if "$hasNativeEMail"
       then
           availableOptions="$availableOptions 5"
           printf "  ${GRNct}5${NOct}.  Remove MerlinAU Email Profile\n"
       fi

       if "$isEMailConfigReady" && [ "$sendEMailNotificationsFlag" = ENABLED ]
       then
           availableOptions="$availableOptions ef se"

           # Format Types: "HTML" or "Plain Text" #
           printf "\n ${GRNct}ef${NOct}.  Set Email Format Type"
           printf "\n${padStr}[Current Format: ${GRNct}%s${NOct}]\n" \
               "$sendEMailFormaType"

           # Secondary Email Address Setup for "CC" option #
           printf "\n ${GRNct}se${NOct}.  Set Email Notifications Secondary Address"

           if [ -n "$CC_NAME" ] && [ -n "$CC_ADDRESS" ]
           then
               printf "\n${padStr}[Current Name/Alias: ${GRNct}%s${NOct}]" "$CC_NAME"
               printf "\n${padStr}[Current 2nd Address: ${GRNct}%s${NOct}]\n" \
                   "$CC_ADDRESS"
           else
               echo
           fi
       fi

       printf "\n  ${GRNct}e${NOct}.  Exit to Advanced Options Menu\n"
       printf '%s\nEnter selection:  ' "$SEPstr"

       if ! read -r choice
       then
           return 0
       fi

       case "$choice" in
           ''|e|E|exit|Exit) return 0 ;;
       esac

       # Hidden options must also be rejected at the keyboard. #
       case " $availableOptions " in
           *" $choice "*) ;;
           *) choice=invalid ;;
       esac

       ## Process the Selected Email Option ##
       case "$choice" in
           1|4)
               # Configure and import share the same save confirmation. #
               if _EditEMailProfile_ "$choice"
               then
                   printf "\n${GRNct}Email settings saved.${NOct} "
                   printf "Use ${GRNct}em${NOct} to toggle notifications.\n"
               elif [ "$?" -eq 2 ]
               then
                   # A canceled edit returns directly to Email Settings. #
                   continue
               else
                   printf "\n${YLWct}Email settings unchanged.${NOct}\n"
               fi
               ;;

           2)
               _SendEMailNotification_ FW_UPDATE_TEST_EMAIL -manual
               ;;

           3)
               # Common SMTP server settings #
               printf "\n${BOLDct}%-13s %-24s %s${NOct}\n" \
                   'Provider' 'Server' 'Port / protocol'
               printf "%-13s ${GRNct}%-24s${NOct} %s\n" \
                   'Gmail'       smtp.gmail.com         '465 smtps or 587 smtp' \
                   'mail.com'    smtp.mail.com          '465 smtps or 587 smtp' \
                   'Yahoo Mail'  smtp.mail.yahoo.com    '465 smtps or 587 smtp' \
                   'Outlook.com' smtp-mail.outlook.com  '587 smtp (OAuth2 required)'

               printf "\n${GRNct}smtp${NOct} uses STARTTLS. "
               printf "${GRNct}smtps${NOct} uses implicit TLS.\n"
               printf "Use an app password if needed. ${YLWct}No OAuth2 support.${NOct}\n"
               ;;

           5)
               # Remove only the native profile. Leave the amtm files in place. #
               printf "\nExisting ${GRNct}amtm${NOct} settings will be used if available.\n"

               if ! _WaitForYESorNO_ 'Remove the MerlinAU SMTP profile?'
               then
                   continue
               fi

               if ! Update_Custom_Settings email_smtp_profile remove
               then
                   printf "${REDct}Unable to remove SMTP settings.${NOct}\n"
               fi
               ;;

           # The format and CC editors handle their own return prompts. #
           ef)
               echo
               _SetEMailFormatType_
               continue
               ;;

           se)
               echo
               _SetSecondaryEMailAddress_
               continue
               ;;

           *)
               _InvalidMenuSelection_
               continue
               ;;
       esac

       # Show the updated source before clearing the results. #
       showResult=true
   done
}

##-------------------------------------##
## Added by Martinski W. [2024-Feb-18] ##
##-------------------------------------##
_SetEMailFormatType_()
{
   local doReturnToMenu  menuFormatStr
   local currFormatOpt  nextFormatOpt  currFormatStr

   currFormatOpt="$(Get_Custom_Setting FW_New_Update_EMail_FormatType)"
   if [ -z "$currFormatOpt" ] || [ "$currFormatOpt" = "TBD" ]
   then
       nextFormatOpt=""
       currFormatOpt="$sendEMailFormaType"
   else
       nextFormatOpt="$currFormatOpt"
   fi
   if [ "$currFormatOpt" = "HTML" ]
   then menuFormatStr="HTML"
   else menuFormatStr="Plain Text"
   fi
   currFormatStr="Current Format: ${GRNct}${menuFormatStr}${NOct}"

   doReturnToMenu=false
   while true
   do
       printf "\n${SEPstr}"
       printf "\nChoose the format type for email notifications:\n"
       printf "\n  ${GRNct}1${NOct}. HTML\n"
       printf "\n  ${GRNct}2${NOct}. Plain Text\n"
       printf "\n  ${GRNct}e${NOct}. Exit to Email Settings\n"
       printf "${SEPstr}\n"
       printf "[$currFormatStr] Enter selection:  "
       read -r userInput

       [ -z "$userInput" ] && break

       if echo "$userInput" | grep -qE "^(e|exit|Exit)$"
       then doReturnToMenu=true ; break ; fi

       case $userInput in
           1) nextFormatOpt="HTML" ; break
              ;;
           2) nextFormatOpt="PlainText" ; break
              ;;
           *) echo ; _InvalidMenuSelection_
              ;;
       esac
   done

   "$doReturnToMenu" && return 0

   if [ "$nextFormatOpt" = "$currFormatOpt" ]
   then
       # With no change, pause only if the user requested a test. #
       if _RunEMailNotificationTest_
       then
           _WaitForEnterKey_ "$emailMenuReturnPromptStr"
       fi

       return 0
   fi

   Update_Custom_Settings FW_New_Update_EMail_FormatType "$nextFormatOpt"
   printf "\nThe email format type was updated successfully.\n"

   # Return to Email Settings after the optional test. #
   _RunEMailNotificationTest_
   _WaitForEnterKey_ "$emailMenuReturnPromptStr"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-27] ##
##----------------------------------------##
_SetSecondaryEMailAddress_()
{
   local currCC_NameOpt  currCC_AddrOpt
   local nextCC_NameOpt  nextCC_AddrOpt
   local currCC_NameStr="Current Name/Alias:"
   local currCC_AddrStr="Current Address:"
   local invalidChars='[][" *?\\]'  #Avoid initial parsing issues#
   local clearOptStr="${GRNct}C${NOct}=Clear/Remove Setting"
   local exitOptStr="${GRNct}e${NOct}=Exit to Email Settings"
   local doReturnToMenu  doClearSetting  minCharLen  maxCharLen  curCharLen

   currCC_NameOpt="$(Get_Custom_Setting FW_New_Update_EMail_CC_Name)"
   currCC_AddrOpt="$(Get_Custom_Setting FW_New_Update_EMail_CC_Address)"

   if [ -z "$currCC_AddrOpt" ] || [ "$currCC_AddrOpt" = "TBD" ]
   then
       nextCC_AddrOpt=""  currCC_AddrOpt=""
       currCC_AddrStr="$currCC_AddrStr ${REDct}NONE${NOct}"
   else
       nextCC_AddrOpt="$currCC_AddrOpt"
       currCC_AddrStr="$currCC_AddrStr ${GRNct}${currCC_AddrOpt}${NOct}"
   fi
   currCC_AddrStr="$(echo "$currCC_AddrStr" | sed 's/%/%%/g')"

   userInput=""
   minCharLen=10
   maxCharLen=64
   doReturnToMenu=false
   doClearSetting=false

   while true
   do
       printf "\nEnter a secondary email address to receive email notifications.\n"

       if [ -z "$currCC_AddrOpt" ]
       then
           printf "[${exitOptStr}]\n"
       else
           printf "[${exitOptStr}] [${clearOptStr}]\n"
       fi

       printf "[${currCC_AddrStr}]:  "
       read -r userInput

       [ -z "$userInput" ] && break

       if printf '%s\n' "$userInput" | grep -qE "^(e|exit|Exit)$"
       then doReturnToMenu=true ; break ; fi

       if printf '%s\n' "$userInput" | grep -qE "^(c|C)$"
       then doClearSetting=true ; break ; fi

       if ! printf '%s\n' "$userInput" | grep -qE ".+[@].+"
       then
           printf "\n${REDct}INVALID input.${NOct} "
           printf "No ampersand character [${GRNct}@${NOct}] is found.\n"
           _WaitForEnterKey_
           clear
           continue
       fi

       # Catch invalid chars that may cause parsing errors #
       if printf '%s\n' "$userInput" | grep -qE "$invalidChars"
       then
           printf "\n${REDct}INVALID input.${NOct}\n"
           printf "One or more invalid characters were found.\n"
           _WaitForEnterKey_
           clear
           continue
       fi

       curCharLen="${#userInput}"
       if [ "$curCharLen" -lt "$minCharLen" ] || [ "$curCharLen" -gt "$maxCharLen" ]
       then
           printf "\n${REDct}INVALID input length${NOct} "
           printf "[Minimum=${GRNct}${minCharLen}${NOct}, Maximum=${GRNct}${maxCharLen}${NOct}]\n"
           _WaitForEnterKey_
           clear
           continue
       fi

       nextCC_AddrOpt="$userInput"
       break
   done

   if "$doReturnToMenu" || \
      { [ -z "$nextCC_AddrOpt" ] && [ -z "$currCC_AddrOpt" ] ; }
   then return 0 ; fi   ##NO Change##

   if "$doClearSetting" || \
      { [ -z "$nextCC_AddrOpt" ] && [ -n "$currCC_AddrOpt" ] ; }
   then
       Update_Custom_Settings FW_New_Update_EMail_CC_Name 'TBD'
       Update_Custom_Settings FW_New_Update_EMail_CC_Address 'TBD'
       printf "\nThe secondary email address and associated name/alias were removed successfully.\n"
       _WaitForEnterKey_ "$emailMenuReturnPromptStr"
       return 0
   fi

   if [ -z "$currCC_NameOpt" ] || [ "$currCC_NameOpt" = "TBD" ]
   then
       currCC_NameOpt=""
       nextCC_NameOpt="${nextCC_AddrOpt%%@*}"
       currCC_NameStr="$currCC_NameStr ${GRNct}${nextCC_NameOpt}${NOct}"
   else
       nextCC_NameOpt="$currCC_NameOpt"
       currCC_NameStr="$currCC_NameStr ${GRNct}${currCC_NameOpt}${NOct}"
   fi
   currCC_NameStr="$(echo "$currCC_NameStr" | sed 's/%/%%/g')"

   userInput=""
   minCharLen=6
   maxCharLen=64
   doReturnToMenu=false

   while true
   do
       printf "\nEnter a name or alias for the secondary email address.\n"
       printf "[${exitOptStr}]\n[${currCC_NameStr}]:  "
       read -r userInput

       # Enter keeps the displayed alias. Exiting cancels the address too. #
       if [ -z "$userInput" ]
       then
           break
       fi

       if printf '%s\n' "$userInput" | grep -qE "^(e|exit|Exit)$"
       then
           doReturnToMenu=true
           break
       fi

       curCharLen="${#userInput}"
       if [ "$curCharLen" -lt "$minCharLen" ] || [ "$curCharLen" -gt "$maxCharLen" ]
       then
           printf "${REDct}INVALID input length${NOct} "
           printf "[Minimum=${GRNct}${minCharLen}${NOct}, Maximum=${GRNct}${maxCharLen}${NOct}]\n"
           continue
       fi

       nextCC_NameOpt="$userInput"
       break;
   done

   if "$doReturnToMenu"
   then
       return 0
   fi

   if [ "$nextCC_AddrOpt" = "$currCC_AddrOpt" ] && \
      [ "$nextCC_NameOpt" = "$currCC_NameOpt" ]
   then
       # With no change, pause only if the user requested a test. #
       if _RunEMailNotificationTest_
       then
           _WaitForEnterKey_ "$emailMenuReturnPromptStr"
       fi

       return 0
   fi

   Update_Custom_Settings FW_New_Update_EMail_CC_Name "$nextCC_NameOpt"
   Update_Custom_Settings FW_New_Update_EMail_CC_Address "$nextCC_AddrOpt"
   printf "\nThe secondary email address and associated name/alias were updated successfully.\n"

   # Return to Email Settings after the optional test. #
   _RunEMailNotificationTest_
   _WaitForEnterKey_ "$emailMenuReturnPromptStr"
}

##----------------------------------------##
## Modified by Martinski W. [2024-Apr-06] ##
##----------------------------------------##
_ValidatePrivateIPv4Address_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] || \
      ! echo "$1" | grep -qE "^${IPv4addrs_RegEx}$" || \
      ! echo "$1" | grep -qE "^${IPv4privt_RegEx}"
   then return 1
   else return 0
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Dec-11] ##
##------------------------------------------##
_ProcessMeshNodes_()
{
    if [ $# -eq 0 ] || [ -z "$1" ]
    then echo "**ERROR** **NO_PARAMS**" ; return 1
    fi
    # 'true' to include extra logic, 'false' to exclude #
    local includeExtraLogic="$1"
    local runID  credsENC  queuedMACs=""  scanStatus=0

    # Stage the matching settings as quoted argument groups until delivery.
    set --
    rm -f "$tempNodeEMailList" || return 1

    if "$aiMeshNodes_OK"
    then
        uid=1
        if ! node_list="$(_GetNodeIPv4List_)"
        then node_list="" ; fi

        if [ -n "$node_list" ]
        then
            credsENC="$(Get_Custom_Setting credentials_base64)"
            if [ -z "$credsENC" ] || [ "$credsENC" = "TBD" ]
            then
                _UpdateLoginPswdCheckHelper_ InitPWD
                "$includeExtraLogic" && echo
                Say "${REDct}**ERROR**${NOct}: No login credentials have been saved. Use the Main Menu to save login credentials."
                return 1
            fi

            # Unique run ID for temp files #
            runID="mesh_$$.$(date +%s)"

            # ---- Trigger F/W check on all nodes in parallel ---- #
            for nodeIPv4addr in $node_list
            do
                _ValidatePrivateIPv4Address_ "$nodeIPv4addr" || continue
                _MeshNodeTriggerFWCheck_ "$nodeIPv4addr" "$runID" >/dev/null 2>&1 &
            done
            wait

            # ---- Single wait ---- #
            local waitSeconds="${meshUpdate_WaitSecs:-6}"
            if "$includeExtraLogic"
            then
                local waitMsg="Please wait while we query the node(s) for status..."
                echo
                local idx=0
                while [ "$idx" -lt "$waitSeconds" ]
                do
                    printf "\r%s (%ds)" "$waitMsg" "$((waitSeconds - idx))"
                    sleep 1
                    idx="$((idx + 1))"
                done
                printf "\r%s Done.                                                      " "$waitMsg"
            else
                sleep "$waitSeconds"
            fi

            # ---- Fetch info from all nodes in parallel ---- #
            for nodeIPv4addr in $node_list
            do
                _ValidatePrivateIPv4Address_ "$nodeIPv4addr" || continue
                local safeID="$(_MeshSafeID_ "$nodeIPv4addr")"
                local busyFile="/tmp/${runID}.${safeID}.busy"

                # An actively flashing node was already logged out by the guard check. #
                # Do not log back into it just to retrieve status information.         #
                [ -f "$busyFile" ] && continue

                _GetNodeInfo_ "$nodeIPv4addr" "$runID" >/dev/null 2>&1 &
            done
            wait

            # ---- Read each node's vars ---- #
            for nodeIPv4addr in $node_list
            do
                _ValidatePrivateIPv4Address_ "$nodeIPv4addr" || continue

                local safeID="$(_MeshSafeID_ "$nodeIPv4addr")"
                local varsFile="/tmp/${runID}.${safeID}.vars"
                local busyFile="/tmp/${runID}.${safeID}.busy"

                if [ -f "$busyFile" ]
                then
                    if "$includeExtraLogic"
                    then
                        _PrintBusyNodeInfo_ "$nodeIPv4addr" "$uid"
                        uid="$((uid + 1))"
                    fi
                    continue
                fi

                # Load per-node globals (node_*, Node_combinedVer, NodeGNUtonFW) #
                if [ -s "$varsFile" ]
                then
                    . "$varsFile"
                else
                    # Default values for specific variables #
                    node_productid="Unreachable"
                    Node_combinedVer="Unreachable"
                    node_firmver="Unreachable"
                    node_buildno="Unreachable"
                    node_extendno="Unreachable"
                    node_webs_state_flag=""
                    node_webs_state_info=""
                    node_lan_hostname="Unreachable"
                    node_label_mac="Unreachable"
                    NodeGNUtonFW=false
                fi

                if ! Node_FW_NewUpdateVersion="$(_GetLatestFWUpdateVersionFromNode_ 1)"
                then
                    Node_FW_NewUpdateVersion="NONE FOUND"
                else
                    case " $queuedMACs " in
                        *" $node_label_mac "*) ;;  # Already in this scan.
                        *)
                            if _CheckNodeFWUpdateNotification_ "$Node_combinedVer" \
                                "$Node_FW_NewUpdateVersion"
                            then
                                queuedMACs="$queuedMACs $node_label_mac"
                                set -- "$@" "$node_label_mac" "$node_lan_hostname" \
                                    "$(date +"$FW_UpdateNotificationDateFormat")" \
                                    "$Node_FW_NewUpdateVersion"
                            elif [ "$?" -gt 1 ]
                            then
                                scanStatus=1
                                Say "Unable to prepare the AiMesh notification."
                            fi
                            ;;
                    esac
                fi

                if "$includeExtraLogic"
                then
                    _PrintNodeInfo "$nodeIPv4addr" "$node_online_status" "$Node_FW_NewUpdateVersion" "$uid"
                    uid="$((uid + 1))"
                fi
            done

            if [ "$scanStatus" -eq 0 ] && [ "$#" -gt 0 ]
            then
                if _SendEMailNotification_ AGGREGATED_UPDATE_NOTIFICATION
                then
                    if ! _Populate_Node_Settings_ "$@"
                    then
                        Say "AiMesh email sent. Settings save failed. Alert may repeat."
                        scanStatus=1
                    fi
                else
                    # Leave previous notification records intact for the next scan.
                    scanStatus=1
                fi
            fi
            rm -f "$tempNodeEMailList"

            rm -f "/tmp/${runID}."*.vars "/tmp/${runID}."*.busy "/tmp/${runID}."*.cookie
        else
            if "$includeExtraLogic"
            then
                printf "\n${padStr}${padStr}${padStr}${REDct}No AiMesh Node(s)${NOct}"
            fi
        fi
    fi
    return "$scanStatus"
}

keepZIPfile=0
keepWfile=0
trap '_HandleTerminationSignal_ HUP' HUP
trap '_HandleTerminationSignal_ INT' INT
trap '_HandleTerminationSignal_ QUIT' QUIT
trap '_HandleTerminationSignal_ ABRT' ABRT
trap '_HandleTerminationSignal_ TERM' TERM

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-05] ##
##----------------------------------------##
if [ $# -eq 1 ] && [ "$1" = "resetLockFile" ]
then
    _AcquireLock_ || exit 1
    _ReleaseLock_
    exit "$?"
fi

##---------------------------------------##
## Added by ExtremeFiretop [2025-Feb-08] ##
##---------------------------------------##
_CheckAndSetBackupOption_()
{
    local currentBackupOption
    currentBackupOption="$(Get_Custom_Setting "FW_Auto_Backupmon")"
    if [ -f "/jffs/scripts/backupmon.sh" ]
    then
        # If setting is empty, add it to the configuration file #
        if [ "$currentBackupOption" = "TBD" ]
        then Update_Custom_Settings FW_Auto_Backupmon "ENABLED"
        fi
    else
        # If the configuration setting exists, delete it #
        if [ "$currentBackupOption" != "TBD" ]
        then Delete_Custom_Settings "FW_Auto_Backupmon"
        fi
    fi
}

##---------------------------------------##
## Added by ExtremeFiretop [2025-Feb-08] ##
##---------------------------------------##
_SetDefaultBuildType_()
{
  if echo "$PRODUCT_ID" | grep -q "^TUF-"
  then
      if [ "$(Get_Custom_Setting "TUFBuild")" = "TBD" ]
      then Update_Custom_Settings "TUFBuild" "DISABLED"
      fi
  elif echo "$PRODUCT_ID" | grep -q "^GT-"
  then
      if [ "$(Get_Custom_Setting "ROGBuild")" = "TBD" ]
      then Update_Custom_Settings "ROGBuild" "DISABLED"
      fi
  fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-21] ##
##------------------------------------------##
_DisableFWAutoUpdateChecks_()
{
   _DelFWAutoUpdateHook_
   _DelFWAutoUpdateCronJob_
   Update_Custom_Settings "FW_Update_Check" "DISABLED"
   Update_Custom_Settings FW_New_Update_Expected_Run_Date "TBD"

   runfwUpdateCheck=false
   if [ "$FW_UpdateCheckState" -ne 0 ]
   then
      FW_UpdateCheckState=0
      nvram set firmware_check_enable="$FW_UpdateCheckState"
      nvram commit
   fi
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-May-21] ##
##------------------------------------------##
_EnableFWAutoUpdateChecks_()
{
   _AddFWAutoUpdateHook_
   Update_Custom_Settings "FW_Update_Check" "ENABLED"

   runfwUpdateCheck=true
   if [ "$FW_UpdateCheckState" -ne 1 ]
   then
      FW_UpdateCheckState=1
      nvram set firmware_check_enable="$FW_UpdateCheckState"
      nvram commit
   fi
   _Calculate_NextRunTime_
}

##----------------------------------------##
## Modified by Martinski W. [2026-Feb-22] ##
##----------------------------------------##
_ConfirmCronJobForFWAutoUpdates_()
{
    if [ $# -gt 0 ] && [ -n "$1" ] && \
       echo "$1" | grep -qE "^(install|startup|uninstall)$"
    then return 1
    fi

    # Check if the PREVIOUS Cron Job ID already exists #
    if eval $cronListCmd | grep -qE "$CRON_JOB_RUN #${CRON_JOB_TAG_OLD}#$"
    then  #If it exists, delete the OLD one & create a NEW one#
        cru d "$CRON_JOB_TAG_OLD" ; sleep 1
        _AddFWAutoUpdateCronJob_
    fi

    # Retrieve custom setting for automatic F/W update checks #
    # Expected values: "ENABLED", "TBD", "DISABLED" (or fallback) #
    fwUpdateCheckState="$(Get_Custom_Setting "FW_Update_Check")"

    # Always start with a default of "false" (do not run checks by default) #
    runfwUpdateCheck=false

    FW_UpdateCheckState="$(nvram get firmware_check_enable)"
    [ -z "$FW_UpdateCheckState" ] && FW_UpdateCheckState=0

    ##------------------------------------------------------------##
    # Priority is given to custom '$fwUpdateCheckState' value. 
    # The NVRAM variable is updated only after we've decided 
    # what to do based on the custom setting.
    ##------------------------------------------------------------##

    # 1) "ENABLED": Automatically enable checks (no user prompt) #
    if [ "$fwUpdateCheckState" = "ENABLED" ]
    then
        if ! _CheckFWAutoUpdateCronJobExists_
        then
            DoPrintf "Auto-enabling cron job '${GRNct}${CRON_JOB_TAG}${NOct}'...\n"
            if _AddFWAutoUpdateCronJob_
            then
                DoPrintf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was added successfully.\n"
                cronSchedStrHR="$(_TranslateCronSchedHR_ "$FW_UpdateCronJobSchedule")"
                DoPrintf "Job Schedule: ${GRNct}${cronSchedStrHR}${NOct}\n"
            else
                DoPrintf "${REDct}**ERROR**${NOct}: Failed to add the cron job [${CRON_JOB_TAG}].\n"
            fi
        else
            DoPrintf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' already exists.\n"
        fi
        _EnableFWAutoUpdateChecks_

    # 2) "TBD": Prompt the user (original behavior) #
    elif [ "$fwUpdateCheckState" = "TBD" ]
    then
        if ! _CheckFWAutoUpdateCronJobExists_
        then
            if "$isInteractive" && "$isVerbose"
            then
                _ShowLogo_
                printf "Do you want to enable automatic firmware update checks?\n"
                printf "This will create a CRON job to check for updates regularly.\n"
                printf "The CRON can be disabled at any time via the main menu.\n"
            fi
            if "$isVerbose" && _WaitForYESorNO_
            then
                DoPrintf "Adding '${GRNct}${CRON_JOB_TAG}${NOct}' cron job...\n"
                if _AddFWAutoUpdateCronJob_
                then
                    DoPrintf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' was added successfully.\n"
                    cronSchedStrHR="$(_TranslateCronSchedHR_ "$FW_UpdateCronJobSchedule")"
                    DoPrintf "Job Schedule: ${GRNct}${cronSchedStrHR}${NOct}\n"
                else
                    DoPrintf "${REDct}**ERROR**${NOct}: Failed to add the cron job [${CRON_JOB_TAG}].\n"
                fi
                _EnableFWAutoUpdateChecks_
            else
                # User said NO -> disable checks #
                DoPrintf "Automatic firmware update checks will be ${REDct}DISABLED${NOct}.\n"
                DoPrintf "You can enable this feature later via the main menu.\n"
                _DisableFWAutoUpdateChecks_ 
            fi
            _WaitForEnterKey_
        else
            DoPrintf "Cron job '${GRNct}${CRON_JOB_TAG}${NOct}' already exists.\n"
            Update_Custom_Settings "FW_Update_Check" "ENABLED"
            _AddFWAutoUpdateHook_
            runfwUpdateCheck=true
        fi

    # 3) "DISABLED": Perform the disable steps (same as _Toggle_FW_UpdateCheckSetting_) #
    elif [ "$fwUpdateCheckState" = "DISABLED" ]
    then
        DoPrintf "Firmware update checks have been ${REDct}DISABLED${NOct}.\n"
        _DisableFWAutoUpdateChecks_

    # 4) Unknown/fallback -> treat as DISABLED #
    else
        DoPrintf "Unknown FW_Update_Check value: '${fwUpdateCheckState}'. Disabling firmware checks.\n"
        _DisableFWAutoUpdateChecks_
    fi

    ##------------------------------------------------------------##
    # If 'runfwUpdateCheck' is true and the built-in script is
    # present then execute the built-in F/W Update check now.
    ##------------------------------------------------------------##
    if "$runfwUpdateCheck" && [ -x "$FW_UpdateCheckScript" ]
    then
        sh "$FW_UpdateCheckScript" 2>&1
        sleep 1
    fi
}

##-------------------------------------##
## Added by Martinski W. [2024-May-03] ##
##-------------------------------------##
_list2_()
{
   if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]
   then return 1 ; fi
   local prevIFS="$IFS"
   IFS="$(printf '\n\t')"
   ls $1 $2 ; retcode="$?"
   IFS="$prevIFS"
   return "$retcode"
}

##-------------------------------------##
## Added by Martinski W. [2024-May-03] ##
##-------------------------------------##
_GetFileSelectionIndex_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi

   local selectStr  promptStr  numRegEx  indexNum  indexList
   local multiIndexListOK  theAllStr="${GRNct}all${NOct}"

   if [ "$1" -eq 1 ]
   then selectStr="${GRNct}1${NOct}"
   else selectStr="${GRNct}1${NOct}-${GRNct}${1}${NOct}"
   fi

   if [ $# -lt 2 ] || [ "$2" != "-MULTIOK" ]
   then
       multiIndexListOK=false
       promptStr="Enter selection [${selectStr}]?"
   else
       multiIndexListOK=true
       promptStr="Enter selection [${selectStr} | ${theAllStr}]?"
   fi
   fileIndex=0  multiIndex=false
   numRegEx="([1-9]|[1-9][0-9])"

   while true
   do
       printf "[${theLGExitStr}]\n"
       printf "${promptStr}  " ; read -r userInput

       if [ -z "$userInput" ] || \
          echo "$userInput" | grep -qE "^(e|exit|Exit)$"
       then fileIndex="NONE" ; break ; fi

       if "$multiIndexListOK" && \
          echo "$userInput" | grep -qE "^(all|All)$"
       then fileIndex="ALL" ; break ; fi

       if echo "$userInput" | grep -qE "^${numRegEx}$" && \
          [ "$userInput" -gt 0 ] && [ "$userInput" -le "$1" ]
       then fileIndex="$userInput" ; break ; fi

       if "$multiIndexListOK" && \
          echo "$userInput" | grep -qE "^${numRegEx}\-${numRegEx}[ ]*$"
       then ## Index Range ##
           index1st="$(echo "$userInput" | awk -F '-' '{print $1}')"
           indexMax="$(echo "$userInput" | awk -F '-' '{print $2}')"
           if [ "$index1st" -lt "$indexMax" ]  && \
              [ "$index1st" -gt 0 ] && [ "$index1st" -le "$1" ] && \
              [ "$indexMax" -gt 0 ] && [ "$indexMax" -le "$1" ]
           then
               indexNum="$index1st"
               indexList="$indexNum"
               while [ "$indexNum" -lt "$indexMax" ]
               do
                   indexNum="$((indexNum+1))"
                   indexList="${indexList},${indexNum}"
               done
               userInput="$indexList"
           fi
       fi

       if "$multiIndexListOK" && \
          echo "$userInput" | grep -qE "^${numRegEx}(,[ ]*${numRegEx}[ ]*)+$"
       then ## Index List ##
           indecesOK=true
           indexList="$(echo "$userInput" | sed 's/ //g' | sed 's/,/ /g')"
           for theIndex in $indexList
           do
              if [ "$theIndex" -eq 0 ] || [ "$theIndex" -gt "$1" ]
              then indecesOK=false ; break ; fi
           done
           "$indecesOK" && fileIndex="$indexList" && multiIndex=true && break
       fi

       printf "${REDct}INVALID selection.${NOct}\n"
   done
}

##-------------------------------------##
## Added by Martinski W. [2024-May-03] ##
##-------------------------------------##
_GetFileSelection_()
{
   if [ $# -eq 0 ] || [ -z "$1" ] ; then return 1 ; fi

   if [ $# -lt 2 ] || [ "$2" != "-MULTIOK" ]
   then indexType="" ; else indexType="$2" ; fi

   theFilePath=""  theFileName=""  fileTemp=""
   fileCount=0  fileIndex=0  multiIndex=false
   local sourceDirPath="$FW_LOG_DIR"
   local maxFileCount=20

   printf "\n${1}\n[Directory: ${GRNct}${sourceDirPath}${NOct}]\n\n"

   while IFS="$(printf '\n\t')" read -r backupFilePath
   do
       fileCount="$((fileCount+1))"
       fileVar="file_${fileCount}_Name"
       eval file_${fileCount}_Name="${backupFilePath##*/}"
       printf "${GRNct}%3d${NOct}. " "$fileCount"
       eval echo "\$${fileVar}"
       [ "$fileCount" -ge "$maxFileCount" ] && break
   done <<EOT
$(_list2_ -1t "$theLogFilesMatch" 2>/dev/null)
EOT

   echo
   _GetFileSelectionIndex_ "$fileCount" "$indexType"

   if [ "$fileIndex" = "ALL" ] || [ "$fileIndex" = "NONE" ]
   then theFilePath="$fileIndex" ; return 0 ; fi

   if [ "$indexType" = "-MULTIOK" ] && "$multiIndex"
   then
       for index in $fileIndex
       do
           fileVar="file_${index}_Name"
           eval fileTemp="\$${fileVar}"
           if [ -z "$theFilePath" ]
           then theFilePath="${sourceDirPath}/$fileTemp"
           else theFilePath="${theFilePath}|${sourceDirPath}/$fileTemp"
           fi
       done
   else
       fileVar="file_${fileIndex}_Name"
       eval theFileName="\$${fileVar}"
       theFilePath="${sourceDirPath}/$theFileName"
   fi
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-04] ##
##----------------------------------------##
_CheckForUpdateLogFiles_()
{
   theLogFilesMatch="${FW_LOG_DIR}/${MODEL_ID}_FW_Update_*.log"
   theFileCount="$(_list2_ -1 "$theLogFilesMatch" 2>/dev/null | wc -l)"
   
   if [ ! -d "$FW_LOG_DIR" ] || [ "$theFileCount" -eq 0 ]
   then
       updateLogFileFound=false
       return 1
   fi
   chmod 444 "${FW_LOG_DIR}/${MODEL_ID}"_FW_Update_*.log
   updateLogFileFound=true
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-05] ##
##----------------------------------------##
_ViewUpdateLogFile_()
{
   local theFilePath=""  theFileCount  theLogFilesMatch  retCode

   if ! _CheckForUpdateLogFiles_
   then
       printf "\n${REDct}**ERROR**${NOct}: Log file(s) [$theLogFilesMatch] NOT FOUND."
       return 1
   fi
   printf "\n---------------------------------------------------"
   _GetFileSelection_ "Select a log file to view:"

   if [ "$theFilePath" = "NONE" ] || [ ! -f "$theFilePath" ]
   then return 1 ; fi

   printf "\nLog file to view:\n${GRNct}${theFilePath}${NOct}\n"
   printf "\n[Press '${REDct}q${NOct}' to quit when finished]\n"
   _WaitForEnterKey_
   less "$theFilePath"

   return 0
}

##-------------------------------------##
## Added by Martinski W. [2024-Mar-20] ##
##-------------------------------------##
_SimpleNotificationDate_()
{
   local notifyTimeStrn  notifyTimeSecs
   notifyTimeStrn="$(echo "$1" | sed 's/_/ /g')"
   notifyTimeSecs="$(date +%s -d "$notifyTimeStrn")"
   echo "$(date -d @$notifyTimeSecs +"%Y-%b-%d %I:%M %p")"
}

##---------------------------------------##
## Added by ExtremeFiretop [2026-Sep-24] ##
##---------------------------------------##
_PrintBusyNodeInfo_()
{
    local node_info="$1"  uid="$2"
    local line1="Node ID: ${uid}"
    local line2="AiMesh Node: ${node_info}"
    local line3="MerlinAU F/W Update: IN PROGRESS"
    local line4="Status Query: SKIPPED"
    local max_length=0  line  length  h_line=''

    for line in "$line1" "$line2" "$line3" "$line4"
    do
        length="$(printf "%s" "$line" | awk '{print length}')"
        [ "$length" -gt "$max_length" ] && max_length="$length"
    done

    for i in $(awk "BEGIN{for(i=1;i<=$max_length;i++) print i}")
    do h_line="${h_line}─" ; done

    printf "\n   ┌─%s─┐" "$h_line"
    length="$(printf "%s" "$line1" | awk '{print length}')"
    printf "\n   │ %s%*s │" "$line1" "$((max_length - length))" ""
    length="$(printf "%s" "$line2" | awk '{print length}')"
    printf "\n   │ AiMesh Node: ${GRNct}%s${NOct}%*s │" "$node_info" "$((max_length - length))" ""
    length="$(printf "%s" "$line3" | awk '{print length}')"
    printf "\n   │ MerlinAU F/W Update: ${YLWct}IN PROGRESS${NOct}%*s │" "$((max_length - length))" ""
    length="$(printf "%s" "$line4" | awk '{print length}')"
    printf "\n   │ Status Query: ${YLWct}SKIPPED${NOct}%*s │" "$((max_length - length))" ""
    printf "\n   └─%s─┘" "$h_line"
}

##---------------------------------------##
## Added by ExtremeFiretop [2024-Mar-27] ##
##---------------------------------------##
# Define a function to print information about each AiMesh node
_PrintNodeInfo()
{
    local node_info="$1"
    local node_online_status="$2"
    local Node_FW_NewUpdateVersion="$3"
    local uid="$4"

    # Trim to first word if needed
    local node_productid="$(echo "$node_productid" | cut -d' ' -f1)"
    local node_version="$(echo "$Node_combinedVer" | cut -d' ' -f2)"
    node_info="$(echo "$node_info" | cut -d' ' -f1)"

    # Calculate box width based on the longest line
    local max_length=0
    local line length
    for line in "${node_productid}/${node_lan_hostname}: ${node_info}" "F/W Version Installed: ${node_version}" "F/W Update Available: ${Node_FW_NewUpdateVersion}"
    do
        length="$(printf "%s" "$line" | awk '{print length}')"
        [ "$length" -gt "$max_length" ] && max_length="$length"
    done

    local box_width="$((max_length + 0))"  # Adjust box padding here

    # Build the horizontal line without using seq
    local h_line=""
    for i in $(awk "BEGIN{for(i=1;i<=$box_width;i++) print i}")
    do
        h_line="${h_line}─"
    done

    # Assume ANSI color codes are used but do not manually adjust padding for them.
    if echo "$node_online_status" | grep -q "$node_info"
    then
        printf "\n   ┌─%s─┐" "$h_line"

        # Calculate visual length and determine required padding.
        visible_text_length="$(printf "Node ID: %s" "${uid}" | wc -m)"
        padding="$((box_width - visible_text_length))"
        # Ensure even padding for left and right by dividing total_padding by 2
        left_padding="$((padding / 2))" # Add 1 to make the division round up in case of an odd number
        printf "\n   │%*s Node ID: ${REDct}${uid}${NOct}%*s │" "$left_padding" "" "$((padding - left_padding))" ""

        # Calculate visual length and determine required padding.
        visible_text_length="$(printf "%s/%s: %s" "$node_productid" "$node_lan_hostname" "$node_info" | wc -m)"
        padding="$((box_width - visible_text_length))"
        printf "\n   │ %s/%s: ${GRNct}%s${NOct}%*s │" "$node_productid" "$node_lan_hostname" "$node_info" "$padding" ""

        visible_text_length="$(printf "F/W Version Installed: %s" "$node_version" | wc -m)"
        padding="$((box_width - visible_text_length))"
        printf "\n   │ F/W Version Installed: ${GRNct}%s${NOct}%*s │" "$node_version" "$padding" ""

        #
        if [ -n "$Node_FW_NewUpdateVersion" ]
        then
            visible_text_length="$(printf "F/W Update Available: %s" "$Node_FW_NewUpdateVersion" | wc -m)"
            padding="$((box_width - visible_text_length))"
            if echo "$Node_FW_NewUpdateVersion" | grep -q "NONE FOUND"
            then
                printf "\n   │ F/W Update Available: ${REDct}%s${NOct}%*s │" "$Node_FW_NewUpdateVersion" "$padding" ""
            else
                printf "\n   │ F/W Update Available: ${GRNct}%s${NOct}%*s │" "$Node_FW_NewUpdateVersion" "$padding" ""
            fi
        fi

        printf "\n   └─%s─┘" "$h_line"
    else
        visible_text_length="$(printf "Node Offline" | wc -m)"
        total_padding="$((box_width - visible_text_length))"
        # Ensure even padding for left and right by dividing total_padding by 2
        left_padding="$((total_padding / 2))" # Add 1 to make the division round up in case of an odd number

        printf "\n   ┌─%s─┐" "$h_line"
        # Apply the left padding. The '%*s' uses left_padding as its width specifier to insert spaces before "Node Offline"
        printf "\n   │%*s ${REDct}Node Offline${NOct}%*s │" "$left_padding" "" "$((total_padding - left_padding))" ""
        printf "\n   └─%s─┘" "$h_line"
    fi
}

##----------------------------------------##
## Modified by Martinski W. [2024-Feb-18] ##
##----------------------------------------##
_InvalidMenuSelection_()
{
   printf "${REDct}INVALID selection.${NOct} Please try again."
   _WaitForEnterKey_
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-09] ##
##----------------------------------------##
_ShowMainMenuOptions_()
{
   local FW_NewUpdateVerStr  FW_NewUpdateVersion
   local loginPswdStatusMsg  pswdChckCTag

   #-----------------------------------------------------------#
   # Check if router reports a new F/W update is available.
   # If yes, modify the notification settings accordingly.
   #-----------------------------------------------------------#
   if FW_NewUpdateVersion="$(_GetLatestFWUpdateVersionFromRouter_ 1)" && \
      [ -n "$FW_NewUpdateVersion" ] && [ -n "$FW_InstalledVersion" ] && \
      [ "$FW_NewUpdateVersion" != "$FW_NewUpdateVerInit" ]
   then
       FW_NewUpdateVerInit="$FW_NewUpdateVersion"
       _CheckNewUpdateFirmwareNotification_ "$FW_InstalledVersion" "$FW_NewUpdateVersion"
   fi

   clear
   _ShowLogo_ "$([ "$SCRIPT_BRANCH" = "master" ] && echo false || echo true)"
   printf "${YLWct}============ By ExtremeFiretop & Martinski W. ============${NOct}\n\n"

   # New Script Update Notification #
   if [ "$scriptUpdateNotify" != "0" ]
   then
      Say "${InvREDct}*NOTICE*:${NOct} ${scriptUpdateNotify}"
      echo
   fi

   # Unsupported Model Check #
   if "$routerModelCheckFailed"
   then
      Say "${REDct}*WARNING*${NOct}: The current router model is not supported by this script.
 Please uninstall."
      echo
   fi
   if "$MinFirmwareVerCheckFailed"
   then
      Say "${REDct}*WARNING*${NOct}: The current firmware version is below the minimum supported.
 Please manually update to version ${GRNct}${MinSupportedFirmwareVers}${NOct} or higher to use this script."
      echo
   fi

   if ! _HasRouterMoreThan256MBtotalRAM_ && ! _ValidateUSBMountPoint_ "$FW_ZIP_BASE_DIR"
   then
      Say "${REDct}*WARNING*${NOct}: Limited RAM detected (256MB).
 A USB drive is required for F/W updates."
      echo
   fi

   arrowStr=" ${InvREDct} <<<< ${NOct}"

   _Calculate_NextRunTime_

   notifyDate="$(Get_Custom_Setting "FW_New_Update_Notification_Date")"
   if [ "$notifyDate" = "TBD" ]
   then notificationStr="${REDct}NOT SET${NOct}"
   else notificationStr="${GRNct}$(_SimpleNotificationDate_ "$notifyDate")${NOct}"
   fi

   if "$isGNUtonFW"
   then FirmwareFlavor="${MGNTct}GNUton${NOct}"
   else FirmwareFlavor="${BLUEct}Merlin${NOct}"
   fi

   printf "${SEPstr}"
   if [ "$HIDE_ROUTER_SECTION" = "false" ]
   then
      if ! FW_NewUpdateVerStr="$(_GetLatestFWUpdateVersionFromRouter_ 1)"
      then FW_NewUpdateVerStr=" ${REDct}NONE FOUND${NOct}"
      else FW_NewUpdateVerStr="${InvBGRNct} ${FW_NewUpdateVerStr} ${NOct}$arrowStr"
      fi
      printf "\n  Router's Product Name/Model ID:  ${FW_RouterModelIDstr}${padStr}(H)ide"
      printf "\n  USB-Attached Storage Connected:  $USBConnected"
      printf "\n  F/W Variant Configuration Found: $FirmwareFlavor"
      printf "\n  F/W Version Currently Installed: $FW_InstalledVerStr"
      printf "\n  F/W Update Version Available:   $FW_NewUpdateVerStr"
      printf "\n  F/W Update Estimated Run Date:   $ExpectedFWUpdateRuntime"
   else
      printf "\n  Router's Product Name/Model ID:  ${FW_RouterModelIDstr}${padStr}(S)how"
   fi
   printf "\n${SEPstr}"

   printf "\n  ${GRNct}1${NOct}.  Run F/W Update Check Now\n"

   loginPswdStatusMsg="$(_GetLoginPswdCheckStatusMsgeJS_)"
   if [ "$(_GetLoginPswdCheckStatusCodeJS_)" -eq 4 ]
   then pswdChckCTag="$InvBGRNct"  ##SUCCESS##
   else pswdChckCTag="$InvBMGNct"
   fi
   printf "\n  ${GRNct}2${NOct}.  Set Router Login Password"
   printf "\n${padStr}[Currently ${pswdChckCTag}$loginPswdStatusMsg${NOct}]\n"

   # Enable/Disable the ASUS Router's built-in "F/W Update Check" #
   FW_UpdateCheckState="$(nvram get firmware_check_enable)"
   [ -z "$FW_UpdateCheckState" ] && FW_UpdateCheckState=0
   if [ "$FW_UpdateCheckState" -eq 0 ]
   then
       printf "\n  ${GRNct}3${NOct}.  Toggle Automatic F/W Update Checks"
       printf "\n${padStr}[Currently ${InvREDct} DISABLED ${NOct}]"
   else
       printf "\n  ${GRNct}3${NOct}.  Toggle Automatic F/W Update Checks"
       printf "\n${padStr}[Currently ${InvBGRNct} ENABLED ${NOct}]"
   fi
   printf "\n${padStr}[Last Notification Date: $notificationStr]\n"

   FW_UpdatePostponementDays="$(Get_Custom_Setting FW_New_Update_Postponement_Days)"
   printf "\n  ${GRNct}4${NOct}.  Set F/W Update Postponement Days"
   printf "\n${padStr}[Current Days: ${GRNct}${FW_UpdatePostponementDays}${NOct}]\n"

   local checkChangeLogSetting="$(Get_Custom_Setting CheckChangeLog)"
   if [ "$checkChangeLogSetting" = "DISABLED" ]
   then
       printf "\n  ${GRNct}5${NOct}.  Toggle F/W Changelog Check"
       printf "\n${padStr}[Currently ${REDct}DISABLED${NOct}]\n"
   else
       printf "\n  ${GRNct}5${NOct}.  Toggle F/W Changelog Check"
       printf "\n${padStr}[Currently ${GRNct}ENABLED${NOct}]\n"
   fi

   ChangelogApproval="$(Get_Custom_Setting "FW_New_Update_Changelog_Approval")"
   if [ "$ChangelogApproval" = "BLOCKED" ]
   then
       printf "\n  ${GRNct}6${NOct}.  Toggle F/W Update Changelog Approval"
       printf "\n${padStr}[Currently ${REDct}${ChangelogApproval}${NOct}]\n"
   elif [ "$ChangelogApproval" = "APPROVED" ]
   then
       printf "\n  ${GRNct}6${NOct}.  Toggle F/W Update Changelog Approval"
       printf "\n${padStr}[Currently ${GRNct}${ChangelogApproval}${NOct}]\n"
   fi

   # Check for new script updates #
   if [ "$scriptUpdateNotify" != "0" ]
   then
      printf "\n ${GRNct}up${NOct}.  Update $SCRIPT_NAME Script"
      printf "\n${padStr}[Version ${InvBGRNct} ${DLRepoVersion} ${NOct} Available for Download]\n"
   else
      printf "\n ${GRNct}up${NOct}.  Force Update $SCRIPT_NAME Script"
      printf "\n${padStr}[No Update Available]\n"
   fi

   # Add selection for "Advanced Options" sub-menu #
   printf "\n ${GRNct}ad${NOct}.  Advanced Options\n"

   # Check for AiMesh Nodes #
   if "$aiMeshNodes_OK" && [ -n "$node_list" ]; then
      printf "\n ${GRNct}mn${NOct}.  AiMesh Node(s) Info\n"
   fi

   # Add selection for "Log Options" sub-menu #
   printf "\n ${GRNct}lo${NOct}.  Log Options Menu\n"

   printf "\n  ${GRNct}e${NOct}.  Exit\n"
   printf "${SEPstr}\n"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Feb-18] ##
##----------------------------------------##
_ShowAdvancedOptionsMenu_()
{
   local BetaProductionSetting  VPNAccess  currentBackupOption
   local scriptUpdateCronSched  current_build_type

   clear
   _ShowLogo_
   printf "================== Advanced Options Menu =================\n"
   printf '%s\n' "$SEPstr"

   _SetUp_FW_UpdateZIP_DirectoryPaths_
   printf "\n  ${GRNct}1${NOct}.  Set Directory for F/W Update File"
   printf "\n${padStr}[Current Path: ${GRNct}${FW_ZIP_DIR}${NOct}]\n"

   FW_UpdateCronJobSchedule="$(Get_Custom_Setting FW_New_Update_Cron_Job_Schedule)"
   printf "\n  ${GRNct}2${NOct}.  Set F/W Update Cron Schedule"
   printf "\n${padStr}[Current Schedule: ${GRNct}${FW_UpdateCronJobSchedule}${NOct}]"
   printf "\n${padStr}[${GRNct}%s${NOct}]\n" "$(_TranslateCronSchedHR_ "$FW_UpdateCronJobSchedule")"

   BetaProductionSetting="$(Get_Custom_Setting "FW_Allow_Beta_Production_Up")"
   printf "\n  ${GRNct}3${NOct}.  Toggle Beta-to-Release F/W Updates"
   if [ "$BetaProductionSetting" = "DISABLED" ]
   then
       printf "\n${padStr}[Currently ${REDct}DISABLED${NOct}]\n"
   else
       printf "\n${padStr}[Currently ${GRNct}ENABLED${NOct}]\n"
   fi

   VPNAccess="$(Get_Custom_Setting "Allow_Updates_OverVPN")"
   printf "\n  ${GRNct}4${NOct}.  Toggle Tailscale/ZeroTier Access During Updates"
   if [ "$VPNAccess" = "DISABLED" ]
   then
       printf "\n${padStr}[Currently ${REDct}DISABLED${NOct}]\n"
   else
       printf "\n${padStr}[Currently ${GRNct}ENABLED${NOct}]\n"
   fi

   # Check if the file BACKUPMON exists #
   if [ -f "/jffs/scripts/backupmon.sh" ]
   then
       # Retrieve the current backup setting #
       currentBackupOption="$(Get_Custom_Setting "FW_Auto_Backupmon")"

       # Display the backup option toggle menu
       printf "\n ${GRNct}ab${NOct}.  Toggle Automatic Backups"
       if [ "$currentBackupOption" = "DISABLED" ]
       then printf "\n${padStr}[Currently ${REDct}${currentBackupOption}${NOct}]\n"
       else printf "\n${padStr}[Currently ${GRNct}${currentBackupOption}${NOct}]\n"
       fi
   fi

   ScriptAutoUpdateSetting="$(Get_Custom_Setting "Allow_Script_Auto_Update")"
   printf "\n ${GRNct}au${NOct}.  Toggle Auto-Updates for MerlinAU Script"
   if [ "$ScriptAutoUpdateSetting" = "DISABLED" ]
   then
       printf "\n${padStr}[Currently ${InvBMGNct} DISABLED ${NOct}]\n"
   else
       scriptUpdateCronSched="$(_GetScriptAutoUpdateCronSchedule_)"
       printf "\n${padStr}[Current Schedule: ${GRNct}${scriptUpdateCronSched}${NOct}]"
       printf "\n${padStr}[${GRNct}%s${NOct}]\n" "$(_TranslateCronSchedHR_ "$scriptUpdateCronSched")"
   fi

    if "$isGNUtonFW"
    then
        if echo "$PRODUCT_ID" | grep -q "^TUF-"
        then
            local current_build_type="$(Get_Custom_Setting "TUFBuild")"

            # Convert the setting to a descriptive text
            if [ "$current_build_type" = "ENABLED" ]
            then
                current_build_type_menu="TUF Build"
            elif [ "$current_build_type" = "DISABLED" ]
            then
                current_build_type_menu="Pure Build"
            else
                current_build_type_menu="NOT SET"
            fi
            printf "\n ${GRNct}bt${NOct}.  Toggle F/W Build Type Preference"
            if [ "$current_build_type_menu" = "NOT SET" ]
            then
                printf "\n${padStr}[Current Build Type: ${REDct}${current_build_type_menu}${NOct}]\n"
            else
                printf "\n${padStr}[Current Build Type: ${GRNct}${current_build_type_menu}${NOct}]\n"
            fi
        elif echo "$PRODUCT_ID" | grep -q "^GT-"
        then
            local current_build_typerog="$(Get_Custom_Setting "ROGBuild")"

            # Convert the setting to a descriptive text
            if [ "$current_build_typerog" = "ENABLED" ]
            then
                current_build_type_menurog="ROG Build"
            elif [ "$current_build_typerog" = "DISABLED" ]
            then
                current_build_type_menurog="Pure Build"
            else
                current_build_type_menurog="NOT SET"
            fi
            printf "\n ${GRNct}bt${NOct}.  Toggle F/W Build Type Preference"
            if [ "$current_build_type_menurog" = "NOT SET" ]
            then
                printf "\n${padStr}[Current Build Type: ${REDct}${current_build_type_menurog}${NOct}]\n"
            else
                printf "\n${padStr}[Current Build Type: ${GRNct}${current_build_type_menurog}${NOct}]\n"
            fi
        fi
    else
        if echo "$PRODUCT_ID" | grep -q "^GT-"
        then
            local current_build_type="$(Get_Custom_Setting "ROGBuild")"

            # Convert the setting to a descriptive text
            if [ "$current_build_type" = "ENABLED" ]
            then
                current_build_type_menu="ROG Build"
            elif [ "$current_build_type" = "DISABLED" ]
            then
                current_build_type_menu="Pure Build"
            else
                current_build_type_menu="NOT SET"
            fi
            printf "\n ${GRNct}bt${NOct}.  Toggle F/W Build Type Preference"
            if [ "$current_build_type_menu" = "NOT SET" ]
            then
                printf "\n${padStr}[Current Build Type: ${REDct}${current_build_type_menu}${NOct}]\n"
            else
                printf "\n${padStr}[Current Build Type: ${GRNct}${current_build_type_menu}${NOct}]\n"
            fi
        fi
    fi

   ## Email Settings and Notification Options ##
   _RefreshEMailConfig_

   # Keep setup available even when there is no active email profile. #
   printf "\n ${GRNct}es${NOct}.  Configure Email Settings\n"
   _ShowEMailSource_

   if "$isEMailConfigReady"
   then
       # F/W Update Email Notifications #
       if "$mountWebGUI_OK" 
       then
           printf "\n ${GRNct}em${NOct}.  Toggle F/W Update Email Notifications"
       else
           printf "\n ${GRNct}em${NOct}.  Toggle F/W Email Notifications"
       fi
       if [ "$sendEMailNotificationsFlag" = "ENABLED" ]
       then
           printf "\n${padStr}[Currently ${GRNct}ENABLED${NOct}]\n"
       else
           printf "\n${padStr}[Currently ${REDct}DISABLED${NOct}]\n"
       fi
   fi

   printf "\n ${GRNct}un${NOct}.  Uninstall\n"
   printf "\n  ${GRNct}e${NOct}.  Return to Main Menu\n"
   printf '%s\n' "$SEPstr"
}

##---------------------------------------##
## Added by ExtremeFiretop [2024-Apr-02] ##
##---------------------------------------##
_ShowNodesMenu_()
{
   clear
   _ShowLogo_
   printf "================ AiMesh Node(s) Info Menu ================\n"
   printf "${SEPstr}\n"

   if ! node_online_status="$(_NodeActiveStatus_)"
   then node_online_status=""
   fi

   # Count the number of IP addresses
   local numIPs="$(echo "$node_list" | wc -w)"

   # Print the result
   printf "\n${padStr}${padStr}${padStr}${GRNct} AiMesh Node(s): ${numIPs}${NOct}"

   _ProcessMeshNodes_ true
   echo

   printf "\n  ${GRNct}e${NOct}.  Return to Main Menu\n"
   printf "${SEPstr}"
}

_ShowNodesMenuOptions_()
{
    while true
    do
        _ShowNodesMenu_
        printf "\nEnter selection:  "
        read -r nodesChoice
        echo
        case $nodesChoice in
            e|exit) break
               ;;
            *) _InvalidMenuSelection_
               ;;
        esac
    done
}

##----------------------------------------##
## Modified by Martinski W. [2024-May-04] ##
##----------------------------------------##
_ShowLogOptionsMenu_()
{
   clear
   _ShowLogo_
   printf "==================== Log Options Menu ====================\n"
   printf "${SEPstr}\n"

   printf "\n  ${GRNct}1${NOct}.  Set Directory for F/W Update Log Files"
   printf "\n${padStr}[Current Path: ${GRNct}${FW_LOG_DIR}${NOct}]\n"

   if _CheckForUpdateLogFiles_
   then
       printf "\n ${GRNct}lg${NOct}.  View F/W Update Log File\n"
   fi

   printf "\n ${GRNct}cl${NOct}.  View Latest F/W Changelog\n"

   printf "\n  ${GRNct}e${NOct}.  Return to Main Menu\n"
   printf "${SEPstr}"
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-15] ##
##----------------------------------------##
_AdvancedLogsOptions_()
{
    local menuChoice=""
    _SetUp_FW_UpdateLOG_DirectoryPaths_

    while true
    do
        _ShowLogOptionsMenu_
        printf "\nEnter selection:  "
        read -r menuChoice
        echo
        case "$menuChoice" in
            1) _Set_FW_UpdateLOG_DirectoryPath_
               ;;
           lg) if _CheckForUpdateLogFiles_
               then
                   while true
                   do
                       if _ViewUpdateLogFile_
                       then continue ; else break ; fi
                   done
               else
                   _InvalidMenuSelection_
               fi
               ;;
           cl) if "$isGNUtonFW"
               then _ManageChangelogGnuton_ "view"
               else _ManageChangelogMerlin_ "view"
               fi
               ;;
       e|exit) break
               ;;
            *) _InvalidMenuSelection_
               ;;
        esac
    done
}

##------------------------------------------##
## Modified by ExtremeFiretop [2025-Jan-10] ##
##------------------------------------------##
_AdvancedOptionsMenu_()
{
    local theUserInputStr=""
    local offlineUpdTrigger=false
    local execReloadTrigger=false

    while true
    do
        _ShowAdvancedOptionsMenu_
        _GetKeypressInput_ "Enter selection:"
        echo

        case "$theUserInputStr" in
            1) _Set_FW_UpdateZIP_DirectoryPath_
               ;;
            2) _Set_FW_AutoUpdateCronSchedule_
               ;;
            3) _Toggle_FW_UpdatesFromBeta_
               ;;
            4) _Toggle_VPN_Access_
               ;;
           ab) if [ -f "/jffs/scripts/backupmon.sh" ]
               then _Toggle_Auto_Backups_
               else _InvalidMenuSelection_
               fi
               ;;
           au) _Toggle_ScriptAutoUpdate_Config_
               ;;
           bt) if echo "$PRODUCT_ID" | grep -q "^TUF-"
               then _ChangeBuildType_TUF_
               elif echo "$PRODUCT_ID" | grep -q "^GT-"
               then _ChangeBuildType_ROG_
               else _InvalidMenuSelection_
               fi
               ;;

           # Email setup is available before notifications can be enabled. #
           es) _EMailProfileMenu_
               ;;

           em) if "$isEMailConfigReady"
               then
                   _Toggle_FW_UpdateEmailNotifications_
               else
                   _InvalidMenuSelection_
               fi
               ;;

           un) _DoUnInstallation_ && _WaitForEnterKey_
               ;;
           e|E|exit) break
               ;;
            *) if "$offlineUpdTrigger"
               then
                   _RunOfflineUpdateNow_
                   [ "$?" -eq 2 ] && _InvalidMenuSelection_
               ##
               elif "$execReloadTrigger"
               then
                   printf "Reloading configuration to refresh menu."
                   printf "\nPlease wait...\n"
                   _ReleaseLock_
                   exec "$ScriptFilePath" reload advmenu
                   exit 0
               else
                   _InvalidMenuSelection_
               fi
               ;;
        esac
    done
}

##----------------------------------------##
## Modified by Martinski W. [2025-Jan-10] ##
##----------------------------------------##
_MainMenu_()
{
   local theUserInputStr=""  jumpToAdvMenu
   local execReloadTrigger=false

   inMenuMode=true
   HIDE_ROUTER_SECTION=false
   if ! node_list="$(_GetNodeIPv4List_)"
   then node_list="" ; fi

   if [ $# -gt 1 ] && \
      [ "$1" = "reload" ] && \
      [ "$2" = "advmenu" ]
   then jumpToAdvMenu=true
   else jumpToAdvMenu=false
   fi

   while true
   do
      [ -d "$FW_BIN_DIR" ] && cd "$FW_BIN_DIR"

      if "$jumpToAdvMenu"
      then
          theUserInputStr=ad
          jumpToAdvMenu=false
      else
          _ShowMainMenuOptions_
          _GetKeypressInput_ "Enter selection:"
          echo
      fi

      case "$theUserInputStr" in
          s|S|h|H)
             if [ "$theUserInputStr" = "s" ] || \
                [ "$theUserInputStr" = "S" ]
             then
                 HIDE_ROUTER_SECTION=false
             elif [ "$theUserInputStr" = "h" ] || \
                  [ "$theUserInputStr" = "H" ]
             then
                 HIDE_ROUTER_SECTION=true
             fi
             ;;
          1) if _AcquireLock_ cliFileLock && \
                _AcquireMutexFLock_
             then
                 _RunFirmwareUpdateNow_
                 _RestoreLowMemoryState_
                 FlashStarted=false
             else
                 _WaitForEnterKey_
             fi
             _ReleaseLock_ cliFileLock
             _ReleaseMutexFLock_ checkLockOK
             ;;
          2) _GetLoginCredentials_
             ;;
          3) _Toggle_FW_UpdateCheckSetting_
             ;;
          4) _Set_FW_UpdatePostponementDays_
             ;;
          5) _toggle_change_log_check_
             ;;
          6) if  [ -z "$ChangelogApproval" ] || \
                 [ "$ChangelogApproval" = "TBD" ]
             then _InvalidMenuSelection_
             else _Approve_FW_Update_
             fi
             ;;
         up) if _AcquireLock_ cliFileLock
             then
                 _SCRIPT_UPDATE_
                 _ReleaseLock_ cliFileLock
             fi
             ;;
         ad) _AdvancedOptionsMenu_
             ;;
         mn) if "$aiMeshNodes_OK" && [ -n "$node_list" ]
             then _ShowNodesMenuOptions_
             else _InvalidMenuSelection_
             fi
             ;;
         lo) _AdvancedLogsOptions_
             ;;
         e|E|exit) _DoExit_ 0
             ;;
          *) if "$execReloadTrigger"
             then
                 printf "Reloading configuration to refresh menu."
                 printf "\nPlease wait...\n"
                 _ReleaseLock_
                 exec "$ScriptFilePath" reload topmenu
                 exit 0
             else
                 _InvalidMenuSelection_
             fi
             ;;
      esac
   done
}

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-12] ##
##----------------------------------------##
_DoInitializationStartup_()
{
   local theParam=""
   if [ $# -gt 0 ] && [ -n "$1" ] ; then theParam="$1" ; fi

   if ! _CheckForMinimumRequirements_ && [ "$theParam" != "uninstall" ]
   then
       printf "\n${CRITct}Minimum requirements for $SCRIPT_NAME were not met. See the reason(s) above.${NOct}\n"

       "$isInteractive" && \
        printf "\n${BOLDct}Would you like to uninstall $ScriptFileName now${NOct}"
        if "$isInteractive" && _WaitForYESorNO_
        then
            _DoUnInstallation_
            _DoExit_ 0
        fi
        printf "\n${BOLDct}To manually uninstall $ScriptFileName use the following command:${NOct}"
        printf "\n\n    ${BOLDct}$ScriptFilePath uninstall${NOct}\n\n"
       _DoExit_ 1
   fi

   if [ -n "$theParam" ] && \
      echo "$theParam" | grep -qE "^(install|startup|uninstall)$"
   then return 1 ; fi

   _CreateDirPaths_
   _InitCustomDefaultsConfig_
   _InitCustomUserSettings_
   _CreateSymLinks_
   _InitHelperJSFile_
   _SetVersionSharedSettings_ local "$SCRIPT_VERSION"

   _AutoStartupHook_ create 2>/dev/null
   if "$mountWebGUI_OK"
   then
       _AutoServiceEvent_ create 2>/dev/null
   fi

   _CheckAndSetBackupOption_
   _SetDefaultBuildType_
}

##------------------------------------------##
## Modified by ExtremeFiretop [2026-Dec-16] ##
##------------------------------------------##
#######################################################################
# TEMPORARY hack to check if the Gnuton F/W built-in 'webs_update.sh' 
# script is the most recent version that includes required fixes.
# If not, we temporarily set up a local version so that MerlinAU 
# can continue to work by detecting available F/W version updates.
# NOTE:
# The 'webs_update.sh' MUST have "SCRIPT_VERSTAG" variable defined.
#######################################################################
_Gnuton_Check_Webs_Update_Script_()
{
   if ! "$isGNUtonFW" || \
      ! "$checkWebsUpdateScriptForGnuton"
   then
       checkWebsUpdateScriptForGnuton=false
       return 0
   fi

   local fixedGnutonWebsUpdateFilePath="${SETTINGS_DIR}/$FW_WebsUpdateFile"
   local dwnldGnutonWebsUpdateFilePath="${SETTINGS_DIR}/${FW_WebsUpdateFile}.GNUTON.$$"
   local localVersTag  remoteVersTag  diffRC  mountPoint

   # Get local VERSTAG (if any) #
   localVersTag="$(_Get_GnutonWebUpdate_ScriptVersTag_ "$FW_UpdateCheckScript")"
   [ -z "$localVersTag" ] && localVersTag=0

   # Wait for DNS resolution before attempting the GNUton patch download #
   if ! _CheckDNSResolutionForHost_ "raw.githubusercontent.com" quiet
   then return 1 ; fi

   # Get the fixed version of the script targeted for Gnuton F/W #
   if _CurlFileDownload_ "gnuton_webs_update.sh" "$dwnldGnutonWebsUpdateFilePath"
   then
       if ! chmod 755 "$dwnldGnutonWebsUpdateFilePath" 2>/dev/null
       then
           Say "${REDct}**ERROR**${NOct}: Unable to set permissions on the downloaded GNUton \"${FW_WebsUpdateFile}\" file."
           rm -f "$dwnldGnutonWebsUpdateFilePath"
           return 1
       fi
       remoteVersTag="$(_Get_GnutonWebUpdate_ScriptVersTag_ "$dwnldGnutonWebsUpdateFilePath")"
       [ -z "$remoteVersTag" ] && remoteVersTag=0
   else
       rm -f "$dwnldGnutonWebsUpdateFilePath"
       return 1
   fi

   # Distinguish files that differ from an actual comparison error #
   diff -q "$FW_UpdateCheckScript" "$dwnldGnutonWebsUpdateFilePath" >/dev/null 2>&1
   diffRC="$?"

   if [ "$diffRC" -gt 1 ]
   then
       Say "${REDct}**ERROR**${NOct}: Unable to compare the GNUton \"${FW_WebsUpdateFile}\" files."
       rm -f "$dwnldGnutonWebsUpdateFilePath"
       return 1
   fi

   # (Re)bind/mount only if remote is newer version OR files differ #
   if [ "$remoteVersTag" -gt "$localVersTag" ] || \
      { [ "$remoteVersTag" -eq "$localVersTag" ] && [ "$diffRC" -ne 0 ] ; }
   then
       for mountPoint in $(grep "$FW_UpdateCheckScript" /proc/mounts | awk -F' ' '{print $2}')
       do umount "$FW_UpdateCheckScript" 2>/dev/null
       done

       if grep -q "$FW_UpdateCheckScript" /proc/mounts
       then
           Say "${REDct}**ERROR**${NOct}: Unable to unmount \"$FW_UpdateCheckScript\"."
           rm -f "$dwnldGnutonWebsUpdateFilePath"
           return 1
       fi

       if ! mv -f "$dwnldGnutonWebsUpdateFilePath" "$fixedGnutonWebsUpdateFilePath" 2>/dev/null
       then
           Say "${REDct}**ERROR**${NOct}: Unable to install the fixed GNUton \"${FW_WebsUpdateFile}\" file."
           rm -f "$dwnldGnutonWebsUpdateFilePath"
           return 1
       fi

       if [ ! -s "$fixedGnutonWebsUpdateFilePath" ]
       then
           Say "${REDct}**ERROR**${NOct}: GNUton \"${FW_WebsUpdateFile}\" source file is missing before bind mount."
           return 1
       fi

       if [ ! -s "$FW_UpdateCheckScript" ]
       then
           Say "${REDct}**ERROR**${NOct}: Bind-mount target \"$FW_UpdateCheckScript\" does not exist."
           return 1
       fi

       if ! mount -o bind "$fixedGnutonWebsUpdateFilePath" "$FW_UpdateCheckScript"
       then
           Say "${REDct}**ERROR**${NOct}: Unable to bind-mount the fixed GNUton \"${FW_WebsUpdateFile}\" file."
           return 1
       fi
       Say "${YLWct}Set up a fixed version of the \"${FW_WebsUpdateFile}\" script file.${NOct}"
   else
       rm -f "$dwnldGnutonWebsUpdateFilePath"
   fi
   return 0
}

##----------------------------------------##
## Modified by Martinski W. [2026-Jun-11] ##
##----------------------------------------##
# Startup/Initialization operations done by possible concurrent processes #
_RunLockedInitializationChecks_()
{
   local retCode=0

   if ! _CleanUpOldLogFiles_
   then
       Say "${YLWct}*WARNING*${NOct}: Unable to clean up old firmware-update log files."
       retCode=1
   fi

   # Set variable to 'false' to stop the check #
   checkWebsUpdateScriptForGnuton="$isGNUtonFW"
   if ! _Gnuton_Check_Webs_Update_Script_
   then
       Say "${YLWct}*WARNING*${NOct}: Unable to check or install the GNUton \"${FW_WebsUpdateFile}\" patch."
       retCode=1
   fi

   return "$retCode"
}

if [ "$SCRIPT_BRANCH" = "master" ]
then SCRIPT_VERS_INFO=""
else SCRIPT_VERS_INFO="[$versionDev_TAG]"
fi

FW_InstalledVersion="$(_GetCurrentFWInstalledLongVersion_)"
FW_InstalledVerStr="${GRNct}${FW_InstalledVersion}${NOct}"
FW_NewUpdateVerInit=TBD

if _AcquireInitMutexFLock_
then
    _RunLockedInitializationChecks_
    _ReleaseInitMutexFLock_
else
    Say "${REDct}**ERROR**${NOct}: Unable to acquire the initialization lock. Exiting..."
    exit 1
fi

##----------------------------------------##
## Modified by Martinski W. [2025-Apr-07] ##
##----------------------------------------##
if [ $# -eq 0 ] || [ -z "$1" ] || \
   { [ $# -gt 1 ] && [ "$1" = "reload" ] ; }
then
   if ! _AcquireLock_ cliMenuLock
   then Say "Exiting..." ; exit 1
   fi

   inMenuMode=true
   _DoInitializationStartup_
   _CheckFor_VersionFile_

   if _AcquireLock_ cliFileLock
   then
       _CheckForNewScriptUpdates_
       _ReleaseLock_ cliFileLock
   fi
   if [ "$ScriptAutoUpdateSetting" = "ENABLED" ]
   then _AddScriptAutoUpdateCronJob_ ; fi

   _ConfirmCronJobForFWAutoUpdates_
   _CheckFor_WebGUI_Page_

   _MainMenu_ "$@"
   _DoExit_ 0
fi

##----------------------------------------##
## Modified by Martinski W. [2026-Feb-22] ##
##----------------------------------------##
if [ $# -gt 0 ]
then
   if ! _AcquireLock_ cliOptsLock
   then Say "Exiting..." ; exit 1
   fi

   [ "$1" = "amtmupdate" ] && isVerbose=false

   inMenuMode=false
   _DoInitializationStartup_ "$1"
   _ConfirmCronJobForFWAutoUpdates_ "$1"

   case "$1" in
       run_now)
           if _AcquireLock_ cliFileLock && \
              _AcquireMutexFLock_
           then
               _RunFirmwareUpdateNow_
               _RestoreLowMemoryState_
               _ReleaseLock_ cliFileLock
               _ReleaseMutexFLock_
           fi
           ;;
       processNodes) _ProcessMeshNodes_ false
           ;;
       addCronJob) _AddFWAutoUpdateCronJob_
           ;;
       scriptAUCronJob) _AddScriptAutoUpdateCronJob_
           ;;
       postRebootRun) _PostRebootRunNow_
           ;;
       postUpdateEmail) _PostUpdateEmailNotification_
           ;;
       about) _ShowAbout_
           ;;
       help) _ShowHelp_
           ;;
       checkupdates)
           if _AcquireLock_ cliFileLock
           then
               _CheckForNewScriptUpdates_ unattended
               _ReleaseLock_ cliFileLock
           fi
           ;;
       forceupdate)
           if _AcquireLock_ cliFileLock
           then
               _SCRIPT_UPDATE_ force
               _ReleaseLock_ cliFileLock
           fi
           ;;
       amtmupdate)
           shift
           ScriptUpdateFromAMTM "$@"
           _DoExit_ "$?"
           ;;
       develop) _ChangeToDev_
           ;;
       stable) _ChangeToStable_
           ;;
       startup) _DoStartupInit_
           ;;
       install) _DoInstallation_ "${2:-}"
           ;;
       uninstall) _DoUnInstallation_
           ;;
       service_event)
           if [ "$2" = "start" ]
           then
               case "$3" in
                   "${SCRIPT_NAME}uninstall" | \
                   "${SCRIPT_NAME}uninstall_keepConfig")
                       if [ "$3" = "${SCRIPT_NAME}uninstall_keepConfig" ]
                       then keepConfigFile=true
                       else keepConfigFile=false
                       fi
                       _DoUnInstallation_
                       sleep 1
                       ;;
                   "${SCRIPT_NAME}downloadchangelog")
                       if "$isGNUtonFW"
                       then
                           _ManageChangelogGnuton_ "webuidownload"
                       else
                           _ManageChangelogMerlin_ "webuidownload"
                       fi
                       ;;
                   "${SCRIPT_NAME}approvechangelog")
                       currApprovalStatus="$(Get_Custom_Setting "FW_New_Update_Changelog_Approval")"
                       if [ "$currApprovalStatus" = "BLOCKED" ]
                       then
                           Update_Custom_Settings "FW_New_Update_Changelog_Approval" "APPROVED"
                       elif [ "$currApprovalStatus" = "APPROVED" ]
                       then
                           Update_Custom_Settings "FW_New_Update_Changelog_Approval" "BLOCKED"
                       fi
                       ;;
                   "${SCRIPT_NAME}blockchangelog")
                       currApprovalStatus="$(Get_Custom_Setting "FW_New_Update_Changelog_Approval")"
                       if [ "$currApprovalStatus" = "APPROVED" ]
                       then
                           Update_Custom_Settings "FW_New_Update_Changelog_Approval" "BLOCKED"
                       elif [ "$currApprovalStatus" = "BLOCKED" ]
                       then
                           Update_Custom_Settings "FW_New_Update_Changelog_Approval" "APPROVED"
                       fi
                       ;;
                   "${SCRIPT_NAME}checkfwupdate" | \
                   "${SCRIPT_NAME}checkfwupdate_bypassDays")
                       if _AcquireLock_ cliFileLock && \
                          _AcquireMutexFLock_
                       then
                           if [ "$3" = "${SCRIPT_NAME}checkfwupdate_bypassDays" ]
                           then bypassPostponedDays=true
                           else bypassPostponedDays=false
                           fi
                           webguiMode=true
                           _RunFirmwareUpdateNow_
                           _RestoreLowMemoryState_
                           _ReleaseLock_ cliFileLock
                           _ReleaseMutexFLock_
                       fi
                       ;;
                   "${SCRIPT_NAME}scrptupdate" | \
                   "${SCRIPT_NAME}scrptupdate_force")
                       if _AcquireLock_ cliFileLock
                       then
                           if [ "$3" = "${SCRIPT_NAME}scrptupdate_force" ]
                           then _SCRIPT_UPDATE_ force unattended
                           else _CheckForNewScriptUpdates_ unattended
                           fi
                           _ReleaseLock_ cliFileLock
                       fi
                       ;;
                   "${SCRIPT_NAME}config" | \
                   "${SCRIPT_NAME}config_runLoginTest")
                       if _AcquireLock_ cliFileLock
                       then
                           if [ "$3" = "${SCRIPT_NAME}config_runLoginTest" ]
                           then runLoginCredentialsTest=true
                           else runLoginCredentialsTest=false
                           fi
                           _UpdateConfigFromWebUISettings_
                           _ConfirmCronJobForFWAutoUpdates_
                           _ReleaseLock_ cliFileLock
                       fi
                       ;;
                   *)
                       printf "${REDct}INVALID Parameters [$*].${NOct}\n"
                       ;;
               esac
           fi
           ;;
       *) printf "${REDct}INVALID Parameter [$*].${NOct}\n"
           ;;
   esac
   _DoExit_ 0
fi

#EOF#
#Signature: sigmon/1 project=MerlinAU file=MerlinAU.sh version=1.7.8 sig=ecdsa-p521-sha512 key=sha256:e267fdc7d8fc39c65075d81bc2fcf81acc6ce003f41048ca9dc690ddd1f8ab93 pq=ML-DSA-87 pqkey=sha256:f941a24e3d3d09c5e60fd4a0c62e3a26a04baa9c68c5590bbf928545ac1c9fb8
#Signed: 2027-01-01 18:10:59 UTC (v1.7.8)
#-----BEGIN ML-DSA-87 SIGNATURE-----
#dLcnFfwCtioRKfnyscIVchJIGk/Wtehs0b6gP0JrYkJm+3MEbUYu6GXiB7K6GQU8
#JI4jDZqUkCZp7SSYFk2KU6r1OISN6H40F589E3xaCfXz0duV2jejckHgNxu5aM4/
#xP4qq/4lkE+8gu8soHRqP04kIb1BsfxuhoIluYfOnf/ASEcE726ATj/yKaNdn89W
#HhEBj6sYGajzG01V62oIf9j41Tmb/th+tL69vXnv2T03wWS14vTg4DRBzNCcyrle
#r9bFeMAvZT9zGsh4uKLlxwyhiybgssRoSTvaW9rQv0xr8eCgevIBeYGHQ6qqMnZz
#nnbisAyv8RzCowUrVRQM7GS943lEZn+MP1TNxhafgRXiFjel7A/uQ2wE3pBOzpl/
#nNo/CGx5OrWEXGJFTol7eNeU9RGHlW9DlAmu8FqJ+aRsNpQ6M0RZPGNg3kUztAhs
#zxMmECO9NRbfJxfaR3Q+wEwhwpa6RNTzHALccOExfzGi1Jgy83fjL5HZJRsje7gs
#KvaVJ2qEHXOoYRNsrRuGwEkdn05GIqk5SbGsDt2oC1KUOZcluuOV3JSINwzpko2k
#5KI3R70DFCQB+VBKgHbTKEAmABnvRm7a0+hJAinUBWcuiFNI5gFthrohPvp+jQNM
#15ahLnS3HnoKVR5fr5AJ9a56VrV4nYfd0kTT9RW2SkT3FjTdckXvkT9kMe3hhrwU
#+ga/CpHAFHQvSrnhDwZwJlvoL6OwxzYnprmfROgm3xSTOEjCVWjO6RnHU1a3+r5E
#L7ybKwk9U3M87ppIpelrr5Gwl7/N6rwrglQfk/juaOfdsfV289+TJBNR7k6aML2F
#d0oM/uZX5AarUWSskvnULk2hzj3pzmGw4YPXG4PwGVCvs0dOIemQg3hnvCXRz0CA
#3C4cSxvRPDeH1Ke7nFZJPhjVhk/PKyWeoCbiWGSOOe4fZvDquJdDhW++zgMbyu88
#Gs6gfXWS7WRnzrM24w5frquM35icvEByxLVnNeuqFmTsQirv1dbx2CddQyzTE1O2
#uDPwugpFJbalf/+3f84O9WTj6a6dJ8ByHsSuraoN2b6+0vSea+AByK4tjx4DRwpV
#ZYjLd1Ykub1J2p9f5wrhNdrvAYUCLGEKZ3cOTurWBvKlomyIgNVkHrgrLNGkE1jv
#aSpPWQFCqMor17cuz07x96uPe2doPetPfssokswI8on8dXdtDoeuAwUEwzK6tKX0
#96pQlHoEvsDIeS9CZhIduySvgZUsKrIsax2aggtE/JlcR6cgRZn0G1I9KOcYzhBm
#jR0plrMpGTBO00s6ZZ3uNyUnemW/4KmHDJ1mFpwCG/PZ1NVJ6NJJTCm3MPMbP8+e
#Wiyn14DTplNxxIgyts6/EdbS6jVV2XqkRc+eTtA8/9tgrfFQWsJ+Gt6YKuv2AZ7E
#9kBTAGFbSGqJaxtRUtM1EX3n+vFGIvxYhogfKMoInvzgjeQNJBPvmyTdnAY+bJy5
#znBLJKzXA9pPG7I0/fOI5cBk/ojiKEmpzzGQFafcQ8bMI7+CFZ1lLPO70LEO0rJV
#XAQgazPLUH7dZQjNpcOuSzCozORkqQYYqdg0u1PIHF5KiXSGpAhYFW8E9dPL+sgk
#94FVe4yaQPprHhEWwX8jT1FWt2etIix0EMOk+5Z9/KjzOqxMAkPWrVAO2AXOIuQK
#IdE1ZUqLtvWyqNzzHPFI0YRy7I5uW5/xADNOEO2P/JzIW8oD4uJd9sRiBCKOvfMa
#mms0ksImeryabtXZa+YWbMuSZx0gsv77ahEgm6pMQIREMNmYTn92ZmK7J+MB+pHD
#4GKtb6Y4kX0kLGzIn2hvzllQIe2UMi0Gt//TAwZbeqIcDBN/SzEmoYQWg1HFVDiV
#xqJaXGH9bSG6VqKnFkf5J5t4oUFZ55DhFYK+ShbHbeYEmIgRzVCBCsLVAKnEsblw
#GVh+bv/WbtyhwduyGMCe8iYZAiy7OBdhc73jGA4MuxRyGHj0R6LuRUDhJSGt6Fvt
#jChaqs5OUY36Btcjjud/k+/ZVVKSPJU0RynjrP24VZpilg6AWOwvn15XpaqtcNZy
#LPPqsagjLrIu9vtcCsz5azNXfNpDcS8UP9wn5FvmzemdBEieyusFKt+3rwNPSuj1
#JhsnNOBJj6cihY21cDp45eXi1ludO+FExeckeHNrZjnox2j4LkkCH8KRug8ZWzzu
#prf+8kERZ4vgYyD6qxEH0NkTVVDaKuhJsGE1oFzysiW2auhgL2QmeCZ3jGza3INv
#i5fExlEcT37XxREA3k+HuTnqANxt2XyMp9NlA3DgLmteUfFnIwIRZZ7+XpPmPp74
#IDUGtIoB1S8CXRs3PgC3QDOh6ileMpdmOXcn+d335JzxottTvXY+9pBzhw2odJTd
#a9ypiVOJJKOndWNmnpmSmlhZ063ym5avAJKUV3be9jRSngCTlmGnlpIIC36Me8BI
#9fLejgP7fpNirxER8Xf43X0hrXbxHbu8iDLnzu3iPI9P5sHJHxbPAtqBCN5D6HXO
#cHNr5+lQqvHGHjsVeQ8yQa8rWCqNWDvyIf0PTk3QPNp8ohv/bZo+L/Bzc8w92deD
#GAVDOy0BWqL3ARQeKNE9f35kwLJDK8kKEpxvVbf6k7jf/OTna4XIAUpfcZYxklMD
#jNGvpOY+0muUGGUZ9UOJi4ohDgZrJYuCur6aSL/Ew4ONB9qKIiESbAHgUk6VrEHF
#Llr616ZdTrgfV5p1iwMGxoEc+ur1FFAzdH2nOjIVhJ7omOSSWbN/T0hRQkBS9F0n
#rqTlyr7FHgZh1XPc2Dj/LsGAa3NNxT0wO74GUB2z1nQcdeem8LBh7K2IFjBgfdVp
#/EsT7XMHCR59q+4Dj3ZdCgTj8AQSTIXOVa6EV3YpkwH6+T+HXYoaLMc0z+dPEq4v
#fXS0ds2vFz2mgwihdzzsJHb9N9J9SogX2m9pKvDcv85p5MH6CWSPc3Klnvo2ywaA
#YfTTjM+6wmvWZqEcdsTTIDMg8Ry9DsMHfy1aAbI9jprCaiCqxS80p7RaMu3lbjn+
#PRoTYLVhS3R5w0JxTiWQ7CorCRNFHsUG7Gyi0obyhCO3rVbI8sruJfl6INbKgOMy
#JWrfn9WGXiPVjZqiHtYJGw8l1bw2mX1eWXRKjFAahCMrGuGYJi72z5CBeS4fPtAT
#jYj4ESibSpxEMnG6VcRHtoWoLVuKDyOmadSOp3aqTLSXGvt6wn7DGy312RoH6t9V
#9B5IA6Cc6G77gmztd1NPWTep3NTSzaBSzzC2iPp2gr8l8XAjiROJnhsO3bPV4v0L
#dCZdQCmwN66m4Th33hEXmhXh1VWcOVP8PlzmlnOiASSJwPSPLpTETHKrmZyU+IIM
#Tlpelec4DI0YEtOucl2kqcPVANKq7Wwc/V5rUydaDrtKxWhxIdt/3wfGWwH4ueoV
#nkI1jgPvjuVIl4snx3Ckeb7dudeluhx9eH0PdOolAYUhuitVkyxhloL04Ng25kfu
#l4CQAItk7x1PzW5DFdcluUpPWWYUM/ZaBJjodBv4ypq68XUC/XvWzjPtgapLzazo
#44A1ntv5Cp6ZQq9ptJxCH03hZOLFfVKRpte0fiAcP1jn8PV0UPrTYu0h9rh4q6MA
#og05xlCE1fiBI+M5SKzY83MmMnjkWuA0jm8H9h1pHg8V9l8SKRRDV91MluLbwovG
#XPuxijUfHG1fP6Sxz4frEJm5i7NHWSx0WXVbkEM6Crvoxcz+AJAHgm/UPOy/YVSN
#0Z9Y9kI2LU1mxzKyQdpz2pe26i7/nl9+o0HpK/9ZY7POYGG5yiQ/qVwnir6Da0OT
#VIhLTmcDCMeJeBYweNZUUBj2OHEl/mRT0ZKKi3O6GC1DyCXszZHhoJTvUO0AVS3+
#sF2pVCmUgyMCJat9cnxwM1uQ6tAw85Y1WNe5yvgMH0A++QowyE1K3ZLcexYA+kxK
#NB5vKgGf3KYzyKNs1YzjntcPcZOUK0Cv0SDqXNJ5HQ085FccJlxPRGHiyYQ5QtH0
#fP4kELqVL1sj17fMpXxVEIaDr3WBLgEwQckM/hT1zLEB9Q/ycfbtliG0k/tP1Wu+
#VyTuW0UQdbJr474FJnlOK0Rxpc+QOxpJN4Nk3hIf5gh24xfPWT6v1kg9jzbmUPFU
#98+Kj/TaL0pW3Q8MSm0tRVGE4XDf7qAemJOdXg6oEd892D8pAB/SxHOVHn9i7Jk9
#qroqBofi5h7GneEzBXRD2m7Y4Lh+TnPQkhesyRel7/uO444Uk+Z7vHIgNWB0c5su
#JMRkNh4xbsqqtVuUAIAPwZ0gOPSv/FbhkVCjsUfY924YgLts5mBM8PrLbnMR+KCV
#gYjwpu5wXyji3F6iay750wUdd5b6LovZZ2dyX2P1YLzq1shqsw5j2xDJUecG2pkZ
#DAxHyo9SdDjY3kqw3Z9GxSfBjDhz9p1Qo+rp6GEA3kX3xbNINvpcw+qkiM+/xpbC
#LG9AGFGEvErV8Z9kNXuqOop+4m/5W5onVC+VO+SrezZTRqeJjX6AIUdj3DN4C7xw
#2Y8/JT8W0W0jtS5bhoB7cRDz7ho4/3+8OTbkf4Q82+LPdH7PX4xpYNzd3eAkKRau
#sbyxDW4vMccxNgWVE1PATawBygXF8dMm6FYEZK/RyheLzCycPPznYcVuCk8utAz8
#krwEd155VSlyFwWGnNWhh6lkFSKpPSH8CoVGeXiIAIJozWhUXccLuiT+J6r/qr8W
#MGbzBrgLAwLoxEbx0PlWwujMzBrV46ogsL97DMdB7aUCLFBSvZNKUhkKruFaYIWi
#d+GBGLH13MjXPzZn5603pITx5ol/Km1eMXUlaLVO1NLs11GieCfHNSNU0i/CTmVM
#9TvORmfktP6KR7qD2WvG3eHgolHaC0Bn/Qs0buB9FzS4iB/agi0N8Tj9CRNq9VcZ
#NF5qC/4UZAlF8nlxV+sMcsGCQH7m8rRmM5rI5QNPSVGl/oXx/m73wkOAv8aAuUNm
#lbX9QNn91kPlnRzQ16PjYtpQk4MW3DcLNCxWGBvo6SubqtRswPqwQzsk3S/qdng2
#+Sxijpzr8bI5aRbHFyVIG//4CUqIVeMGMutE3IwuXuKcjxTeQwpm+9VL+Sd3eZH2
#oGcnBelGNbnm4Qd7voS+kUygjcKQ8RC0HDFMJi6Q79zXVDcsDiZf7NmhMMXhtQb3
#BNx+fNwNYH/Dpg8mILBhRii+m+z9OtmwsqAyYQLtgxobYZqCCPOkB6NI+LFDK+0Q
#faQkZBilaO3HoVExwqFkayVlUg8TvuwdjI7x/vO7bk4yetoO64bRMbk6mHXYARtf
#TO5J/7RKPdeavQdH/2kTEDC1oMkI9O2IHDQO97orz9xrhUaM3nN7LWDiqC1kHfih
#fVtchiE2DXU+r2IBNefrjKTF5SAFZXlkpXGQRWPbxd86KUrJfh+t4zlhF7dl2/Xb
#o7qlLteufw5KjwnblEpssexDimeOUDYaISH/SzAnmzOR+pAJ48Zn92lRkyeH5/gS
#XJxkRprETeIMEzQobLGBbp736W4/2EPrdaGoa+7U/g/UpNd62+OJrCCRnOtpePZM
#uyB7K5brlFQ0JYzxvnDvsQ2K/oxhxCFtSb0gqhdWQuJsxh8QCPyiSMhQzbk27YXG
#tVaW+HVUzm2tLP9v01tHxleN2KGq4sweCa8F5t2g627xD9eD8u9Ku0rhSn6psy51
#SnuN7zjSfDXGriCvzgGItCkiAxIIMGcT63BdKAb3PC5KYFJjrDRW8LmFSxK7r35U
#Yc68fg6CuOdseCeCyM2Wd2/TlD7PLn6754nY9ngzoEytnuHiY6OBKtZgIi14L4u8
#da2VrL5RxUiSCmOaiUT3eZt7nHZpAuVCvyulekRzSwx9lkpR1ts7RKkiUc3+AA26
#EZVEZs7XA3tFSLF6U69OVfHIAB99mbRuTjam3H1tjMN9ju5tUkdLZco4NSfd+qXV
#kWzJRoCEgzslSkNDRYTkg23WGFQyZC+pVhDrfSDwJUKGoaICCKl68OXd++D2y/8v
#4G+Og1LmYujLgf3kvollb8BEBAhuYRF2KHJSJFbMaTnWa9NwXnIXL1oZ4x0GzstO
#gKMP+Zrenvj91LqmtbEVFcvaix89QwXfvlIoKxlGGwsvnRAtO2CSqDw+UGWJiqOw
#GlJgY3qJn6DG6PP4+RASaXix2AETQoejqvgmLj6bvd7u+gQrPk1eY4OdAAAAAAAA
#AAAAAAAAAAAAAAACCBAdIyoyOg==
#-----END ML-DSA-87 SIGNATURE-----
#-----BEGIN SIGNATURE-----
#MIGHAkEKtTJIRytxMPwio2fWmmXGMVJCxIO1Bf0aieenXji0je3uul/6Jp5iWpsn
#cG4RC9uE2e2N6PSA+gnwztCysm+twAJCAWQDztcN5qhqJORLQ5Jp7thyCnS5JRjg
#rh+GdhvnwgCIXLjfHF8OXDSMdPvQGW7V6Ki3O/rc7AAONAYe1vY1TGsH
#-----END SIGNATURE-----
