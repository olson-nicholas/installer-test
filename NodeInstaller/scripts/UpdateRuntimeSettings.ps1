param(
  [Parameter(Mandatory=$true)][string]$ConfigDir,
  [Parameter(Mandatory=$true)][string]$NodeName,
  [Parameter(Mandatory=$true)][string]$NodeRole
)
$path = Join-Path $ConfigDir 'runtime-settings.json'
$json = Get-Content $path -Raw | ConvertFrom-Json
$json.NodeDiscovery.NodeName = $NodeName
$json.NodeDiscovery.Role     = $NodeRole
$json | ConvertTo-Json -Depth 10 | Set-Content $path -Encoding UTF8
