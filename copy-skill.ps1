# Copy a skill from claude-skills-library to ~/.claude/skills/
# Usage: .\copy-skill.ps1 SKILL_NAME
# Example: .\copy-skill.ps1 my-skill

param([Parameter(Mandatory=$true)] [string]$SkillName)

$sourceDir = "claude-skills-library\skills\$SkillName"
$destDir = "$env:USERPROFILE\.claude\skills"

if (!(Test-Path $sourceDir)) {
    Write-Error "Source not found: $sourceDir (run from folder that contains claude-skills-library)"
    exit 1
}

if (!(Test-Path $destDir)) {
    New-Item -ItemType Directory -Path $destDir -Force | Out-Null
}

Copy-Item -Path $sourceDir -Destination $destDir -Recurse -Force
Write-Host "Copied $SkillName to $destDir" -ForegroundColor Green
