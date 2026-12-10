#!/usr/bin/env bash
set -eu
mkdir -p "$ANDROID_HOME/cmdline-tools"
cd /tmp
curl -fsSLo tools.zip https://dl.google.com/android/repository/commandlinetools-linux-15859902_latest.zip
unzip -q tools.zip
mv cmdline-tools "$ANDROID_HOME/cmdline-tools/latest"
SDK="$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager"
yes | "$SDK" --licenses > /dev/null
"$SDK" "platform-tools" "platforms;android-36"
