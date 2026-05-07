# Build Keycloak Login Theme JAR
$themeVersion = "26.5.6"
$themeName = "auto-offensive-login-theme-$themeVersion"
$distDir = "dist-jar"
$jarPath = Join-Path $distDir "$themeName.jar"
$zipPath = Join-Path $distDir "$themeName.zip"

# Create dist directory
if (!(Test-Path $distDir)) {
    New-Item -ItemType Directory -Path $distDir | Out-Null
}

# Create ZIP file (JAR is just ZIP with .jar extension)
$pathsToClean = @($zipPath, $jarPath)
$pathsToClean | ForEach-Object {
    if (Test-Path $_) {
        Remove-Item -Force $_
    }
}

$compress = @{
    Path = "maven-resources"
    DestinationPath = $zipPath
    CompressionLevel = "Optimal"
}

Compress-Archive -Force @compress

Move-Item -Force $zipPath $jarPath

Write-Host "Theme JAR created successfully."
Write-Host ("File: {0}" -f $jarPath)
Write-Host ""
Write-Host "Deployment instructions:"
Write-Host ("1. Copy JAR to Keycloak: Copy-Item {0} -Destination C:\\path\\to\\keycloak\\providers\\" -f $jarPath)
Write-Host "2. Rebuild Keycloak: .\\keycloak\\bin\\kc.bat build"
Write-Host "3. Start Keycloak: .\\keycloak\\bin\\kc.bat start"
Write-Host "4. Set theme in Admin Console: Realm Settings -> Themes -> Login Theme = 'auto-offensive-login'"
Write-Host ""
Write-Host "JAR contents:"
Get-ChildItem -Path $jarPath -Recurse | ForEach-Object { Write-Host "  $_" }
