param(
  [Parameter(Mandatory=$true)][string]$InstallFolder,
  [Parameter(Mandatory=$true)][string]$NodeName
)
$path = Join-Path $InstallFolder 'NodeConfig.json'
$json = Get-Content $path -Raw | ConvertFrom-Json
$json.Agent.Name = $NodeName
$json | ConvertTo-Json -Depth 10 | Set-Content $path -Encoding UTF8
