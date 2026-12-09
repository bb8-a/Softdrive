function New-SoftdriveComputer
{
<#
    .SYNOPSIS
        Create computer.

    .DESCRIPTION
        Create a new computer.

        POST /computers (OperationId: CreateComputer).

        Use the parameters to set the properties of the request body, or pass a complete body with -Body (a hashtable, an object or a JSON string).

        When you connected with Connect-Softdrive -OrganizationId, that organization is used unless you pass -OrganizationId.

        The Softdrive (Softnet) API is served from https://softnet.softdrive.co by default; use -BaseUri to override it.

        Authentication uses the connection created by Connect-Softdrive. Run Connect-Softdrive first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Standalone
        Whether to skip the cloud request.

    .PARAMETER ComputerPoolId
        The ID of the computer pool the computer belongs to. A GUID.

    .PARAMETER AdConfigId
        The ID of the Active Directory config whose domain the computer joins. A GUID.

    .PARAMETER Notes
        Notes about the computer.

    .PARAMETER RegionId
        The ID of the organization region to launch the instance in; defaults to the OCI environment region. A GUID.

    .PARAMETER TierId
        A GUID.

    .PARAMETER TemplateId
        A GUID.

    .PARAMETER UserId
        The ID of the user the computer belongs to. A GUID.

    .PARAMETER Os
        The operating system running on the computer. Allowed values: windows, windows_server, linux.

    .PARAMETER OrganizationId
        The ID of the organization the computer belongs to. A GUID.

    .PARAMETER Provider
        The cloud provider the computer will be created in. Allowed values: oci.

    .PARAMETER ClusterId
        The ID of the cluster the computer will be deployed to. A GUID.

    .PARAMETER StorageDomainName
        The name of the storage domain to use for the computer.

    .PARAMETER NetworkName
        The name of the network to attach the computer to.

    .PARAMETER PublicSSHKey
        The public SSH key of the computer.

    .PARAMETER AvailabilityDomain
        The OCID of the availability domain to launch the instance in.

    .PARAMETER CompartmentId
        The OCID of the compartment to launch the instance in; defaults to the OCI environment compartment.

    .PARAMETER SubnetId
        The OCID of the subnet to attach the instance to.

    .PARAMETER ImageId
        The OCID of the image to launch the instance from.

    .PARAMETER Shape
        The name of the shape to launch the instance with.

    .PARAMETER ShapeConfig
        OCPU and memory configuration; required for flexible shapes. Pass a hashtable or object; it is sent as JSON.

    .PARAMETER Body
        The complete request body, as a hashtable, an object or a JSON string. Use it instead of the individual property parameters.

    .PARAMETER BaseUri
        The base URI of the Softdrive API, for example https://softnet.softdrive.co. Defaults to the one used with Connect-Softdrive.

    .EXAMPLE
        PS C:\> New-SoftdriveComputer -Os 'windows'

        Create computer.

    .EXAMPLE
        PS C:\> New-SoftdriveComputer -Body @{ os = 'windows' }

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
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [bool]$Standalone,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$ComputerPoolId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$AdConfigId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$Notes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$RegionId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$TierId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$TemplateId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateSet('windows', 'windows_server', 'linux')]
        [string]$Os,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$OrganizationId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('oci')]
        [string]$Provider,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$ClusterId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$StorageDomainName,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$NetworkName,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$PublicSSHKey,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$AvailabilityDomain,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$CompartmentId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$SubnetId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$ImageId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$Shape,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$ShapeConfig,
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
        $operationId = "CreateComputer"; $zMethod = 'POST'; $zPath = '/api/v1/computers'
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
            if ($PSBoundParameters.ContainsKey('Standalone')) { $zQuery['standalone'] = $Standalone }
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
                if ($PSBoundParameters.ContainsKey('ComputerPoolId')) { $zBodyTable['computerPoolId'] = $ComputerPoolId }
                if ($PSBoundParameters.ContainsKey('AdConfigId')) { $zBodyTable['adConfigId'] = $AdConfigId }
                if ($PSBoundParameters.ContainsKey('Notes')) { $zBodyTable['notes'] = $Notes }
                if ($PSBoundParameters.ContainsKey('RegionId')) { $zBodyTable['regionId'] = $RegionId }
                if ($PSBoundParameters.ContainsKey('TierId')) { $zBodyTable['tierId'] = $TierId }
                if ($PSBoundParameters.ContainsKey('TemplateId')) { $zBodyTable['templateId'] = $TemplateId }
                if ($PSBoundParameters.ContainsKey('UserId')) { $zBodyTable['userId'] = $UserId }
                if ($PSBoundParameters.ContainsKey('Os')) { $zBodyTable['os'] = $Os }
                if ($zOrg) { $zBodyTable['organizationId'] = $zOrg }
                if ($PSBoundParameters.ContainsKey('Provider')) { $zBodyTable['provider'] = $Provider }
                if ($PSBoundParameters.ContainsKey('ClusterId')) { $zBodyTable['clusterId'] = $ClusterId }
                if ($PSBoundParameters.ContainsKey('StorageDomainName')) { $zBodyTable['storageDomainName'] = $StorageDomainName }
                if ($PSBoundParameters.ContainsKey('NetworkName')) { $zBodyTable['networkName'] = $NetworkName }
                if ($PSBoundParameters.ContainsKey('PublicSSHKey')) { $zBodyTable['publicSSHKey'] = $PublicSSHKey }
                if ($PSBoundParameters.ContainsKey('AvailabilityDomain')) { $zBodyTable['availabilityDomain'] = $AvailabilityDomain }
                if ($PSBoundParameters.ContainsKey('CompartmentId')) { $zBodyTable['compartmentId'] = $CompartmentId }
                if ($PSBoundParameters.ContainsKey('SubnetId')) { $zBodyTable['subnetId'] = $SubnetId }
                if ($PSBoundParameters.ContainsKey('ImageId')) { $zBodyTable['imageId'] = $ImageId }
                if ($PSBoundParameters.ContainsKey('Shape')) { $zBodyTable['shape'] = $Shape }
                if ($PSBoundParameters.ContainsKey('ShapeConfig')) { $zBodyTable['shapeConfig'] = $ShapeConfig }
                $zBody = $zBodyTable | ConvertTo-Json -Depth 10 -Compress
            }
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; Form = $zForm }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            $zTarget = 'computer'
            $zAction = 'Create computer'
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
