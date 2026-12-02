#!/bin/bash

# Copyright (c) UChicago Argonne, LLC. All rights reserved.
# See LICENSE file.


cd "$(dirname "$0")/.." || exit 1
topDir=$(pwd)
binDir=$topDir/bin

$binDir/install_java_packages.sh || exit 1