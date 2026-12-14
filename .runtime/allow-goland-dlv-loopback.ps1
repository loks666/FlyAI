$ErrorActionPreference = 'Stop'

$ruleName = 'FlyAI-GoLand-Delve-Loopback'
$dlvPath = 'D:\Programs\Toolbox\GoLand\plugins\go-plugin\lib\dlv\windows\dlv.exe'

if (-not (Test-Path -LiteralPath $dlvPath)) {
    throw "GoLand Delve debugger was not found: $dlvPath"
}

Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue |
    Remove-NetFirewallRule

New-NetFirewallRule `
    -DisplayName $ruleName `
    -Description 'Allow GoLand Delve debugger on dynamic localhost ports only' `
    -Direction Inbound `
    -Action Allow `
    -Program $dlvPath `
    -Protocol TCP `
    -LocalAddress 127.0.0.1 `
    -RemoteAddress 127.0.0.1 `
    -Profile Any `
    -EdgeTraversalPolicy Block | Out-Null
