<#
.SYNOPSIS
    Generates the standalone skills distribution from global/.claude/skills.

.DESCRIPTION
    Third build target off the single source of truth, alongside build-forge-codex.ps1.
    Emits only skills whose frontmatter carries `standalone: true`, with Forge-specific
    scaffolding removed, so the result is usable by someone who has never installed Forge.

    Source of truth stays global/.claude/skills. Never hand-edit the output tree.
#>
param(
    [string]$ForgeRoot = (Join-Path $PSScriptRoot ".."),
    [string]$OutRoot   = (Join-Path $PSScriptRoot ".." "dist" "forge-standalone"),
    [switch]$Strict
)

$ErrorActionPreference = "Stop"

# Conventional headings that exist only to locate a skill inside the Forge pipeline.
# Removed wholesale, along with everything under them until the next heading of equal
# or shallower depth.
$ForgeOnlyHeadings = @(
    'Pipeline Position',
    'Forge Integration Points',
    'Forge Integration',
    'Integration with Forge',
    'Forge Layer Model',
    'Forge Pipeline Alignment',
    'Forge-Specific Notes',
    'Mock Boundaries in Forge Projects',
    'Refactoring and the Forge Layer Model',
    'Scan Forge Documents'
)

# Skills that carry their authoring standards inside their own folder.
#
# The README offers a single-skill install -- `cp -r skills/<name> ~/.claude/skills/`.
# A skill whose normative content lives in a rules pack the user did not copy still runs
# under that install: it produces a plausible document with invented table schemas and no
# modal ban, and nothing errors. Bundling the pack into `skills/<name>/standards/` and
# repointing every citation at it makes the single-skill install honest.
#
# The packs still ship at `rules/` for every other skill. This is a duplicate, not a move,
# and it is generated on every build -- so the bundled copy cannot drift from the source.
# A bundled pack sits inside the skill folder, so it reads as part of the skill. A command
# that does not ship must therefore read as prose rather than as an invocation the reader
# will hunt for. Same contract as the dangling-skill-reference scan, applied to rules text.
$BundledPackRewrites = [ordered]@{
    'Record the adopted term via `/add-term`.'  = 'Record the adopted term in the project glossary.'
    'record them via `/add-term`'               = 'record them in the project glossary'
    # Upstream states this path is meant to resolve to nothing. Inside a skill folder it reads
    # as a citation the skill failed to bundle, so the claim stays and the path goes.
    @'
The research behind this file, `../docs/research/requirements-for-ai-solutions.md`, is
**deliberately not tracked in this repository.** The workspace `docs/` holds company-internal
material and is not published with the framework, as the `requirements-documents` pack is not. Its
findings are restated here and in ADR-0003, which are tracked; the source is not, by choice — a
reader resolving that path against the repo root is meant to find nothing.
'@ = @'
The research behind this file is **deliberately not published with these rules.** The workspace
`docs/` holds company-internal material and is not published with the framework, as the
`requirements-documents` pack is not. Its findings are restated here and in ADR-0003, which are
tracked; the source is not, by choice.
'@
}

