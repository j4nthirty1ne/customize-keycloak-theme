#!/usr/bin/env powershell
# Build JAR package for Keycloak login theme

param(
    [string]$OutputPath = "./target"
)

$ErrorActionPreference = "Stop"

# Create output directory if it doesn't exist
if (!(Test-Path $OutputPath)) {
    New-Item -ItemType Directory -Path $OutputPath | Out-Null
}
$outputAbs = (Resolve-Path $OutputPath).Path

$jarName = "auto-offensive-keycloak-theme-1.0.0.jar"
$jarPath = Join-Path $outputAbs $jarName

# Prepare the JAR contents in a staging directory
$stagingDir = Join-Path $OutputPath "jar-staging"
if (Test-Path $stagingDir) {
    Remove-Item -Recurse -Force $stagingDir
}
New-Item -ItemType Directory -Path $stagingDir | Out-Null

# Copy maven-resources (theme configuration)
Copy-Item -Path "./maven-resources/*" -Destination $stagingDir -Recurse -Force

# Create theme login directory structure if not exists
$loginThemeDir = Join-Path $stagingDir "theme/auto-offensive-login/login"
if (!(Test-Path $loginThemeDir)) {
    New-Item -ItemType Directory -Path $loginThemeDir | Out-Null
}

# Create theme.properties file for login theme
$themePropertiesPath = Join-Path $loginThemeDir "theme.properties"
@"
# Auto-Offensive Keycloak Login Theme
parent=base
import=common/keycloak
libs=patternfly
"@ | Set-Content -Path $themePropertiesPath

# Copy dist files to resources/assets to match Keycloak url.resourcesPath usage
$resourcesDir = Join-Path $loginThemeDir "resources"
if (Test-Path $resourcesDir) {
    Remove-Item -Recurse -Force $resourcesDir
}
New-Item -ItemType Directory -Path $resourcesDir | Out-Null

$assetsDir = Join-Path $resourcesDir "assets"
New-Item -ItemType Directory -Path $assetsDir | Out-Null
Copy-Item -Path "./dist/assets/*" -Destination $assetsDir -Recurse -Force

# Resolve built entry assets from Vite output
$mainCss = Get-ChildItem -Path $assetsDir -Filter "main-*.css" | Select-Object -First 1
$mainJs = Get-ChildItem -Path $assetsDir -Filter "main-*.js" | Where-Object { $_.Name -notlike "*.map" } | Select-Object -First 1

if (-not $mainCss -or -not $mainJs) {
    throw "Could not find built main CSS/JS assets under dist/assets. Run npm run build first."
}

# Create login.ftl file
$indexFtlPath = Join-Path $loginThemeDir "login.ftl"
 $loginTemplate = @'
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Auto-Offensive - Login</title>
    <link rel="stylesheet" href="${url.resourcesPath}/assets/__MAIN_CSS__">
</head>
<body>
    <script>
      window.AUTO_OFFENSIVE_LOGIN_PROPS = {
        url: {
          loginAction: "${url.loginAction?js_string}",
          loginResetCredentialsUrl: "${(url.loginResetCredentialsUrl!'')?js_string}",
          registrationUrl: "${(url.registrationUrl!'')?js_string}"
        },
        realm: { displayName: "${realm.displayName?js_string}" }
      };
    </script>
    <div id="app"></div>
    <script type="module" src="${url.resourcesPath}/assets/__MAIN_JS__"></script>
</body>
</html>
'@

$loginTemplate = $loginTemplate.Replace("__MAIN_CSS__", $mainCss.Name)
$loginTemplate = $loginTemplate.Replace("__MAIN_JS__", $mainJs.Name)
$loginTemplate | Set-Content -Path $indexFtlPath

# Create JAR using Java's jar tool so entry paths are portable (forward slashes)
if (Test-Path $jarPath) {
    Remove-Item $jarPath
}

Push-Location $stagingDir
try {
    $javaExe = (Get-Command java -ErrorAction Stop).Source
    $candidateJarPaths = @(
        (Join-Path (Split-Path $javaExe -Parent) "jar.exe"),
        "C:\\Program Files\\Java\\jdk-17\\bin\\jar.exe"
    )
    if ($env:JAVA_HOME) {
        $candidateJarPaths += (Join-Path $env:JAVA_HOME "bin\\jar.exe")
    }
    $candidateJarPaths = $candidateJarPaths | Where-Object { $_ -and $_.Trim() -ne "" }

    $jarExe = $candidateJarPaths | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $jarExe) {
        $jarExe = Get-ChildItem "C:\\Program Files\\Java" -Recurse -Filter "jar.exe" -ErrorAction SilentlyContinue |
            Select-Object -First 1 -ExpandProperty FullName
    }
    if (-not $jarExe) {
        throw "Could not locate jar.exe. Install a full JDK or set JAVA_HOME."
    }

    & $jarExe --create --file $jarPath .
    if ($LASTEXITCODE -ne 0) {
        throw "jar command failed with exit code $LASTEXITCODE"
    }
}
finally {
    Pop-Location
}

# Clean up staging
Remove-Item -Recurse -Force $stagingDir

Write-Host "JAR package created successfully: $jarPath"
Write-Host "   Size: $(((Get-Item $jarPath).Length / 1MB).ToString('F2')) MB"
