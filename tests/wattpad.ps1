$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot)
Add-Type -AssemblyName PresentationFramework,PresentationCore,WindowsBase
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
. (Section emydpi-gui.ps1 '[xml]$xaml' '$ui.VerText.Text')
. (Section emydpi-gui.ps1 'function Get-Selected' 'function Is-Installed')
. (Section emydpi.ps1 '$ServiceDomains =' '# ---------------- DNS')
. (Section emydpi.ps1 'function Get-InstalledServices' 'function Resolve-Services')
. (Section emydpi.ps1 'function Get-ProxyArgs' 'function Start-Proxy')
if (((Get-Selected) -join ',') -ne 'Discord,Roblox') { throw 'default' }
$ui.CbWattpad.IsChecked=$true
if (((Get-Selected) -join ',') -ne ($AllServices -join ',')) { throw 'combined' }
$ui.CbDiscord.IsChecked=$ui.CbRoblox.IsChecked=$false
if (((Get-Selected) -join ',') -ne 'Wattpad') { throw 'single' }
function Read-Hosts { '# Servisler: Wattpad' }
if ((Get-ProxyArgs) -notlike '*-Services Wattpad') { throw 'restore' }
$flags=[Reflection.BindingFlags]'Static,NonPublic'
$allowed=[EmyProxy].GetMethod('IsAllowed',$flags)
$name=[EmyProxy].GetMethod('ServiceOf',$flags)
foreach ($h in $ServiceDomains.Wattpad) {
    if (!$allowed.Invoke($null,@($h)) -or $name.Invoke($null,@($h)) -ne 'Wattpad') { throw $h }
}
foreach ($h in 'notwattpad.com','wattpad.com.example') {
    if ($allowed.Invoke($null,@($h))) { throw $h }
}
[EmyProxy]::SelectServices('Wattpad')
if ([EmyProxy].GetField('TestHost',$flags).GetValue($null) -ne 'www.wattpad.com') { throw 'probe' }
if ($allowed.Invoke($null,@('discord.com')) -or $allowed.Invoke($null,@('www.roblox.com'))) { throw 'disabled services' }
[EmyProxy]::SelectServices('Discord,Roblox')
if ($allowed.Invoke($null,@('www.wattpad.com'))) { throw 'disabled Wattpad' }
[EmyProxy]::SelectServices('Discord,Roblox,Wattpad')
foreach ($h in 'www.wattpad.com','discord.com','www.roblox.com') {
    if (!$allowed.Invoke($null,@($h))) { throw $h }
}
'PASS Wattpad'
