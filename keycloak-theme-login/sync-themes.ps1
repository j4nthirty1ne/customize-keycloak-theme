# Sync themes from development to production source
# Run this before building JAR: .\sync-themes.ps1

param(
    [string]$Theme = "all"  # Specific theme or "all"
)

$ErrorActionPreference = "Stop"

# Directories
$devThemesDir = ".\server\themes"
$prodThemesDir = ".\maven-resources\theme"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Auto-Offensive Theme Sync Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verify directories exist
if (!(Test-Path $devThemesDir)) {
    Write-Host "❌ ERROR: Development themes directory not found: $devThemesDir" -ForegroundColor Red
    exit 1
}

if (!(Test-Path $prodThemesDir)) {
    Write-Host "❌ ERROR: Production themes directory not found: $prodThemesDir" -ForegroundColor Red
    exit 1
}

# Get all themes in dev directory
$devThemes = Get-ChildItem $devThemesDir -Directory | Where-Object { $_.Name -like "auto-offensive-*" }

if ($devThemes.Count -eq 0) {
    Write-Host "⚠️  WARNING: No development themes found" -ForegroundColor Yellow
    exit 1
}

$syncedCount = 0
$skippedCount = 0

foreach ($devTheme in $devThemes) {
    $themeName = $devTheme.Name
    
    # Skip if specific theme requested and not matching
    if ($Theme -ne "all" -and $themeName -ne $Theme) {
        continue
    }
    
    $devThemePath = Join-Path $devThemesDir $themeName
    $prodThemePath = Join-Path $prodThemesDir $themeName
    
    Write-Host ""
    Write-Host "Processing: $themeName" -ForegroundColor Green
    
    # Copy login folder
    if (Test-Path (Join-Path $devThemePath "login")) {
        Write-Host "  → Copying login theme..." -ForegroundColor Gray
        Copy-Item (Join-Path $devThemePath "login\*") `
                  (Join-Path $prodThemePath "login\") `
                  -Recurse -Force
        Write-Host "    ✓ Login copied" -ForegroundColor Green
    }
    
    # Copy resources
    if (Test-Path (Join-Path $devThemePath "resources")) {
        Write-Host "  → Copying resources (images, CSS)..." -ForegroundColor Gray
        Copy-Item (Join-Path $devThemePath "resources\*") `
                  (Join-Path $prodThemePath "resources\") `
                  -Recurse -Force
        Write-Host "    ✓ Resources copied" -ForegroundColor Green
    }
    
    # Copy META-INF if exists
    if (Test-Path (Join-Path $devThemePath "META-INF")) {
        Write-Host "  → Copying META-INF..." -ForegroundColor Gray
        Copy-Item (Join-Path $devThemePath "META-INF\*") `
                  (Join-Path $prodThemePath "META-INF\") `
                  -Recurse -Force
        Write-Host "    ✓ META-INF copied" -ForegroundColor Green
    }
    
    Write-Host "  ✅ $themeName synced successfully!" -ForegroundColor Green
    $syncedCount++
}

# Summary
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Sync Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✅ Themes synced: $syncedCount" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Verify changes in: $prodThemesDir" -ForegroundColor Yellow
Write-Host "  2. Build JAR: mvn clean package -DskipTests" -ForegroundColor Yellow
Write-Host "  3. Deploy: Copy target/keycloak-theme-login.jar to production" -ForegroundColor Yellow
Write-Host ""
Write-Host "✨ Sync complete!" -ForegroundColor Green
