# Script to find Flutter SDK and add to local.properties
Write-Host "Searching for Flutter SDK..."

# Common Flutter SDK locations
$commonPaths = @(
    "$env:USERPROFILE\flutter",
    "$env:USERPROFILE\src\flutter",
    "C:\src\flutter",
    "C:\flutter",
    "$env:LOCALAPPDATA\flutter",
    "$env:ProgramFiles\flutter"
)

$flutterPath = $null

# Check if flutter command is available
try {
    $flutterVersion = & flutter --version 2>$null
    if ($flutterVersion) {
        $flutterWhich = & where.exe flutter 2>$null
        if ($flutterWhich) {
            $flutterBinPath = Split-Path -Parent $flutterWhich
            $flutterPath = Split-Path -Parent $flutterBinPath
            Write-Host "Found Flutter SDK via PATH: $flutterPath"
        }
    }
} catch {
    Write-Host "Flutter not found in PATH, searching common locations..."
}

# Search common paths
if (-not $flutterPath) {
    foreach ($path in $commonPaths) {
        if (Test-Path "$path\bin\flutter.bat") {
            $flutterPath = $path
            Write-Host "Found Flutter SDK: $flutterPath"
            break
        }
    }
}

if ($flutterPath) {
    $localPropertiesPath = "local.properties"
    $content = Get-Content $localPropertiesPath -Raw -ErrorAction SilentlyContinue
    
    if ($content -notmatch "flutter\.sdk=") {
        $flutterSdkLine = "flutter.sdk=$flutterPath"
        Add-Content -Path $localPropertiesPath -Value "`n# Flutter SDK location" -NoNewline
        Add-Content -Path $localPropertiesPath -Value "$flutterSdkLine"
        Write-Host "Added Flutter SDK path to local.properties: $flutterSdkLine"
        Write-Host "Success! You can now sync Gradle."
    } else {
        Write-Host "Flutter SDK path already exists in local.properties"
    }
} else {
    Write-Host "Flutter SDK not found. Please:"
    Write-Host "1. Install Flutter from https://flutter.dev"
    Write-Host "2. Or manually add 'flutter.sdk=YOUR_FLUTTER_PATH' to local.properties"
}

