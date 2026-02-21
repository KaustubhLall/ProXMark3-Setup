$ErrorActionPreference = "Stop"

# Paths
$localArchive = "C:\Users\kaust\Downloads\ProxSpace.7z"
$destDir = "C:\Users\kaust\ProxSpace"
$sevenZipUrl = "https://www.7-zip.org/a/7zr.exe"
$sevenZipPath = "$destDir\7zr.exe"

# 1. Check if local archive exists
if (!(Test-Path -Path $localArchive)) {
    Write-Error "Local archive not found at $localArchive"
}

# 2. Create destination directory
if (!(Test-Path -Path $destDir)) {
    Write-Host "Creating directory $destDir..."
    New-Item -ItemType Directory -Path $destDir | Out-Null
}

# 3. Download 7zr.exe (standalone)
if (!(Test-Path -Path $sevenZipPath)) {
    Write-Host "Downloading 7-Zip standalone (7zr.exe)..."
    Invoke-WebRequest -Uri $sevenZipUrl -OutFile $sevenZipPath
}

# 4. Extract using 7zr.exe
Write-Host "Extracting ProxSpace from $localArchive..."
# 7zr x [archive] -o[output_dir] -y
$extractArgs = "x `"$localArchive`" -o`"$destDir`" -y"
Start-Process -FilePath $sevenZipPath -ArgumentList $extractArgs -Wait -NoNewWindow

# 5. Cleanup (optional - keeping the big download for now just in case)
# Remove-Item -Path $sevenZipPath -Force

Write-Host "ProxSpace setup complete at $destDir"
Write-Host "You can now run C:\Users\kaust\ProxSpace\runme64.bat"
