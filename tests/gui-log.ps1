# Exercise log controls without opening a window or running any install actions.
param([string]$GuiPath=(Join-Path (Split-Path -Parent $PSScriptRoot) 'emydpi-gui.ps1'))
$ErrorActionPreference='Stop'
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase
$text=[IO.File]::ReadAllText($GuiPath)
$errors=$null
$null=[Management.Automation.Language.Parser]::ParseFile($GuiPath,[ref]$null,[ref]$errors)
if ($errors) {throw $errors}
function Section($a,$b) {
    $from=$text.IndexOf($a)
    $to=$text.IndexOf($b,$from+1)
    [scriptblock]::Create($text.Substring($from,$to-$from))
}
. (Section '$brushes = @{}' 'function Show-Dialog')
. (Section '$Kinds = @{' '$script:job = $null')
. (Section '$script:logOnlyBad = $false' 'function Get-DiscordDiagnostic')
. (Section 'function Update-Last' 'function Show-Work')
$ui=@{LogList=[Windows.Controls.StackPanel]::new(); LogScroll=[Windows.Controls.ScrollViewer]::new()
    LogSum=[Windows.Controls.TextBlock]::new(); LastVal=[Windows.Controls.TextBlock]::new()}
$LogFile=[IO.Path]::GetTempFileName()
try {
    Update-Last
    Update-Log -Force
    if($ui.LogList.Children.Count -ne 1){throw 'empty'}
    $lines=1..1500 | ForEach-Object { "11:03:00 [+] Discord bağlandı · $_" }
    [IO.File]::WriteAllLines($LogFile,[string[]]$lines)
    Update-Log
    if($ui.LogList.Children.Count -ne 150){throw 'row limit'}
    $second=$ui.LogList.Children[1]
    $watch=[Diagnostics.Stopwatch]::StartNew()
    for($n=0;$n -lt 100;$n++){Update-Last}
    $watch.Stop()
    "100 home refreshes: $($watch.ElapsedMilliseconds) ms"
    if($ui.LastVal.Text -notlike '*1500'){throw 'last line'}
    [IO.File]::AppendAllText($LogFile,"11:03:01 [!] error" + [Environment]::NewLine)
    Update-Log
    if($ui.LogList.Children.Count -ne 150){throw 'row limit after append'}
    if($text.Contains('visibleRows') -and ![object]::ReferenceEquals($second,$ui.LogList.Children[0])){throw 'redrew old rows'}
    $script:logOnlyBad=$true
    Update-Log -Force
    if($ui.LogList.Children.Count -ne 1){throw 'filter'}
    [IO.File]::WriteAllText($LogFile,"11:04:01 [!] rotated" + [Environment]::NewLine)
    Update-Last
    Update-Log
    if($ui.LastVal.Text -notlike '*rotated' -or $ui.LogList.Children[0].Children[2].Text -ne 'rotated'){throw 'rotation'}
    'PASS home, log rotation, filter, append and limit'
} finally {Remove-Item -LiteralPath $LogFile}
