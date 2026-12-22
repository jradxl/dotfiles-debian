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

FRONT="${LATESTVERSION:0:5}"
MIDDLE="${LATESTVERSION:5:2}"
TAIL="${LATESTVERSION:7:2}"
COMPOSITE="v$FRONT-$MIDDLE.$TAIL"

echo "$FRONT"
echo "$MIDDLE"
echo "$TAIL"

echo "$FRONT-$MIDDLE.$TAIL"

DOWNLOADURL="https://github.com/yarnpkg/zpm/releases/tag/$COMPOSITE/yarn-x86_64-unknown-linux-musl.zip"
echo "$DOWNLOADURL"

#wget "$DOWNLOADURL"

#( cd /tmp; curl -s "$DOWNLOADURL" -O )

exit 0
