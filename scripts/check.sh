#!/usr/bin/env bash
set -u

fail=0
pass() { printf 'PASS: %s\n' "$1"; }
fail_check() { printf 'FAIL: %s\n' "$1"; fail=1; }

check_file() {
    if [[ -f "$1" ]]; then pass "$1 exists"; else fail_check "$1 missing"; fi
}

check_file Cargo.toml
check_file src/main.rs
check_file src/lib.rs
check_file tests/basic.rs
check_file ci.sh
check_file ci.ps1
check_file scripts/check.sh
check_file scripts/check.ps1
check_file .github/agents/build-engineer.agent.md
check_file .github/workflows/ci.yml

for skill in \
    .github/skills/project-scaffold/SKILL.md \
    .github/skills/build-and-test/SKILL.md \
    .github/skills/github-actions/SKILL.md
do
    check_file "$skill"
done

for prompt in \
    .github/prompts/git-init.prompt.md \
    .github/prompts/create-project.prompt.md \
    .github/prompts/create-build.prompt.md \
    .github/prompts/create-actions.prompt.md \
    .github/prompts/check.prompt.md \
    .github/prompts/init.prompt.md
do
    check_file "$prompt"
done

grep -Fxq 'target/' .gitignore 2>/dev/null && pass 'target/ ignored' || fail_check 'target/ missing from .gitignore'
grep -Fxq '**/*.rs.bk' .gitignore 2>/dev/null && pass '**/*.rs.bk ignored' || fail_check '**/*.rs.bk missing from .gitignore'

if [[ -f .github/workflows/ci.yml ]]; then
    grep -Fq 'ubuntu-latest' .github/workflows/ci.yml && pass 'Ubuntu CI matrix' || fail_check 'ubuntu-latest missing'
    grep -Fq 'windows-latest' .github/workflows/ci.yml && pass 'Windows CI matrix' || fail_check 'windows-latest missing'
    grep -Fq 'macos-latest' .github/workflows/ci.yml && pass 'macOS CI matrix' || fail_check 'macos-latest missing'
    if grep -Eq 'cargo (build|test|run)' .github/workflows/ci.yml; then
        fail_check 'ci.yml contains direct Cargo commands'
    else
        pass 'ci.yml invokes platform scripts'
    fi
fi

exit "$fail"
