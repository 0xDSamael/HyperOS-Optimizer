@echo off
setlocal enabledelayedexpansion
title HyperFlow-Optimizer v3.2 [0xDSamael]
mode con: cols=88 lines=48
color 0b

:CHECK_ADB
cls
echo.
echo  HYPERFLOW-OPTIMIZER v3.2
echo ================================================================================
where adb >nul 2>&1
if errorlevel 1 (
    echo [ERROR] adb.exe not found in PATH or current directory.
    pause & exit /b 1
)

adb get-state >nul 2>&1
if errorlevel 1 (
    echo [WAITING] Connect device and tap "Allow USB Debugging" on your screen...
    adb wait-for-device
)
echo [CONNECTED] Device authorized.
echo.

echo  [1] Run Interactive Optimization (Step-by-Step Y/N Prompts)
echo  [2] Run ART App Compilation (bg-dexopt-job - takes 1-3 mins)
echo  [3] Restore All Debloated Packages (Undo)
echo  [4] Exit
echo.
set "menu="
set /p menu="Select an option [1-4]: "

if "%menu%"=="1" goto :OPTIMIZE
if "%menu%"=="2" goto :DEXOPT
if "%menu%"=="3" goto :RESTORE
exit /b 0

:OPTIMIZE
echo.
echo [1/6] THERMAL & FPS LIMITERS
echo --------------------------------------------------------------------------------
echo [INFO] PowerKeeper, Security Center, and Find Device are preserved for stability.
set "ans="
set /p ans="[PROMPT] Remove Joyose (Thermal/FPS Limiter)? (y/n): "
if /i "%ans%"=="y" (
    call :REMOVE_PKG "com.xiaomi.joyose" "Joyose (Thermal/FPS Limiter)"
) else (
    echo [SKIPPED] Section 1 skipped by user.
)
echo.

echo [2/6] BACKGROUND TELEMETRY, ADS & OEM STUBS (Safe - No User Apps Removed)
echo --------------------------------------------------------------------------------
echo Includes: MIUI Daemon/Analytics, MSA Ads, Quick Apps, Yellow Pages, AI Engine,
echo           Facebook background stubs (keeps main FB app), Netflix/Windows stubs,
echo           and Google Ad/Telemetry services.
set "ans="
set /p ans="[PROMPT] Remove background telemetry, ads & OEM stubs? (y/n): "
if /i "%ans%"=="y" (
    :: XIAOMI TELEMETRY, ADS & SERVICES
    call :REMOVE_PKG "com.miui.daemon" "MIUI Daemon"
    call :REMOVE_PKG "com.miui.analytics" "MIUI Analytics"
    call :REMOVE_PKG "com.miui.msa.global" "MSA (System Ads)"
    call :REMOVE_PKG "com.miui.bugreport" "MIUI Feedback"
    call :REMOVE_PKG "com.miui.klo.bugreport" "KLO Bugreport"
    call :REMOVE_PKG "com.miui.miservice" "Xiaomi Services & Feedback"
    call :REMOVE_PKG "com.miui.hybrid" "Quick Apps"
    call :REMOVE_PKG "com.miui.hybrid.accessory" "Quick Apps Data Service"
    call :REMOVE_PKG "com.miui.yellowpage" "Xiaomi Yellow Pages"
    call :REMOVE_PKG "com.xiaomi.payment" "Mi Coin"
    call :REMOVE_PKG "com.xiaomi.aicr" "Xiaomi AI Engine"

    :: BACKGROUND META / OEM STUBS (Main Facebook app is NOT in this group)
    call :REMOVE_PKG "com.facebook.appmanager" "Facebook App Manager (Stub)"
    call :REMOVE_PKG "com.facebook.services" "Facebook Services (Stub)"
    call :REMOVE_PKG "com.facebook.system" "Facebook System (Stub)"
    call :REMOVE_PKG "com.microsoft.appmanager" "Link to Windows Stub"
    call :REMOVE_PKG "com.netflix.partner.activation" "Netflix Partner Stub"

    :: GOOGLE & AOSP BACKGROUND SERVICES
    call :REMOVE_PKG "com.google.android.adservices.api" "Android Ad Privacy Sandbox"
    call :REMOVE_PKG "com.google.android.federatedcompute" "Google Federated Compute"
    call :REMOVE_PKG "com.google.android.as.oss" "Private Compute Services"
    call :REMOVE_PKG "com.google.android.printservice.recommendation" "Print Service Recommendation"
    call :REMOVE_PKG "com.android.bookmarkprovider" "Bookmark Provider"
    call :REMOVE_PKG "com.android.bips" "Built-in Print Service"
    call :REMOVE_PKG "com.android.traceur" "System Tracing"
    call :REMOVE_PKG "com.android.egg" "Android Easter Egg"
) else (
    echo [SKIPPED] Section 2 skipped by user.
)
echo.

