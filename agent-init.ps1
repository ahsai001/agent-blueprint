# ==============================================================================
# agent-init.ps1: Universal AI Agent Standard Initializer (Windows PowerShell)
# Repository: agent-blueprint
# ==============================================================================

[CmdletBinding()]
param (
    [Alias("p")]
    [string]$ProfileName = "",

    [Alias("t")]
    [string]$Target = (Get-Location).Path,

    [Alias("f")]
    [switch]$Force,

    [Alias("s")]
    [switch]$Sync,

    [Alias("a")]
    [switch]$Append,

    [Alias("h")]
    [switch]$Help
)

$BlueprintDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Show-Help {
    Write-Host "╔═══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║        AGENT-BLUEPRINT INITIALIZER (WINDOWS POWERSHELL)       ║" -ForegroundColor Cyan
    Write-Host "║      Standard Architecture & AI Safety Guardrails Blueprint   ║" -ForegroundColor Cyan
    Write-Host "╚═══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "USAGE:" -ForegroundColor White
    Write-Host "  .\agent-init.ps1 [-ProfileName <name>] [-Target <path>] [-Sync] [-Force]"
    Write-Host "  agent-init.cmd   [-ProfileName <name>] [-Target <path>] [-Sync] [-Force]"
    Write-Host ""
    Write-Host "AVAILABLE PROFILES:" -ForegroundColor White
    Write-Host "  flutter, codeigniter, laravel, dotnet, nodejs, python, go, general"
    Write-Host ""
    Write-Host "EXAMPLES:" -ForegroundColor White
    Write-Host "  agent-init"
    Write-Host "  agent-init -ProfileName flutter"
    Write-Host "  agent-init -ProfileName python"
    Write-Host "  agent-init -ProfileName go"
    Write-Host "  agent-init -ProfileName laravel -Target C:\Projects\MyApi"
    exit 0
}

if ($Help) {
    Show-Help
}

# Normalize target path
if (-not (Test-Path $Target)) {
    Write-Host "❌ Target directory not found: $Target" -ForegroundColor Red
    exit 1
}

$TargetDir = (Resolve-Path $Target).Path
$ProjectName = Split-Path -Leaf $TargetDir

# Auto-detect profile if empty
function Detect-Stack {
    param([string]$Dir)
    if (Test-Path (Join-Path $Dir "pubspec.yaml")) { return "flutter" }
    if (Test-Path (Join-Path $Dir "artisan")) { return "laravel" }
    if ((Test-Path (Join-Path $Dir "application\config\config.php")) -or (Test-Path (Join-Path $Dir "system\core"))) { return "codeigniter" }
    if ((Get-ChildItem -Path $Dir -Filter "*.csproj" -ErrorAction SilentlyContinue).Count -gt 0 -or (Get-ChildItem -Path $Dir -Filter "*.sln" -ErrorAction SilentlyContinue).Count -gt 0) { return "dotnet" }
    if (Test-Path (Join-Path $Dir "package.json")) { return "nodejs" }
    if (Test-Path (Join-Path $Dir "go.mod")) { return "go" }
    if ((Test-Path (Join-Path $Dir "pyproject.toml")) -or (Test-Path (Join-Path $Dir "requirements.txt")) -or (Test-Path (Join-Path $Dir "Pipfile")) -or (Test-Path (Join-Path $Dir "manage.py"))) { return "python" }
    return ""
}

if ([string]::IsNullOrWhiteSpace($ProfileName)) {
    $Detected = Detect-Stack -Dir $TargetDir
    if (-not [string]::IsNullOrWhiteSpace($Detected)) {
        Write-Host "🔍 Detected project stack: $Detected" -ForegroundColor Blue
        $ProfileName = $Detected
    } elseif ($Sync -and (Test-Path (Join-Path $TargetDir "AGENTS.md"))) {
        $ProfileName = "general"
    } else {
        Write-Host "╔═══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
        Write-Host "║                   AGENT-BLUEPRINT INITIALIZER                 ║" -ForegroundColor Cyan
        Write-Host "╚═══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
        Write-Host "Select an architecture profile for project '$ProjectName':" -ForegroundColor Yellow
        Write-Host "  1) Flutter & Dart (Clean Architecture, Cubit, i18n, Screen matrix)"
        Write-Host "  2) CodeIgniter (API v2, ACID Transaction, SP-Ready, RBAC)"
        Write-Host "  3) Laravel (Service/Action, FormRequest, Migration safety)"
        Write-Host "  4) .NET & C# (Clean Arch, CQRS, EF Core AsNoTracking)"
        Write-Host "  5) Node.js & TypeScript (NestJS/Express, Zod, Strict Types)"
        Write-Host "  6) Python (FastAPI/Django, Type Hints, Pydantic, SQLAlchemy)"
        Write-Host "  7) Go / Golang (Standard Layout, Context, Error Wrapping, Race Check)"
        Write-Host "  8) General (Universal Clean Code & SOLID Principles)"
        Write-Host ""
        $choice = Read-Host "Enter your choice [1-8]"
        switch ($choice) {
            "1" { $ProfileName = "flutter" }
            "2" { $ProfileName = "codeigniter" }
            "3" { $ProfileName = "laravel" }
            "4" { $ProfileName = "dotnet" }
            "5" { $ProfileName = "nodejs" }
            "6" { $ProfileName = "python" }
            "7" { $ProfileName = "go" }
            Default { $ProfileName = "general" }
        }
    }
}

