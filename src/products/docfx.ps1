param ([switch]$serve, [int]$port = 8080)

function Import-ModuleSafe([string] $name)
{
    $module = Get-InstalledModule -Name $name;
    if ($null -eq $module)
    {
        Install-Module -Name $name -Scope CurrentUser -Force
    }
    Import-Module $name
}

$sourceRoot = Split-Path -Parent $PSScriptRoot
$outputRoot = Join-Path (Split-Path -Parent $sourceRoot) '.output'

if ($serve) {
  $siteRoot = Join-Path $outputRoot 'preview'
} else {
  $siteRoot = Join-Path $outputRoot 'gh-pages'
  Import-ModuleSafe 'powershell-yaml'
  Import-ModuleSafe 'docfx-toc-generator'

  $generator = Join-Path $PSScriptRoot 'docfx-toc-generator.ps1'
  . $generator

  Push-Location $PSScriptRoot
  try {
    Build-TocHereRecursive
  } finally {
    Pop-Location
  }

  if (!(Test-Path -LiteralPath $siteRoot)) {
    New-Item -ItemType Directory -Force -Path $outputRoot | Out-Null
    git clone --branch gh-pages https://github.com/royalapplications/docs.git $siteRoot
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
  }
}

foreach ($version in 'products', 'r2023', 'r2021') {
  $versionConfig = Join-Path $sourceRoot "$version/docfx.json"
  docfx build $versionConfig --output $siteRoot --logLevel=Warning
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Copy-Item -LiteralPath (Join-Path $sourceRoot 'index.html') -Destination $siteRoot -ErrorAction Stop

if ($serve) {
  docfx serve $siteRoot --hostname localhost --port $port
  exit $LASTEXITCODE
}