echo [3/6] STOCK STORES & SECONDARY SYSTEM UTILITIES
echo --------------------------------------------------------------------------------
echo Includes: GetApps, Game Center, Mi Browser, Google One, Google TV, Google News,
echo           Digital Wellbeing, and Personal Safety.
set "ans="
set /p ans="[PROMPT] Remove stock stores & secondary utilities? (y/n): "
if /i "%ans%"=="y" (
    call :REMOVE_PKG "com.xiaomi.mipicks" "Xiaomi GetApps"
    call :REMOVE_PKG "com.xiaomi.glgm" "Xiaomi Game Center"
    call :REMOVE_PKG "com.mi.globalbrowser" "Mi Browser"
    call :REMOVE_PKG "com.google.android.apps.subscriptions.red" "Google One"
    call :REMOVE_PKG "com.google.android.videos" "Google TV"
    call :REMOVE_PKG "com.google.android.apps.magazines" "Google News"
    call :REMOVE_PKG "com.google.android.apps.wellbeing" "Digital Wellbeing"
    call :REMOVE_PKG "com.google.android.apps.safetyhub" "Personal Safety"
) else (
    echo [SKIPPED] Section 3 skipped by user.
)
echo.

echo [4/6] USER-FACING APPS (Most Likely Retained)
echo --------------------------------------------------------------------------------
echo Includes: Facebook (Main App), TikTok, Spotify, YouTube Music, Google Meet,
echo           Mi Music, ShareMe, Shopee, Lazada, Amazon, Booking, LinkedIn,
echo           and Block Blast.
set "ans="
set /p ans="[PROMPT] Remove pre-installed user-facing social, media & shopping apps? (y/n): "
if /i "%ans%"=="y" (
    call :REMOVE_PKG "com.facebook.katana" "Facebook (Main App)"
    call :REMOVE_PKG "com.zhiliaoapp.musically" "TikTok"
    call :REMOVE_PKG "com.spotify.music" "Spotify"
    call :REMOVE_PKG "com.google.android.youtube.music" "YouTube Music"
    call :REMOVE_PKG "com.google.android.apps.tachyon" "Google Meet"
    call :REMOVE_PKG "com.miui.player" "Mi Music"
    call :REMOVE_PKG "com.xiaomi.midrop" "ShareMe"
    call :REMOVE_PKG "com.shopee.ph" "Shopee PH"
    call :REMOVE_PKG "com.lazada.android" "Lazada"
    call :REMOVE_PKG "com.amazon.mShop.android.shopping" "Amazon Shopping"
    call :REMOVE_PKG "com.booking" "Booking.com"
    call :REMOVE_PKG "com.linkedin.android" "LinkedIn"
    call :REMOVE_PKG "com.block.juggle" "Block Blast"
) else (
    echo [SKIPPED] Section 4 skipped by user.
)
echo.

echo [5/6] XIAOMI CLOUD & SYNC SERVICES
echo --------------------------------------------------------------------------------
echo Warning: Say N if you sync Gallery, Notes, or Contacts to Xiaomi Cloud.
set "ans="
set /p ans="[PROMPT] Remove Xiaomi Cloud & Cloud Backup? (y/n): "
if /i "%ans%"=="y" (
    call :REMOVE_PKG "com.miui.cloudservice" "Xiaomi Cloud"
    call :REMOVE_PKG "com.miui.cloudbackup" "Xiaomi Cloud Backup"
    call :REMOVE_PKG "com.xiaomi.micloud.sdk" "Mi Cloud SDK"
) else (
    echo [SKIPPED] Section 5 skipped by user.
)
echo.

