$CustomEnvDir = "C:\Users\RemoLaptop15\flutter_env"
if (Test-Path $CustomEnvDir) {
    $env:JAVA_HOME = Join-Path $CustomEnvDir "jdk"
    $env:ANDROID_HOME = Join-Path $CustomEnvDir "android-sdk"
    $env:PATH = "$(Join-Path $env:JAVA_HOME "bin");$(Join-Path $env:ANDROID_HOME "platform-tools");$(Join-Path $CustomEnvDir "flutter\bin");" + $env:PATH
}

Write-Host "--- Flutter Version ---"
flutter --version

Write-Host "`n--- Flutter Devices ---"
flutter devices
