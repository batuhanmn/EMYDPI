# EMYDPI proxy başlatıcı: emydpi-proxy.cs dosyasını derleyip çalıştırır
param(
    [int]$Port = 443,
    [ValidateSet('auto', 'splitsni', 'split2', 'tlsrec', 'tlsrecmid', 'tlsrec2', 'oob2', 'oob', 'oobmid', 'oobdis', 'disoob', 'disoobsni', 'splitdis', 'oobtls', 'disordersni', 'disordertls', 'disorder', 'recfrag', 'multi', 'frag')]
    [string]$Mode = 'auto',
    [string]$Services = 'Discord,Roblox',
    [string]$DnsIp = '127.53.53.53'
)
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
try { $host.UI.RawUI.WindowTitle = 'EMYDPI proxy' } catch { }
Add-Type -Path (Join-Path $dir 'emydpi-proxy.cs')
[EmyProxy]::SelectServices($Services)
# Port geçici olarak meşgulse (ör. uykudan dönüş) birkaç kez tekrar dene
for ($i = 0; $i -lt 20; $i++) {
    try { [EmyProxy]::Run($Port, $Mode, (Join-Path $dir 'emydpi.log'), $DnsIp) } catch { Start-Sleep -Seconds 3 }
}
exit 1
