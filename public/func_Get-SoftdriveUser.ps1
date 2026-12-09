function Get-SoftdriveUser
{
<#
    .SYNOPSIS
        Get users.

    .DESCRIPTION
        Gets one item or a list, depending on the parameters you use.

        GET /users: Get a list of users.
        GET /users/me: Get the currently logged in user.
        GET /users/{id}: Get a user by ID.

        When you connected with Connect-Softdrive -OrganizationId, that organization is used unless you pass -OrganizationId.

        The Softdrive (Softnet) API is served from https://softnet.softdrive.co by default; use -BaseUri to override it.

        Authentication uses the connection created by Connect-Softdrive. Run Connect-Softdrive first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER UserId
        The ID of the user. Accepts pipeline input by property name.

    .PARAMETER Take
        The number of items to return. (Marked deprecated in the API specification.)

    .PARAMETER Skip
        The number of items to skip. (Marked deprecated in the API specification.)

    .PARAMETER OrganizationId
        Filter users by organization. A GUID.

    .PARAMETER ComputerPoolId
        Filter users by computer pool membership. A GUID.

    .PARAMETER FleetId
        Filter users by fleet membership. A GUID.

    .PARAMETER GroupId
        Filter users by group membership. A GUID.

    .PARAMETER BaseUri
        The base URI of the Softdrive API, for example https://softnet.softdrive.co. Defaults to the one used with Connect-Softdrive.

    .EXAMPLE
        PS C:\> Get-SoftdriveUser

        Lists items.

    .EXAMPLE
        PS C:\> Get-SoftdriveUser

        Uses the Current parameter set: Get current user.

    .EXAMPLE
        PS C:\> Get-SoftdriveUser -UserId '00000000-0000-0000-0000-000000000000'

        Uses the ById parameter set: Get user.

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
    [CmdletBinding(DefaultParameterSetName = 'List', PositionalBinding = $false, HelpUri = 'https://softnet.softdrive.co/api/v1/docs')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'ById', Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('Id')]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,
        [Parameter(ParameterSetName = 'List')]
        [int]$Take,
        [Parameter(ParameterSetName = 'List')]
        [int]$Skip,
        [Parameter(ParameterSetName = 'List')]
        [ValidateNotNullOrEmpty()]
        [string]$OrganizationId,
        [Parameter(ParameterSetName = 'List')]
        [ValidateNotNullOrEmpty()]
        [string]$ComputerPoolId,
        [Parameter(ParameterSetName = 'List')]
        [ValidateNotNullOrEmpty()]
        [string]$FleetId,
        [Parameter(ParameterSetName = 'List')]
        [ValidateNotNullOrEmpty()]
        [string]$GroupId,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        switch ($PSCmdlet.ParameterSetName)
        {
            'List' { $operationId = "GetUsers"; $zMethod = 'GET'; $zPath = '/api/v1/users' }
            'Current' { $operationId = "GetCurrentUser"; $zMethod = 'GET'; $zPath = '/api/v1/users/me' }
            'ById' { $operationId = "GetUserById"; $zMethod = 'GET'; $zPath = '/api/v1/users/{id}' }
        }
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
            if ($PSBoundParameters.ContainsKey('UserId')) { $zPathValues['id'] = $UserId }
            $zQuery = [ordered]@{}
            $zOrg = $null
            if ($PSBoundParameters.ContainsKey('OrganizationId')) { $zOrg = $OrganizationId }
            elseif ($script:SoftdriveConnection -and $script:SoftdriveConnection.OrganizationId) { $zOrg = $script:SoftdriveConnection.OrganizationId }
            if ($PSBoundParameters.ContainsKey('Take')) { $zQuery['take'] = $Take }
            if ($PSBoundParameters.ContainsKey('Skip')) { $zQuery['skip'] = $Skip }
            if ($zOrg) { $zQuery['organizationId'] = $zOrg }
            if ($PSBoundParameters.ContainsKey('ComputerPoolId')) { $zQuery['computerPoolId'] = $ComputerPoolId }
            if ($PSBoundParameters.ContainsKey('FleetId')) { $zQuery['fleetId'] = $FleetId }
            if ($PSBoundParameters.ContainsKey('GroupId')) { $zQuery['groupId'] = $GroupId }
            $zBody = $null
            $zForm = $null
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; Form = $zForm }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            $zTarget = if ($PSBoundParameters.ContainsKey('UserId')) { 'user ' + $UserId } else { 'user' }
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
