<#
    Module Name: Softdrive
    Description: Cross-platform (Windows PowerShell 5.1, and PowerShell 7 on Windows, macOS and Linux) module with cmdlets for the Softdrive (Softnet) REST API: computers, computer pools, fleets, templates, hosts, clusters, regions, organizations, users, groups, roles, tiers, relays, schedules, sessions, API keys, Active Directory, Okta and Cognito configurations, activity logs and more. Connect-Softdrive stores the API key for the session; every other cmdlet uses it.
    Security and privacy notes:
        -API key handling and write operations
        -The API key is held in memory as a SecureString and is converted to plain text only while a request header is built; it is never written to the verbose log or sent over plain HTTP (base addresses must start with https://). Passwords and client secrets are SecureString parameters. Request bodies are never logged. Cmdlets that change data (New-, Update-, Set-, Add-, Remove-, Start-, Stop- and similar) support -WhatIf and -Confirm, and the removing and disruptive cmdlets ask for confirmation by default. Test them with -WhatIf first. The connection lives in the module's memory, so every script in the same PowerShell process that imports this module shares it.
#>

# Windows PowerShell 5.1 does not negotiate TLS 1.2 by default on older .NET configurations
if ($PSVersionTable.PSVersion.Major -lt 6)
{
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
}

# The connection made by Connect-Softdrive (BaseUri, OrganizationId, ApiKey as SecureString)
$script:SoftdriveConnection = $null

# Windows PowerShell 5.1 does not negotiate TLS 1.2 by default on older .NET configurations
if ($PSVersionTable.PSVersion.Major -lt 6)
{
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
}

# Join-Path and $PSScriptRoot keep this working on Linux/macOS, where paths are case-sensitive and use '/'
$privateFiles = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'private') -Filter 'priv_*.ps1' -File -Recurse -ErrorAction SilentlyContinue)
$publicFiles  = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'public')  -Filter 'func_*.ps1' -File -Recurse -ErrorAction SilentlyContinue)

# Private helpers first, then public cmdlets
foreach ($file in ($privateFiles + $publicFiles))
{
    try
    {
        . $file.FullName
    }
    catch
    {
        throw "Failed to load '$($file.FullName)': $($_.Exception.Message)"
    }
}
if ($publicFiles.Count -gt 0)
{
    Export-ModuleMember -Function ($publicFiles.BaseName | ForEach-Object { ($_ -split '_', 2)[1] })
}
