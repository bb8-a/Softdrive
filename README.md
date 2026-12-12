# Softdrive

A cross-platform PowerShell module with cmdlets for the Softdrive (Softnet) REST API. It covers computers, computer pools, fleets, templates, hosts, clusters, regions, organizations, users, groups, roles, tiers, relays, schedules, sessions, API keys, activity logs and more.

You connect once with `Connect-Softdrive` and an API key; every other cmdlet reuses that connection. The key is kept in memory as a `SecureString`.

> Not affiliated with or endorsed by Softdrive.

## Features

- 147 cmdlets generated from the Softnet API specification (v1.2.0), in one consistent format
- `New-`, `Update-`, `Set-`, `Add-`, `Remove-`, `Start-`, `Stop-` and other cmdlets that change data support `-WhatIf` and `-Confirm`; removals and disruptive actions ask for confirmation by default
- `Get-` cmdlets return a list or one item by ID; IDs accept pipeline input, so `Get-SoftdriveComputer -FleetId $id | Stop-SoftdriveComputer` works
- A default organization can be set once with `Connect-Softdrive -OrganizationId`
- Passwords and client secrets are `SecureString` parameters and are never logged
- Detailed verbose logging with a timestamp, the API operation ID, a level and a message
- Clear errors with the HTTP status code and the start of the API error message
- Runs on Windows PowerShell 5.1 and on PowerShell 7 (Windows, macOS and Linux)

## Not included yet

This first release leaves out these parts of the API, to be added later: SCIM, OCI (Oracle Cloud) setup and enrollment, billing, and the sign-in endpoints (email and password, MFA, SSO). The module signs in with an API key only.

## Requirements

- Windows PowerShell 5.1, or PowerShell 7.0 or later
- A Softdrive API key (contact Softdrive support to get one)
- Outbound HTTPS access to `softnet.softdrive.co`

## Installation

```powershell
git clone https://github.com/bb8-a/Softdrive.git
Import-Module .\Softdrive\Softdrive.psd1
```

If you downloaded a zip file, run `Get-ChildItem .\Softdrive -Recurse -File | Unblock-File` first.

## Quick start

```powershell
Import-Module Softdrive

Connect-Softdrive -ApiKey (Read-Host -AsSecureString -Prompt 'Softdrive API key') -PassThru

# Computers and fleets
Get-SoftdriveComputer | Select-Object -First 10
Get-SoftdriveFleet

# One computer, then preview and run a restart
Get-SoftdriveComputer -ComputerId '00000000-0000-0000-0000-000000000000'
Restart-SoftdriveComputer -ComputerId '00000000-0000-0000-0000-000000000000' -WhatIf

# Save a screenshot
Get-SoftdriveComputerScreenshot -ComputerId '00000000-0000-0000-0000-000000000000' -OutFile .\screen.png

Disconnect-Softdrive
```

## How the cmdlets work

- **Names.** `Verb-Softdrive<Resource>`, taken from the API operation names. A list and its single-item call are one `Get-` cmdlet with two parameter sets. Some operations use a more natural verb: `TurnOnComputer` is `Start-SoftdriveComputer`, `DeleteX` is `Remove-SoftdriveX`, `CreateX` is `New-SoftdriveX`.
- **IDs.** The parameter for an ID is named after the resource (`-ComputerId`, `-FleetId`) and also accepts the alias `-Id`, so objects from a `Get-` cmdlet can be piped in.
- **Organization.** Cmdlets that accept `-OrganizationId` use the one you set with `Connect-Softdrive -OrganizationId`, unless you pass your own.
- **Paging and filtering.** Lists accept `-Take` and `-Skip` where the API does. The API's older JSON query options (`where`, `select`, `include`, `orderBy`) are not exposed; use the typed filters such as `-FleetId` instead.
- **Request bodies.** `New-`, `Update-` and `Set-` cmdlets take the properties of the body as parameters. For anything the parameters cannot express, pass a hashtable or JSON with `-Body`.
- **Secrets.** Password and client-secret properties are `SecureString` parameters.

