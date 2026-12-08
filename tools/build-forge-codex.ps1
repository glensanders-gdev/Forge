param(
    [string]$ForgeRoot = (Join-Path $PSScriptRoot ".."),
    [string]$PluginRoot = (Join-Path $PSScriptRoot "..\plugins\forge-codex")
)

$ErrorActionPreference = "Stop"

function Ensure-Directory([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function ConvertTo-StableJson([object]$Value, [switch]$Compress) {
    $json = if ($Compress) {
        $Value | ConvertTo-Json -Depth 20 -Compress
    } else {
        $Value | ConvertTo-Json -Depth 20
    }

    # Windows PowerShell escapes HTML-sensitive characters while PowerShell 7 does not.
    return $json `
        -replace "\\u0026", "&" `
        -replace "\\u0027", "'" `
        -replace "\\u003c", "<" `
        -replace "\\u003e", ">"
}

function Convert-ForgeText([string]$Text, [string[]]$SkillNames, [string]$SourcePath = "(inline text)") {
    $out = $Text

    # Text fenced with <!--no-adapt-->...<!--/no-adapt--> is a statement about a
    # named host product ("Claude Code ships a built-in /review"), not about "the
    # host" generically. Rewriting it turns a true statement into a false one, so
    # the fenced span is withheld from every substitution below and restored
    # verbatim at the end. Fences may wrap a phrase or a block, and are stripped
    # from the output either way. See plugins/forge-codex/ADAPTATION.md.
    $withheld = New-Object System.Collections.Generic.List[string]
    $out = [regex]::Replace($out, "(?s)<!--no-adapt-->(.*?)<!--/no-adapt-->", {
        param($noAdaptMatch)
        $withheld.Add($noAdaptMatch.Groups[1].Value)
        return "__FORGE_NOADAPT_$($withheld.Count - 1)__"
    })
    # An unbalanced fence would silently adapt text the author marked host-specific,
    # which is the exact falsification the fence exists to prevent. Fail the build.
    if ($out -match "<!--/?no-adapt-->") {
        throw "Unbalanced <!--no-adapt--> fence in $SourcePath"
    }
    # Codex is a full Forge distribution, so <!--forge-only--> content stays; only the
    # markers go. The standalone build (build-forge-standalone.ps1) drops the span instead.
    $out = $out -replace "<!--/?forge-only-->", ""
    # `standalone:` selects the standalone build target. It is not skill metadata.
    $out = $out -replace "(?m)^standalone:.*\r?\n", ""
    $out = $out.Replace("global/.claude/", "__FORGE_SOURCE__/")
    $out = $out.Replace("global\.claude\", "__FORGE_SOURCE__\")
    # Repository-scoped skills use the cross-agent discovery directory. Keep
    # this conversion ahead of the generic .claude -> .codex/forge data rewrite.
    $out = $out -replace "(?<!~)/?\.claude/skills/", ".agents/skills/"
    $out = $out -replace "(?<!~)\\?\.claude\\skills\\", ".agents\skills\"
    $out = $out -replace "~/.claude", "~/.codex/forge"
    $out = $out -replace "~\\.claude", "~\.codex\forge"
    $out = $out -replace "(?<!~)/?\.claude/", ".codex/forge/"
    $out = $out -replace "(?<!~)\\?\.claude\\", ".codex\forge\"
    $out = $out -replace "\bCLAUDE\.md\b", "AGENTS.md"
    $out = $out -replace "\bClaude Code\b", "Codex"
    $out = $out -replace "\bClaude Desktop\b", "Codex app"
    $out = $out -replace "\bClaude\b", "Codex"
    $out = $out -replace "/user:", ""
    $out = $out.Replace("__FORGE_SOURCE__/", "global/.claude/")
    $out = $out.Replace("__FORGE_SOURCE__\", "global\.claude\")
    # Codex discovers SKILL.md directly and has no project command-stub tree.
    $out = $out.Replace(' and `.codex/forge/commands/`', '')
    $out = $out -replace "(?m)^.*\.codex/forge/commands/.*\r?\n", ""
    $out = $out -replace "(?m)^.*Project-level commands use.*\r?\n", ""

    foreach ($name in $SkillNames) {
        $escaped = [regex]::Escape($name)
        $out = $out -replace "(?<![A-Za-z0-9_.:`$~-])/$escaped\b", ('$$' + $name)
    }

    if ($out -match "(?s)^---\r?\n(.*?)\r?\n---") {
        $frontmatter = $Matches[1]
        if ($frontmatter -notmatch "(?m)^origin:") {
            $replacement = "---`n$frontmatter`norigin: Adapted from Glen Sanders (Forge / https://github.com/glensanders-gdev/Forge)`n---"
            $out = [regex]::Replace($out, "(?s)^---\r?\n.*?\r?\n---", $replacement, 1)
        }
    }

    for ($restoreIndex = $withheld.Count - 1; $restoreIndex -ge 0; $restoreIndex--) {
        $out = $out.Replace("__FORGE_NOADAPT_${restoreIndex}__", $withheld[$restoreIndex])
    }

    return $out -replace "\r\n?", "`n"
}

function Normalize-CodexSkillFrontmatter([string]$Path) {
    $text = [IO.File]::ReadAllText($Path, [Text.Encoding]::UTF8)
    $match = [regex]::Match($text, "(?s)^---\r?\n(.*?)\r?\n---")
    if (-not $match.Success) { return }

    $allowed = @("name", "description", "license", "allowed-tools", "metadata")
    $kept = New-Object System.Collections.Generic.List[string]
    $metadata = [ordered]@{}
    $keepIndented = $false

    foreach ($line in ($match.Groups[1].Value -split "\r?\n")) {
        if ($line -match "^([A-Za-z0-9_-]+):\s*(.*)$") {
            $key = $Matches[1]
            $value = $Matches[2]
            if ($allowed -contains $key) {
                if ($key -in @("name", "description")) {
                    $plainValue = $value.Trim()
                    while ($plainValue.StartsWith('"') -and $plainValue.EndsWith('"')) {
                        try {
                            $decoded = $plainValue | ConvertFrom-Json
                            if ($decoded -isnot [string] -or $decoded -eq $plainValue) { break }
                            $plainValue = $decoded
                        } catch {
                            break
                        }
                    }
                    $quotedValue = ConvertTo-StableJson $plainValue -Compress
                    $kept.Add("${key}: $quotedValue")
                } else {
                    $kept.Add($line)
                }
                $keepIndented = $true
            } else {
                $metadataKey = $key -replace "-", "_"
                $metadata[$metadataKey] = $value
                $keepIndented = $false
            }
        } elseif (($line -match "^\s+") -and $keepIndented) {
            $kept.Add($line)
        } elseif ($line -notmatch "^\s+") {
            $kept.Add($line)
            $keepIndented = $false
        }
    }

    if ($metadata.Count -gt 0) {
        $kept.Add("metadata:")
        foreach ($entry in $metadata.GetEnumerator()) {
            $kept.Add("  $($entry.Key): $($entry.Value)")
        }
    }

    $frontmatter = "---`n" + ($kept -join "`n") + "`n---"
    $normalized = $frontmatter + $text.Substring($match.Length)
    [IO.File]::WriteAllText($Path, $normalized, [Text.UTF8Encoding]::new($false))
}

function Copy-AdaptedTree([string]$Source, [string]$Destination, [string[]]$SkillNames) {
    $Source = (Resolve-Path -LiteralPath $Source).Path
    Ensure-Directory $Destination
    # -Force: on Unix, dotfiles (.gitignore, .gitkeep, .agents/) are hidden and skipped without it
    Get-ChildItem -LiteralPath $Source -Recurse -File -Force | ForEach-Object {
        $relative = $_.FullName.Substring($Source.Length).TrimStart("\", "/")
        $target = Join-Path $Destination $relative
        Ensure-Directory (Split-Path -Parent $target)
        $extension = [IO.Path]::GetExtension($_.Name).ToLowerInvariant()
        $relativePosix = $relative -replace "\\", "/"

        if ($relativePosix -eq "agents/openai.yaml") {
            $agentText = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
            if ($agentText -match "(?m)^interface:\s*$") {
                $adapted = Convert-ForgeText $agentText $SkillNames $_.FullName
            } else {
                $skillName = Split-Path -Leaf $Source
                $defaultPrompt = "Use `$$skillName to audit this codebase and provide severity-ranked findings with fixes."
                $adapted = @"
interface:
  display_name: "$skillName"
  short_description: "Audit codebases for common security vulnerabilities."
  default_prompt: "$defaultPrompt"
policy:
  allow_implicit_invocation: true
"@
            }
            [IO.File]::WriteAllText($target, ($adapted -replace "\r\n?", "`n"), [Text.UTF8Encoding]::new($false))
        } elseif ($_.Name -in @(".gitignore", ".gitattributes")) {
            $text = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
            $normalized = $text -replace "\r\n?", "`n"
            [IO.File]::WriteAllText($target, $normalized, [Text.UTF8Encoding]::new($false))
        } elseif ($extension -in @(".md", ".json", ".txt", ".sh", ".ps1", ".toml", ".yaml", ".yml")) {
            $text = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
            $adapted = Convert-ForgeText $text $SkillNames $_.FullName
            [IO.File]::WriteAllText($target, $adapted, [Text.UTF8Encoding]::new($false))
        } else {
            Copy-Item -LiteralPath $_.FullName -Destination $target -Force
        }
    }
}

function Convert-ProjectTemplate([string]$TemplateRoot) {
    $claudeInstructions = Join-Path $TemplateRoot "CLAUDE.md"
    $agentsInstructions = Join-Path $TemplateRoot "AGENTS.md"
    if (Test-Path -LiteralPath $claudeInstructions) {
        Move-Item -LiteralPath $claudeInstructions -Destination $agentsInstructions -Force
    }

    $claudeDir = Join-Path $TemplateRoot ".claude"
    if (-not (Test-Path -LiteralPath $claudeDir)) { return }

    $agentsSkills = Join-Path $TemplateRoot ".agents\skills"
    $sourceSkills = Join-Path $claudeDir "skills"
    if (Test-Path -LiteralPath $sourceSkills) {
        Ensure-Directory (Split-Path -Parent $agentsSkills)
        Move-Item -LiteralPath $sourceSkills -Destination $agentsSkills -Force
    }

    $commands = Join-Path $claudeDir "commands"
    if (Test-Path -LiteralPath $commands) {
        Remove-Item -LiteralPath $commands -Recurse -Force
    }

    $codexForgeDir = Join-Path $TemplateRoot ".codex\forge"
    Ensure-Directory (Split-Path -Parent $codexForgeDir)
    Move-Item -LiteralPath $claudeDir -Destination $codexForgeDir -Force
}

$sourceSkills = Join-Path $ForgeRoot "global\.claude\skills"
$destinationSkills = Join-Path $PluginRoot "skills"
$references = Join-Path $PluginRoot "references"

if (-not (Test-Path -LiteralPath $sourceSkills)) {
    throw "Upstream Forge skills not found at $sourceSkills"
}

$skillNames = Get-ChildItem -LiteralPath $sourceSkills -Directory |
    Select-Object -ExpandProperty Name |
    Sort-Object
$codexNativeOverrides = @(
    "assimilate",
    "add-company",
    "update-company",
    "debrief",
    "init-forge",
    "install-forge",
    "update-forge",
    "git-guardrails",
    "grill-with-peer",
    "jira",
    "lang-rules",
    "security-assessment",
    "resolve-findings",
    "skill-health",
    "end-sprint",
    "token-report",
    "write-a-skill"
)

Ensure-Directory $destinationSkills
Ensure-Directory $references

foreach ($skillName in $skillNames) {
    if (($codexNativeOverrides -contains $skillName) -and (Test-Path -LiteralPath (Join-Path $destinationSkills "$skillName\SKILL.md"))) {
        continue
    }
    $skillDestination = Join-Path $destinationSkills $skillName
    if (Test-Path -LiteralPath $skillDestination) {
        Remove-Item -LiteralPath $skillDestination -Recurse -Force
    }
    Copy-AdaptedTree (Join-Path $sourceSkills $skillName) $skillDestination $skillNames
}

$frameworkFiles = @("CHANGELOG.md", "PRINCIPLES.md", "SOUL.md", "forge-sequence.mmd", "preferences.md", "registry-README.md")
foreach ($file in $frameworkFiles) {
    $source = Join-Path $ForgeRoot "global\.claude\$file"
    if (Test-Path -LiteralPath $source) {
        $text = [IO.File]::ReadAllText($source, [Text.Encoding]::UTF8)
        [IO.File]::WriteAllText((Join-Path $references $file), (Convert-ForgeText $text $skillNames $source), [Text.UTF8Encoding]::new($false))
    }
}

$codingGuidance = Join-Path $references "coding-guidance"
# Standards a skill reads on demand. Kept apart from coding-guidance/ for the reason the source
# keeps them out of rules/: hosts that load ~/.claude/rules/ load every file in it, every session.
$standardsReference = Join-Path $references "standards"
$projectTemplate = Join-Path $references "project-template"
foreach ($generatedReference in @($codingGuidance, $standardsReference, $projectTemplate)) {
    if (Test-Path -LiteralPath $generatedReference) {
        Remove-Item -LiteralPath $generatedReference -Recurse -Force
    }
}
Copy-AdaptedTree (Join-Path $ForgeRoot "global\.claude\rules") $codingGuidance $skillNames
# rules/requirements.md is a path-scoped pointer for hosts that auto-load ~/.claude/rules/. Codex
# loads nothing from coding-guidance/, so the pointer would only name a path Codex never creates.
$rulesPointer = Join-Path $codingGuidance "requirements.md"
if (Test-Path -LiteralPath $rulesPointer) { Remove-Item -LiteralPath $rulesPointer -Force }
Copy-AdaptedTree (Join-Path $ForgeRoot "global\.claude\standards") $standardsReference $skillNames
Copy-AdaptedTree (Join-Path $ForgeRoot "project-template") $projectTemplate $skillNames
Convert-ProjectTemplate $projectTemplate

# Project templates cannot link to files inside the installed plugin cache by a
# stable absolute path. Point users at the owning skill, which can resolve its
# bundled sibling references wherever Codex installed the plugin.
$templateReferenceRewrites = [ordered]@{
    'See `~/.codex/forge/skills/grill-with-docs/CONTEXT-FORMAT.md` for the full format guide.' = 'Run `$grill-with-docs` for the authoritative bundled CONTEXT format.'
    'See `~/.codex/forge/skills/grill-with-docs/ADR-FORMAT.md` for the full format guide and "when to create" rules.' = 'Run `$grill-with-docs` for the authoritative bundled ADR format and creation rules.'
    'see `~/.codex/forge/skills/token-report/TOKEN-RECORDING.md`' = 'use `$token-report` for the recording rules'
    'from ccusage actuals' = 'from exact Codex measurements when available'
    '**Source:** ccusage actuals' = '**Source:** [Codex export | user-provided measurement | unavailable]'
    '`forge/global/.claude/skills/manifest.json` — v2.3.7, 51 skills' = '`forge/global/.claude/skills/manifest.json` — shared Forge skill manifest'
}
Get-ChildItem -LiteralPath $projectTemplate -Recurse -File -Filter "*.md" | ForEach-Object {
    $text = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
    foreach ($entry in $templateReferenceRewrites.GetEnumerator()) {
        $text = $text.Replace($entry.Key, $entry.Value)
    }
    [IO.File]::WriteAllText($_.FullName, $text, [Text.UTF8Encoding]::new($false))
}


# ---------------------------------------------------------------- self-contained bundling

# Skills whose authoring standards travel inside their own folder.
#
# These skills cited `~/.codex/forge/rules/<pack>/...` (now `~/.codex/forge/standards/<pack>/...`
# for the requirements pack), which nothing creates -- the path is what a blind `~/.claude` ->
# `~/.codex/forge` rewrite produces, and the packs actually land in references/. The citation
# resolved to nothing, so the model drafted the register schema and the modal ban from memory
# and produced a document that looked right.
#
# The packs stay at references/coding-guidance/ (for `$lang-rules`) and references/standards/.
# This is a duplicate placed beside the skill that needs it, generated every build, so it cannot
# drift. A sibling folder under skills/ is reachable wherever Codex installs the plugin --
# plugin.json points the loader at ./skills/ and says nothing about the rest of the tree.
$SelfContainedSkills = [ordered]@{
    'write-ord'  = 'requirements'
    'write-prd'  = 'requirements'
    'write-brd'  = 'requirements'
    'write-brd-v2' = 'requirements'
    'write-stakeholder' = 'requirements'
    'write-ac'   = 'requirements'
    'write-agent-brief' = 'requirements'
    'write-reqs' = 'requirements'
    'roap'       = 'requirements'
    'idea-ai'    = 'requirements'
    'review-language' = 'requirements'
    # rules/common/mock-data.md cites the mock-data standard, so a skill carrying the common
    # pack carries that standard too, or the citation inside its bundled copy is dead.
    'grill-me'   = @('common', 'mock-data')
    'check-pii'  = 'mock-data'
}

# Where each pack's adapted copy lands -- the same split as global/.claude/rules/ and
# global/.claude/standards/.
$PackRoots = @{
    'common'       = $codingGuidance
    'requirements' = $standardsReference
    'mock-data'    = $standardsReference
}

$bundled = New-Object System.Collections.Generic.List[object]

foreach ($entry in $SelfContainedSkills.GetEnumerator()) {
    $name = $entry.Key
    $skillDir = Join-Path $destinationSkills $name
    if (-not (Test-Path -LiteralPath $skillDir)) { throw "Self-contained skill '$name' is not in the plugin." }

    # A skill may carry more than one pack; all of them share its standards/ folder.
    $bundleDir = Join-Path $skillDir "standards"
    if (Test-Path -LiteralPath $bundleDir) { Remove-Item -LiteralPath $bundleDir -Recurse -Force }
    Ensure-Directory $bundleDir
    $bundleDir = (Resolve-Path -LiteralPath $bundleDir).Path

  foreach ($pack in @($entry.Value)) {

    # Copy from the adapted pack, not from upstream: it has already been through
    # Convert-ForgeText, so its `$skill` invocations and Codex paths are correct.
    if (-not $PackRoots.ContainsKey($pack)) { throw "Pack '$pack' has no entry in `$PackRoots." }
    $srcPack = Join-Path $PackRoots[$pack] $pack
    if (-not (Test-Path -LiteralPath $srcPack)) { throw "Adapted rules pack '$pack' not found at $srcPack" }

    $packFiles = @(Get-ChildItem -LiteralPath $srcPack -File -Filter "*.md" | Sort-Object Name)
    if ($packFiles.Count -eq 0) { throw "Adapted rules pack '$pack' holds no markdown." }
    foreach ($file in $packFiles) {
        Copy-Item -LiteralPath $file.FullName -Destination (Join-Path $bundleDir $file.Name) -Force
    }

    $stems           = @($packFiles | ForEach-Object { [IO.Path]::GetFileNameWithoutExtension($_.Name) })
    $alternation     = (($stems | ForEach-Object { [regex]::Escape($_) }) -join '|')
    # The bare form is rewritten on filename alone, so `README` is excluded: a skill citing
    # `README.md` almost always means the consuming project's, not the pack's.
    $bareAlternation = (($stems | Where-Object { $_ -ne 'README' } | ForEach-Object { [regex]::Escape($_) }) -join '|')

    # Three citation forms exist, longest first so an earlier rewrite is not re-matched.
    # Cross-skill `../` links are left alone -- the whole skills tree installs together, so
    # those resolve; only the rules paths were ever dead.
    $skillFiles = @(Get-ChildItem -LiteralPath $skillDir -Recurse -File -Filter "*.md" |
        Where-Object { $_.DirectoryName -ne $bundleDir })
    $rewritten = 0
    foreach ($f in $skillFiles) {
        $text   = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
        $before = $text
        $text = $text -replace "~/\.codex/forge/(?:rules|standards)/$([regex]::Escape($pack))/($alternation)\.md", 'standards/$1.md'
        $text = $text -replace "(?<![\w./-])(?:rules|standards)/$([regex]::Escape($pack))/($alternation)\.md", 'standards/$1.md'
        $text = $text -replace "``($bareAlternation)\.md``", '`standards/$1.md`'
        if ($text -ne $before) {
            [IO.File]::WriteAllText($f.FullName, $text, [Text.UTF8Encoding]::new($false))
            $rewritten++
        }
    }
    # A bundled file can cite another bundled pack (rules/common/mock-data.md cites the mock-data
    # standard). Inside standards/ the cited file is a sibling, so it is named bare.
    foreach ($f in @(Get-ChildItem -LiteralPath $bundleDir -File -Filter "*.md")) {
        $text   = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
        $before = $text
        $text = $text -replace "~/\.codex/forge/(?:rules|standards)/$([regex]::Escape($pack))/($alternation)\.md", '$1.md'
        if ($text -ne $before) {
            [IO.File]::WriteAllText($f.FullName, $text, [Text.UTF8Encoding]::new($false))
            $rewritten++
        }
    }
    $bundled.Add([pscustomobject]@{ Skill = $name; Pack = $pack; Files = $packFiles.Count; Rewritten = $rewritten })
  }
}

# ---------------------------------------------------------------- reference resolution

# Two checks, both on the defect this stage exists to remove.
#   1. No skill names `~/.codex/forge/rules/` or `~/.codex/forge/standards/` -- neither tree is
#      ever created.
#   2. Every `standards/...` citation resolves beside the skill that makes it.
$badRefs = New-Object System.Collections.Generic.List[string]
$skillsResolved = (Resolve-Path -LiteralPath $destinationSkills).Path
foreach ($file in (Get-ChildItem -LiteralPath $destinationSkills -Recurse -File -Filter "*.md")) {
    $rel = $file.FullName.Substring($skillsResolved.Length).TrimStart("\", "/") -replace "\\", "/"
    $i = 0
    foreach ($line in ([IO.File]::ReadAllText($file.FullName, [Text.Encoding]::UTF8) -split "`n")) {
        $i++
        if ($line -match "~/\.codex/forge/(rules|standards)/") {
            $badRefs.Add("  ${rel}:${i}: names ~/.codex/forge/$($Matches[1])/, which nothing creates")
        }
        foreach ($m in [regex]::Matches($line, '`(standards/[A-Za-z0-9_.-]+\.md)`|\]\((standards/[A-Za-z0-9_.-]+\.md)\)')) {
            $cited = if ($m.Groups[1].Success) { $m.Groups[1].Value } else { $m.Groups[2].Value }
            if (-not (Test-Path -LiteralPath (Join-Path $file.DirectoryName $cited))) {
                $badRefs.Add("  ${rel}:${i}: $cited does not resolve beside the skill")
            }
        }
    }
}

# The packs cite each other too (a rule naming a standard), and the blind rewrite turns
# `~/.claude/standards/...` into `~/.codex/forge/standards/...`, which nothing creates. In the
# plugin the packs live at references/coding-guidance/ and references/standards/, so point the
# citation there and prove it resolves. This runs after bundling: the bundled copies inside
# skills/ were made from the unmapped text and are repointed by the bundling stage instead.
$PackReferenceRoots = [ordered]@{
    'rules'     = 'references/coding-guidance/'
    'standards' = 'references/standards/'
}
$pluginResolved = (Resolve-Path -LiteralPath $PluginRoot).Path
foreach ($tree in @($codingGuidance, $standardsReference)) {
    if (-not (Test-Path -LiteralPath $tree)) { continue }
    foreach ($file in (Get-ChildItem -LiteralPath $tree -Recurse -File -Filter "*.md")) {
        $text   = [IO.File]::ReadAllText($file.FullName, [Text.Encoding]::UTF8)
        $before = $text
        foreach ($root in $PackReferenceRoots.GetEnumerator()) {
            $text = $text.Replace("~/.codex/forge/$($root.Key)/", $root.Value)
        }
        if ($text -ne $before) {
            [IO.File]::WriteAllText($file.FullName, $text, [Text.UTF8Encoding]::new($false))
        }
        $rel = $file.FullName.Substring($pluginResolved.Length).TrimStart("\", "/") -replace "\\", "/"
        $i = 0
        foreach ($line in ($text -split "`n")) {
            $i++
            foreach ($m in [regex]::Matches($line, '`(references/(?:coding-guidance|standards)/[A-Za-z0-9_./-]+\.md)`')) {
                if (-not (Test-Path -LiteralPath (Join-Path $PluginRoot $m.Groups[1].Value))) {
                    $badRefs.Add("  ${rel}:${i}: $($m.Groups[1].Value) does not resolve in the plugin")
                }
            }
        }
    }
}

if ($badRefs.Count -gt 0) {
    Write-Host "Unresolvable standards references in the plugin:"
    $badRefs | ForEach-Object { Write-Host $_ }
    throw "$($badRefs.Count) unresolvable standards reference(s) in plugins/forge-codex/skills or references/."
}

foreach ($b in $bundled) {
    Write-Host "Bundled $($b.Files) $($b.Pack) standard(s) into skills/$($b.Skill)/standards/ ($($b.Rewritten) file(s) repointed)"
}

$manifestSource = Join-Path $sourceSkills "manifest.json"
if (Test-Path -LiteralPath $manifestSource) {
    $manifestText = [IO.File]::ReadAllText($manifestSource, [Text.Encoding]::UTF8) -replace "\r\n?", "`n"
    [IO.File]::WriteAllText(
        (Join-Path $references "upstream-manifest.json"),
        $manifestText,
        [Text.UTF8Encoding]::new($false)
    )
}

Get-ChildItem -LiteralPath $destinationSkills -Recurse -Filter "SKILL.md" -File |
    ForEach-Object { Normalize-CodexSkillFrontmatter $_.FullName }

$forgeManifest = Get-Content -LiteralPath $manifestSource -Raw | ConvertFrom-Json

# Stamp the shared framework version into the Codex plugin manifest so the build
# owns the version field. test-forge-parity.ps1 fails if plugin.json's version
# drifts from forge_version, and ConvertFrom/ConvertTo-Json would reflow the whole
# file — so patch only the version token, preserving formatting byte-for-byte.
$pluginManifestPath = Join-Path $PluginRoot ".codex-plugin\plugin.json"
if (Test-Path -LiteralPath $pluginManifestPath) {
    $pluginManifestText = [IO.File]::ReadAllText($pluginManifestPath, [Text.Encoding]::UTF8)
    $stampedManifest = [regex]::Replace(
        $pluginManifestText,
        '("name":\s*"forge-codex",\s*\r?\n\s*"version":\s*)"[^"]*"',
        ('${1}"' + $forgeManifest.forge_version + '"')
    )
    if ($stampedManifest -ne $pluginManifestText) {
        [IO.File]::WriteAllText($pluginManifestPath, ($stampedManifest -replace "\r\n?", "`n"), [Text.UTF8Encoding]::new($false))
    }
}

$summary = [ordered]@{
    source = "global/.claude/"
    forgeVersion = $forgeManifest.forge_version
    skillsAdapted = $skillNames.Count
    dataRoot = "~/.codex/forge/"
    projectInstructions = "AGENTS.md"
}
$summaryJson = ConvertTo-StableJson $summary -Compress
[IO.File]::WriteAllText(
    (Join-Path $references "adaptation-build.json"),
    $summaryJson + "`n",
    [Text.UTF8Encoding]::new($false)
)

$summaryJson
