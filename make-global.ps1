# Run without arguments to inspect links. Use -Name or -All to install missing skills.
[CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Inspect')]
param(
    [Parameter(ParameterSetName = 'Single', Mandatory, Position = 0)]
    [string]$Name,
    [Parameter(ParameterSetName = 'All', Mandatory)]
    [switch]$All,
    [Parameter(ParameterSetName = 'Inspect')]
    [switch]$Status,
    [switch]$IncludeAgents,
    [string]$UserRoot = $HOME
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-InstallationState([string]$Source, [string]$Destination) {
    $item = Get-Item -LiteralPath $Destination -Force -ErrorAction SilentlyContinue
    if (!$item) { return 'Missing' }
    if ($item.LinkType -in 'SymbolicLink', 'Junction') {
        $target = [string]@($item.Target)[0]
        if (!$target) { return 'Unknown link' }
        if (![IO.Path]::IsPathRooted($target)) {
            $target = Join-Path (Split-Path -Parent $Destination) $target
        }
        if ([IO.Path]::GetFullPath($target) -eq $Source) { return 'Linked' }
        return 'Other link'
    }
    if ($item.LinkType) { return 'Other link' }
    if (Test-Path -LiteralPath $Source -PathType Container) {
        if (!$item.PSIsContainer) { return 'Conflict' }
        $Source = Join-Path $Source 'SKILL.md'
        $Destination = Join-Path $Destination 'SKILL.md'
    }
    if (!(Test-Path -LiteralPath $Destination -PathType Leaf)) { return 'Conflict' }
    if ((Get-FileHash -LiteralPath $Source).Hash -eq (Get-FileHash -LiteralPath $Destination).Hash) {
        return 'Matching file'
    }
    return 'Divergent file'
}

$skills = @(Get-ChildItem -LiteralPath $PSScriptRoot -Directory | Where-Object {
    Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf
})
if ($Name) {
    $skills = @($skills | Where-Object Name -eq $Name)
    if (!$skills.Count) { throw "Unknown skill '$Name'." }
}

$inspect = !($All -or $Name)
$entries = foreach ($skill in $skills) {
    $text = Get-Content -LiteralPath (Join-Path $skill.FullName 'SKILL.md') -Raw
    foreach ($match in [regex]::Matches($text, '\]\(((?:references|templates)/[^)]+)\)')) {
        $path = Join-Path $skill.FullName $match.Groups[1].Value
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing resource '$path'." }
    }
    [pscustomobject]@{
        Source = $skill.FullName
        Destination = Join-Path $UserRoot ".agents/skills/$($skill.Name)"
    }
}

if ($inspect -or $IncludeAgents) {
    $source = Join-Path $PSScriptRoot 'AGENTS.md'
    if (!(Test-Path -LiteralPath $source -PathType Leaf)) { throw "Missing '$source'." }
    foreach ($profileName in '.codex', '.codex_work') {
        $entries = @($entries) + [pscustomobject]@{
            Source = $source
            Destination = Join-Path $UserRoot "$profileName/AGENTS.md"
        }
    }
}

foreach ($entry in $entries) {
    $destination = $entry.Destination
    $state = Get-InstallationState $entry.Source $destination
    if (!$inspect -and $state -eq 'Missing' -and $PSCmdlet.ShouldProcess($destination, 'Create link')) {
        $parent = Split-Path -Parent $destination
        [void][IO.Directory]::CreateDirectory($parent)
        try {
            New-Item -ItemType SymbolicLink -Path $destination -Target $entry.Source -ErrorAction Stop | Out-Null
        }
        catch {
            # Directory junctions work on Windows without symbolic link privileges.
            if ($env:OS -ne 'Windows_NT' -or !(Test-Path -LiteralPath $entry.Source -PathType Container)) {
                throw
            }
            New-Item -ItemType Junction -Path $destination -Target $entry.Source | Out-Null
        }
        $state = Get-InstallationState $entry.Source $destination
        if ($state -ne 'Linked') { throw "Could not verify '$destination'." }
    }
    [pscustomobject]@{ State = $state; Destination = $destination; Source = $entry.Source }
}
