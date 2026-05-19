$ErrorActionPreference = "Continue"

$Root = "E:\AgenticLookingGlass"
$EnvFile = Join-Path $Root "configs\shared\.env.shared"
$LogFile = Join-Path $Root "logs\runtime_health.log"
$ExpectedOllamaModels = Join-Path $Root "models\ollama"

$Results = New-Object System.Collections.Generic.List[object]

function Add-Result {
    param(
        [Parameter(Mandatory = $true)][ValidateSet("PASS", "WARN", "FAIL")][string]$Status,
        [Parameter(Mandatory = $true)][string]$Check,
        [Parameter(Mandatory = $true)][string]$Detail
    )

    $script:Results.Add([PSCustomObject]@{
        Status = $Status
        Check = $Check
        Detail = $Detail
    }) | Out-Null
}

function Read-EnvFile {
    param([Parameter(Mandatory = $true)][string]$Path)

    $values = @{}
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        return $values
    }

    Get-Content -LiteralPath $Path | ForEach-Object {
        $line = $_.Trim()
        if (-not $line -or $line.StartsWith("#") -or -not $line.Contains("=")) {
            return
        }
        $parts = $line.Split("=", 2)
        $values[$parts[0]] = $parts[1]
    }
    return $values
}

function Get-ProcessForPort {
    param([Parameter(Mandatory = $true)][int]$Port)

    $connections = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue
    if (-not $connections) {
        return @()
    }

    $owners = $connections | Select-Object -ExpandProperty OwningProcess -Unique
    $processes = @()
    foreach ($owner in $owners) {
        if ($owner -and $owner -gt 0) {
            $proc = Get-Process -Id $owner -ErrorAction SilentlyContinue
            if ($proc) {
                $processes += $proc
            }
        }
    }
    return $processes
}

function Test-PortReservation {
    param(
        [Parameter(Mandatory = $true)][int]$Port,
        [Parameter(Mandatory = $true)][string]$Name,
        [Parameter(Mandatory = $true)][string]$ExpectedProcessPattern,
        [Parameter(Mandatory = $true)][bool]$ShouldBeRunning
    )

    $processes = @(Get-ProcessForPort -Port $Port | Where-Object { $_ -ne $null })
    if ($processes.Count -eq 0) {
        if ($ShouldBeRunning) {
            Add-Result "FAIL" "Port $Port $Name" "Port is free, expected service is not listening."
        } else {
            Add-Result "PASS" "Port $Port $Name" "Port is free and reserved."
        }
        return
    }

    $descriptions = $processes | ForEach-Object {
        $path = if ($_.Path) { $_.Path } else { "<no path>" }
        "$($_.ProcessName)[$($_.Id)] $path"
    }

    $matches = $false
    foreach ($proc in $processes) {
        $combined = "$($proc.ProcessName) $($proc.Path)"
        if ($combined -match $ExpectedProcessPattern) {
            $matches = $true
        }
    }

    if ($matches) {
        Add-Result "PASS" "Port $Port $Name" "Occupied by expected process: $($descriptions -join '; ')"
    } else {
        Add-Result "WARN" "Port $Port $Name" "Occupied by unexpected process: $($descriptions -join '; ')"
    }
}

function Write-Report {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss zzz"
    $pass = ($Results | Where-Object { $_.Status -eq "PASS" }).Count
    $warn = ($Results | Where-Object { $_.Status -eq "WARN" }).Count
    $fail = ($Results | Where-Object { $_.Status -eq "FAIL" }).Count

    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("AgenticLookingGlass Runtime Health Check") | Out-Null
    $lines.Add("Generated: $timestamp") | Out-Null
    $lines.Add("") | Out-Null

    foreach ($result in $Results) {
        $lines.Add(("[{0}] {1} - {2}" -f $result.Status, $result.Check, $result.Detail)) | Out-Null
    }

    $lines.Add("") | Out-Null
    $lines.Add(("Summary: PASS={0} WARN={1} FAIL={2}" -f $pass, $warn, $fail)) | Out-Null

    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $LogFile) | Out-Null
    Set-Content -LiteralPath $LogFile -Value $lines -Encoding UTF8
    $lines | ForEach-Object { Write-Output $_ }

    if ($fail -gt 0) {
        exit 1
    }
    exit 0
}

$envValues = Read-EnvFile -Path $EnvFile

$requiredFolders = @(
    "models", "models\ollama", "models\embeddings", "models\vision", "models\checkpoints",
    "data", "data\neo4j", "data\redis", "data\reports", "data\simulations", "data\uploads",
    "memory", "memory\cognition", "memory\vectorstores", "memory\lineage", "memory\sessions",
    "logs", "logs\localai", "logs\mirofish", "logs\agenticseek", "logs\evolve", "logs\openclaude", "logs\ollama",
    "configs", "configs\localai", "configs\mirofish", "configs\agenticseek", "configs\evolve", "configs\shared",
    "workspaces", "workspaces\coding", "workspaces\experiments", "workspaces\simulations",
    "evolve", "evolve\experiments", "evolve\snapshots", "evolve\evaluations", "evolve\databases",
    "runtime", "runtime\localai", "runtime\ollama", "runtime\redis", "runtime\neo4j",
    "backups", "backups\configs", "backups\memory", "backups\models", "backups\experiments"
)

