# Installs MCM on Windows: downloads the program, checks that it is the right file, connects your AI apps.
# irm https://raw.githubusercontent.com/Midast0uch/mcm-memory-download/main/install.ps1 | iex

function Install-McmMemory {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    $version = '0.10.6'
    $sum = '0ef623528321e1897fb056f5d1cd107ef81583e33d542548babdd77c8eeb5285'
    $from = "https://github.com/Midast0uch/mcm-memory-download/releases/download/v$version/mcm-memory.exe"

    if ($env:OS -ne 'Windows_NT') { Write-Host 'This command is for Windows. On an Apple silicon Mac, use the Mac command in Terminal.'; return }
    if (-not [Environment]::Is64BitOperatingSystem) { Write-Host 'MCM needs 64-bit Windows.'; return }

    $folder = Join-Path ([IO.Path]::GetTempPath()) ('mcm-memory-' + [Guid]::NewGuid().ToString('N'))
    $file = Join-Path $folder 'mcm-memory.exe'
    New-Item -ItemType Directory -Path $folder | Out-Null
    try {
        Write-Host "Downloading MCM $version ..."
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $from -OutFile $file -UseBasicParsing
        if ((Get-FileHash -Algorithm SHA256 -LiteralPath $file).Hash -ne $sum) {
            Write-Host 'The download is damaged or not the right file. Nothing was installed. Please try again.' -ForegroundColor Red
            return
        }
        & $file setup
        $setup = $LASTEXITCODE
        Write-Host ''
        Write-Host 'Checking:'
        & (Join-Path $env:USERPROFILE '.mcm-memory\bin\mcm-memory.exe') doctor
        if ($setup -eq 0 -and $LASTEXITCODE -eq 0) {
            Write-Host ''
            Write-Host 'Installed. Now close your AI apps and open them again.' -ForegroundColor Green
            Write-Host "In a new terminal window, run mcm doctor or mcm view."
            Write-Host 'In Codex, type /hooks once and trust the two MCM entries.'
        } else {
            Write-Host ''
            Write-Host 'Something did not work, see the lines with [!!] above.' -ForegroundColor Yellow
        }
    } catch {
        Write-Host "Not installed: $($_.Exception.Message)" -ForegroundColor Red
    } finally {
        Remove-Item -LiteralPath $folder -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Install-McmMemory