## Cmdlets

Use `Get-Help <cmdlet> -Full` for the parameters and examples of each cmdlet.

### Connection

| Cmdlet | Description |
| --- | --- |
| `Connect-Softdrive` | Stores an API key for the session. |
| `Disconnect-Softdrive` | Forgets the connection. |
| `Get-SoftdriveConnection` | Shows the current connection (never the key). |

### Active Directory

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveAdConfig` | Lists items, or returns one by ID.  |
| `New-SoftdriveAdConfig` | Create Active Directory Configuration. |
| `Remove-SoftdriveAdConfig` | Delete Active Directory Configuration. |
| `Update-SoftdriveAdConfig` | Update Active Directory Configuration. |
| `Test-SoftdriveAdConfigConnection` | Test Active Directory connection. |
| `Get-SoftdriveAdConfigConnectionTest` | Get Active Directory connection test. |

### Activity logs

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveActivityLog` | Lists items, or returns one by ID.  |

### Analytics

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveOverviewAnalytics` | Get an overview of an organization. |
| `Get-SoftdrivePrometheusMetric` | Get system metrics in Prometheus format. |

### API keys

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveApiKey` | Lists items, or returns one by ID.  |
| `New-SoftdriveApiKey` | Create API key. |
| `Remove-SoftdriveApiKey` | Delete API key. |
| `Update-SoftdriveApiKeyExpiration` | Extend API key. |

### Client configs (Softstream)

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveClientConfig` | Lists items, or returns one by ID.  |
| `New-SoftdriveClientConfig` | Create client config. |
| `Remove-SoftdriveClientConfig` | Delete client config. |
| `Update-SoftdriveClientConfig` | Update client config. |

### Clusters

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveCluster` | Lists items, or returns one by ID.  |

### Cognito configs

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveCognitoConfig` | Lists items, or returns one by ID.  |
| `New-SoftdriveCognitoConfig` | Create Cognito config. |
| `Remove-SoftdriveCognitoConfig` | Delete Cognito config. |
| `Update-SoftdriveCognitoConfig` | Update Cognito config. |

### Computer actions

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveComputerAction` | Lists items, or returns one by ID.  |

### Computer pools

| Cmdlet | Description |
| --- | --- |
| `Remove-SoftdriveComputerFromComputerPool` | Remove computer from computer pool. |
| `Get-SoftdriveComputerPool` | Lists items, or returns one by ID.  |
| `New-SoftdriveComputerPool` | Create computer pool. |
| `Remove-SoftdriveComputerPool` | Delete computer pool. |
| `Update-SoftdriveComputerPool` | Update computer pool. |
| `Get-SoftdriveComputerPoolConfig` | Get computer pool config. |
| `Set-SoftdriveComputerPoolConfig` | Set computer pool config. |
| `Get-SoftdriveComputerPoolGroup` | Get computer pool groups. |
| `Add-SoftdriveComputerToComputerPool` | Add computer to computer pool. |
| `Remove-SoftdriveGroupFromComputerPool` | Remove group from computer pool. |
| `Add-SoftdriveGroupToComputerPool` | Add group to computer pool. |
| `Remove-SoftdriveUserFromComputerPool` | Remove user from computer pool. |
| `Add-SoftdriveUserToComputerPool` | Add user to computer pool. |

