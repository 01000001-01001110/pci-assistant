<# 
.SYNOPSIS
    Packages the PCI DSS Assistant Pack into a distributable zip file.

.DESCRIPTION
    This script creates a zip archive of the PCI DSS Assistant Pack,
    excluding temporary files, caches, and any downloaded PDFs.

.PARAMETER OutputPath
    The path where the zip file will be created. Defaults to the current directory.

.PARAMETER Version
    Version string to include in the filename. Defaults to "1.0.0".

.EXAMPLE
    .\package.ps1
    Creates pci-assistant-pack-1.0.0.zip in the current directory.

.EXAMPLE
    .\package.ps1 -OutputPath "C:\releases" -Version "1.0.1"
    Creates pci-assistant-pack-1.0.1.zip in C:\releases.
#>

param(
    [string]$OutputPath = ".",
    [string]$Version = "1.0.0"
)

# Configuration
$PackageName = "pci-assistant-pack"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent $ScriptDir

# Output filename
$ZipFileName = "$PackageName-$Version.zip"
$ZipFilePath = Join-Path $OutputPath $ZipFileName

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  PCI DSS Assistant Pack Packager" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Project Root: $ProjectRoot"
Write-Host "Output: $ZipFilePath"
Write-Host "Version: $Version"
Write-Host ""

# Verify project structure
$RequiredPaths = @(
    "CLAUDE.md",
    ".claude\agents",
    ".claude\commands",
    "docs",
    "templates",
    "quizzes"
)

Write-Host "Verifying project structure..." -ForegroundColor Yellow
$MissingPaths = @()
foreach ($path in $RequiredPaths) {
    $FullPath = Join-Path $ProjectRoot $path
    if (-not (Test-Path $FullPath)) {
        $MissingPaths += $path
    }
}

if ($MissingPaths.Count -gt 0) {
    Write-Host "ERROR: Missing required paths:" -ForegroundColor Red
    foreach ($path in $MissingPaths) {
        Write-Host "  - $path" -ForegroundColor Red
    }
    exit 1
}

Write-Host "All required paths found." -ForegroundColor Green
Write-Host ""

# Create temp directory for staging
$TempDir = Join-Path $env:TEMP "$PackageName-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
$StagingDir = Join-Path $TempDir $PackageName

Write-Host "Creating staging directory..." -ForegroundColor Yellow
New-Item -ItemType Directory -Path $StagingDir -Force | Out-Null

# Define exclusion patterns
$ExcludePatterns = @(
    "*.pdf",
    "*.PDF",
    "*.pyc",
    "__pycache__",
    "*.pyo",
    ".git",
    ".gitignore",
    "*.log",
    "*.tmp",
    "*.temp",
    "node_modules",
    ".DS_Store",
    "Thumbs.db",
    "*.zip",
    "*.tar.gz",
    "out\*"  # Exclude output directory contents but keep the directory
)

# Function to check if path should be excluded
function Test-ShouldExclude {
    param([string]$Path)
    
    foreach ($pattern in $ExcludePatterns) {
        if ($Path -like "*\$pattern" -or $Path -like "*/$pattern" -or (Split-Path -Leaf $Path) -like $pattern) {
            return $true
        }
    }
    return $false
}

# Copy files to staging
Write-Host "Copying files to staging..." -ForegroundColor Yellow

# Get all items, filtering out exclusions
$Items = Get-ChildItem -Path $ProjectRoot -Recurse -Force | Where-Object {
    -not (Test-ShouldExclude $_.FullName)
}

$CopiedCount = 0
foreach ($Item in $Items) {
    $RelativePath = $Item.FullName.Substring($ProjectRoot.Length + 1)
    $DestPath = Join-Path $StagingDir $RelativePath
    
    # Skip scripts directory (we're in it)
    if ($RelativePath -like "scripts\*" -and $RelativePath -ne "scripts") {
        continue
    }
    
    if ($Item.PSIsContainer) {
        # Create directory
        if (-not (Test-Path $DestPath)) {
            New-Item -ItemType Directory -Path $DestPath -Force | Out-Null
        }
    } else {
        # Copy file
        $DestDir = Split-Path -Parent $DestPath
        if (-not (Test-Path $DestDir)) {
            New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
        }
        Copy-Item -Path $Item.FullName -Destination $DestPath -Force
        $CopiedCount++
    }
}

Write-Host "Copied $CopiedCount files." -ForegroundColor Green

# Ensure out directory exists (empty placeholder)
$OutDir = Join-Path $StagingDir "out"
if (-not (Test-Path $OutDir)) {
    New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
}
# Create .gitkeep in out directory
"# Placeholder for generated outputs" | Out-File -FilePath (Join-Path $OutDir ".gitkeep") -Encoding UTF8

Write-Host ""
Write-Host "Creating zip archive..." -ForegroundColor Yellow

# Remove existing zip if present
if (Test-Path $ZipFilePath) {
    Remove-Item $ZipFilePath -Force
}

# Create zip
try {
    Compress-Archive -Path $StagingDir -DestinationPath $ZipFilePath -Force
    Write-Host "Zip created successfully!" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Failed to create zip archive: $_" -ForegroundColor Red
    exit 1
}

# Cleanup staging
Write-Host "Cleaning up staging directory..." -ForegroundColor Yellow
Remove-Item -Path $TempDir -Recurse -Force

# Summary
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Package Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Output file: $ZipFilePath"
Write-Host "File size: $([math]::Round((Get-Item $ZipFilePath).Length / 1KB, 2)) KB"
Write-Host ""
Write-Host "Contents include:" -ForegroundColor Yellow
Write-Host "  - CLAUDE.md (project context)"
Write-Host "  - .claude/agents/ (9 specialized agents)"
Write-Host "  - .claude/commands/ (13 commands)"
Write-Host "  - docs/ (reference documentation)"
Write-Host "  - templates/ (policy and evidence templates)"
Write-Host "  - quizzes/ (JSON quiz banks)"
Write-Host "  - out/ (output placeholder)"
Write-Host ""
Write-Host "To use: Extract zip to your project directory and use with Claude Code CLI." -ForegroundColor Cyan
