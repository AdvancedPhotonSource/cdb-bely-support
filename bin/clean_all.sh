#!/bin/bash

# Copyright (c) UChicago Argonne, LLC. All rights reserved.
# See LICENSE file.


cd "$(dirname "$0")/.." || exit 1
topDir=$(pwd)

rm -rf $topDir/java
rm -rf $topDir/ant
rm -rf $topDir/glassfish
rm -rf $topDir/python
rm -rf $topDir/mysql
rm -rf $topDir/anaconda
