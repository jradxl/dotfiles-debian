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

curl -sS https://repo.yarnpkg.com/install | bash

echo ""
echo "Might as well use the Yarn Switch installer, but"
echo "it tries to update .bashrc, which is now set readOnly."

exit 0

LATESTVERSION="$(lastversion --pre https://github.com/yarnpkg/zpm)"
echo "Latest Yarn Version: $LATESTVERSION"

##This is unbelievable!!
FRONT="${LATESTVERSION:0:5}"
MIDDLE="${LATESTVERSION:5:2}"
TAIL="${LATESTVERSION:7:2}"
COMPOSITE="v$FRONT-$MIDDLE.$TAIL"
#echo "$FRONT"
#echo "$MIDDLE"
#echo "$TAIL"
#echo "$COMPOSITE"

DOWNLOADURL="https://github.com/yarnpkg/zpm/releases/download/$COMPOSITE/$FILENAME"

DEST="$HOME/.yarn"
rm -rf $DEST

( cd /tmp; wget -q "$DOWNLOADURL"; unzip -oqq "$FILENAME";  rm -rf "$FILENAME";)
( cd /tmp; ./yarn switch postinstall -H "/tmp")
( cd /tmp; mv -f ./.yarn "$HOME")

echo "And moved to $DEST"
echo "Finished."

exit 0
