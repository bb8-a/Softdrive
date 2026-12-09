@{
    # Script module file associated with this manifest
    RootModule = 'Softdrive.psm1'

    # Version number of this module
    ModuleVersion = '1.0.0.0'

    # Supported PSEditions (Windows PowerShell 5.1 = Desktop, PowerShell 7 = Core)
    CompatiblePSEditions = @('Desktop', 'Core')

    # ID used to uniquely identify this module
    GUID = '75458d88-86d7-4672-aa1e-573b5f636ee7'

    # Author of this module
    Author = 'Oort Cloud Systems'

    # Company or vendor of this module
    CompanyName = 'Oort Cloud Systems'

    # Copyright statement for this module
    Copyright = '(c) 2024-2026 Oort Cloud Systems. All rights reserved. Licensed under the MIT License.'

    # Description of the functionality provided by this module
    Description = 'Cmdlets for the Softdrive (Softnet) REST API: computers, computer pools, fleets, templates, hosts, clusters, regions, organizations, users, groups, roles, tiers, relays, API keys and more (147 cmdlets). Connect-Softdrive stores an API key for the session. Not affiliated with or endorsed by Softdrive.'

    # Minimum version of the PowerShell engine required by this module
    PowerShellVersion = '5.1'

    # Modules that must be imported into the global environment prior to importing this module
    RequiredModules = @()

    # Functions to export from this module. Keep this list in step with the files in the public folder.
    FunctionsToExport = @(
        'Add-SoftdriveComputerStorage'
        'Add-SoftdriveComputerToComputerPool'
        'Add-SoftdriveGroupToComputerPool'
        'Add-SoftdriveGroupToFleet'
        'Add-SoftdriveRoleToUser'
        'Add-SoftdriveTemplateRegion'
        'Add-SoftdriveUserToComputerPool'
        'Add-SoftdriveUserToFleet'
        'Add-SoftdriveUserToGroup'
        'Add-SoftdriveUserToRole'
        'Connect-Softdrive'
        'Copy-SoftdriveTemplate'
        'Debug-SoftdriveComputer'
        'Disconnect-Softdrive'
        'Get-SoftdriveActivityLog'
        'Get-SoftdriveAdConfig'
        'Get-SoftdriveAdConfigConnectionTest'
        'Get-SoftdriveApiKey'
        'Get-SoftdriveClientConfig'
        'Get-SoftdriveCluster'
        'Get-SoftdriveCognitoConfig'
        'Get-SoftdriveComputer'
        'Get-SoftdriveComputerAction'
        'Get-SoftdriveComputerActivityLog'
        'Get-SoftdriveComputerAutopilotInfo'
        'Get-SoftdriveComputerConfig'
        'Get-SoftdriveComputerConnectionInfo'
        'Get-SoftdriveComputerDisk'
        'Get-SoftdriveComputerMetric'
        'Get-SoftdriveComputerPool'
        'Get-SoftdriveComputerPoolConfig'
        'Get-SoftdriveComputerPoolGroup'
        'Get-SoftdriveComputerScreenshot'
        'Get-SoftdriveComputerSessionLog'
        'Get-SoftdriveConnection'
        'Get-SoftdriveDemoConfig'
        'Get-SoftdriveFleet'
        'Get-SoftdriveFleetConfig'
        'Get-SoftdriveFleetGroup'
        'Get-SoftdriveGroup'
        'Get-SoftdriveHost'
        'Get-SoftdriveHostAction'
        'Get-SoftdriveHostCapacity'
        'Get-SoftdriveMaintenanceMessage'
        'Get-SoftdriveNetwork'
        'Get-SoftdriveOktaConfig'
        'Get-SoftdriveOrganization'
        'Get-SoftdriveOrganizationConfig'
        'Get-SoftdriveOrganizationName'
        'Get-SoftdriveOverviewAnalytics'
        'Get-SoftdrivePermission'
        'Get-SoftdrivePrometheusMetric'
        'Get-SoftdriveRegion'
        'Get-SoftdriveRelay'
        'Get-SoftdriveRole'
        'Get-SoftdriveSchedule'
        'Get-SoftdriveSession'
        'Get-SoftdriveSite'
        'Get-SoftdriveStorageDomain'
        'Get-SoftdriveTemplate'
        'Get-SoftdriveTemplateAction'
        'Get-SoftdriveTemplateCatalog'
        'Get-SoftdriveTier'
        'Get-SoftdriveUser'
        'Get-SoftdriveVersion'
        'Import-SoftdriveCatalogTemplate'
        'Join-SoftdriveOrganization'
        'Move-SoftdriveComputer'
        'Move-SoftdriveComputerToComputerPool'
        'New-SoftdriveAdConfig'
        'New-SoftdriveApiKey'
        'New-SoftdriveClientConfig'
        'New-SoftdriveCognitoConfig'
        'New-SoftdriveComputer'
        'New-SoftdriveComputerDisk'
        'New-SoftdriveComputerPool'
        'New-SoftdriveComputerSessionLog'
        'New-SoftdriveComputerTemplate'
        'New-SoftdriveFleet'
        'New-SoftdriveFleetComputer'
        'New-SoftdriveGroup'
        'New-SoftdriveHost'
        'New-SoftdriveOktaConfig'
        'New-SoftdriveOrganization'
        'New-SoftdriveRelay'
        'New-SoftdriveRole'
        'New-SoftdriveTemplate'
        'New-SoftdriveTier'
        'Register-SoftdriveComputer'
        'Register-SoftdriveRelay'
        'Remove-SoftdriveAdConfig'
        'Remove-SoftdriveApiKey'
        'Remove-SoftdriveClientConfig'
        'Remove-SoftdriveCognitoConfig'
        'Remove-SoftdriveComputer'
        'Remove-SoftdriveComputerFromComputerPool'
        'Remove-SoftdriveComputerPool'
        'Remove-SoftdriveFleet'
        'Remove-SoftdriveGroup'
        'Remove-SoftdriveGroupFromComputerPool'
        'Remove-SoftdriveGroupFromFleet'
        'Remove-SoftdriveHost'
        'Remove-SoftdriveOktaConfig'
        'Remove-SoftdriveRelay'
        'Remove-SoftdriveRole'
        'Remove-SoftdriveRoleFromUser'
        'Remove-SoftdriveSession'
        'Remove-SoftdriveTemplate'
        'Remove-SoftdriveTier'
        'Remove-SoftdriveUser'
        'Remove-SoftdriveUserFromComputerPool'
        'Remove-SoftdriveUserFromFleet'
        'Remove-SoftdriveUserFromGroup'
        'Remove-SoftdriveUserFromRole'
        'Restart-SoftdriveComputer'
        'Send-SoftdriveTemplateChunk'
        'Send-SoftdriveUserInvite'
        'Set-SoftdriveComputerConfig'
        'Set-SoftdriveComputerHostname'
        'Set-SoftdriveComputerOwner'
        'Set-SoftdriveComputerPoolConfig'
        'Set-SoftdriveFleetConfig'
        'Set-SoftdriveFleetTemplate'
        'Set-SoftdriveFleetTier'
        'Start-SoftdriveComputer'
        'Start-SoftdriveFleetComputer'
        'Stop-SoftdriveComputer'
        'Stop-SoftdriveFleetComputer'
        'Test-SoftdriveAdConfigConnection'
        'Update-SoftdriveAdConfig'
        'Update-SoftdriveApiKeyExpiration'
        'Update-SoftdriveClientConfig'
        'Update-SoftdriveCognitoConfig'
        'Update-SoftdriveComputerNotes'
        'Update-SoftdriveComputerPool'
        'Update-SoftdriveComputerTier'
        'Update-SoftdriveFleet'
        'Update-SoftdriveGroup'
        'Update-SoftdriveOktaConfig'
        'Update-SoftdriveOrganization'
        'Update-SoftdriveOrganizationConfig'
        'Update-SoftdriveRelay'
        'Update-SoftdriveRole'
        'Update-SoftdriveSessionExpiration'
        'Update-SoftdriveTemplate'
        'Update-SoftdriveTier'
        'Update-SoftdriveUser'
    )

    # Cmdlets, variables and aliases are not exported. Use explicit empty arrays rather than wildcards.
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()

    # Private data to pass to the module specified in RootModule
    PrivateData = @{
        PSData = @{
            # Tags applied to this module. These help with module discovery in online galleries.
            Tags = @('Softdrive', 'Softnet', 'REST', 'API', 'Computers', 'Fleets', 'Templates', 'Windows', 'Linux', 'macOS', 'PSEdition_Desktop', 'PSEdition_Core')

            # A URL to the license for this module
            LicenseUri = 'https://github.com/bb8-a/Softdrive/blob/main/LICENSE'

            # A URL to the main website for this project
            ProjectUri = 'https://github.com/bb8-a/Softdrive'

            # Release notes for this module
            ReleaseNotes = 'Initial release. 147 cmdlets generated from the Softnet API specification v1.2.0 (179 operations; Active Directory, Okta and Cognito configuration, SCIM, OCI, billing and sign-in endpoints are not included yet).'
        }
    }

    # HelpInfo URI of this module
    # HelpInfoURI = ''
}
