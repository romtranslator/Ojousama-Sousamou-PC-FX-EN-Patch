$ErrorActionPreference = "Stop"

$PatchDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
$Xdelta = Join-Path $PatchDirectory "xdelta3.exe"
$PatchSubdirectory = Join-Path $PatchDirectory "patches"

$Jobs = @(
    [pscustomobject]@{
        Track = "Track 2"
        Source = "Ojousama Sousamou (Japan) (Track 02).bin"
        Patch = "track02-v287.xdelta"
        Output = "Ojousama Sousamou English Preview V287 (Track 02).bin"
        SourceHash = "83e89d10f63575c8fad3b43eea4fa3aa29fbb2110f145c6635025ab4e057b98a"
        OutputHash = "afeead4736da59a7b41404af721a312db0f18b64280e52302687d64d9b92a15b"
    },
    [pscustomobject]@{
        Track = "Track 5"
        Source = "Ojousama Sousamou (Japan) (Track 05).bin"
        Patch = "track05-v287.xdelta"
        Output = "Ojousama Sousamou English Preview V285 (Track 05).bin"
        SourceHash = "2528c5aa260fd4c28a583c1e87da43f58a9bf55118bb6a782ecba667d6ee1b9b"
        OutputHash = "d914f98fbd855764fbd062e5ac3550674c7124a3eec96d99602bfc54626c494a"
    }
)

function Get-Sha256([string]$Path) {
    $Stream = [System.IO.File]::OpenRead($Path)
    $Hasher = [System.Security.Cryptography.SHA256]::Create()
    try { return [System.BitConverter]::ToString($Hasher.ComputeHash($Stream)).Replace("-", "").ToLowerInvariant() }
    finally { $Stream.Dispose(); $Hasher.Dispose() }
}

if (-not (Test-Path -LiteralPath $Xdelta -PathType Leaf)) {
    throw "xdelta3.exe is missing from the patch folder."
}

foreach ($Job in $Jobs) {
    $SourcePath = Join-Path $PatchDirectory $Job.Source
    $PatchPath = Join-Path $PatchSubdirectory $Job.Patch
    $OutputPath = Join-Path $PatchDirectory $Job.Output
    $TemporaryPath = "$OutputPath.incomplete"

    if (-not (Test-Path -LiteralPath $SourcePath -PathType Leaf)) {
        throw "$($Job.Source) was not found. Extract this patch into the folder containing the original 31-track BIN/CUE image."
    }
    if (-not (Test-Path -LiteralPath $PatchPath -PathType Leaf)) {
        throw "$($Job.Patch) is missing from the patches folder."
    }

    Write-Host "Checking clean $($Job.Track)..."
    $ActualSourceHash = Get-Sha256 $SourcePath
    if ($ActualSourceHash -ne $Job.SourceHash) {
        throw "$($Job.Track) does not match the supported clean image.`nExpected: $($Job.SourceHash)`nFound:    $ActualSourceHash"
    }

    if (Test-Path -LiteralPath $TemporaryPath) {
        Remove-Item -LiteralPath $TemporaryPath -Force
    }

    Write-Host "Patching $($Job.Track)..."
    & $Xdelta -d -f -s $SourcePath $PatchPath $TemporaryPath
    if ($LASTEXITCODE -ne 0) {
        if (Test-Path -LiteralPath $TemporaryPath) {
            Remove-Item -LiteralPath $TemporaryPath -Force
        }
        throw "xdelta failed while patching $($Job.Track)."
    }

    $ActualOutputHash = Get-Sha256 $TemporaryPath
    if ($ActualOutputHash -ne $Job.OutputHash) {
        Remove-Item -LiteralPath $TemporaryPath -Force
        throw "$($Job.Track) was created, but its verification hash was incorrect."
    }

    Move-Item -LiteralPath $TemporaryPath -Destination $OutputPath -Force
    Write-Host "$($Job.Track) verified."
}

$CuePath = Join-Path $PatchDirectory "Ojousama Sousamou English Preview V287.cue"
if (-not (Test-Path -LiteralPath $CuePath -PathType Leaf)) {
    throw "The V287 cue sheet is missing."
}

$MissingCueFiles = @()
foreach ($Line in Get-Content -LiteralPath $CuePath) {
    if ($Line -match '^FILE "([^"]+)"') {
        $ReferencedPath = Join-Path $PatchDirectory $Matches[1]
        if (-not (Test-Path -LiteralPath $ReferencedPath -PathType Leaf)) {
            $MissingCueFiles += $Matches[1]
        }
    }
}
if ($MissingCueFiles.Count -gt 0) {
    throw "Patching succeeded, but the cue sheet is missing these original tracks:`n$($MissingCueFiles -join "`n")"
}

Write-Host ""
Write-Host "Success. Load this file in your emulator:"
Write-Host "Ojousama Sousamou English Preview V287.cue"
exit 0
