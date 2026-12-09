function Invoke-SoftdriveRequest
{
    <#
    .SYNOPSIS
        Sends one request to the Softdrive (Softnet) REST API (private helper for the Softdrive cmdlets).

    .DESCRIPTION
        Reads the connection made by Connect-Softdrive, builds the URL, headers and query string, sends the request with
        Invoke-WebRequest, and returns the parsed JSON (or the text, or a saved file for image responses). The API key is kept
        as a SecureString and is converted to plain text only while the request header is built.

        This helper is not exported.

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.
    #>
    [CmdletBinding()]
    param
    (
        [Parameter(Mandatory)]
        [string]$OperationId,
        [Parameter(Mandatory)]
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')]
        [string]$Method,
        [Parameter(Mandatory)]
        [string]$Path,
        [hashtable]$PathValues,
        [System.Collections.IDictionary]$Query,
        [AllowNull()]
        [string]$Body,
        [AllowNull()]
        [System.Collections.IDictionary]$Form,
        [string]$BaseUri,
        [string]$OutFile
    )
    $now = { [DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz') }
    $connection = $script:SoftdriveConnection
    if (-not $connection -or -not $connection.ApiKey)
    {
        throw 'Not connected to Softdrive. Run Connect-Softdrive first.'
    }
    $root = [string]$connection.BaseUri
    if (-not [string]::IsNullOrWhiteSpace($BaseUri))
    {
        $root = $BaseUri
    }
    $root = $root.TrimEnd('/')
    if ($root -notmatch '^https://')
    {
        throw "The base URI must start with https:// (got '$root'). The API key is never sent over plain HTTP."
    }
    $resolvedPath = $Path
    if ($PathValues)
    {
        foreach ($key in $PathValues.Keys)
        {
            $resolvedPath = $resolvedPath.Replace('{' + $key + '}', [System.Uri]::EscapeDataString([string]$PathValues[$key]))
        }
    }
    $pairs = New-Object System.Collections.Generic.List[string]
    if ($Query)
    {
        foreach ($key in $Query.Keys)
        {
            foreach ($entry in @($Query[$key]))
            {
                if ($entry -is [bool])
                {
                    $entry = $entry.ToString().ToLowerInvariant()
                }
                $pairs.Add(('{0}={1}' -f [System.Uri]::EscapeDataString($key), [System.Uri]::EscapeDataString([string]$entry)))
            }
        }
    }
    $uri = '{0}{1}' -f $root, $resolvedPath
    if ($pairs.Count -gt 0)
    {
        $uri = '{0}?{1}' -f $uri, ($pairs -join '&')
    }
    $transactionId = [guid]::NewGuid().ToString()
    $headers = @{ 'X-Request-Id' = $transactionId }
    if ($OutFile)
    {
        $headers['Accept'] = '*/*'
    }
    else
    {
        $headers['Accept'] = 'application/json'
    }
    $requestParams = @{ Uri = $uri; Method = $Method; Headers = $headers; ErrorAction = 'Stop' }
    if ($PSVersionTable.PSVersion.Major -lt 6)
    {
        $requestParams['UseBasicParsing'] = $true
    }
    if ($OutFile)
    {
        $requestParams['OutFile'] = $OutFile
    }
    if ($Form -and $Form.Count -gt 0)
    {
        $boundary = '----SoftdriveBoundary' + [guid]::NewGuid().ToString('N')
        $stream = New-Object System.IO.MemoryStream
        $writeText = {
            param($text)
            $bytes = [System.Text.Encoding]::UTF8.GetBytes($text)
            $stream.Write($bytes, 0, $bytes.Length)
        }
        foreach ($name in $Form.Keys)
        {
            $value = $Form[$name]
            if ($value -is [System.IO.FileInfo])
            {
                & $writeText ("--{0}`r`nContent-Disposition: form-data; name=`"{1}`"; filename=`"{2}`"`r`nContent-Type: application/octet-stream`r`n`r`n" -f $boundary, $name, $value.Name)
                $fileBytes = [System.IO.File]::ReadAllBytes($value.FullName)
                $stream.Write($fileBytes, 0, $fileBytes.Length)
                & $writeText "`r`n"
            }
            else
            {
                & $writeText ("--{0}`r`nContent-Disposition: form-data; name=`"{1}`"`r`n`r`n{2}`r`n" -f $boundary, $name, [string]$value)
            }
        }
        & $writeText ("--{0}--`r`n" -f $boundary)
        $requestParams['Body'] = $stream.ToArray()
        $requestParams['ContentType'] = 'multipart/form-data; boundary=' + $boundary
        $stream.Dispose()
    }
    elseif (-not [string]::IsNullOrEmpty($Body))
    {
        $requestParams['Body'] = [System.Text.Encoding]::UTF8.GetBytes($Body)
        $requestParams['ContentType'] = 'application/json; charset=utf-8'
    }
    $PSCmdlet.WriteVerbose("$(& $now),$OperationId,Information,Request $Method $uri (RequestId: $transactionId).")
    $bstr = [IntPtr]::Zero
    try
    {
        # The token is plain text only for the moment the header is set
        $bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($connection.ApiKey)
        $headers['Authorization'] = 'Bearer ' + [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr)
        $response = Invoke-WebRequest @requestParams
    }
    finally
    {
        if ($bstr -ne [IntPtr]::Zero)
        {
            [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
        }
        $headers['Authorization'] = $null
    }
    if ($OutFile)
    {
        return
    }
    $parsed = $null
    if ($response.Content)
    {
        $raw = $response.Content
        if ($raw -is [byte[]])
        {
            $raw = [System.Text.Encoding]::UTF8.GetString($raw)
        }
        $contentType = ''
        if ($response.Headers -and $response.Headers['Content-Type'])
        {
            $contentType = [string]@($response.Headers['Content-Type'])[0]
        }
        if ($contentType -match 'json' -or ($contentType -eq '' -and $raw.TrimStart().StartsWith('{', [System.StringComparison]::Ordinal)) -or ($contentType -eq '' -and $raw.TrimStart().StartsWith('[', [System.StringComparison]::Ordinal)))
        {
            try
            {
                $parsed = $raw | ConvertFrom-Json
            }
            catch
            {
                $parsed = $raw
            }
        }
        else
        {
            $parsed = $raw
        }
    }
    # The comma keeps a one-item array an array
    return , $parsed
}
