$ErrorActionPreference = "Stop"
$fail = $false

function Pass([string] $message) { Write-Host "PASS: $message" }
function Fail([string] $message) { Write-Host "FAIL: $message"; $script:fail = $true }
function Check-File([string] $path) {
    if (Test-Path -LiteralPath $path -PathType Leaf) { Pass "$path exists" } else { Fail "$path missing" }
}

Check-File "Cargo.toml"
Check-File "src/main.rs"
Check-File "src/lib.rs"
Check-File "tests/basic.rs"
Check-File "ci.sh"
Check-File "ci.ps1"
Check-File "scripts/check.sh"
Check-File "scripts/check.ps1"
Check-File ".github/agents/build-engineer.agent.md"
Check-File ".github/workflows/ci.yml"

foreach ($skill in @(
    ".github/skills/project-scaffold/SKILL.md",
    ".github/skills/build-and-test/SKILL.md",
    ".github/skills/github-actions/SKILL.md"
)) {
    Check-File $skill
}

foreach ($prompt in @(
    ".github/prompts/git-init.prompt.md",
    ".github/prompts/create-project.prompt.md",
    ".github/prompts/create-build.prompt.md",
    ".github/prompts/create-actions.prompt.md",
    ".github/prompts/check.prompt.md",
    ".github/prompts/init.prompt.md"
)) {
    Check-File $prompt
}

$gitIgnore = Get-Content ".gitignore" -ErrorAction SilentlyContinue
if ($gitIgnore -contains "target/") { Pass "target/ ignored" } else { Fail "target/ missing from .gitignore" }
if ($gitIgnore -contains "**/*.rs.bk") { Pass "**/*.rs.bk ignored" } else { Fail "**/*.rs.bk missing from .gitignore" }

if (Test-Path ".github/workflows/ci.yml") {
    $workflow = Get-Content ".github/workflows/ci.yml" -Raw
    foreach ($os in @("ubuntu-latest", "windows-latest", "macos-latest")) {
        if ($workflow.Contains($os)) { Pass "$os CI matrix" } else { Fail "$os missing" }
    }
    if ($workflow -match "cargo\s+(build|test|run)") { Fail "ci.yml contains direct Cargo commands" } else { Pass "ci.yml invokes platform scripts" }
}

if ($fail) { exit 1 }
exit 0
