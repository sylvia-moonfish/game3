# Runs one thing against the local Weblate install. See SKILL.md.
param(
    [ValidateSet('status', 'create', 'update', 'check', 'python', 'source', 'def')]
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Mode,
    # create: the text folder (`shared` or a feature name).
    [string]$Folder,
    # python: a .py file on a Windows drive, run in Weblate's Django shell.
    [string]$File,
    # source: an extended regex for grep, and an optional subfolder of the
    # installed weblate package (`trans/models`, say).
    [string]$Pattern,
    [string]$Under = '',
    # def: a dotted name (`weblate.auth.permissions.check_unit_add`, say).
    [string]$Name
)

$ErrorActionPreference = 'Stop'
$Distro = 'Ubuntu-24.04'
$Compose = '/home/cl/weblate-docker'
$env:WSL_UTF8 = '1'

function Test-Running {
    $running = @(wsl --list --running --quiet) | ForEach-Object { $_.Trim() }
    return $running -contains $Distro
}

# The path goes into a sh command line unquoted, so it may not hold spaces.
function ConvertTo-WslPath([string]$Path) {
    $full = (Resolve-Path $Path).Path
    if ($full -notmatch '^([A-Za-z]):\\([^ ]*)$') { throw "Needs a drive-letter path without spaces: $full" }
    return "/mnt/$($Matches[1].ToLower())/$($Matches[2] -replace '\\', '/')"
}

# --exec passes each argument as is. The < redirect runs inside Linux, so a
# script's UTF-8 never passes through PowerShell's pipe encoding.
function Invoke-Compose([string[]]$Arguments) {
    wsl -d $Distro --cd $Compose --exec @Arguments
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

# sed drops a UTF-8 BOM (PowerShell's Out-File writes one), which Python rejects.
# --no-imports skips the shell's automatic imports and the line announcing them.
function Invoke-DjangoShell([string]$Script, [string]$EnvArgs = '') {
    Invoke-Compose @('sh', '-c', "sed '1s/^\xEF\xBB\xBF//' $Script | docker compose exec -T $EnvArgs weblate weblate shell --no-imports")
}

if ($Mode -eq 'status') {
    if (-not (Test-Running)) { 'WSL distro: stopped'; 'Weblate: down'; exit 0 }
    'WSL distro: running'
    try {
        $code = (Invoke-WebRequest -UseBasicParsing -TimeoutSec 5 http://localhost:8080/).StatusCode
        "Weblate: up (HTTP $code)"
    } catch {
        'Weblate: not answering at http://localhost:8080'
    }
    exit 0
}

# Every other mode runs a command in the distro, which would start it.
if (-not (Test-Running)) {
    Write-Error "WSL distro $Distro is stopped. Ask the user to start Weblate (weblate.md, Starting and stopping)."
}

switch ($Mode) {
    { $_ -in 'create', 'update', 'check' } {
        $envArgs = "-e WEBLATE_ACTION=$Mode"
        if ($Mode -eq 'create') {
            if ($Folder -notmatch '^[a-z][a-z0-9_]*$') { throw 'create needs -Folder <shared or feature name>' }
            $envArgs += " -e WEBLATE_FOLDER=$Folder"
        }
        Invoke-DjangoShell (ConvertTo-WslPath (Join-Path $PSScriptRoot '..\..\..\scripts\weblate_component.py')) $envArgs
    }
    'python' {
        if (-not $File) { throw 'python needs -File' }
        Invoke-DjangoShell (ConvertTo-WslPath $File)
    }
    'source' {
        if (-not $Pattern) { throw 'source needs -Pattern' }
        $python = (wsl -d $Distro --cd $Compose --exec docker compose exec -T weblate ls /app/venv/lib | Select-Object -First 1).Trim()
        $root = "/app/venv/lib/$python/site-packages/weblate"
        Invoke-Compose @('docker', 'compose', 'exec', '-T', '-w', $root, 'weblate', 'grep', '-rnE', '--include=*.py', '--exclude-dir=migrations', '-e', $Pattern, "./$Under")
    }
    'def' {
        if ($Name -notmatch '^[A-Za-z_][A-Za-z0-9_.]*$') { throw 'def needs -Name <dotted.name>' }
        Invoke-DjangoShell (ConvertTo-WslPath (Join-Path $PSScriptRoot 'getsource.py')) "-e WEBLATE_DEF=$Name"
    }
}
