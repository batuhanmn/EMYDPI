$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot)
Add-Type -Path .\emydpi-proxy.cs
foreach ($file in Get-ChildItem emydpi*.ps1) {
    $errors=$null
    $null=[Management.Automation.Language.Parser]::ParseFile($file.FullName,[ref]$null,[ref]$errors)
    if ($errors) { throw $errors }
}
function Section($file,$start,$end) {
    $text=[IO.File]::ReadAllText((Resolve-Path $file))
    $a=$text.IndexOf($start)
    [scriptblock]::Create($text.Substring($a,$text.IndexOf($end,$a)-$a))
}
$work = Join-Path ([IO.Path]::GetTempPath()) ('emydpi-sites-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $work | Out-Null
try {
    $SitesFile = Join-Path $work 'emydpi-sites.txt'
    . (Section emydpi.ps1 '$SitePattern =' '$TaskName')
    . (Section emydpi.ps1 '$ServiceDomains =' '# ---------------- DNS')
    . (Section emydpi.ps1 'function Get-CustomSites' 'function Get-DnsRules')

    # Address clean-up
    $cases = [ordered]@{
        'https://www.Ornek.com/sayfa?x=1' = 'ornek.com'; 'ornek.org:443' = 'ornek.org'; '*.cdn.ornek.net' = 'cdn.ornek.net'
        '  alt.ornek.com.tr ' = 'alt.ornek.com.tr'; 'com.tr' = ''; 'localhost' = ''; '-kotu.com' = ''; 'iki kelime' = ''
    }
    foreach ($k in $cases.Keys) { if ((ConvertTo-SiteName $k) -ne $cases[$k]) { throw "normalize: $k" } }

    # Reading: comments, duplicates and broken lines are skipped
    if ((Get-CustomSites).Count) { throw 'missing file' }
    [IO.File]::WriteAllLines($SitesFile, [string[]]@('# comment', 'Ornek.org', '', 'ornek.org', 'broken line', '..\windows', 'alt.ornek.net'))
    if (((Get-CustomSites) -join ',') -ne 'ornek.org,alt.ornek.net') { throw 'load' }
    Save-CustomSites @('ornek.org', 'ikinci.net')
    if (((Get-CustomSites) -join ',') -ne 'ornek.org,ikinci.net') { throw 'save' }

    # Proxy: the site and its subdomains are accepted, look-alike names are not
    $flags=[Reflection.BindingFlags]'Static,NonPublic'
    $allowed=[EmyProxy].GetMethod('IsAllowed',$flags)
    $name=[EmyProxy].GetMethod('ServiceOf',$flags)
    $load=[EmyProxy].GetMethod('LoadCustomSites',$flags)
    foreach ($h in 'ornek.org','cdn.ornek.org') { if ($allowed.Invoke($null,@($h))) { throw "before load: $h" } }
    $null=$load.Invoke($null,[object[]]@("$work"))
    foreach ($h in 'ornek.org','www.ornek.org','a.b.ornek.org','ikinci.net') {
        if (!$allowed.Invoke($null,@($h)) -or $name.Invoke($null,@($h)) -ne 'Site') { throw $h }
    }
    foreach ($h in 'kotuornek.org','ornek.org.example','ornek.net') {
        if ($allowed.Invoke($null,@($h))) { throw $h }
    }
    # The service selection does not affect user-defined sites, and they do not widen it
    [EmyProxy]::SelectServices('Discord')
    if (!$allowed.Invoke($null,@('cdn.ornek.org'))) { throw 'custom with service filter' }
    if (!$allowed.Invoke($null,@('discord.com')) -or $name.Invoke($null,@('discord.com')) -ne 'Discord') { throw 'Discord' }
    if ($allowed.Invoke($null,@('www.roblox.com')) -or $allowed.Invoke($null,@('www.wattpad.com'))) { throw 'disabled services' }
    # Clearing the list closes access
    Save-CustomSites @()
    $null=$load.Invoke($null,[object[]]@("$work"))
    if ($allowed.Invoke($null,@('ornek.org'))) { throw 'after clear' }
    [EmyProxy]::SelectServices('Discord,Roblox')
} finally {
    Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
}
'PASS user-defined sites'