echo [6/6] GRAPHICS ENGINE & PERSISTENT SYSTEM TWEAKS
echo --------------------------------------------------------------------------------
set "ans="
set /p ans="[PROMPT] Enable Vulkan UI Rendering (skiavk - session-only until reboot)? (y/n): "
if /i "%ans%"=="y" (
    adb shell setprop debug.hwui.renderer skiavk
    echo [DONE] SkiaVK applied to newly launched apps ^(resets on reboot^).
) else (
    adb shell setprop debug.hwui.renderer ""
    echo [SKIPPED] Default UI renderer kept.
)

set "ans="
set /p ans="[PROMPT] Apply persistent tweaks (Disable Phantom Process Killer, Enable App Freezer, 0.5x Animations)? (y/n): "
if /i "%ans%"=="y" (
    adb shell "/system/bin/device_config put activity_manager max_phantom_processes 2147483647" >nul 2>&1
    adb shell settings put global settings_enable_monitor_phantom_procs false >nul 2>&1
    adb shell device_config put activity_manager_native_boot use_freezer true >nul 2>&1
    adb shell settings put global window_animation_scale 0.5
    adb shell settings put global transition_animation_scale 0.5
    adb shell settings put global animator_duration_scale 0.5
    echo [DONE] Persistent system tweaks applied.
) else (
    echo [SKIPPED] System tweaks skipped by user.
)

echo.
echo ================================================================================
echo     OPTIMIZATION COMPLETE!
echo     Tip: Turn OFF "Memory Extension" in Additional Settings for best RAM speed.
echo     GitHub: github.com/0xDSamael/HyperFlow-Optimizer
echo ================================================================================
pause
goto :CHECK_ADB

:DEXOPT
echo.
echo [RUNNING] Compiling bytecode for all installed packages. Do not unplug...
adb shell cmd package bg-dexopt-job
echo [DONE] Compilation complete.
pause
goto :CHECK_ADB

:RESTORE
echo.
echo [RESTORING] Re-installing all supported packages for user 0...
for %%p in (
    com.xiaomi.joyose
    com.miui.daemon
    com.miui.analytics
    com.miui.msa.global
    com.miui.bugreport
    com.miui.klo.bugreport
    com.miui.miservice
    com.miui.hybrid
    com.miui.hybrid.accessory
    com.miui.yellowpage
    com.xiaomi.payment
    com.xiaomi.aicr
    com.facebook.appmanager
    com.facebook.services
    com.facebook.system
    com.microsoft.appmanager
    com.netflix.partner.activation
    com.google.android.adservices.api
    com.google.android.federatedcompute
    com.google.android.as.oss
    com.google.android.printservice.recommendation
    com.android.bookmarkprovider
    com.android.bips
    com.android.traceur
    com.android.egg
    com.xiaomi.mipicks
    com.xiaomi.glgm
    com.mi.globalbrowser
    com.google.android.apps.subscriptions.red
    com.google.android.videos
    com.google.android.apps.magazines
    com.google.android.apps.wellbeing
    com.google.android.apps.safetyhub
    com.facebook.katana
    com.zhiliaoapp.musically
    com.spotify.music
    com.google.android.youtube.music
    com.google.android.apps.tachyon
    com.miui.player
    com.xiaomi.midrop
    com.shopee.ph
    com.lazada.android
    com.amazon.mShop.android.shopping
    com.booking
    com.linkedin.android
    com.block.juggle
    com.miui.cloudservice
    com.miui.cloudbackup
    com.xiaomi.micloud.sdk
) do (
    adb shell cmd package install-existing %%p >nul 2>&1
)
echo [DONE] All packages restored.
pause
goto :CHECK_ADB

:REMOVE_PKG
set "pkg=%~1"
set "label=%~2"
set "res="
for /f "delims=" %%i in ('adb shell pm uninstall --user 0 %pkg% 2^>^&1') do set "res=%%i"
if /i "!res!"=="Success" (
    echo [REMOVED] !label!
) else (
    echo [NOT FOUND] !label!
)
goto :eof
