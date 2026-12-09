function Connect-Softdrive
{
<#
    .SYNOPSIS
        Connects to the Softdrive (Softnet) REST API with an API key.

    .DESCRIPTION
        Stores the API key and the API address for this PowerShell session, so the other Softdrive cmdlets can use them. The key is kept as a SecureString and is
        never written to the verbose log.

        Unless you use -SkipValidation, the cmdlet makes one request (GET /api/v1/users/me) to check that the key works. If that request fails, the previous connection is kept.

        To get an API key, contact Softdrive support (support@softdrive.co), or create one in the Softdrive dashboard.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER ApiKey
        The Softdrive API key, as a SecureString.

    .PARAMETER OrganizationId
        An organization ID to use by default. Cmdlets that accept -OrganizationId send it when you do not pass your own.

    .PARAMETER BaseUri
        The base address of the Softdrive API. Must start with https://. The default is https://softnet.softdrive.co.

    .PARAMETER SkipValidation
        Does not make the test request. Use it when the key cannot read /users/me.

    .PARAMETER PassThru
        Returns the connection details (without the key).

    .EXAMPLE
        PS C:\> Connect-Softdrive -ApiKey (Read-Host -AsSecureString -Prompt 'Softdrive API key')

        Connects with an API key that you type in.

    .EXAMPLE
        PS C:\> Connect-Softdrive -ApiKey $key -OrganizationId '00000000-0000-0000-0000-000000000000' -PassThru

        Connects and uses one organization by default.

    .INPUTS
        None. This cmdlet does not accept pipeline input.

    .OUTPUTS
        System.Management.Automation.PSCustomObject (only with -PassThru)

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.

    .LINK
        Disconnect-Softdrive

    .LINK
        https://softnet.softdrive.co/api/v1/docs
#>
    [CmdletBinding(PositionalBinding = $false, HelpUri = 'https://softnet.softdrive.co/api/v1/docs')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(Mandatory)]
        [ValidateNotNull()]
        [securestring]$ApiKey,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$OrganizationId,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [ValidatePattern('^https://')]
        [string]$BaseUri = 'https://softnet.softdrive.co',
        [Parameter()]
        [switch]$SkipValidation,
        [Parameter()]
        [switch]$PassThru
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = 'ConnectSoftdrive'
        $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start $cmdName.")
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
            if ($ApiKey.Length -eq 0)
            {
                throw 'The API key is empty.'
            }
            $previous = $script:SoftdriveConnection
            $candidate = [pscustomobject]@{
                BaseUri        = $BaseUri.TrimEnd('/')
                OrganizationId = $OrganizationId
                ApiKey         = $ApiKey
                ConnectedAt    = [DateTime]::Now
                UserId         = $null
            }
            $script:SoftdriveConnection = $candidate
            if (-not $SkipValidation)
            {
                try
                {
                    $me = Invoke-SoftdriveRequest -OperationId 'GetCurrentUser' -Method 'GET' -Path '/api/v1/users/me'
                    if ($null -ne $me -and $me -isnot [string] -and $me.PSObject.Properties['id'])
                    {
                        $candidate.UserId = [string]$me.id
                    }
                    $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,The API key was accepted.")
                }
                catch
                {
                    $script:SoftdriveConnection = $previous
                    throw
                }
            }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Connected to $($candidate.BaseUri).")
            if ($PassThru)
            {
                $PSCmdlet.WriteObject([pscustomobject]@{
                    BaseUri        = $candidate.BaseUri
                    OrganizationId = $candidate.OrganizationId
                    UserId         = $candidate.UserId
                    ConnectedAt    = $candidate.ConnectedAt
                })
            }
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
