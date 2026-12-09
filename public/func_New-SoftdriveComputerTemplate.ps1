function New-SoftdriveComputerTemplate
{
<#
    .SYNOPSIS
        Save computer as template.

    .DESCRIPTION
        Save a computer as a template for easy replication.

        POST /computers/{id}/save-as-template (OperationId: SaveComputerAsTemplate).

        Use the parameters to set the properties of the request body, or pass a complete body with -Body (a hashtable, an object or a JSON string).

        The Softdrive (Softnet) API is served from https://softnet.softdrive.co by default; use -BaseUri to override it.

        Authentication uses the connection created by Connect-Softdrive. Run Connect-Softdrive first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER ComputerId
        The ID of the computer. Accepts pipeline input by property name.

    .PARAMETER Name
        The name of the template.

    .PARAMETER Description
        The description of the template.

    .PARAMETER RegionIds
        The IDs of the regions to deploy the template to.

    .PARAMETER FleetEnabled
        Whether the template can be used to provision ephemeral computers in Fleets.

    .PARAMETER SkipNvidiaManagement
        Whether to skip NVIDIA tokens and drivers management.

    .PARAMETER SkipSDUser
        Whether to skip Softdrive user creation.

    .PARAMETER SkipSoftstream
        Whether to skip Softstream installation.

    .PARAMETER SkipSSH
        Whether to skip SSH management.

    .PARAMETER Sysprep
        Whether to run sysprep on the computer before the template is made. Windows on oVirt only, and the computer
        must be up. Sysprep generalizes Windows (/generalize /oobe) and shuts the computer down, so the computer
        itself boots into the Windows out-of-box experience (OOBE) on its next start.

    .PARAMETER Body
        The complete request body, as a hashtable, an object or a JSON string. Use it instead of the individual property parameters.

    .PARAMETER BaseUri
        The base URI of the Softdrive API, for example https://softnet.softdrive.co. Defaults to the one used with Connect-Softdrive.

    .EXAMPLE
        PS C:\> New-SoftdriveComputerTemplate -ComputerId '00000000-0000-0000-0000-000000000000' -Name 'Example'

        Save computer as template.

    .EXAMPLE
        PS C:\> New-SoftdriveComputerTemplate -ComputerId '00000000-0000-0000-0000-000000000000' -Body @{ name = 'Example' }

        Same request, with the whole body passed in -Body.

    .INPUTS
        System.String. Parameters that take an ID accept pipeline input by property name.

    .OUTPUTS
        System.Management.Automation.PSCustomObject

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.

    .LINK
        Connect-Softdrive

    .LINK
        https://softnet.softdrive.co/api/v1/docs
#>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'Medium', DefaultParameterSetName = 'Properties', PositionalBinding = $false, HelpUri = 'https://softnet.softdrive.co/api/v1/docs')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'Properties', Mandatory, ValueFromPipelineByPropertyName)]
        [Parameter(ParameterSetName = 'Body', Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('Id')]
        [ValidateNotNullOrEmpty()]
        [string]$ComputerId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string[]]$RegionIds,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$FleetEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SkipNvidiaManagement,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SkipSDUser,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SkipSoftstream,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SkipSSH,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Sysprep,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [ValidateNotNull()]
        [object]$Body,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "SaveComputerAsTemplate"; $zMethod = 'POST'; $zPath = '/api/v1/computers/{id}/save-as-template'
        $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start $cmdName (ParameterSet: $($PSCmdlet.ParameterSetName))")
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,Begin block completed in $($sw.ElapsedMilliseconds) ms.")
        }
        catch
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,Begin block failed: $($_.Exception.Message)")
            $PSCmdlet.ThrowTerminatingError($_)
        }
        finally
        {
            $sw.Stop()
        }
    }
    process
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start process block.")
            $zPathValues = @{}
            if ($PSBoundParameters.ContainsKey('ComputerId')) { $zPathValues['id'] = $ComputerId }
            $zQuery = [ordered]@{}
            $zBody = $null
            $zForm = $null
            if ($PSCmdlet.ParameterSetName -eq 'Body')
            {
                if ($Body -is [string])
                {
                    $null = $Body | ConvertFrom-Json -ErrorAction Stop
                    $zBody = $Body
                }
                else
                {
                    $zBody = $Body | ConvertTo-Json -Depth 10 -Compress
                }
            }
            else
            {
                $zBodyTable = [ordered]@{}
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['name'] = $Name }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['description'] = $Description }
                if ($PSBoundParameters.ContainsKey('RegionIds')) { $zBodyTable['regionIds'] = $RegionIds }
                if ($PSBoundParameters.ContainsKey('FleetEnabled')) { $zBodyTable['fleetEnabled'] = $FleetEnabled }
                if ($PSBoundParameters.ContainsKey('SkipNvidiaManagement')) { $zBodyTable['skipNvidiaManagement'] = $SkipNvidiaManagement }
                if ($PSBoundParameters.ContainsKey('SkipSDUser')) { $zBodyTable['skipSDUser'] = $SkipSDUser }
                if ($PSBoundParameters.ContainsKey('SkipSoftstream')) { $zBodyTable['skipSoftstream'] = $SkipSoftstream }
                if ($PSBoundParameters.ContainsKey('SkipSSH')) { $zBodyTable['skipSSH'] = $SkipSSH }
                if ($PSBoundParameters.ContainsKey('Sysprep')) { $zBodyTable['sysprep'] = $Sysprep }
                $zBody = $zBodyTable | ConvertTo-Json -Depth 10 -Compress
            }
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; Form = $zForm }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            $zTarget = if ($PSBoundParameters.ContainsKey('ComputerId')) { 'computer template ' + $ComputerId } else { 'computer template' }
            $zAction = 'Save computer as template'
            if (-not $PSCmdlet.ShouldProcess($zTarget, $zAction))
            {
                return
            }
            $zResult = Invoke-SoftdriveRequest @zArgs
            $zCount = 0
            if ($null -ne $zResult)
            {
                if ($zResult -is [System.Array])
                {
                    foreach ($zItem in $zResult)
                    {
                        $zCount++
                        $PSCmdlet.WriteObject($zItem)
                    }
                }
                else
                {
                    $zCount = 1
                    $PSCmdlet.WriteObject($zResult)
                }
            }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Returned $zCount object(s).")
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,Process block completed in $($sw.ElapsedMilliseconds) ms.")
        }
        catch
        {
            $err = $_
            $statusCode = $null
            $retryAfter = $null
            $resp = $err.Exception.Response
            if ($resp)
            {
                $statusCode = [int]$resp.StatusCode
                if ($statusCode -eq 429)
                {
                    if ($resp.Headers -is [System.Net.WebHeaderCollection])
                    {
                        $retryAfter = $resp.Headers['Retry-After']
                    }
                    elseif ($resp.Headers.RetryAfter -and $resp.Headers.RetryAfter.Delta)
                    {
                        $retryAfter = $resp.Headers.RetryAfter.Delta.TotalSeconds
                    }
                }
            }
            $detail = $err.Exception.Message
            $errorBody = $null
            if ($err.ErrorDetails -and $err.ErrorDetails.Message)
            {
                $errorBody = [string]$err.ErrorDetails.Message
            }
            elseif ($resp -and ($resp | Get-Member -Name GetResponseStream -ErrorAction SilentlyContinue))
            {
                try
                {
                    $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
                    $errorBody = $reader.ReadToEnd()
                    $reader.Dispose()
                }
                catch
                {
                    $errorBody = $null
                }
            }
            if ($statusCode) { $detail = 'HTTP {0}: {1}' -f $statusCode, $detail }
            if ($errorBody)
            {
                $errorBody = ($errorBody -replace '\s+', ' ').Trim()
                if ($errorBody.Length -gt 500) { $errorBody = $errorBody.Substring(0, 500) }
                $detail = '{0} - {1}' -f $detail, $errorBody
            }
            if ($retryAfter) { $detail = '{0} (rate limited, retry after {1} s)' -f $detail, $retryAfter }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,Process block failed: $detail")
            $PSCmdlet.ThrowTerminatingError($err)
        }
        finally
        {
            $sw.Stop()
        }
    }
    end
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start end block.")
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,End block completed in $($sw.ElapsedMilliseconds) ms. Finished $cmdName.")
        }
        catch
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,End block failed: $($_.Exception.Message)")
            $PSCmdlet.ThrowTerminatingError($_)
        }
        finally
        {
            $sw.Stop()
        }
    }
}
