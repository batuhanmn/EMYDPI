# EMYDPI proxy başlatıcı: emydpi-proxy.cs dosyasını derleyip çalıştırır
param(
    [int]$Port = 443,
    [ValidateSet('auto', 'oob2', 'oob', 'split2', 'splitsni', 'disordersni', 'disordertls', 'disorder', 'fake', 'fake4', 'fake6', 'fake7', 'fake3', 'fake8', 'mix', 'mix4', 'mix6', 'mix7', 'tlsrec', 'recfrag', 'multi', 'frag')]
    [string]$Mode = 'auto',
    [string]$DnsIp = '127.53.53.53'
)
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
try { $host.UI.RawUI.WindowTitle = 'EMYDPI proxy' } catch { }
Add-Type -Path (Join-Path $dir 'emydpi-proxy.cs')
# Port geçici olarak meşgulse (ör. uykudan dönüş) birkaç kez tekrar dene
for ($i = 0; $i -lt 20; $i++) {
    try { [EmyProxy]::Run($Port, $Mode, (Join-Path $dir 'emydpi.log'), $DnsIp) } catch { Start-Sleep -Seconds 3 }
}
exit 1
