function Remove-SoftdriveComputerFromComputerPool
{
<#
    .SYNOPSIS
        Remove computer from computer pool.

    .DESCRIPTION
        Remove a computer from a computer pool.

        DELETE /computer-pools/{id}/computers (OperationId: RemoveComputerFromComputerPool).

        The Softdrive (Softnet) API is served from https://softnet.softdrive.co by default; use -BaseUri to override it.

        Authentication uses the connection created by Connect-Softdrive. Run Connect-Softdrive first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER ComputerPoolId
        The ID of the computer pool. Accepts pipeline input by property name.

    .PARAMETER ComputerId
        The ID of the computer to remove. A GUID.

    .PARAMETER BaseUri
        The base URI of the Softdrive API, for example https://softnet.softdrive.co. Defaults to the one used with Connect-Softdrive.

    .EXAMPLE
        PS C:\> Remove-SoftdriveComputerFromComputerPool -ComputerPoolId '00000000-0000-0000-0000-000000000000' -ComputerId '00000000-0000-0000-0000-000000000000' -WhatIf

        Remove computer from computer pool. Preview first with -WhatIf.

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
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Default', PositionalBinding = $false, HelpUri = 'https://softnet.softdrive.co/api/v1/docs')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('Id')]
        [ValidateNotNullOrEmpty()]
        [string]$ComputerPoolId,
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$ComputerId,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "RemoveComputerFromComputerPool"; $zMethod = 'DELETE'; $zPath = '/api/v1/computer-pools/{id}/computers'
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
            if ($PSBoundParameters.ContainsKey('ComputerPoolId')) { $zPathValues['id'] = $ComputerPoolId }
            $zQuery = [ordered]@{}
            if ($PSBoundParameters.ContainsKey('ComputerId')) { $zQuery['computerId'] = $ComputerId }
            $zBody = $null
            $zForm = $null
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; Form = $zForm }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            $zTarget = if ($PSBoundParameters.ContainsKey('ComputerPoolId')) { 'computer from computer pool ' + $ComputerPoolId } else { 'computer from computer pool' }
            $zAction = 'Remove computer from computer pool'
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
