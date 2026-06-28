# GirlConnect APK Build Utility
# Located in: C:\BiboyStuffs\Flutterflow\girlconnect\apks\build_apk.ps1

Write-Host "==========================================" -ForegroundColor Green
Write-Host "       GirlConnect APK Build Utility      " -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

# 1. Determine project root
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Resolve-Path (Join-Path $ScriptDir "..")
Write-Host "Project Root: $ProjectRoot" -ForegroundColor Cyan

# 2. Check for custom environment and auto-configure
$CustomEnvDir = "C:\Users\RemoLaptop15\flutter_env"
if (Test-Path $CustomEnvDir) {
    Write-Host "Detected custom environment at: $CustomEnvDir" -ForegroundColor Yellow
    
    $JdkPath = Join-Path $CustomEnvDir "jdk"
    $FlutterSdkPath = Join-Path $CustomEnvDir "flutter"
    $AndroidSdkPath = Join-Path $CustomEnvDir "android-sdk"
    
    if (Test-Path $JdkPath) {
        $env:JAVA_HOME = $JdkPath
        $env:PATH = "$(Join-Path $JdkPath "bin");" + $env:PATH
        Write-Host "JAVA_HOME set to: $env:JAVA_HOME" -ForegroundColor Gray
    }
    
    if (Test-Path $AndroidSdkPath) {
        $env:ANDROID_HOME = $AndroidSdkPath
        $env:PATH = "$(Join-Path $AndroidSdkPath "platform-tools");$(Join-Path $AndroidSdkPath "tools\bin");" + $env:PATH
        Write-Host "ANDROID_HOME set to: $env:ANDROID_HOME" -ForegroundColor Gray
    }

    if (Test-Path $FlutterSdkPath) {
        $env:PATH = "$(Join-Path $FlutterSdkPath "bin");" + $env:PATH
        Write-Host "Flutter path added to PATH." -ForegroundColor Gray
    }
}

# 3. Extract version from pubspec.yaml
$PubspecPath = Join-Path $ProjectRoot "pubspec.yaml"
$Version = "unknown"
if (Test-Path $PubspecPath) {
    $PubspecContent = Get-Content $PubspecPath -Raw
    if ($PubspecContent -match 'version:\s*([^\s#]+)') {
        $Version = $Matches[1].Trim()
        # Replace '+' with '_' to make it filename safe
        $VersionSafe = $Version -replace '\+', '_'
        
        # Extract build number (versionCode) after the +
        $BuildNumber = "1"
        if ($Version -match '\+([0-9]+)') {
            $BuildNumber = $Matches[1]
        }
        
        Write-Host "Detected Version: $Version (Build: $BuildNumber)" -ForegroundColor Cyan
    } else {
        Write-Host "Warning: Version not found in pubspec.yaml" -ForegroundColor Yellow
        $VersionSafe = "unknown"
        $BuildNumber = "1"
    }
} else {
    Write-Host "Error: pubspec.yaml not found at $PubspecPath" -ForegroundColor Red
    Exit 1
}

# 4. Check for Flutter installation
Write-Host "Checking if Flutter is installed..." -ForegroundColor Cyan
$FlutterPath = Get-Command flutter -ErrorAction SilentlyContinue
if (-not $FlutterPath) {
    Write-Host "Error: 'flutter' command not found in your PATH." -ForegroundColor Red
    Write-Host "Please make sure Flutter SDK is installed and added to your environment variables." -ForegroundColor Yellow
    Exit 1
}
Write-Host "Flutter found: $($FlutterPath.Source)" -ForegroundColor Green

# 5. Navigate to Project Root
Push-Location $ProjectRoot

# 6. Fetch dependencies
Write-Host "Running 'flutter pub get' to update dependencies..." -ForegroundColor Cyan
& flutter pub get
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error: 'flutter pub get' failed." -ForegroundColor Red
    Pop-Location
    Exit 1
}

# 7. Build APK
Write-Host "Building Release APK..." -ForegroundColor Cyan
Write-Host "This may take a few minutes..." -ForegroundColor Yellow
& flutter build apk --release
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error: Flutter build failed." -ForegroundColor Red
    Pop-Location
    Exit 1
}

# 8. Copy and rename APK
$BuildApkPath = Join-Path $ProjectRoot "build\app\outputs\flutter-apk\app-release.apk"
if (Test-Path $BuildApkPath) {
    $Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    # User requested gc_v<number>.apk based on the build number
    $NewApkName = "gc_v${BuildNumber}.apk"
    $DestinationPath = Join-Path $ScriptDir $NewApkName
    
    # Also save a timestamped versioned backup for history
    $BackupApkName = "gc_v${BuildNumber}-v${VersionSafe}-${Timestamp}.apk"
    $BackupPath = Join-Path $ScriptDir $BackupApkName
    
    Copy-Item -Path $BuildApkPath -Destination $DestinationPath -Force
    Copy-Item -Path $BuildApkPath -Destination $BackupPath -Force
    
    Write-Host "`n==========================================" -ForegroundColor Green
    Write-Host "Build Successful!" -ForegroundColor Green
    Write-Host "Target APK generated: $DestinationPath" -ForegroundColor Green
    Write-Host "Backup copy saved: $BackupPath" -ForegroundColor Green
    Write-Host "==========================================" -ForegroundColor Green
} else {
    Write-Host "Error: Built APK not found at expected path: $BuildApkPath" -ForegroundColor Red
}

Pop-Location