$ProfileFile = Join-Path $BlueprintDir "templates\profiles\$ProfileName.md"
if (-not (Test-Path $ProfileFile)) {
    Write-Host "⚠️ Profile '$ProfileName' not found, falling back to 'general'" -ForegroundColor Yellow
    $ProfileName = "general"
    $ProfileFile = Join-Path $BlueprintDir "templates\profiles\general.md"
}

$OutputFile = Join-Path $TargetDir "AGENTS.md"

$SkipGenerate = $false

function Extract-ProjectKnowledge {
    param([string]$FilePath)
    if (-not (Test-Path $FilePath)) { return $null }
    $content = [System.IO.File]::ReadAllText($FilePath, [System.Text.Encoding]::UTF8)

    $anchor = "<!-- BAGIAN INI DIISI & DIPERBARUI"
    $idx = $content.IndexOf($anchor)
    if ($idx -ne -1) {
        $borderIdx = $content.LastIndexOf("<!-- ===", $idx)
        if ($borderIdx -ne -1) {
            return $content.Substring($borderIdx)
        }
        return $content.Substring($idx)
    }

    $headerAnchor = "# PROJECT-SPECIFIC KNOWLEDGE"
    $idx = $content.IndexOf($headerAnchor)
    if ($idx -ne -1) {
        return $content.Substring($idx)
    }

    return $null
}

function Safe-Append-Guardrails {
    param([string]$TargetFile, [string]$BlueprintDirectory)

    $existingContent = [System.IO.File]::ReadAllText($TargetFile, [System.Text.Encoding]::UTF8)
    $appendBuffer = ""
    $CoreFiles = Get-ChildItem -Path (Join-Path $BlueprintDirectory "templates\core") -Filter "0[1-5]*.md" | Sort-Object Name
    $addedCount = 0
    foreach ($cf in $CoreFiles) {
        $lines = Get-Content $cf.FullName
        $headerLine = $lines | Where-Object { $_ -match "^#+\s+(.+)" } | Select-Object -First 1
        $headerTitle = ""
        if ($headerLine -match "^#+\s+(.+)") {
            $headerTitle = $matches[1]
        }

        if ($headerTitle -and $existingContent.Contains($headerTitle)) {
            Write-Host "ℹ️ Section '$headerTitle' already exists, skipped." -ForegroundColor Yellow
        } else {
            $content = [System.IO.File]::ReadAllText($cf.FullName, [System.Text.Encoding]::UTF8)
            $appendBuffer += "`n`n" + $content + "`n`n---`n"
            Write-Host "✓ Inserted module: $headerTitle" -ForegroundColor Green
            $addedCount++
        }
    }

    if ($addedCount -gt 0) {
        $banner = @"

---

<!-- ===================================================================== -->
<!-- UNIVERSAL SAFETY GUARDRAILS & AI BEHAVIORAL STANDARDS                 -->
<!-- Automatically inserted by agent-blueprint (Safe Append Mode)      -->
<!-- Date: $((Get-Date).ToString("yyyy-MM-dd HH:mm:ss"))                                 -->
<!-- ===================================================================== -->
"@
        [System.IO.File]::AppendAllText($TargetFile, $banner + $appendBuffer, [System.Text.Encoding]::UTF8)
        Write-Host "✓ Successfully inserted $addedCount new guardrail module(s) (100% of existing rules kept intact)." -ForegroundColor Green
    } else {
        Write-Host "ℹ️ All guardrail modules are already present in AGENTS.md (no changes needed)." -ForegroundColor Blue
    }
}

