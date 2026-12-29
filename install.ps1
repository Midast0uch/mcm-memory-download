# Installs MCM Memory on Windows: downloads the program, checks that it is the right file, connects your AI apps.
# irm https://raw.githubusercontent.com/Midast0uch/mcm-memory-download/main/install.ps1 | iex

function Install-McmMemory {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    $version = '0.10.1'
    $sum = 'DA2E606D9E6AF2874ED4B4624637CBA136C809074EF78A4F30C3DEF995A51A22'
    $from = "https://github.com/Midast0uch/mcm-memory-download/releases/download/v$version/mcm-memory.exe"

    if ($env:OS -ne 'Windows_NT') { Write-Host 'This version is for Windows. One for the Mac is on its way.'; return }
    if (-not [Environment]::Is64BitOperatingSystem) { Write-Host 'MCM Memory needs 64-bit Windows.'; return }

    $folder = Join-Path ([IO.Path]::GetTempPath()) ('mcm-memory-' + [Guid]::NewGuid().ToString('N'))
    $file = Join-Path $folder 'mcm-memory.exe'
    New-Item -ItemType Directory -Path $folder | Out-Null
    try {
        Write-Host "Downloading MCM Memory $version (3 MB) ..."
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
            Write-Host 'In Codex, type /hooks once and trust the two mcm-memory entries.'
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
