#!/bin/bash

##URL="https://github.com/yarnpkg/zpm/releases/download/v6.0.0-rc.25/yarn-x86_64-unknown-linux-musl.zip"
FILENAME="yarn-x86_64-unknown-linux-musl.zip"

echo "Installing Yarn Switch, version 6+"

if [[ ! $(command -v unzip) ]]; then
    echo "UNZIP must be installed."
    exit 1
fi

if [[ ! $(command -v lastversion) ]]; then
    echo "LASTVERSION (via pipx) must be installed."
    exit 1
fi

LATESTVERSION="$(lastversion --pre https://github.com/yarnpkg/zpm)"
echo "Latest Yarn Version: $LATESTVERSION"

##DOWNLOADURL="https://github.com/yarnpkg/zpm/releases/download/$LATESTVERSION/yarn-x86_64-unknown-linux-musl.zip"
##https://github.com/yarnpkg/zpm/releases/tag/v6.0.0-rc.25
AAA="v6.0.0-rc.25"
BBB="rc.25"

#echo "${var:8}"
FRONT="${LATESTVERSION:0:5}"
TAIL="${LATESTVERSION:5}"
echo "v$FRONT-$TAIL"

exit 0

DOWNLOADURL="https://github.com/yarnpkg/zpm/releases/tag/$AAA/yarn-x86_64-unknown-linux-musl.zip"


wget "$DOWNLOADURL"

#( cd /tmp; curl -s "$DOWNLOADURL" -O )

exit 0