### Computer session logs

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveComputerSessionLog` | Lists items, or returns one by ID.  |
| `New-SoftdriveComputerSessionLog` | Create computer session log. |

### Computers

| Cmdlet | Description |
| --- | --- |
| `Debug-SoftdriveComputer` | Troubleshoot computer. |
| `Get-SoftdriveComputer` | Lists items, or returns one by ID.  |
| `Move-SoftdriveComputer` | Migrate computer. |
| `New-SoftdriveComputer` | Create computer. |
| `Register-SoftdriveComputer` | Register computer. |
| `Remove-SoftdriveComputer` | Delete computer. |
| `Restart-SoftdriveComputer` | Reboot computer. |
| `Start-SoftdriveComputer` | Turn on computer. |
| `Stop-SoftdriveComputer` | Turn off computer. |
| `Get-SoftdriveComputerActivityLog` | Get computer activity logs. |
| `Get-SoftdriveComputerAutopilotInfo` | Get Windows Autopilot info. |
| `Get-SoftdriveComputerConfig` | Get computer config. |
| `Set-SoftdriveComputerConfig` | Set computer config. |
| `Get-SoftdriveComputerConnectionInfo` | Connect to computer. |
| `Get-SoftdriveComputerDisk` | Get computer disks. |
| `New-SoftdriveComputerDisk` | Create computer disk. |
| `Set-SoftdriveComputerHostname` | Change computer hostname. |
| `Get-SoftdriveComputerMetric` | Get computer metrics. |
| `Update-SoftdriveComputerNotes` | Set computer's notes. |
| `Set-SoftdriveComputerOwner` | Reassign computer. |
| `Get-SoftdriveComputerScreenshot` | Get a screenshot of a computer. |
| `Add-SoftdriveComputerStorage` | Add storage to computer. |
| `New-SoftdriveComputerTemplate` | Save computer as template. |
| `Update-SoftdriveComputerTier` | Update computer tier. |
| `Move-SoftdriveComputerToComputerPool` | Set computer's computer pool. |

### Demo configs

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveDemoConfig` | Lists items, or returns one by ID.  |

### Fleets

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveFleet` | Lists items, or returns one by ID.  |
| `New-SoftdriveFleet` | Create fleet. |
| `Remove-SoftdriveFleet` | Delete fleet. |
| `Update-SoftdriveFleet` | Update fleet. |
| `New-SoftdriveFleetComputer` | Create computers in fleet. |
| `Start-SoftdriveFleetComputer` | Turn on fleet. |
| `Stop-SoftdriveFleetComputer` | Turn off fleet. |
| `Get-SoftdriveFleetConfig` | Get fleet config. |
| `Set-SoftdriveFleetConfig` | Set fleet config. |
| `Get-SoftdriveFleetGroup` | Get fleet groups. |
| `Set-SoftdriveFleetTemplate` | Set fleet template. |
| `Set-SoftdriveFleetTier` | Set fleet tier. |
| `Remove-SoftdriveGroupFromFleet` | Remove group from fleet. |
| `Add-SoftdriveGroupToFleet` | Add group to fleet. |
| `Remove-SoftdriveUserFromFleet` | Remove user from fleet. |
| `Add-SoftdriveUserToFleet` | Add user to fleet. |

### Groups

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveGroup` | Lists items, or returns one by ID.  |
| `New-SoftdriveGroup` | Create group. |
| `Remove-SoftdriveGroup` | Delete group. |
| `Update-SoftdriveGroup` | Update group. |
| `Remove-SoftdriveUserFromGroup` | Remove user from group. |
| `Add-SoftdriveUserToGroup` | Add user to group. |

### Host actions

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveHostAction` | Lists items, or returns one by ID.  |

### Hosts

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveHost` | Lists items, or returns one by ID.  |
| `New-SoftdriveHost` | Create host. |
| `Remove-SoftdriveHost` | Delete host. |
| `Get-SoftdriveHostCapacity` | Get host capacity. |

### Maintenance

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveMaintenanceMessage` | Lists items, or returns one by ID.  |

### Networks

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveNetwork` | Get Networks. |

### Okta configs

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveOktaConfig` | Lists items, or returns one by ID.  |
| `New-SoftdriveOktaConfig` | Create Okta config. |
| `Remove-SoftdriveOktaConfig` | Delete Okta config. |
| `Update-SoftdriveOktaConfig` | Update Okta config. |

### Organization configs

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveOrganizationConfig` | Lists items, or returns one by ID.  |
| `Update-SoftdriveOrganizationConfig` | Update organization config. |

### Organizations

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveOrganization` | Lists items, or returns one by ID.  |
| `New-SoftdriveOrganization` | Create organization. |
| `Update-SoftdriveOrganization` | Update organization. |
| `Get-SoftdriveOrganizationName` | Get organization name. |

### Permissions

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdrivePermission` | Lists items, or returns one by ID.  |

