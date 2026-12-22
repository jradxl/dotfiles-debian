#!/bin/bash

URL="https://github.com/yarnpkg/zpm/releases/download/v6.0.0-rc.25/yarn-x86_64-unknown-linux-musl.zip"


echo "Installing Yarn Switch, version 6+"

if [[ ! $(command -v unzip) ]]; then
    echo "UNZIP must be installed."
    exit 1
fi

curl -L "$URL" -O

exit 0