if ((Test-Path $OutputFile) -and (-not $Force)) {
    if ($Sync -or $Append) {
        $existingChoice = "1"
    } else {
        Write-Host "⚠️ Existing AGENTS.md detected at: $OutputFile" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Choose an action:" -ForegroundColor White
        Write-Host "  1) Smart Sync: Insert new Guardrails & Karpathy rules (100% of existing rules SAFE & INTACT) [Recommended]" -ForegroundColor Green
        Write-Host "  2) Backup existing AGENTS.md & replace completely with new Blueprint" -ForegroundColor Cyan
        Write-Host "  3) Install Symlinks & Git Hooks only (Keep AGENTS.md as-is)" -ForegroundColor Yellow
        Write-Host "  4) Cancel" -ForegroundColor Red
        Write-Host ""
        $existingChoice = Read-Host "Enter your choice [1-4] (default: 1)"
        if ([string]::IsNullOrWhiteSpace($existingChoice)) { $existingChoice = "1" }
    }

    switch ($existingChoice) {
        "1" {
            $timestamp = (Get-Date).ToString("yyyyMMddHHmmss")
            $backupFile = "$OutputFile.bak.$timestamp"
            Copy-Item -Path $OutputFile -Destination $backupFile -Force
            Write-Host "✓ Existing file backed up to: $backupFile" -ForegroundColor Green
            Safe-Append-Guardrails -TargetFile $OutputFile -BlueprintDirectory $BlueprintDir
            $SkipGenerate = $true
        }
        "2" {
            $timestamp = (Get-Date).ToString("yyyyMMddHHmmss")
            $backupFile = "$OutputFile.bak.$timestamp"
            Copy-Item -Path $OutputFile -Destination $backupFile -Force
            Write-Host "✓ Existing file backed up to: $backupFile" -ForegroundColor Green
            $SkipGenerate = $false
        }
        "3" {
            Write-Host "ℹ️ Keeping existing AGENTS.md contents..." -ForegroundColor Blue
            $SkipGenerate = $true
        }
        Default {
            Write-Host "Operation cancelled." -ForegroundColor Blue
            exit 0
        }
    }
} else {
    # Even in Force mode, always create a safety backup if the file already exists
    if ((Test-Path $OutputFile) -and $Force) {
        $timestamp = (Get-Date).ToString("yyyyMMddHHmmss")
        $backupFile = "$OutputFile.bak.$timestamp"
        Copy-Item -Path $OutputFile -Destination $backupFile -Force
        Write-Host "⚠️ Force Mode: Existing file backed up to: $backupFile" -ForegroundColor Yellow
    }
}

if (-not $SkipGenerate) {
    Write-Host "🚀 Generating AGENTS.md for project: $ProjectName (Stack: $ProfileName)..." -ForegroundColor Cyan

    # 1. Document Header
    $Header = @"
# AGENTS.md - AI Agent Development Standards

> **Project**: $ProjectName  
> **Profile**: $ProfileName  
> **Source Blueprint**: agent-blueprint  
> **Generated At**: $((Get-Date).ToString("yyyy-MM-dd HH:mm:ss"))

This document defines the standard architecture, safety guardrails, and working protocols for all AI Agents (Antigravity, Cursor, Claude Code, Windsurf, OpenCode, Hermes, etc.) when developing code in this repository.

---

"@

    [System.IO.File]::WriteAllText($OutputFile, $Header, [System.Text.Encoding]::UTF8)

    # 2. Append Core Templates (01 to 05)
    $CoreFiles = Get-ChildItem -Path (Join-Path $BlueprintDir "templates\core") -Filter "0[1-5]*.md" | Sort-Object Name
    foreach ($cf in $CoreFiles) {
        $content = [System.IO.File]::ReadAllText($cf.FullName, [System.Text.Encoding]::UTF8)
        [System.IO.File]::AppendAllText($OutputFile, "`n" + $content + "`n`n---`n", [System.Text.Encoding]::UTF8)
    }

    # 3. Append Profile Template
    $ProfileContent = [System.IO.File]::ReadAllText($ProfileFile, [System.Text.Encoding]::UTF8)
    [System.IO.File]::AppendAllText($OutputFile, "`n" + $ProfileContent + "`n`n---`n", [System.Text.Encoding]::UTF8)

    # 4. Append Project-Specific Knowledge Registry
    if ($PreservedKnowledge) {
        [System.IO.File]::AppendAllText($OutputFile, "`n" + $PreservedKnowledge + "`n", [System.Text.Encoding]::UTF8)
        Write-Host "✓ Previous Project-Specific Knowledge merged into new AGENTS.md!" -ForegroundColor Green
    } else {
        $ProjectKnowledgeFile = Join-Path $BlueprintDir "templates\core\06-project-knowledge.md"
        if (Test-Path $ProjectKnowledgeFile) {
            $KnowledgeContent = [System.IO.File]::ReadAllText($ProjectKnowledgeFile, [System.Text.Encoding]::UTF8)
            [System.IO.File]::AppendAllText($OutputFile, "`n" + $KnowledgeContent + "`n", [System.Text.Encoding]::UTF8)
        }
    }

    Write-Host "✓ AGENTS.md created at: $OutputFile" -ForegroundColor Green
}