$missingFolders = @()
foreach ($folder in $requiredFolders) {
    $path = Join-Path $Root $folder
    if (-not (Test-Path -LiteralPath $path -PathType Container)) {
        $missingFolders += $path
    }
}

if ($missingFolders.Count -eq 0) {
    Add-Result "PASS" "Root folders" "All required folders exist under $Root."
} else {
    Add-Result "FAIL" "Root folders" "Missing folders: $($missingFolders -join '; ')"
}

if (Test-Path -LiteralPath $EnvFile -PathType Leaf) {
    Add-Result "PASS" ".env.shared" "Found $EnvFile."
} else {
    Add-Result "FAIL" ".env.shared" "Missing $EnvFile."
}

if ($envValues.ContainsKey("OLLAMA_MODELS")) {
    if ($envValues["OLLAMA_MODELS"] -eq $ExpectedOllamaModels) {
        Add-Result "PASS" "OLLAMA_MODELS config" "Points to $ExpectedOllamaModels."
    } else {
        Add-Result "FAIL" "OLLAMA_MODELS config" "Expected $ExpectedOllamaModels but found $($envValues["OLLAMA_MODELS"])."
    }
} else {
    Add-Result "FAIL" "OLLAMA_MODELS config" "OLLAMA_MODELS is not defined in .env.shared."
}

try {
    $version = Invoke-RestMethod -Uri "http://127.0.0.1:11434/api/version" -Method Get -TimeoutSec 5
    Add-Result "PASS" "Ollama API" "Healthy at http://127.0.0.1:11434, version $($version.version)."
} catch {
    Add-Result "FAIL" "Ollama API" "Health request failed: $($_.Exception.Message)"
}

try {
    $body = @{
        model = "llama3.1:8b-instruct-q4_K_M"
        prompt = "Reply with exactly OK."
        stream = $false
        options = @{ num_predict = 8 }
    } | ConvertTo-Json -Depth 6
    $response = Invoke-RestMethod -Uri "http://127.0.0.1:11434/api/generate" -Method Post -Body $body -ContentType "application/json" -TimeoutSec 180
    if ($response.done -and $response.response) {
        Add-Result "PASS" "llama3.1 generate" "Responded with: $($response.response)"
    } else {
        Add-Result "FAIL" "llama3.1 generate" "Response was incomplete or empty."
    }
} catch {
    $detail = $_.Exception.Message
    if ($_.ErrorDetails.Message) {
        $detail = "$detail $($_.ErrorDetails.Message)"
    }
    Add-Result "FAIL" "llama3.1 generate" "Request failed: $detail"
}

try {
    $body = @{
        model = "nomic-embed-text:latest"
        input = @("AgenticLookingGlass runtime health embedding check")
    } | ConvertTo-Json -Depth 6
    $response = Invoke-RestMethod -Uri "http://127.0.0.1:11434/api/embed" -Method Post -Body $body -ContentType "application/json" -TimeoutSec 120
    $count = $response.embeddings.Count
    $dimensions = if ($count -gt 0) { $response.embeddings[0].Count } else { 0 }
    if ($count -gt 0 -and $dimensions -gt 0) {
        Add-Result "PASS" "nomic embed" "Returned $count embedding(s), first dimension count $dimensions."
    } else {
        Add-Result "FAIL" "nomic embed" "No embedding vector returned."
    }
} catch {
    $detail = $_.Exception.Message
    if ($_.ErrorDetails.Message) {
        $detail = "$detail $($_.ErrorDetails.Message)"
    }
    Add-Result "FAIL" "nomic embed" "Request failed: $detail"
}

Test-PortReservation -Port 11434 -Name "Ollama" -ExpectedProcessPattern "ollama" -ShouldBeRunning $true
Test-PortReservation -Port 8081 -Name "LocalAI reserved" -ExpectedProcessPattern "local-ai|localai" -ShouldBeRunning $false
Test-PortReservation -Port 7777 -Name "AgenticSeek backend reserved" -ExpectedProcessPattern "python|uvicorn" -ShouldBeRunning $false
Test-PortReservation -Port 3001 -Name "AgenticSeek UI reserved" -ExpectedProcessPattern "node|npm|react-scripts" -ShouldBeRunning $false
Test-PortReservation -Port 5001 -Name "MiroFish backend reserved" -ExpectedProcessPattern "python|flask" -ShouldBeRunning $false
Test-PortReservation -Port 3002 -Name "MiroFish UI reserved" -ExpectedProcessPattern "node|npm|vite" -ShouldBeRunning $false
Test-PortReservation -Port 7474 -Name "Neo4j browser reserved" -ExpectedProcessPattern "java|neo4j" -ShouldBeRunning $false
Test-PortReservation -Port 7687 -Name "Neo4j bolt reserved" -ExpectedProcessPattern "java|neo4j" -ShouldBeRunning $false

Write-Report
