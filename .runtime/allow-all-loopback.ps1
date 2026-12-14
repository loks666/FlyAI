$ErrorActionPreference = 'Stop'

$ruleNames = @(
    'FlyAI-All-Loopback-IPv4',
    'FlyAI-All-Loopback-IPv6'
)

foreach ($ruleName in $ruleNames) {
    Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue |
        Remove-NetFirewallRule
}

New-NetFirewallRule `
    -DisplayName $ruleNames[0] `
    -Description 'Allow all inbound localhost traffic on IPv4; not reachable from LAN or Internet' `
    -Direction Inbound `
    -Action Allow `
    -Protocol Any `
    -LocalAddress 127.0.0.1 `
    -RemoteAddress 127.0.0.1 `
    -Profile Any `
    -EdgeTraversalPolicy Block | Out-Null

New-NetFirewallRule `
    -DisplayName $ruleNames[1] `
    -Description 'Allow all inbound localhost traffic on IPv6; not reachable from LAN or Internet' `
    -Direction Inbound `
    -Action Allow `
    -Protocol Any `
    -LocalAddress ::1 `
    -RemoteAddress ::1 `
    -Profile Any `
    -EdgeTraversalPolicy Block | Out-Null
