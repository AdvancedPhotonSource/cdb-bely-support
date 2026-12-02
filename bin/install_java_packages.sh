#!/bin/bash

# Copyright (c) UChicago Argonne, LLC. All rights reserved.
# See LICENSE file.


cd "$(dirname "$0")/.." || exit 1
topDir=$(pwd)
binDir=$topDir/bin

$binDir/install_java.sh || exit 1
$binDir/install_ant.sh || exit 1
$binDir/install_glassfish.sh || exit 1
