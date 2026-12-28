# SUC-beslisboom paginacheck-hulp
# Haalt voor de app (index.html) productpagina's van shops op, zodat de app kan zien welke prijs
# echt op de pagina staat. Een browserpagina mag dat zelf niet (CORS); deze hulp doet het lokaal.
#
# Veiligheid:
# - luistert alleen op localhost;
# - elke aanvraag moet het geheime token meesturen dat start.bat in pc-token.js zet (alleen de app op deze pc kan het lezen);
# - haalt alleen http(s)-pagina's op publieke adressen op: geen localhost, geen intern netwerk, geen *.beslist.net/.local;
# - alleen GET, maximaal 3 MB per pagina, en stopt vanzelf na 8 uur of als je dit venster sluit.
param([string]$Token, [int]$Port = 47815)
$ErrorActionPreference = 'Stop'
if (-not $Token -or $Token.Length -lt 16) { Write-Host 'Geen token meegegeven.'; exit 1 }

# Eén aanvraag afhandelen. Draait in een eigen runspace, zodat meerdere pagina's tegelijk opgehaald worden.
$worker = {
  param($ctx, $Token)
  $UA = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36'
  $CURL = Join-Path $env:SystemRoot 'System32\curl.exe'

  # Eerste publieke IPv4-adres van de host, of $null als het adres niet mag (intern netwerk, localhost, ...).
  function Get-PublicIp([Uri]$u) {
    if ($u.Scheme -ne 'http' -and $u.Scheme -ne 'https') { return $null }
    $h = $u.DnsSafeHost.ToLowerInvariant()
    if ($h -eq 'localhost' -or $h.EndsWith('.local') -or $h.EndsWith('.internal') -or $h.EndsWith('.beslist.net') -or $h.EndsWith('.private.beslist.nl') -or $h.EndsWith('.aks.beslist.nl')) { return $null }
    try { $ips = [System.Net.Dns]::GetHostAddresses($h) } catch { return $null }
    if (-not $ips) { return $null }
    foreach ($ip in $ips) {
      if ([System.Net.IPAddress]::IsLoopback($ip)) { return $null }
      $b = $ip.GetAddressBytes()
      if ($ip.AddressFamily -eq 'InterNetwork') {
        if ($b[0] -eq 10 -or $b[0] -eq 127 -or $b[0] -eq 0 -or ($b[0] -eq 169 -and $b[1] -eq 254) -or ($b[0] -eq 172 -and $b[1] -ge 16 -and $b[1] -le 31) -or ($b[0] -eq 192 -and $b[1] -eq 168) -or ($b[0] -eq 100 -and $b[1] -ge 64 -and $b[1] -le 127)) { return $null }
      } else {
        if ($ip.IsIPv6LinkLocal -or $ip.IsIPv6SiteLocal -or ($b[0] -band 0xfe) -eq 0xfc) { return $null }
      }
    }
    return ($ips | Where-Object { $_.AddressFamily -eq 'InterNetwork' } | Select-Object -First 1)
  }

  # Pagina ophalen met curl.exe (zit in Windows; kan meer TLS-varianten dan .NET in PowerShell 5.1).
  # Doorverwijzingen volgen we zelf, zodat elk nieuw adres opnieuw gecontroleerd wordt; --resolve pint het gecontroleerde IP.
  function Get-Page([string]$url) {
    $u = [Uri]$url
    $tmp = [IO.Path]::GetTempFileName()
    try {
      for ($i = 0; $i -lt 6; $i++) {
        $ip = Get-PublicIp $u
        if (-not $ip) { return @{status = 0; error = 'adres niet toegestaan'; url = $u.AbsoluteUri} }
        $w = & $CURL -s --compressed --proto '=http,https' --connect-timeout 8 --max-time 15 --max-filesize 3000000 `
          --resolve ("{0}:{1}:{2}" -f $u.DnsSafeHost, $u.Port, $ip) `
          -A $UA -H 'Accept: text/html,application/xhtml+xml;q=0.9,*/*;q=0.8' -H 'Accept-Language: nl-NL,nl;q=0.9,en;q=0.6' `
          -o $tmp -w '%{http_code}|%{redirect_url}|%{content_type}' $u.AbsoluteUri 2>$null
        $parts = ([string]$w).Split('|')
        $code = 0; [int]::TryParse($parts[0], [ref]$code) | Out-Null
        if ($code -eq 0) { return @{status = 0; error = 'pagina niet bereikbaar (curl ' + $LASTEXITCODE + ')'; url = $u.AbsoluteUri} }
        if ($code -ge 300 -and $code -lt 400 -and $parts[1]) { $u = New-Object Uri($u, $parts[1]); continue }
        $body = ''
        if ($parts[2] -match 'html|xml|text' -or -not $parts[2]) {
          $enc = [Text.Encoding]::UTF8
          if ($parts[2] -match 'charset=([\w\-]+)') { try { $enc = [Text.Encoding]::GetEncoding($matches[1]) } catch {} }
          $body = $enc.GetString([IO.File]::ReadAllBytes($tmp))
        }
        return @{status = $code; url = $u.AbsoluteUri; type = $parts[2]; html = $body}
      }
      return @{status = 0; error = 'te veel doorverwijzingen'; url = $u.AbsoluteUri}
    } finally { Remove-Item $tmp -Force -ErrorAction SilentlyContinue }
  }

  $res = $ctx.Response
  try {
    $res.Headers.Add('Access-Control-Allow-Origin', '*')
    $res.Headers.Add('Access-Control-Allow-Headers', 'X-Token')
    $res.Headers.Add('Access-Control-Allow-Private-Network', 'true')
    $res.ContentType = 'application/json; charset=utf-8'
    $out = $null; $line = $null
    if ($ctx.Request.HttpMethod -eq 'OPTIONS') { $res.StatusCode = 204 }
    elseif ($ctx.Request.HttpMethod -ne 'GET' -or $ctx.Request.Headers['X-Token'] -ne $Token) { $res.StatusCode = 403; $out = @{error = 'geen toegang'} }
    elseif ($ctx.Request.Url.AbsolutePath -eq '/ping') { $out = @{ok = $true; v = 2} }
    elseif ($ctx.Request.Url.AbsolutePath -eq '/page') {
      $target = $ctx.Request.QueryString['url']
      try { $out = Get-Page $target } catch { $out = @{status = 0; error = $_.Exception.GetBaseException().Message; url = $target} }
      $line = ("{0} {1}" -f $out.status, $target)
    } else { $res.StatusCode = 404; $out = @{error = 'onbekend'} }
    if ($out -and $out.ContainsKey('html')) {
      # pagina als platte tekst teruggeven (ConvertTo-Json is te traag voor grote pagina's); status in de headers
      $res.Headers.Add('Access-Control-Expose-Headers', 'X-Status, X-Final-Url, X-Error')
      $res.Headers.Add('X-Status', [string]$out.status)
      $res.Headers.Add('X-Final-Url', [Uri]::EscapeDataString([string]$out.url))
      $res.ContentType = 'text/plain; charset=utf-8'
      $bytes = [Text.Encoding]::UTF8.GetBytes([string]$out.html)
      $res.OutputStream.Write($bytes, 0, $bytes.Length)
    } elseif ($out) {
      $bytes = [Text.Encoding]::UTF8.GetBytes(($out | ConvertTo-Json -Compress -Depth 3))
      $res.OutputStream.Write($bytes, 0, $bytes.Length)
    }
    return $line
  } catch {} finally { try { $res.Close() } catch {} }
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
try { $listener.Start() } catch { Write-Host "Poort $Port is bezet. Draait de paginacheck al in een ander venster?"; Start-Sleep 5; exit 1 }
$pool = [runspacefactory]::CreateRunspacePool(1, 6); $pool.Open()
$jobs = New-Object System.Collections.ArrayList
$until = (Get-Date).AddHours(8)
Write-Host "SUC-beslisboom paginacheck draait (localhost:$Port). Laat dit venster open zolang je de app gebruikt; sluiten mag altijd."

while ((Get-Date) -lt $until -and $listener.IsListening) {
  $ar = $listener.BeginGetContext($null, $null)
  while (-not $ar.AsyncWaitHandle.WaitOne(250)) {
    if ((Get-Date) -ge $until) { break }
    # afgeronde aanvragen opruimen en loggen
    foreach ($j in @($jobs)) { if ($j.h.IsCompleted) { try { $r = $j.ps.EndInvoke($j.h); if ($r) { Write-Host $r } } catch {}; $j.ps.Dispose(); [void]$jobs.Remove($j) } }
  }
  if (-not $ar.IsCompleted) { break }
  $ctx = $listener.EndGetContext($ar)
  $ps = [powershell]::Create(); $ps.RunspacePool = $pool
  [void]$ps.AddScript($worker).AddArgument($ctx).AddArgument($Token)
  [void]$jobs.Add(@{ps = $ps; h = $ps.BeginInvoke()})
}
$listener.Stop(); $pool.Close()