### Regions

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveRegion` | Lists items, or returns one by ID.  |

### Relays

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveRelay` | Lists items, or returns one by ID.  |
| `New-SoftdriveRelay` | Create relay. |
| `Register-SoftdriveRelay` | Register relay. |
| `Remove-SoftdriveRelay` | Delete relay. |
| `Update-SoftdriveRelay` | Update relay. |

### Roles

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveRole` | Lists items, or returns one by ID.  |
| `New-SoftdriveRole` | Create role. |
| `Remove-SoftdriveRole` | Delete role. |
| `Update-SoftdriveRole` | Update role. |
| `Remove-SoftdriveUserFromRole` | Remove user from role. |
| `Add-SoftdriveUserToRole` | Add user to role. |

### Schedules

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveSchedule` | Lists items, or returns one by ID.  |

### Sessions

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveSession` | Lists items, or returns one by ID.  |
| `Remove-SoftdriveSession` | Delete session. |
| `Update-SoftdriveSessionExpiration` | Extend session. |

### Sites

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveSite` | Lists items, or returns one by ID.  |

### StorageDomains

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveStorageDomain` | Get storage domains. |

### Template actions

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveTemplateAction` | Get template actions. |

### Templates

| Cmdlet | Description |
| --- | --- |
| `Import-SoftdriveCatalogTemplate` | Import catalog template. |
| `Copy-SoftdriveTemplate` | Transfer template. |
| `Get-SoftdriveTemplate` | Lists items, or returns one by ID.  |
| `New-SoftdriveTemplate` | Create template. |
| `Remove-SoftdriveTemplate` | Delete template. |
| `Update-SoftdriveTemplate` | Update template. |
| `Get-SoftdriveTemplateCatalog` | Get template catalog. |
| `Send-SoftdriveTemplateChunk` | Upload template. |
| `Add-SoftdriveTemplateRegion` | Allow region for template. |

### Tiers

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveTier` | Lists items, or returns one by ID.  |
| `New-SoftdriveTier` | Create tier. |
| `Remove-SoftdriveTier` | Delete tier. |
| `Update-SoftdriveTier` | Update tier. |

### Users

| Cmdlet | Description |
| --- | --- |
| `Join-SoftdriveOrganization` | Accept invite. |
| `Remove-SoftdriveRoleFromUser` | Remove role from user. |
| `Add-SoftdriveRoleToUser` | Add role to user. |
| `Get-SoftdriveUser` | Lists items, or returns one by ID.  |
| `Remove-SoftdriveUser` | Delete user. |
| `Update-SoftdriveUser` | Update user. |
| `Send-SoftdriveUserInvite` | Invite user. |

### Versions

| Cmdlet | Description |
| --- | --- |
| `Get-SoftdriveVersion` | Lists items, or returns one by ID.  |


## Repository layout

```
Softdrive/
  Softdrive.psd1       Module manifest
  Softdrive.psm1       Loads the files below and exports the public cmdlets
  LICENSE
  README.md
  private/             Private helper (priv_Invoke-SoftdriveRequest.ps1)
  public/              One file per cmdlet (func_<Verb-Noun>.ps1)
  en-US/               Softdrive-help.xml: the MAML help for every public cmdlet
```

The module loads every `priv_*.ps1` file, then every `func_*.ps1` file, and exports a function for each public file. Keep `FunctionsToExport` in the manifest in step with the files in `public/`.

Cmdlet help is XML-based (MAML) and lives in `en-US/Softdrive-help.xml`, not in comment blocks in the function files. PowerShell finds it automatically for the module's functions. When you add or change a cmdlet, update its `<command:command>` entry in that file as well.

## Verbose logging

Add `-Verbose` to any cmdlet to see what it is doing. Each line has this form:

```
timestamp,OperationId,Level,Message
```

`Level` is `Information`, `Success` or `Error`. The log never contains the API key.

## License

MIT. See [LICENSE](LICENSE).
