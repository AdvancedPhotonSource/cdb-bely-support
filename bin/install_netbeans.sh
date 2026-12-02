#!/bin/bash

# Copyright (c) UChicago Argonne, LLC. All rights reserved.
# See LICENSE file.

CDB_BELY_SUPPORT_HOST_ARCH=$(uname -sm | tr -s '[:upper:][:blank:]' '[:lower:][\-]')

cd "$(dirname "$0")/.." || exit 1
topDir=$(pwd)
# shellcheck source=bin/versions.sh
. "$topDir/bin/versions.sh"

NETBEANS_ZIP_FILE=netbeans-$NETBEANS_VERSION-bin.zip
# archive.apache.org keeps every release; dlcdn only carries the latest.
DOWNLOAD_URL=https://archive.apache.org/dist/netbeans/netbeans/$NETBEANS_VERSION/$NETBEANS_ZIP_FILE

srcDir=$topDir/src
buildDir=$topDir/build
netbeansDir=$topDir/netbeans

netbeansInstallDir=$netbeansDir/netbeans-$NETBEANS_VERSION

mkdir -p $srcDir
mkdir -p $netbeansDir

cd $srcDir || exit 1
if [ ! -f $NETBEANS_ZIP_FILE ]; then
    echo "Retrieving $DOWNLOAD_URL"
    curl -f -L -O $DOWNLOAD_URL || { rm -f $NETBEANS_ZIP_FILE; exit 1; }
fi

if [ ! -f $NETBEANS_ZIP_FILE ]; then
    echo "File $srcDir/$NETBEANS_ZIP_FILE not found."
    exit 1
fi

mkdir -p $buildDir
cd $buildDir || exit 1

echo "Unpacking $NETBEANS_ZIP_FILE"
mkdir -p "$(dirname "$netbeansInstallDir")"
cd "$(dirname "$netbeansInstallDir")" || exit 1
rm -rf "$(basename "$netbeansInstallDir")"
unzip -q $srcDir/$NETBEANS_ZIP_FILE
mv netbeans "$(basename "$netbeansInstallDir")"

# Run the IDE on the support JDK so the project's default platform can compile --release $JAVA_FEATURE_VERSION.
supportJdkDir=$topDir/java/$CDB_BELY_SUPPORT_HOST_ARCH
if [ -d $supportJdkDir ]; then
    echo "Setting netbeans_jdkhome to $supportJdkDir"
    sed -i.bak "s?^#netbeans_jdkhome=.*?netbeans_jdkhome=\"$supportJdkDir\"?" $netbeansInstallDir/etc/netbeans.conf && rm -f $netbeansInstallDir/etc/netbeans.conf.bak
fi

# Create symlink to current netbeans
rm -f currentNetbeans
ln -s $netbeansInstallDir currentNetbeans

echo "Netbeans installation done"
