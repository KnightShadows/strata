# End-to-end smoke test suite for strata.exe (Windows PowerShell)
param(
    [string]$Bin = (Join-Path $PSScriptRoot "..\strata.exe")
)

$ErrorActionPreference = "Stop"
if (-not (Test-Path $Bin)) {
    throw "Binary not found at $Bin. Run 'blood build --release -o strata.exe' first."
}

function Invoke-Strata([string]$CommandText) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = (Resolve-Path $Bin).Path
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.UseShellExecute = $false
    $p = [System.Diagnostics.Process]::Start($psi)
    $p.StandardInput.Write($CommandText + "`n")
    $p.StandardInput.Close()
    $ms = New-Object System.IO.MemoryStream
    $p.StandardOutput.BaseStream.CopyTo($ms)
    $p.WaitForExit()
    return [pscustomobject]@{
        ExitCode = $p.ExitCode
        Bytes    = $ms.ToArray()
        Text     = [System.Text.Encoding]::UTF8.GetString($ms.ToArray())
    }
}

$passed = 0
function Assert-True([bool]$Cond, [string]$Label) {
    if (-not $Cond) { throw "FAIL: $Label" }
    $script:passed++
    Write-Host "PASS: $Label"
}

$r = Invoke-Strata "version"
Assert-True ($r.ExitCode -eq 0 -and $r.Text -match "strata \d+\.\d+\.\d+") "version"

$r = Invoke-Strata "count"
Assert-True ($r.ExitCode -eq 0 -and $r.Text -match "220 parametric objects") "catalog count"

$r = Invoke-Strata "units mm"
Assert-True ($r.ExitCode -eq 0 -and $r.Text -match "unit=mm") "units mm"

$r = Invoke-Strata "units parsec"
Assert-True ($r.ExitCode -eq 1) "units rejects unknown unit"

$r = Invoke-Strata "bogus_command"
Assert-True ($r.ExitCode -eq 1) "unknown command exits 1"

$r = Invoke-Strata "wine_glass 24"
Assert-True ($r.ExitCode -eq 0 -and $r.Text -match "o wine_glass" -and $r.Text -match "vn ") "catalog wine_glass OBJ"

$r = Invoke-Strata "revolve 24 0.3,0.0 0.4,0.5 0.25,0.9"
Assert-True ($r.ExitCode -eq 0 -and $r.Text -match "o strata_custom") "custom revolve OBJ"

$r = Invoke-Strata "revolve 16 0.2,0.0 0.5,1.0 0.5,0.0 0.2,1.0"
Assert-True ($r.ExitCode -eq 1) "revolve rejects self-intersecting profile"

$r = Invoke-Strata "inspect box_cad 2 3 4"
Assert-True ($r.ExitCode -eq 0 -and $r.Text -match "vol=24\.0" -and $r.Text -match "area=52\.0") "CAD box inspect"

foreach ($cmd in @("cylinder 0.5 2 24", "cone 0.6 0.2 1.5 24", "sphere 0.5 24", "torus 1.0 0.3 24", "tube 0.6 0.4 1.2 24", "prism 6 0.5 0.4", "yup cylinder 0.5 2 16")) {
    $r = Invoke-Strata $cmd
    Assert-True ($r.ExitCode -eq 0 -and $r.Text -match "vn ") "CAD $cmd"
}

$r = Invoke-Strata "render_city"
Assert-True ($r.ExitCode -eq 0 -and $r.Bytes.Length -gt 50000 -and $r.Bytes[0] -eq 137 -and $r.Bytes[1] -eq 80) "render_city PNG header"

Write-Host "`nAll $passed smoke tests passed."
