function Add-SoftdriveComputerStorage
{
<#
    .SYNOPSIS
        Add storage to computer.

    .DESCRIPTION
        Add storage to a computer.

        POST /computers/{id}/add-storage (OperationId: AddComputerStorage).

        Use the parameters to set the properties of the request body, or pass a complete body with -Body (a hashtable, an object or a JSON string).

        The Softdrive (Softnet) API is served from https://softnet.softdrive.co by default; use -BaseUri to override it.

        Authentication uses the connection created by Connect-Softdrive. Run Connect-Softdrive first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER ComputerId
        The ID of the computer. Accepts pipeline input by property name.

    .PARAMETER Standalone
        Whether to skip the cloud request.

    .PARAMETER DiskSizeIncrease
        The amount of storage to add, in GB.

    .PARAMETER DiskId
        The ID of the disk to extend. Defaults to the first attached disk.

    .PARAMETER Body
        The complete request body, as a hashtable, an object or a JSON string. Use it instead of the individual property parameters.

    .PARAMETER BaseUri
        The base URI of the Softdrive API, for example https://softnet.softdrive.co. Defaults to the one used with Connect-Softdrive.

    .EXAMPLE
        PS C:\> Add-SoftdriveComputerStorage -ComputerId '00000000-0000-0000-0000-000000000000' -DiskSizeIncrease 1

        Add storage to computer.

    .EXAMPLE
        PS C:\> Add-SoftdriveComputerStorage -ComputerId '00000000-0000-0000-0000-000000000000' -Body @{ diskSizeIncrease = 1 }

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
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [bool]$Standalone,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [int]$DiskSizeIncrease,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateNotNullOrEmpty()]
        [string]$DiskId,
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
        $operationId = "AddComputerStorage"; $zMethod = 'POST'; $zPath = '/api/v1/computers/{id}/add-storage'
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
                if ($PSBoundParameters.ContainsKey('DiskSizeIncrease')) { $zBodyTable['diskSizeIncrease'] = $DiskSizeIncrease }
                if ($PSBoundParameters.ContainsKey('DiskId')) { $zBodyTable['diskId'] = $DiskId }
                $zBody = $zBodyTable | ConvertTo-Json -Depth 10 -Compress
            }
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; Form = $zForm }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            $zTarget = if ($PSBoundParameters.ContainsKey('ComputerId')) { 'computer storage ' + $ComputerId } else { 'computer storage' }
            $zAction = 'Add storage to computer'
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