# 5. Create Symlinks / Copies for AI Agents
function Link-Or-Copy {
    param([string]$LinkName)
    $Destination = Join-Path $TargetDir $LinkName
    $ParentDir = Split-Path -Parent $Destination
    if ($ParentDir -and (-not (Test-Path $ParentDir))) {
        New-Item -ItemType Directory -Path $ParentDir -Force | Out-Null
    }
    if (Test-Path $Destination) {
        Remove-Item -Path $Destination -Force -ErrorAction SilentlyContinue
    }

    $relativeTarget = "AGENTS.md"
    if ($LinkName.Contains("/") -or $LinkName.Contains("\")) {
        $relativeTarget = "..\AGENTS.md"
    }

    $symlinkSuccess = $false
    try {
        # Try creating a symbolic link
        New-Item -ItemType SymbolicLink -Path $Destination -Target $relativeTarget -Force -ErrorAction Stop | Out-Null
        $symlinkSuccess = $true
        Write-Host "✓ Symlink created: $LinkName -> $relativeTarget" -ForegroundColor Green
    } catch {
        # Fallback if the Windows account lacks symlink privileges (non-developer mode)
        Copy-Item -Path $OutputFile -Destination $Destination -Force
        Write-Host "✓ File copied (non-symlink fallback): $LinkName" -ForegroundColor Yellow
    }
}

Link-Or-Copy "CLAUDE.md"
Link-Or-Copy ".cursorrules"
Link-Or-Copy ".windsurfrules"
Link-Or-Copy ".clinerules"
Link-Or-Copy ".github\copilot-instructions.md"

# 6. Install Git Pre-commit Hook if .git directory exists
$GitDir = Join-Path $TargetDir ".git"
if (Test-Path $GitDir) {
    $HooksDir = Join-Path $GitDir "hooks"
    if (-not (Test-Path $HooksDir)) {
        New-Item -ItemType Directory -Path $HooksDir -Force | Out-Null
    }
    $SourceHook = Join-Path $BlueprintDir "templates\hooks\pre-commit"
    $TargetHook = Join-Path $HooksDir "pre-commit"
    Copy-Item -Path $SourceHook -Destination $TargetHook -Force
    Write-Host "✓ Git pre-commit hook installed at: $TargetHook" -ForegroundColor Green
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
if ($SkipGenerate) {
    Write-Host "🎉 Smart Sync Complete!" -ForegroundColor Green
    Write-Host "Your project is now protected by the latest guardrails & Karpathy standards."
    Write-Host "All of your existing custom rules remain 100% intact & safe."
} else {
    Write-Host "🎉 Initialization Complete!" -ForegroundColor Green
    Write-Host "Your project is now protected by professional-grade guardrails."
    Write-Host ""
    Write-Host "Next Steps with Your AI Agent:" -ForegroundColor White
    Write-Host "Open this project in Antigravity / Cursor / Claude / Windsurf,"
    Write-Host "then copy-paste the onboarding prompt below into the AI chat:"
    Write-Host ""

    $PromptFile = Join-Path $BlueprintDir "prompts\ONBOARDING_AGENT.md"
    if (Test-Path $PromptFile) {
        $content = [System.IO.File]::ReadAllText($PromptFile, [System.Text.Encoding]::UTF8)
        $startIdx = $content.IndexOf("```markdown")
        if ($startIdx -ne -1) {
            $startIdx += "```markdown".Length
            $endIdx = $content.IndexOf("```", $startIdx)
            if ($endIdx -ne -1) {
                $onboardingPrompt = $content.Substring($startIdx, $endIdx - $startIdx).Trim()
                Write-Host "---------------------------------------------------------------" -ForegroundColor Yellow
                Write-Host $onboardingPrompt -ForegroundColor Yellow
                Write-Host "---------------------------------------------------------------" -ForegroundColor Yellow
            }
        }
    } else {
        Write-Host "   `"Please read AGENTS.md and audit this project's structure before starting work.`"" -ForegroundColor Yellow
    }
}
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
