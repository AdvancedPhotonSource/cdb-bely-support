#!/bin/bash

# Copyright (c) UChicago Argonne, LLC. All rights reserved.
# See LICENSE file.

cd "$(dirname "$0")/.." || exit 1
topDir=$(pwd)
# shellcheck source=bin/versions.sh
. "$topDir/bin/versions.sh"

srcDir=$topDir/src
buildDir=$topDir/build
antInstallDir=$topDir/ant
antFileName=apache-ant-${ANT_VERSION}-bin.tar.gz
DOWNLOAD_URL=https://archive.apache.org/dist/ant/binaries/$antFileName

mkdir -p $srcDir
cd $srcDir || exit 1
if [ ! -f $antFileName ]; then
    echo "Retrieving $DOWNLOAD_URL"
    curl -f -L -O $DOWNLOAD_URL || { rm -f $antFileName; exit 1; }
fi


if [ -f $antFileName ]; then
    mkdir -p $buildDir

    # Install ant
    rm -rf $antInstallDir
    cd $buildDir || exit 1
    echo Installing ant $ANT_VERSION
    tar zxf $srcDir/$antFileName
    mv apache-ant* $antInstallDir
else
    echo "File: $srcDir/$antFileName was not found"
    exit 1
fi
