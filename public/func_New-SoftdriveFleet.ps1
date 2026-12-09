function New-SoftdriveFleet
{
<#
    .SYNOPSIS
        Create fleet.

    .DESCRIPTION
        Create a fleet.

        POST /fleets (OperationId: CreateFleet).

        Use the parameters to set the properties of the request body, or pass a complete body with -Body (a hashtable, an object or a JSON string).

        When you connected with Connect-Softdrive -OrganizationId, that organization is used unless you pass -OrganizationId.

        The Softdrive (Softnet) API is served from https://softnet.softdrive.co by default; use -BaseUri to override it.

        Authentication uses the connection created by Connect-Softdrive. Run Connect-Softdrive first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Name
        The name of the fleet.

    .PARAMETER RegionId
        The ID of the region computers in the fleet are deployed in. A GUID.

    .PARAMETER TierId
        The ID of the tier computers in the fleet use. A GUID.

    .PARAMETER TemplateId
        The ID of the template computers in the fleet use. A GUID.

    .PARAMETER OrganizationId
        The ID of the organization the fleet belongs to. A GUID.

    .PARAMETER NetworkName
        The name of the network that computers in the fleet are connected to.

    .PARAMETER AdConfigId
        The ID of the Active Directory config computers in the fleet join the domain of. A GUID.

    .PARAMETER NumberOfComputers
        The number of computers to provision in the fleet.

    .PARAMETER Schedules
        Schedules for when computers in the fleet should be started and stopped. Pass objects; they are sent as JSON.

    .PARAMETER ScheduleTimezone
        The IANA time zone the fleet's schedules recur in.

    .PARAMETER Body
        The complete request body, as a hashtable, an object or a JSON string. Use it instead of the individual property parameters.

    .PARAMETER BaseUri
        The base URI of the Softdrive API, for example https://softnet.softdrive.co. Defaults to the one used with Connect-Softdrive.

    .EXAMPLE
        PS C:\> New-SoftdriveFleet -Name 'Example' -RegionId '00000000-0000-0000-0000-000000000000' -TierId '00000000-0000-0000-0000-000000000000' -TemplateId '00000000-0000-0000-0000-000000000000' -NumberOfComputers 1 -Schedules @(@{})

        Create fleet.

    .EXAMPLE
        PS C:\> New-SoftdriveFleet -Body @{ name = 'Example'; regionId = '00000000-0000-0000-0000-000000000000'; tierId = '00000000-0000-0000-0000-000000000000'; templateId = '00000000-0000-0000-0000-000000000000'; numberOfComputers = 1; schedules = @(@{}) }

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
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$RegionId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$TierId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$TemplateId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$OrganizationId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$NetworkName,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$AdConfigId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [int]$NumberOfComputers,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [object[]]$Schedules,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$ScheduleTimezone,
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
        $operationId = "CreateFleet"; $zMethod = 'POST'; $zPath = '/api/v1/fleets'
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
            $zQuery = [ordered]@{}
            $zOrg = $null
            if ($PSBoundParameters.ContainsKey('OrganizationId')) { $zOrg = $OrganizationId }
            elseif ($script:SoftdriveConnection -and $script:SoftdriveConnection.OrganizationId) { $zOrg = $script:SoftdriveConnection.OrganizationId }
            if (-not $zOrg -and $PSCmdlet.ParameterSetName -ne 'Body')
            {
                throw 'An organization ID is required. Use -OrganizationId, or connect with Connect-Softdrive -OrganizationId.'
            }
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
                if ($PSBoundParameters.ContainsKey('RegionId')) { $zBodyTable['regionId'] = $RegionId }
                if ($PSBoundParameters.ContainsKey('TierId')) { $zBodyTable['tierId'] = $TierId }
                if ($PSBoundParameters.ContainsKey('TemplateId')) { $zBodyTable['templateId'] = $TemplateId }
                if ($zOrg) { $zBodyTable['organizationId'] = $zOrg }
                if ($PSBoundParameters.ContainsKey('NetworkName')) { $zBodyTable['networkName'] = $NetworkName }
                if ($PSBoundParameters.ContainsKey('AdConfigId')) { $zBodyTable['adConfigId'] = $AdConfigId }
                if ($PSBoundParameters.ContainsKey('NumberOfComputers')) { $zBodyTable['numberOfComputers'] = $NumberOfComputers }
                if ($PSBoundParameters.ContainsKey('Schedules')) { $zBodyTable['schedules'] = $Schedules }
                if ($PSBoundParameters.ContainsKey('ScheduleTimezone')) { $zBodyTable['scheduleTimezone'] = $ScheduleTimezone }
                $zBody = $zBodyTable | ConvertTo-Json -Depth 10 -Compress
            }
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; Form = $zForm }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            $zTarget = 'fleet'
            $zAction = 'Create fleet'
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