function Ensure-Directory([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function Get-Frontmatter([string]$Text) {
    $m = [regex]::Match($Text, "(?s)^---\r?\n(.*?)\r?\n---\r?\n")
    if (-not $m.Success) { return $null }
    $map = [ordered]@{}
    foreach ($line in ($m.Groups[1].Value -split "\r?\n")) {
        if ($line -match "^([A-Za-z0-9_-]+):\s*(.*)$") { $map[$Matches[1]] = $Matches[2].Trim() }
    }
    return @{ Raw = $m.Value; Body = $m.Groups[1].Value; Map = $map }
}

function Remove-ForgeOnlySections([string]$Text, [string[]]$Held) {
    $lines = $Text -split "\r?\n"
    $out = New-Object System.Collections.Generic.List[string]
    $skipDepth = 0
    foreach ($line in $lines) {
        $h = [regex]::Match($line, '^(#{2,6})\s+(.*?)\s*$')
        if ($h.Success) {
            $depth = $h.Groups[1].Value.Length
            $title = $h.Groups[2].Value.Trim('`', ' ')
            if ($skipDepth -gt 0 -and $depth -le $skipDepth) { $skipDepth = 0 }

            $isForgeOnly = $ForgeOnlyHeadings -contains $title
            if (-not $isForgeOnly) {
                # A section whose heading names a skill we do not ship is about that
                # skill. Shipping it leaves the reader chasing a command that does not
                # exist, so the whole section goes.
                foreach ($heldName in $Held) {
                    if ($title -match "(?<![A-Za-z0-9_./-])/$([regex]::Escape($heldName))(?![A-Za-z0-9_-])") {
                        $isForgeOnly = $true
                        break
                    }
                }
            }
            if ($isForgeOnly) { $skipDepth = $depth; continue }
        }
        if ($skipDepth -eq 0) { $out.Add($line) }
    }
    # Collapse the blank-line runs left behind by an excised section.
    return ($out -join "`n") -replace "\n{3,}", "`n`n"
}

function Convert-StandaloneText([string]$Text, [string]$SourcePath, [string[]]$Held) {
    $out = $Text -replace "\r\n?", "`n"

    # <!--forge-only--> ... <!--/forge-only--> is dropped entirely. An unbalanced fence
    # would ship Forge-internal text to a public repo silently, so it fails the build --
    # same contract as the <!--no-adapt--> fence in build-forge-codex.ps1.
    #
    # Two passes, because a fence that occupies whole lines must take its trailing newline
    # with it. Removing only the span leaves the blank line the fenced text sat on, which
    # splits a markdown table in two wherever the fenced line was a row -- silently, in the
    # published output. Prose survives it (the \n{3,} collapse below hides it), tables do not.
    #
    # Pass 1 is line-anchored: it fires only when nothing but whitespace precedes the opening
    # fence and nothing but whitespace follows the closing one. The (?!<!--forge-only-->)
    # guard stops a lazy match from stepping over a later fence to find a line-ending close,
    # which would delete every line in between.
    $out = [regex]::Replace($out, "(?sm)^[ \t]*<!--forge-only-->(?:(?!<!--forge-only-->).)*?<!--/forge-only-->[ \t]*\n", "")

    # Pass 2: everything left is an inline fence, removed in place. Its newline belongs to
    # the surrounding sentence and stays.
    $out = [regex]::Replace($out, "(?s)<!--forge-only-->.*?<!--/forge-only-->", "")

    if ($out -match "<!--/?forge-only-->") {
        throw "Unbalanced <!--forge-only--> fence in $SourcePath"
    }

    # The no-adapt fence guards against the Codex substitution table, which does not run
    # here. Keep the content, drop the markers.
    $out = $out -replace "<!--/?no-adapt-->", ""

    $out = Remove-ForgeOnlySections $out $Held

    # `standalone:` is a build directive, not skill metadata.
    $out = $out -replace "(?m)^standalone:.*\r?\n", ""

    return ($out.TrimEnd() + "`n")
}

# ---------------------------------------------------------------- discover

$skillsRoot = Join-Path $ForgeRoot "global" ".claude" "skills"
if (-not (Test-Path -LiteralPath $skillsRoot)) { throw "Skills root not found: $skillsRoot" }

$all = @{}
foreach ($dir in (Get-ChildItem -LiteralPath $skillsRoot -Directory | Sort-Object Name)) {
    $skillFile = Join-Path $dir.FullName "SKILL.md"
    if (-not (Test-Path -LiteralPath $skillFile)) { continue }
    $text = [IO.File]::ReadAllText($skillFile, [Text.Encoding]::UTF8)
    $fm = Get-Frontmatter $text
    if ($null -eq $fm) { throw "No frontmatter: $skillFile" }
    if (-not $fm.Map.Contains('standalone')) {
        throw "Skill '$($dir.Name)' has no `standalone:` key. Every skill must declare one."
    }
    $all[$dir.Name] = @{
        Dir         = $dir.FullName
        Ship        = ($fm.Map['standalone'] -eq 'true')
        Category    = if ($fm.Map.Contains('category')) { $fm.Map['category'] } else { 'uncategorised' }
        Description = ($fm.Map['description'] -replace '^"|"$', '')
    }
}

$shipped = @($all.Keys | Where-Object { $all[$_].Ship } | Sort-Object)
$held    = @($all.Keys | Where-Object { -not $all[$_].Ship } | Sort-Object)
Write-Host "Source: $($all.Count) skills -> shipping $($shipped.Count), holding $($held.Count)"

# ---------------------------------------------------------------- emit

if (Test-Path -LiteralPath $OutRoot) { Remove-Item -LiteralPath $OutRoot -Recurse -Force }
Ensure-Directory $OutRoot

$skillsOut = Join-Path $OutRoot "skills"
Ensure-Directory $skillsOut

$residual = New-Object System.Collections.Generic.List[object]
$forgeWord = New-Object System.Collections.Generic.List[object]

foreach ($name in $shipped) {
    $src = $all[$name].Dir
    $dst = Join-Path $skillsOut $name
    Ensure-Directory $dst

    Get-ChildItem -LiteralPath $src -Recurse -File -Force | ForEach-Object {
        $relative = $_.FullName.Substring($src.Length).TrimStart("\", "/")
        $target = Join-Path $dst $relative
        Ensure-Directory (Split-Path -Parent $target)
        $ext = [IO.Path]::GetExtension($_.Name).ToLowerInvariant()

        if ($ext -in @(".md", ".json", ".txt", ".yaml", ".yml")) {
            $text = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
            $adapted = Convert-StandaloneText $text $_.FullName $held
            [IO.File]::WriteAllText($target, $adapted, [Text.UTF8Encoding]::new($false))

            $lineNo = 0
            foreach ($line in ($adapted -split "`n")) {
                $lineNo++
                foreach ($h in $held) {
                    if ($line -match "(?<![A-Za-z0-9_./-])/$([regex]::Escape($h))(?![A-Za-z0-9_-])") {
                        $residual.Add([pscustomobject]@{
                            Skill = $name; File = ($relative -replace '\\', '/')
                            Line = $lineNo; Target = $h; Text = $line.Trim()
                        })
                    }
                }
                if ($line -cmatch "\bForge\b") {
                    $forgeWord.Add([pscustomobject]@{
                        Skill = $name; File = ($relative -replace '\\', '/')
                        Line = $lineNo; Text = $line.Trim()
                    })
                }
            }
        } else {
            Copy-Item -LiteralPath $_.FullName -Destination $target -Force
        }
    }
}

# Packs the shipped skills cite by path, and the root each one installs under. `rules/` installs
# to ~/.claude/rules/, which Claude Code loads into every session; `standards/` installs to
# ~/.claude/standards/, which nothing loads until a skill reads it.
$PackRoots = [ordered]@{
    'common'       = 'rules'
    'requirements' = 'standards'
    # rules/common/mock-data.md cites it, so it ships wherever the common pack does.
    'mock-data'    = 'standards'
}
foreach ($packEntry in $PackRoots.GetEnumerator()) {
    $pack = $packEntry.Key
    $srcPack = Join-Path $ForgeRoot "global" ".claude" $packEntry.Value $pack
    # Loud, not skipped: a pack that moved would otherwise vanish from the distribution unnoticed.
    if (-not (Test-Path -LiteralPath $srcPack)) { throw "Pack '$pack' not found: $srcPack" }
    $srcPack = (Resolve-Path -LiteralPath $srcPack).Path
    $dstPack = Join-Path $OutRoot $packEntry.Value $pack
    Ensure-Directory $dstPack
    Get-ChildItem -LiteralPath $srcPack -Recurse -File -Force | ForEach-Object {
        $relative = $_.FullName.Substring($srcPack.Length).TrimStart("\", "/")
        $target = Join-Path $dstPack $relative
        Ensure-Directory (Split-Path -Parent $target)
        $text = [IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8)
        [IO.File]::WriteAllText($target, (Convert-StandaloneText $text $_.FullName $held), [Text.UTF8Encoding]::new($false))
    }
}

# The path-scoped pointer that names the requirements standards. Its `paths:` frontmatter means
# it loads only when a session reads a requirements document, so it costs nothing elsewhere.
$pointerSrc = Join-Path $ForgeRoot "global" ".claude" "rules" "requirements.md"
if (Test-Path -LiteralPath $pointerSrc) {
    $text = [IO.File]::ReadAllText($pointerSrc, [Text.Encoding]::UTF8)
    [IO.File]::WriteAllText((Join-Path $OutRoot "rules" "requirements.md"), (Convert-StandaloneText $text $pointerSrc $held), [Text.UTF8Encoding]::new($false))
}

# ---------------------------------------------------------------- Copilot prompts

# Hand-adapted prompts for Microsoft 365 Copilot Chat, which cannot install skills, read a repo
# or run anything. They are copied verbatim -- each is already written for the published tree --
# so the build only checks that every prompt still names a shipped skill. A prompt for a skill
# that was renamed or held would otherwise publish advice for something the reader cannot find.
$copilotSrc = Join-Path $ForgeRoot "global" ".claude" "copilot"
$copilotPrompts = @()
if (Test-Path -LiteralPath $copilotSrc) {
    $copilotOut = Join-Path $OutRoot "copilot"
    Ensure-Directory $copilotOut
    $orphans = @()
    foreach ($f in (Get-ChildItem -LiteralPath $copilotSrc -File -Filter "*.md" | Sort-Object Name)) {
        Copy-Item -LiteralPath $f.FullName -Destination (Join-Path $copilotOut $f.Name) -Force
        if ($f.Name -eq "README.md") { continue }
        $base = [IO.Path]::GetFileNameWithoutExtension($f.Name)
        if ($shipped -notcontains $base) { $orphans += $base }
        $copilotPrompts += $base
    }
    if ($orphans.Count -gt 0) {
        throw "Copilot prompt(s) name no shipped skill: $($orphans -join ', '). Rename, remove, or ship the skill."
    }
    if (-not (Test-Path -LiteralPath (Join-Path $copilotOut "README.md"))) {
        throw "Copilot prompts ship without global/.claude/copilot/README.md to explain them."
    }
}

# ---------------------------------------------------------------- self-contained bundling

# A self-contained skill ships as three files: SKILL.md, REFERENCE.md and STANDARDS.md.
#
# Three files is the target because the skill has to work where there is no filesystem at
# all -- pasted into a chat rather than installed. Separate standards files fail there the
# same way an installed `~/.claude/rules/` tree does: the citation names something the model
# cannot reach, so it drafts the register schema and the modal ban from memory and produces
# a document that looks conformant. One concatenated document is reachable wherever the
# skill's own reference is.
#
# Each part of STANDARDS.md keeps the name of the file it came from, so the many inline
# citations -- "per `tables.md`", "where `ai.md` fires" -- resolve unchanged against a
# section name. Only the path forms are rewritten.
$SelfContainedSkills = [ordered]@{
    'write-ord'  = @{ Pack = 'requirements' }
    'write-prd'  = @{ Pack = 'requirements' }
    # `Fold` absorbs a file the skill already owns. write-brd's generated pack extract is a
    # standard in its own right, and `STANDARD.md` beside `STANDARDS.md` is a one-letter
    # difference in one folder -- a reader picking the wrong one has no way to know.
    'write-brd'  = @{ Pack = 'requirements'; Siblings = @('review-brd/GATE-PROTOCOL.md'); Fold = @('STANDARD.md') }
    'write-brd-v2' = @{ Pack = 'requirements' }
    'write-stakeholder' = @{ Pack = 'requirements' }
    'write-ac'   = @{ Pack = 'requirements' }
    'write-agent-brief' = @{ Pack = 'requirements' }
    'write-reqs' = @{ Pack = 'requirements' }
    'review-language' = @{ Pack = 'requirements' }
}

# Order is the reading order: the scope boundary first, then the two unconditional rulesets,
# then the conditional ones. A file absent from the pack is skipped, not an error.
$PackPartOrder = @('README.md', 'language.md', 'tables.md', 'ai.md', 'reporting.md')

# The conditional half of the pack. Both fire only on their own trigger test, and together they
# are over half the assembled document -- a normal ORD loads roughly ten thousand tokens of them
# to answer "no" twice. They stay in the document, because a skill pasted into a chat cannot go
# and find them when a trigger does fire; what they get is a stop line, so a reader who has
# already answered both triggers knows the rest is skippable. Order is what makes that possible:
# $PackPartOrder puts the unconditional parts first, and this set has to be its tail.
$ConditionalPackParts = @('ai.md', 'reporting.md')
$ConditionalStopLine  = @(
    'Everything below this line is **conditional**. Each part fires only where its own trigger'
    'test does, and the tests are independent -- a change can fire both, one, or neither. Where'
    'you have answered both and neither fired, the parts above are the whole of the standard.'
)

# The sentence every self-contained skill carries. The build prefixes it with the one fact a
# reader of the published tree needs and Forge's own reader does not: the standards are parts
# of a document, not files on a path.
$FallbackSentence = '**If an authoring standard above cannot be read, stop and name it.**'
$FallbackPreamble = @'
Each standard named above is a part of `STANDARDS.md`, beside this file — a citation such as
`tables.md` means the part of that document carrying that name, not a separate file to find.


'@

function Get-DocumentTitle([string]$Text) {
    $m = [regex]::Match($Text, '(?m)^#\s+(.*?)\s*$')
    if ($m.Success) { return $m.Groups[1].Value }
    return ""
}

# Demote every heading one level so the concatenated document has a single H1. Fenced
# blocks are skipped -- the requirements README draws a directory tree inside one, and a
# `#` comment there is not a heading.
function Add-HeadingLevel([string]$Text) {
    $out = New-Object System.Collections.Generic.List[string]
    $inFence = $false
    foreach ($line in ($Text -split "`n")) {
        if ($line -match '^\s*```') { $inFence = -not $inFence; $out.Add($line); continue }
        if (-not $inFence -and $line -match '^#{1,5}\s') { $out.Add("#$line") } else { $out.Add($line) }
    }
    return ($out -join "`n")
}

$bundled = New-Object System.Collections.Generic.List[object]

foreach ($entry in $SelfContainedSkills.GetEnumerator()) {
    $name     = $entry.Key
    $pack     = $entry.Value.Pack
    $siblings = @($entry.Value.Siblings | Where-Object { $_ })
    $fold     = @($entry.Value.Fold | Where-Object { $_ })
    if ($shipped -notcontains $name) {
        throw "Self-contained skill '$name' is not shipped, so its standards have nowhere to land."
    }
    if (-not $PackRoots.Contains($pack)) { throw "Pack '$pack' for '$name' has no entry in `$PackRoots." }
    $srcPack = Join-Path $ForgeRoot "global" ".claude" $PackRoots[$pack] $pack
    if (-not (Test-Path -LiteralPath $srcPack)) { throw "Rules pack '$pack' not found for '$name': $srcPack" }

    $skillDir = (Resolve-Path -LiteralPath (Join-Path $skillsOut $name)).Path

    # Gather the parts: the pack in reading order, then any declared sibling, taken from the
    # already-adapted output tree so it has been through Convert-StandaloneText.
    $parts = New-Object System.Collections.Generic.List[object]
    $packFiles = @(Get-ChildItem -LiteralPath $srcPack -File -Filter "*.md")
    $ordered = @($PackPartOrder | Where-Object { $n = $_; $packFiles | Where-Object { $_.Name -eq $n } })
    $unlisted = @($packFiles | Where-Object { $PackPartOrder -notcontains $_.Name } | ForEach-Object { $_.Name } | Sort-Object)
    foreach ($fileName in @($ordered + $unlisted)) {
        $src = Join-Path $srcPack $fileName
        $text = Convert-StandaloneText ([IO.File]::ReadAllText($src, [Text.Encoding]::UTF8)) $src $held
        foreach ($r in $BundledPackRewrites.GetEnumerator()) {
            $find = $r.Key   -replace "\r\n?", "`n"
            $repl = $r.Value -replace "\r\n?", "`n"
            $text = $text.Replace($find, $repl)
        }
        $parts.Add([pscustomobject]@{ Name = $fileName; Text = $text })
    }
    foreach ($sib in $siblings) {
        $sibSrc = Join-Path $skillsOut $sib
        if (-not (Test-Path -LiteralPath $sibSrc)) { throw "Sibling file '$sib' declared by '$name' is not in the output tree." }
        $parts.Add([pscustomobject]@{
            Name = (Split-Path -Leaf $sib)
            Text = [IO.File]::ReadAllText($sibSrc, [Text.Encoding]::UTF8)
        })
    }
    foreach ($own in $fold) {
        $ownSrc = Join-Path $skillDir $own
        if (-not (Test-Path -LiteralPath $ownSrc)) { throw "Fold target '$own' declared by '$name' is not in its folder." }
        $parts.Add([pscustomobject]@{
            Name = $own
            Text = [IO.File]::ReadAllText($ownSrc, [Text.Encoding]::UTF8)
        })
        Remove-Item -LiteralPath $ownSrc -Force
    }
    if ($parts.Count -eq 0) { throw "Rules pack '$pack' holds no markdown for '$name'." }

    # Assemble.
    $doc = New-Object System.Collections.Generic.List[string]
    $doc.Add("# Authoring Standards")
    $doc.Add("")
    $doc.Add("The standards ``/$name`` cites, gathered into one document so the skill works where")
    $doc.Add("there is no filesystem to read them from. Each part keeps the name of the file it came")
    $doc.Add("from: a citation such as ``tables.md`` means the part below with that name.")
    $doc.Add("")
    foreach ($p in $parts) {
        $flag = if ($ConditionalPackParts -contains $p.Name) { " *(conditional)*" } else { "" }
        $doc.Add("- **``$($p.Name)``** — $(Get-DocumentTitle $p.Text)$flag")
    }
    $stopEmitted = $false
    foreach ($p in $parts) {
        if (-not $stopEmitted -and $ConditionalPackParts -contains $p.Name) {
            $doc.Add("")
            $doc.Add("---")
            $doc.Add("")
            foreach ($l in $ConditionalStopLine) { $doc.Add($l) }
            $stopEmitted = $true
        }
        $body = Add-HeadingLevel $p.Text
        # Inside one document a link to a sibling file resolves to nothing. The name is what
        # the citations use, so keep the name and drop the link.
        $body = [regex]::Replace($body, '\[([A-Za-z0-9_.-]+\.md)\]\(\1\)', '`$1`')
        $doc.Add("")
        $doc.Add("---")
        $doc.Add("")
        $doc.Add("## ``$($p.Name)``")
        $doc.Add("")
        # The part's own H1 is now redundant beside the heading above it.
        $doc.Add(($body -replace '(?m)\A##\s+.*?\r?\n', '').TrimStart())
    }
    [IO.File]::WriteAllText((Join-Path $skillDir "STANDARDS.md"), (($doc -join "`n").TrimEnd() + "`n"), [Text.UTF8Encoding]::new($false))

    $stems       = @($parts | ForEach-Object { [IO.Path]::GetFileNameWithoutExtension($_.Name) })
    $alternation = (($stems | ForEach-Object { [regex]::Escape($_) }) -join '|')

    # Normalise every path form to the bare name the parts are keyed by. Inline citations are
    # already bare and stay untouched, which is what keeps the prose grammatical.
    $skillFiles = @(Get-ChildItem -LiteralPath $skillDir -File -Filter "*.md" |
        Where-Object { $_.Name -ne "STANDARDS.md" })
    $rewritten = 0
    foreach ($f in $skillFiles) {
        $text   = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
        $before = $text
        $text = $text -replace "~/\.claude/(?:rules|standards)/$([regex]::Escape($pack))/($alternation)\.md", '$1.md'
        $text = $text -replace "(?<![\w./-])(?:rules|standards)/$([regex]::Escape($pack))/($alternation)\.md", '$1.md'
        foreach ($sib in $siblings) {
            $leaf = Split-Path -Leaf $sib
            $text = $text.Replace("[$leaf](../$sib)", "``$leaf``")
            $text = $text.Replace("../$sib", $leaf)
        }
        foreach ($own in $fold) {
            $text = $text.Replace("[$own]($own)", "``$own``")
        }
        $text = $text.Replace($FallbackSentence, (($FallbackPreamble -replace "\r\n?", "`n") + $FallbackSentence))
        if ($text -ne $before) {
            [IO.File]::WriteAllText($f.FullName, $text, [Text.UTF8Encoding]::new($false))
            $rewritten++
        }
    }
    $bundled.Add([pscustomobject]@{ Skill = $name; Pack = $pack; Files = $parts.Count; Rewritten = $rewritten })
    Write-Host "Wrote skills/$name/STANDARDS.md from $($parts.Count) part(s) ($rewritten file(s) repointed)"
}

# ---------------------------------------------------------------- sibling copies

# A skill citing a file in another skill's folder works in a full install and in nothing
# else: a user who installs only that skill holds a link to a folder they never copied.
# Source keeps one copy so the two skills cannot drift; the distribution gives each citing
# skill its own copy beside SKILL.md and repoints the link. A self-contained skill declares
# its siblings in `$SelfContainedSkills` instead, which folds them into STANDARDS.md.
$SiblingCopies = [ordered]@{
    'review-ord'      = @('review-brd/GATE-PROTOCOL.md')
    'review-brd-v2'   = @('review-brd/GATE-PROTOCOL.md', 'review-brd/CRITERIA.md')
    'grill-with-docs' = @('grill-me/FRONTIER.md')
}

foreach ($entry in $SiblingCopies.GetEnumerator()) {
    $name = $entry.Key
    if ($shipped -notcontains $name) { throw "Sibling copy target '$name' is not shipped." }
    if ($SelfContainedSkills.Contains($name)) {
        throw "'$name' is self-contained; declare its siblings in `$SelfContainedSkills, not `$SiblingCopies."
    }
    $skillDir = (Resolve-Path -LiteralPath (Join-Path $skillsOut $name)).Path
    foreach ($sib in $entry.Value) {
        $leaf   = Split-Path -Leaf $sib
        $sibSrc = Join-Path $skillsOut $sib
        $sibDst = Join-Path $skillDir $leaf
        if (-not (Test-Path -LiteralPath $sibSrc)) { throw "Sibling file '$sib' declared by '$name' is not in the output tree." }
        if (Test-Path -LiteralPath $sibDst) { throw "'$name' already owns a '$leaf'; the copy of '$sib' would overwrite it." }
        # Taken from the output tree, so it has already been through Convert-StandaloneText.
        Copy-Item -LiteralPath $sibSrc -Destination $sibDst

        $rewritten = 0
        foreach ($f in @(Get-ChildItem -LiteralPath $skillDir -File -Filter "*.md")) {
            $text   = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8)
            $before = $text
            $text = $text.Replace("](../$sib)", "]($leaf)").Replace("``../$sib``", "``$leaf``")
            if ($text -ne $before) {
                [IO.File]::WriteAllText($f.FullName, $text, [Text.UTF8Encoding]::new($false))
                $rewritten++
            }
        }
        # A declaration nothing cites is stale, and would ship a file the skill never reads.
        if ($rewritten -eq 0) { throw "'$name' declares sibling '$sib' but no file in it cites ../$sib." }
        Write-Host "Copied $sib into skills/$name ($rewritten file(s) repointed)"
    }
}

# ---------------------------------------------------------------- single-file bundles

# A self-contained skill is still a folder of files, and a chat assistant that takes no
# upload -- or takes one file at a time -- makes a user save or paste each one. Missing one
# fails the way a missing standard does: the citation names a part the model never saw.
# So each self-contained skill also ships as one file, `<skill>-standalone.md`, every part
# keyed by the filename the skill cites it by.
#
# It sits in `copilot/`, beside the hand-adapted chat prompts, because pasting into a chat
# assistant is its only use. Keeping it out of the skill folder means an installed skill never
# carries it and nothing has to delete it at install time.
#
# Headings are left at their own levels. STANDARDS.md already nests its parts one level
# down, and demoting it again would push its deepest headings past what markdown renders.
$PastePreamble = @'
Paste this whole file into a chat assistant as one message, or attach it as one file, then
give it your source material. It is the complete `/{0}` skill: `SKILL.md` first, then every
file it cites, each under a heading carrying that file's name. A citation such as
`TEMPLATE.md` or `tables.md` means that part of this file, not a file to go and find.

A step that runs a script (`scripts/...`) cannot run in a chat. Skip that step and state in
the output that it was skipped; never produce the script's output by hand.

**Generated — do not edit.** Regenerated from the skill on every release.
'@

$StandaloneSuffix = "-standalone.md"
$bundleOut = Join-Path $OutRoot "copilot"
if ($bundled.Count -gt 0) { Ensure-Directory $bundleOut }
foreach ($b in $bundled) {
    $skillDir = Join-Path $skillsOut $b.Skill
    $files = @(Get-ChildItem -LiteralPath $skillDir -File -Filter "*.md" |
        Where-Object { $_.Name -ne "SKILL.md" -and $_.Name -ne "STANDARDS.md" } | Sort-Object Name)
    # SKILL.md is the instructions, so it is read first; STANDARDS.md is the largest part and
    # is only ever looked up, so it goes last.
    $ordered = @((Get-Item -LiteralPath (Join-Path $skillDir "SKILL.md"))) + $files +
        @((Get-Item -LiteralPath (Join-Path $skillDir "STANDARDS.md")))

    $doc = New-Object System.Collections.Generic.List[string]
    $doc.Add("# /$($b.Skill) — standalone single file")
    $doc.Add("")
    $doc.Add(($PastePreamble -replace "\r\n?", "`n") -f $b.Skill)
    $doc.Add("")
    $doc.Add("## Contents")
    $doc.Add("")
    foreach ($f in $ordered) { $doc.Add("- ``$($f.Name)``") }
    foreach ($f in $ordered) {
        $doc.Add("")
        $doc.Add("---")
        $doc.Add("")
        $doc.Add("# ``$($f.Name)``")
        $doc.Add("")
        $doc.Add([IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8).Trim())
    }
    $outName = "$($b.Skill)$StandaloneSuffix"
    [IO.File]::WriteAllText((Join-Path $bundleOut $outName), (($doc -join "`n").TrimEnd() + "`n"), [Text.UTF8Encoding]::new($false))
    Write-Host "Wrote copilot/$outName from $($ordered.Count) file(s)"
}

# ---------------------------------------------------------------- reference resolution

# The scan in the copy loop checks skill *names*. It never checked the file paths a skill
# cites, which is how four unresolvable rules paths shipped inside write-ord. Resolve every
# framework-owned path a shipped skill names -- `~/.claude/...` through the mapping
# install.sh performs, `rules/...` and `standards/...` against the output tree -- and fail
# the build on a miss. Project-relative paths (`docs/…`, `.claude/CODING-STANDARDS.md`) are
# the consuming project's to provide and are deliberately not resolved here.
$danglingFiles = New-Object System.Collections.Generic.List[object]
$ambiguousRefs = New-Object System.Collections.Generic.List[object]
$escapees      = New-Object System.Collections.Generic.List[object]
$crossSkillRefs = New-Object System.Collections.Generic.List[object]

$packBasenames = @{}
foreach ($pack in $PackRoots.Keys) {
    $probe = Join-Path $ForgeRoot "global" ".claude" $PackRoots[$pack] $pack
    if (-not (Test-Path -LiteralPath $probe)) { continue }
    foreach ($f in (Get-ChildItem -LiteralPath $probe -File -Filter "*.md")) {
        # `README.md` is every project's own file too. Flagging it would bury the signal.
        if ($f.Name -eq "README.md") { continue }
        $packBasenames[$f.Name] = $pack
    }
}
$bundledSkills = @($bundled | ForEach-Object { $_.Skill })

# Get-ChildItem reports resolved paths; slicing them by an unresolved root truncates the
# skill name to whatever the length difference leaves behind.
$skillsOutResolved = (Resolve-Path -LiteralPath $skillsOut).Path

foreach ($file in (Get-ChildItem -LiteralPath $skillsOut -Recurse -File -Filter "*.md")) {
    $rel       = $file.FullName.Substring($skillsOutResolved.Length).TrimStart("\", "/") -replace "\\", "/"
    $skillName = ($rel -split "/")[0]
    # STANDARDS.md is the assembled pack: its own text cites the parts it is made of, and
    # those citations resolve against its own section names.
    $inBundle  = ($rel -match "(^|/)STANDARDS\.md$")
    $lineNo    = 0
    foreach ($line in ([IO.File]::ReadAllText($file.FullName, [Text.Encoding]::UTF8) -split "`n")) {
        $lineNo++
        foreach ($m in [regex]::Matches($line, '`(~?[A-Za-z0-9_./~-]+\.md)`')) {
            $cited    = $m.Groups[1].Value
            $resolved = $null
            $checked  = $true

            if ($cited -like '~/.claude/skills/*') {
                $resolved = Join-Path $skillsOut ($cited -replace '^~/\.claude/skills/', '')
            } elseif ($cited -like '~/.claude/rules/*') {
                $resolved = Join-Path $OutRoot ('rules/' + ($cited -replace '^~/\.claude/rules/', ''))
            } elseif ($cited -like '~/.claude/standards/*') {
                $resolved = Join-Path $OutRoot ('standards/' + ($cited -replace '^~/\.claude/standards/', ''))
            } elseif ($cited -like '~/*') {
                # Everything else under the user's home is runtime state a skill creates or
                # reads -- a backlog, a token ledger, a company style guide. install.sh
                # populates exactly three roots, and only those three are the build's to prove.
                $checked = $false
            } elseif ($cited -like 'rules/*' -or $cited -like 'standards/*') {
                $resolved = Join-Path $OutRoot $cited
            } elseif ($cited -eq 'STANDARDS.md') {
                $resolved = Join-Path $file.DirectoryName $cited
            } else {
                $checked = $false
                # A bare pack filename resolves to nothing from inside a skill folder. It is
                # not a hard failure -- the skill may rely on the installed rules/ tree -- but
                # it is the citation form that silently produced an invented table schema.
                if ($packBasenames.ContainsKey($cited) -and -not $inBundle -and $bundledSkills -notcontains $skillName) {
                    $ambiguousRefs.Add([pscustomobject]@{
                        Skill = $skillName; File = $rel; Line = $lineNo
                        Cited = $cited; Pack = $packBasenames[$cited]
                    })
                }
            }

            if ($checked -and (-not $resolved -or -not (Test-Path -LiteralPath $resolved))) {
                $danglingFiles.Add([pscustomobject]@{
                    Skill = $skillName; File = $rel; Line = $lineNo; Cited = $cited
                })
            }
        }

        # A self-contained skill is one a user can copy on its own. Any path leaving its
        # folder -- a `../sibling` link, an installed `~/.claude` standard -- resolves in a
        # full install and in nothing else, which is the failure this whole stage exists to
        # remove. Markdown links are matched too: `../review-brd/GATE-PROTOCOL.md` was never
        # backticked, so the citation scan above could not see it.
        if ($bundledSkills -contains $skillName) {
            foreach ($pattern in @('`(~[^`]*?\.md)`', '\]\((\.\.?/[^)]*?\.md)\)', '`(\.\.?/[^`]*?\.md)`')) {
                foreach ($m in [regex]::Matches($line, $pattern)) {
                    $cite = $m.Groups[1].Value
                    # Runtime state under the user's home -- an idea folder, a sprint calendar,
                    # a company style guide -- is read if present and is nobody's to bundle.
                    # Only the three roots install.sh populates make a skill non-portable.
                    if ($cite.StartsWith('~/') -and
                        -not ($cite -like '~/.claude/rules/*' -or $cite -like '~/.claude/standards/*' -or
                              $cite -like '~/.claude/skills/*')) { continue }
                    $escapees.Add([pscustomobject]@{
                        Skill = $skillName; File = $rel; Line = $lineNo; Cited = $cite
                    })
                }
            }
        } else {
            # Any shipped skill can be installed on its own. A `../other-skill/` link resolves
            # in this tree, so the citation scan passes it, and in no single-skill install.
            # Declare the file in `$SiblingCopies` to ship a copy beside the citing skill. A link
            # to another skill's SKILL.md names that skill rather than depending on it, and is
            # governed by the held-skill scan; a `../` that is not a skill is a template path.
            foreach ($pattern in @('\]\((\.\./([^/)]+)/([^)]*?\.md))\)', '`(\.\./([^/`]+)/([^`]*?\.md))`')) {
                foreach ($m in [regex]::Matches($line, $pattern)) {
                    if ($shipped -notcontains $m.Groups[2].Value -or $m.Groups[3].Value -eq 'SKILL.md') { continue }
                    $crossSkillRefs.Add([pscustomobject]@{
                        Skill = $skillName; File = $rel; Line = $lineNo; Cited = $m.Groups[1].Value
                    })
                }
            }
        }
    }
}

# The rules and standards the distribution ships cite framework files too, and a rule loads into
# every session, so a dead citation there misleads every project. rules/common/mock-data.md cited
# a standard whose pack was not in $PackRoots, and the skill-only scan above passed it.
foreach ($treeName in @('rules', 'standards')) {
    $tree = Join-Path $OutRoot $treeName
    if (-not (Test-Path -LiteralPath $tree)) { continue }
    $treeResolved = (Resolve-Path -LiteralPath $tree).Path
    foreach ($file in (Get-ChildItem -LiteralPath $treeResolved -Recurse -File -Filter "*.md")) {
        $rel    = "$treeName/" + ($file.FullName.Substring($treeResolved.Length).TrimStart("\", "/") -replace "\\", "/")
        $lineNo = 0
        foreach ($line in ([IO.File]::ReadAllText($file.FullName, [Text.Encoding]::UTF8) -split "`n")) {
            $lineNo++
            foreach ($m in [regex]::Matches($line, '`(~?[A-Za-z0-9_./~-]+\.md)`')) {
                $cited = $m.Groups[1].Value
                $resolved = switch -Wildcard ($cited) {
                    '~/.claude/skills/*'    { Join-Path $skillsOut ($cited -replace '^~/\.claude/skills/', '') }
                    '~/.claude/rules/*'     { Join-Path $OutRoot ('rules/' + ($cited -replace '^~/\.claude/rules/', '')) }
                    '~/.claude/standards/*' { Join-Path $OutRoot ('standards/' + ($cited -replace '^~/\.claude/standards/', '')) }
                    'rules/*'               { Join-Path $OutRoot $cited }
                    'standards/*'           { Join-Path $OutRoot $cited }
                    default                 { $null }
                }
                # Anything else -- runtime state under ~/, a project's own docs/ -- is not the
                # distribution's to provide, the same boundary the skill scan draws.
                if ($resolved -and -not (Test-Path -LiteralPath $resolved)) {
                    $danglingFiles.Add([pscustomobject]@{
                        Skill = "($treeName)"; File = $rel; Line = $lineNo; Cited = $cited
                    })
                }
            }
        }
    }
}

# ---------------------------------------------------------------- manifest + report

$sourceManifest = Get-Content -LiteralPath (Join-Path $skillsRoot "manifest.json") -Raw | ConvertFrom-Json
$forgeVersion = $sourceManifest.forge_version

# Per-skill versions come from the source registry, so a consumer of the published
# manifest can tell which revision of a given skill they have -- the release number
# alone cannot answer that.
$skillVersions = @{}
foreach ($entry in $sourceManifest.skills.PSObject.Properties) { $skillVersions[$entry.Name] = $entry.Value }

$unversioned = @($shipped | Where-Object { -not $skillVersions.ContainsKey($_) })
if ($unversioned.Count -gt 0) {
    throw "Shipped skill(s) absent from the source registry, so no version can be published: $($unversioned -join ', ')"
}

$manifest = [ordered]@{
    repository  = "https://github.com/glensanders-gdev/skills"
    version     = $forgeVersion
    skill_count = $shipped.Count
    skills        = @($shipped | ForEach-Object {
        [ordered]@{
            name        = $_
            version     = $skillVersions[$_]
            category    = $all[$_].Category
            description = $all[$_].Description
        }
    })
}
$json = ($manifest | ConvertTo-Json -Depth 20) `
    -replace "\\u0026", "&" -replace "\\u0027", "'" -replace "\\u003c", "<" -replace "\\u003e", ">"
[IO.File]::WriteAllText((Join-Path $OutRoot "manifest.json"), ($json -replace "\r\n?", "`n") + "`n", [Text.UTF8Encoding]::new($false))

$reportPath = "$OutRoot-BUILD-REPORT.md"
$report = New-Object System.Collections.Generic.List[string]
$report.Add("# Build Report")
$report.Add("")
$report.Add("Generated by ``tools/build-forge-standalone.ps1`` from Forge $forgeVersion.")
$report.Add("")
$report.Add("- Shipped: $($shipped.Count)")
$report.Add("- Held: $($held.Count)")
$report.Add("- Dangling skill references: $($residual.Count)")
$report.Add("- Surviving ``Forge`` mentions: $($forgeWord.Count)")
$report.Add("- Dangling file references: $($danglingFiles.Count)")
$report.Add("- Ambiguous bare standard citations: $($ambiguousRefs.Count)")
$report.Add("- Self-contained skills citing outside their folder: $($escapees.Count)")
$report.Add("- Skills linking into another skill's folder: $($crossSkillRefs.Count)")
foreach ($b in $bundled) {
    $report.Add("- Self-contained: ``$($b.Skill)`` ships STANDARDS.md from $($b.Files) ``$($b.Pack)`` part(s), $($b.Rewritten) file(s) repointed")
}
$report.Add("")
if ($residual.Count -gt 0) {
    $report.Add("## Dangling references")
    $report.Add("")
    $report.Add("A shipped skill names a skill that is not shipped. Fence the span in the source with")
    $report.Add("``<!--forge-only-->…<!--/forge-only-->``, reword it, or ship the target.")
    $report.Add("")
    $report.Add("| Skill | File | Line | Target | Text |")
    $report.Add("|---|---|---|---|---|")
    foreach ($r in ($residual | Sort-Object Skill, File, Line)) {
        $t = $r.Text -replace '\|', '\|'
        if ($t.Length -gt 90) { $t = $t.Substring(0, 90) + "…" }
        $report.Add("| $($r.Skill) | $($r.File) | $($r.Line) | /$($r.Target) | $t |")
    }
    $report.Add("")
}
if ($danglingFiles.Count -gt 0) {
    $report.Add("## Dangling file references")
    $report.Add("")
    $report.Add("A shipped skill, rule or standard cites a framework file that does not exist in this")
    $report.Add("distribution. Bundle the pack into the skill, correct the path, or ship the file --")
    $report.Add('a pack a rule or standard cites needs its own entry in `$PackRoots`.')
    $report.Add("")
    $report.Add("| Skill | File | Line | Cited |")
    $report.Add("|---|---|---|---|")
    foreach ($r in ($danglingFiles | Sort-Object Skill, File, Line)) {
        $report.Add("| $($r.Skill) | $($r.File) | $($r.Line) | ``$($r.Cited)`` |")
    }
    $report.Add("")
}
if ($crossSkillRefs.Count -gt 0) {
    $report.Add("## Links into another skill's folder")
    $report.Add("")
    $report.Add("A shipped skill links to a file in a sibling skill's folder, which a single-skill")
    $report.Add('install does not have. Declare the file in `$SiblingCopies` to ship a copy beside the skill.')
    $report.Add("")
    $report.Add("| Skill | File | Line | Cited |")
    $report.Add("|---|---|---|---|")
    foreach ($r in ($crossSkillRefs | Sort-Object Skill, File, Line)) {
        $report.Add("| $($r.Skill) | $($r.File) | $($r.Line) | ``$($r.Cited)`` |")
    }
    $report.Add("")
}
if ($ambiguousRefs.Count -gt 0) {
    $report.Add("## Ambiguous bare standard citations")
    $report.Add("")
    $report.Add("A skill names a pack file by bare filename. It resolves against the installed")
    $report.Add("``~/.claude/rules/`` or ``~/.claude/standards/`` tree but not from inside the skill folder, so a single-skill")
    $report.Add('install silently loses it. Add the skill to `$SelfContainedSkills` to bundle the pack.')
    $report.Add("")
    $report.Add("| Skill | File | Line | Cited | Pack |")
    $report.Add("|---|---|---|---|---|")
    foreach ($r in ($ambiguousRefs | Sort-Object Skill, File, Line)) {
        $report.Add("| $($r.Skill) | $($r.File) | $($r.Line) | ``$($r.Cited)`` | $($r.Pack) |")
    }
    $report.Add("")
}
if ($forgeWord.Count -gt 0) {
    $report.Add("## Surviving ``Forge`` mentions")
    $report.Add("")
    $report.Add("| Skill | File | Line | Text |")
    $report.Add("|---|---|---|---|")
    foreach ($r in ($forgeWord | Sort-Object Skill, File, Line)) {
        $t = $r.Text -replace '\|', '\|'
        if ($t.Length -gt 90) { $t = $t.Substring(0, 90) + "…" }
        $report.Add("| $($r.Skill) | $($r.File) | $($r.Line) | $t |")
    }
}
[IO.File]::WriteAllText($reportPath, (($report -join "`n") + "`n"), [Text.UTF8Encoding]::new($false))

# ---------------------------------------------------------------- README + installer

$categoryTitles = @{
    'code-quality' = 'Code quality and review'
    'pipeline'     = 'Specification and delivery'
    'session'      = 'Session continuity'
    'knowledge'    = 'Knowledge and learning'
    'metrics'      = 'Context and cost'
    'maintenance'  = 'Maintenance'
    'pi-release'   = 'Release'
    'ideation'     = 'Ideation'
    'security'     = 'Security'
    'delivery'     = 'Delivery governance'
    'framework'    = 'Working with skills'
    'uncategorised' = 'Other'
}
$categoryOrder = @('pipeline','code-quality','security','session','maintenance','pi-release','metrics','knowledge','ideation','delivery','framework','uncategorised')
# Anything with a category the order does not name still gets its own section rather than
# orphaning a table row at the end of the file.
$categoryOrder += @($shipped | ForEach-Object { $all[$_].Category } | Where-Object { $categoryOrder -notcontains $_ } | Sort-Object -Unique)

$readme = New-Object System.Collections.Generic.List[string]
$readme.Add("# Skills")
$readme.Add("")
$readme.Add("$($shipped.Count) skills for [Claude Code](https://claude.com/claude-code) — practical, self-contained")
$readme.Add("workflows for getting real work done with an AI assistant.")
$readme.Add("")
$readme.Add("They cover the parts of software delivery that benefit most from structure: writing")
$readme.Add("requirements, stress-testing a plan before you build it, test-driven implementation,")
$readme.Add("code and security review, accessibility, and keeping context under control across")
$readme.Add("long sessions. Each one stands on its own — install the whole set or a single skill.")
$readme.Add("")
$readme.Add("## Install")
$readme.Add("")
$readme.Add('Everything:')
$readme.Add("")
$readme.Add('```bash')
$readme.Add('git clone https://github.com/glensanders-gdev/skills.git && cd skills && ./install.sh')
$readme.Add('```')
$readme.Add("")
$readme.Add('Or a single skill — copy the folder into `~/.claude/skills/`:')
$readme.Add("")
$readme.Add('```bash')
$readme.Add('cp -r skills/tdd ~/.claude/skills/')
$readme.Add('```')
$readme.Add("")
$readme.Add('Restart your session, then invoke a skill by name — `/tdd`, `/review-diff`, `/write-prd`.')
$readme.Add("")
$readme.Add('Some skills cite shared standards. `install.sh` copies `rules/` to `~/.claude/rules/`, which')
$readme.Add('Claude Code loads into every session, and `standards/` to `~/.claude/standards/`, which loads')
$readme.Add('only when a skill reads it. `rules/requirements.md` is the exception in `rules/`: its `paths:`')
$readme.Add('frontmatter loads it only when a session reads a requirements document.')
$readme.Add("")
if ($bundled.Count -gt 0) {
    $verb = if ($bundled.Count -eq 1) { 'carries' } else { 'carry' }
    $readme.Add("These $verb their standards in a ``STANDARDS.md`` beside the skill, so they need nothing")
    $readme.Add('from `rules/` or `standards/` — the skill folder is the whole skill:')
    $readme.Add("")
    foreach ($b in $bundled) { $readme.Add("- ``/$($b.Skill)``") }
    $readme.Add("")
    $readme.Add('To use one in a chat assistant that cannot install skills, such as M365 Copilot, attach its')
    $readme.Add('single-file copy from `copilot/`. It holds the whole skill folder in one file:')
    $readme.Add("")
    foreach ($b in $bundled) { $readme.Add("- [``$($b.Skill)$StandaloneSuffix``](copilot/$($b.Skill)$StandaloneSuffix)") }
}
if ($copilotPrompts.Count -gt 0) {
    $readme.Add("")
    $readme.Add("## Microsoft 365 Copilot")
    $readme.Add("")
    $readme.Add("[``copilot/``](copilot/README.md) holds $($copilotPrompts.Count) of these skills rewritten as prompts for")
    $readme.Add('Microsoft 365 Copilot Chat, which cannot install skills, read a repository or run commands.')
    $readme.Add('Paste a prompt as the first message of a new chat, then paste or attach your material. The')
    $readme.Add('folder also holds the single-file bundles above. Its index lists every file and the skills')
    $readme.Add('that have no chat version.')
}
$readme.Add("")
$readme.Add("## Skills")
$readme.Add("")
foreach ($cat in $categoryOrder) {
    $inCat = @($shipped | Where-Object { $all[$_].Category -eq $cat })
    if ($inCat.Count -eq 0) { continue }
    $title = if ($categoryTitles.ContainsKey($cat)) { $categoryTitles[$cat] } else { $cat }
    $readme.Add("### $title")
    $readme.Add("")
    $readme.Add("| Skill | What it does |")
    $readme.Add("|---|---|")
    foreach ($n in $inCat) {
        $d = $all[$n].Description -replace '\|', '\|'
        if ($d.Length -gt 150) { $d = $d.Substring(0, 150).TrimEnd() + "…" }
        $readme.Add("| [``/$n``](skills/$n/SKILL.md) | $d |")
    }
    $readme.Add("")
}
$unlisted = @($shipped | Where-Object { $categoryOrder -notcontains $all[$_].Category })
if ($unlisted.Count -gt 0) { throw "Skills fell outside every README section: $($unlisted -join ', ')" }

$readme.Add("## Conventions")
$readme.Add("")
$readme.Add('Every skill declares its execution mode — **[HITL]** pauses for a human, **[AFK]** runs')
$readme.Add('through. Anything consequential asks for a typed confirmation (`CONFIRM`, `APPROVE`,')
$readme.Add('`GO`). Every skill also carries explicit "never" rules, not just instructions.')
$readme.Add("")
$readme.Add("## Generated — do not edit in place")
$readme.Add("")
$readme.Add("These files are generated, so edits made directly here are overwritten on the next")
$readme.Add("release. Open an issue describing what needs changing and it will be fixed upstream")
$readme.Add("and republished.")
$readme.Add("")
$readme.Add("Release $forgeVersion.")
$readme.Add("")
$readme.Add("## Credits")
$readme.Add("")
$readme.Add("Individual skills credit their origins in their own files — several are adapted from")
$readme.Add("[Matt Pocock's skills](https://github.com/mattpocock/skills) and from Affaan Mustafa's ECC.")
[IO.File]::WriteAllText((Join-Path $OutRoot "README.md"), (($readme -join "`n") + "`n"), [Text.UTF8Encoding]::new($false))

$installer = @'
#!/usr/bin/env bash
# Installs these skills into ~/.claude/skills/, the rules they cite into ~/.claude/rules/, and the
# standards they read on demand into ~/.claude/standards/.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dst="${HOME}/.claude/skills"
rules_dst="${HOME}/.claude/rules"
standards_dst="${HOME}/.claude/standards"

mkdir -p "$skills_dst" "$rules_dst" "$standards_dst"

installed=0
for dir in "$here"/skills/*/; do
    name="$(basename "$dir")"
    if [ -e "$skills_dst/$name" ] && [ ! -d "$skills_dst/$name" ]; then
        echo "skip $name — ~/.claude/skills/$name exists and is not a directory" >&2
        continue
    fi
    rm -rf "${skills_dst:?}/$name"
    cp -R "$dir" "$skills_dst/$name"
    installed=$((installed + 1))
done

for dir in "$here"/rules/*/; do
    name="$(basename "$dir")"
    rm -rf "${rules_dst:?}/$name"
    cp -R "$dir" "$rules_dst/$name"
done

# Single rule files: the path-scoped pointer that names the requirements standards.
for file in "$here"/rules/*.md; do
    [ -f "$file" ] || continue
    cp "$file" "$rules_dst/$(basename "$file")"
done

for dir in "$here"/standards/*/; do
    [ -d "$dir" ] || continue
    name="$(basename "$dir")"
    rm -rf "${standards_dst:?}/$name"
    cp -R "$dir" "$standards_dst/$name"
done

echo "Installed $installed skills to $skills_dst"
echo "Installed rules to $rules_dst"
echo "Installed standards to $standards_dst"

# Earlier releases installed the requirements standards into ~/.claude/rules/requirements/, where
# Claude Code loads every file into every session. Report it; never delete it.
if [ -d "$rules_dst/requirements" ]; then
    echo ""
    echo "Note: $rules_dst/requirements/ is from an earlier install. Those standards now install"
    echo "to $standards_dst/requirements/, and the old copy still loads into every Claude Code"
    echo "session. Once you have checked it holds nothing of your own, remove it with:"
    echo "  rm -rf \"$rules_dst/requirements\""
    echo ""
fi
echo "Restart your Claude Code session to pick them up."
'@
# The published repository is cloned on Windows too, where core.autocrlf rewrites
# checkouts to CRLF. Markdown survives that; install.sh does not -- bash rejects a
# script whose shebang line ends in CR.
$gitattributes = "* text=auto eol=lf`n"
[IO.File]::WriteAllText((Join-Path $OutRoot ".gitattributes"), $gitattributes, [Text.UTF8Encoding]::new($false))

$installPath = Join-Path $OutRoot "install.sh"
[IO.File]::WriteAllText($installPath, ($installer -replace "\r\n?", "`n"), [Text.UTF8Encoding]::new($false))
if ($IsLinux -or $IsMacOS) { chmod +x $installPath }

Write-Host "Dangling references: $($residual.Count)"
Write-Host "Surviving 'Forge' mentions: $($forgeWord.Count)"
Write-Host "Dangling file references: $($danglingFiles.Count)"
Write-Host "Ambiguous bare standard citations: $($ambiguousRefs.Count)"
Write-Host "Output: $OutRoot"

# The published tree is a standalone product and must not name the framework it is
# generated from. `forge` lowercase is left alone -- it is an ordinary English verb
# ("cannot forge a signature") and appears legitimately in the security references.
$leaks = @(Get-ChildItem -LiteralPath $OutRoot -Recurse -File |
    Where-Object { $_.Extension -in @(".md", ".json", ".txt", ".sh", ".yaml", ".yml") } |
    ForEach-Object {
        $rel = $_.FullName.Substring($OutRoot.Length).TrimStart("\", "/") -replace "\\", "/"
        $i = 0
        foreach ($line in ([IO.File]::ReadAllText($_.FullName, [Text.Encoding]::UTF8) -split "`n")) {
            $i++
            if ($line -cmatch "\bForge\b" -or $line -cmatch "forge[-_](version|standalone|codex|confluence)") {
                "  ${rel}:${i}: $($line.Trim())"
            }
        }
    })
if ($leaks.Count -gt 0) {
    Write-Host "Upstream name leaked into the distribution:"
    $leaks | ForEach-Object { Write-Host $_ }
    throw "$($leaks.Count) reference(s) to the upstream framework in the published tree."
}

# A skill that cites a file the distribution does not contain fails silently at run time --
# the model drafts from memory instead of reading the standard. That is not a warning.
foreach ($b in $bundled) {
    $doc = Join-Path (Join-Path $skillsOut $b.Skill) "STANDARDS.md"
    if (-not (Test-Path -LiteralPath $doc)) {
        throw "Self-contained skill '$($b.Skill)' has no STANDARDS.md for its citations to resolve against."
    }
}

if ($escapees.Count -gt 0) {
    Write-Host "Self-contained skills cite paths outside their own folder:"
    foreach ($r in ($escapees | Sort-Object Skill, File, Line)) {
        Write-Host "  $($r.File):$($r.Line): $($r.Cited)"
    }
    throw "$($escapees.Count) escaping reference(s) in a self-contained skill."
}

if ($danglingFiles.Count -gt 0) {
    Write-Host "Shipped skills, rules or standards cite framework files absent from the distribution:"
    foreach ($r in ($danglingFiles | Sort-Object Skill, File, Line)) {
        Write-Host "  $($r.File):$($r.Line): $($r.Cited)"
    }
    throw "$($danglingFiles.Count) dangling file reference(s). See $reportPath"
}

if ($Strict -and $residual.Count -gt 0) {
    throw "$($residual.Count) dangling skill reference(s). See $reportPath"
}

if ($Strict -and $crossSkillRefs.Count -gt 0) {
    foreach ($r in ($crossSkillRefs | Sort-Object Skill, File, Line)) {
        Write-Host "  $($r.File):$($r.Line): $($r.Cited)"
    }
    throw "$($crossSkillRefs.Count) link(s) into another skill's folder. See $reportPath"
}
