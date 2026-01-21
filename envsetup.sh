#!/bin/bash
#
# Prime-Roms Build Environment Setup Script
#

# Add common functions
function hmm() {
    echo "Prime-Roms build environment initialized!"
}

# Lunch command for selecting device
function lunch() {
    echo "Available products:"
    echo "1. Prime_zenlte-userdebug"
    echo
    read -p "Select product (enter number): " choice

    case $choice in
        1)
            export TARGET_PRODUCT=lineage_zenlte
            export TARGET_BUILD_VARIANT=userdebug
            ;;
        *)
            echo "Invalid choice!"
            ;;
    esac
    echo "Lunch: $TARGET_PRODUCT-$TARGET_BUILD_VARIANT"
}

# Addpath for build tools
function addpath() {
    export PATH=$PWD/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/bin:$PATH
}

# Call default
hmm
