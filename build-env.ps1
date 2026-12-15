# Dot-source before building: . .\build-env.ps1
# Sets variables for this PowerShell session only.
$root = $PSScriptRoot
$sdk = "$env:LOCALAPPDATA\Android\Sdk"

$env:LIBCLANG_PATH = "$root\deps\llvm\bin"
$env:JAVA_HOME = "$env:ProgramFiles\Android\Android Studio\jbr"
$env:ANDROID_HOME = $sdk
$env:ANDROID_NDK_HOME = "$sdk\ndk\25.2.9519653"
$env:ANDROID_NDK_ROOT = $env:ANDROID_NDK_HOME
$env:PATH = "$root\deps\cargo-tools\bin;$root\deps\llvm\bin;$sdk\platform-tools;$env:PATH"

foreach ($p in "$env:LIBCLANG_PATH\libclang.dll", "$env:JAVA_HOME\bin\keytool.exe", $env:ANDROID_NDK_HOME, "$sdk\platforms\android-32", "$root\deps\cargo-tools\bin\cargo-apk.exe", "$root\deps\android_openxr\arm64-v8a\libopenxr_loader.so") {
    if (-not (Test-Path $p)) { Write-Warning "Missing build dependency: $p" }
}
