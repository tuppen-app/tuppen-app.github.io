P=io.github.tuppen_app; S="adb shell"; shot() { adb exec-out screencap -p > res/$1.png; }
# The page must not count this visit or touch the scoreboards and the gallery.
echo 'chrome --disable-fre --no-first-run --no-default-browser-check --host-resolver-rules="MAP silverpenis.goatcounter.com 127.0.0.1,MAP firestore.googleapis.com 127.0.0.1,MAP identitytoolkit.googleapis.com 127.0.0.1,MAP securetoken.googleapis.com 127.0.0.1"' > cl
adb push cl /data/local/tmp/chrome-command-line; $S chmod 644 /data/local/tmp/chrome-command-line; $S am set-debug-app --persistent com.android.chrome
$S dumpsys package com.android.chrome | grep -m1 versionName
B=$(ls -d "$ANDROID_HOME"/build-tools/* | sort -V | tail -1); F=$("$B"/apksigner verify --print-certs res/app-trial.apk | grep -o 'SHA-256 digest: .*' | awk '{print $3}' | tr a-f A-F | sed 's/../&:/g;s/:$//')
for i in $(seq 30); do curl -s https://tuppen-app.github.io/.well-known/assetlinks.json | grep -q "$F" && echo "fingerprint is at the address" && break; sleep 8; done
adb install res/app-trial.apk
adb logcat -c; $S am start -W -n $P/com.google.androidbrowserhelper.trusted.LauncherActivity; sleep 1; shot 1-start; sleep 25; shot 2-open
$S dumpsys activity activities | grep -m3 -i "topResumed\|mResumed"
adb logcat -d > res/log.txt; grep -E 'AndroidRuntime|TWALauncher|TrustedWeb|OriginVerif|DigitalAsset' res/log.txt | cut -c1-240 | tail -30; $S pm get-app-links $P
$S input keyevent HOME; sleep 2; $S am start -n $P/com.google.androidbrowserhelper.trusted.LauncherActivity; sleep 8; shot 3-again
$S input tap 324 2250; sleep 4; shot 4-play
$S input keyevent HOME; sleep 2; $S input swipe 540 1900 540 400 200; sleep 3; shot 5-apps
$S svc wifi disable; $S svc data disable; $S am force-stop com.android.chrome; $S am force-stop $P; sleep 2; $S am start -n $P/com.google.androidbrowserhelper.trusted.LauncherActivity; sleep 15; shot 6-offline
