# strata Windows installer
# Usage: irm https://raw.githubusercontent.com/KnightShadows/strata/main/scripts/install.ps1 | iex
$ErrorActionPreference = "Stop"

$repo = "KnightShadows/strata"
$asset = "strata-windows-x86_64.zip"
$installDir = Join-Path $env:LOCALAPPDATA "Programs\strata\bin"

Write-Host "Fetching latest strata release from https://github.com/$repo ..."
$release = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers @{ "User-Agent" = "strata-installer" }
$tag = $release.tag_name
$zipAsset = $release.assets | Where-Object { $_.name -eq $asset } | Select-Object -First 1
if (-not $zipAsset) {
    throw "Asset '$asset' not found in release $tag"
}

$tmpDir = Join-Path $env:TEMP ("strata-install-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null
try {
    $zipPath = Join-Path $tmpDir $asset
    Write-Host "Downloading $asset ($tag) ..."
    Invoke-WebRequest -Uri $zipAsset.browser_download_url -OutFile $zipPath

    $sumsAsset = $release.assets | Where-Object { $_.name -eq "SHA256SUMS.txt" } | Select-Object -First 1
    if (-not $sumsAsset) {
        throw "SHA256SUMS.txt missing from release $tag; refusing unverified install"
    }
    $sumsPath = Join-Path $tmpDir "SHA256SUMS.txt"
    Invoke-WebRequest -Uri $sumsAsset.browser_download_url -OutFile $sumsPath
    $expectedLine = Get-Content $sumsPath | Where-Object { $_ -match $asset } | Select-Object -First 1
    if (-not $expectedLine) {
        throw "Missing SHA-256 entry for $asset in SHA256SUMS.txt"
    }
    $expected = ($expectedLine -split '\s+')[0].ToLowerInvariant()
    $actual = (Get-FileHash -Path $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($expected -ne $actual) {
        throw "SHA-256 mismatch for ${asset}: expected $expected, got $actual"
    }
    Write-Host "Verified SHA-256: $actual"

    $extractDir = Join-Path $tmpDir "extract"
    Expand-Archive -Path $zipPath -DestinationPath $extractDir -Force
    New-Item -ItemType Directory -Force -Path $installDir | Out-Null
    Copy-Item -Path (Join-Path $extractDir "strata.exe") -Destination (Join-Path $installDir "strata.exe") -Force

    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
    if (-not $userPath -or ($userPath -split ';' | Where-Object { $_ -eq $installDir }).Count -eq 0) {
        $newPath = if ($userPath) { "$userPath;$installDir" } else { $installDir }
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
        Write-Host "Added $installDir to user PATH (restart your terminal to use 'strata')."
    }

    Write-Host "Installed strata ($tag) -> $installDir\strata.exe"
} finally {
    Remove-Item -Path $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
