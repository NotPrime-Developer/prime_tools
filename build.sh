#!/bin/bash
source build/envsetup.sh
lunch lineage_zenlte-userdebug
make bacon -j$(nproc)
