$ErrorActionPreference = "Stop"

# URLs
$proxSpaceUrl = "https://github.com/Gator96100/ProxSpace/releases/download/v3.11/ProxSpace.7z"
$sevenZipUrl = "https://www.7-zip.org/a/7zr.exe"

# Paths
$destDir = "C:\Users\kaust\ProxSpace"
$archivePath = "$destDir\ProxSpace.7z"
$sevenZipPath = "$destDir\7zr.exe"

# 1. Create directory
if (!(Test-Path -Path $destDir)) {
    Write-Host "Creating directory $destDir..."
    New-Item -ItemType Directory -Path $destDir | Out-Null
}

# 2. Download 7zr.exe (standalone)
Write-Host "Downloading 7-Zip standalone (7zr.exe)..."
Invoke-WebRequest -Uri $sevenZipUrl -OutFile $sevenZipPath

# 3. Download ProxSpace
Write-Host "Downloading ProxSpace from $proxSpaceUrl..."
Invoke-WebRequest -Uri $proxSpaceUrl -OutFile $archivePath

# 4. Extract using 7zr.exe
Write-Host "Extracting ProxSpace (this may take a moment)..."
# 7zr x [archive] -o[output_dir] -y
$extractArgs = "x `"$archivePath`" -o`"$destDir`" -y"
Start-Process -FilePath $sevenZipPath -ArgumentList $extractArgs -Wait -NoNewWindow

# 5. Cleanup
Write-Host "Cleaning up archives..."
Remove-Item -Path $archivePath -Force
Remove-Item -Path $sevenZipPath -Force

Write-Host "ProxSpace setup complete at $destDir"
