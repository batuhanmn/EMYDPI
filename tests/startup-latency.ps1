$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Add-Type -Path (Join-Path $root 'emydpi-proxy.cs')
$score = [EmyProxy].GetMethod('StrategyScore', [Reflection.BindingFlags]'NonPublic, Static')
$failures = New-Object System.Collections.Generic.List[string]
try {
    $fast = [int]$score.Invoke($null, @(6, 100))
    $slow = [int]$score.Invoke($null, @(2, 250))
    if ($fast -ge $slow) { throw "fast verified method ranked behind slow method ($fast >= $slow)" }
    'PASS measured time influences strategy ranking'
} catch { $failures.Add($_.Exception.Message) }

try {
    $recheck = [EmyProxy].GetMethod('ShouldRecheck', [Reflection.BindingFlags]'NonPublic, Static')
    $prefer = [EmyProxy].GetMethod('PreferMeasured', [Reflection.BindingFlags]'NonPublic, Static')
    if (-not $recheck -or -not $prefer) { throw 'slow cached methods are not rechecked' }
    if (-not $recheck.Invoke($null, @(18)) -or $recheck.Invoke($null, @(2))) { throw 'incorrect recheck policy' }
    if ($prefer.Invoke($null, @(2, 200, 18, 210))) { throw 'small fluctuation changed method' }
    if (-not $prefer.Invoke($null, @(2, 100, 18, 500))) { throw 'large improvement ignored' }
    'PASS slow cached methods are rechecked with switching hysteresis'
} catch { $failures.Add($_.Exception.Message) }

$source = [IO.File]::ReadAllText((Join-Path $root 'emydpi.ps1'))
$tokens = $null
$errors = $null
$ast = [Management.Automation.Language.Parser]::ParseInput($source, [ref]$tokens, [ref]$errors)
if ($errors.Count) { throw 'PowerShell parse failed' }
foreach ($name in 'Get-TaskHealth', 'New-ProxyTaskSettings') {
    $definition = $ast.Find({ param($n) $n -is [Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -eq $name }, $true)
    if ($definition) { . ([scriptblock]::Create($definition.Extent.Text)) }
}
try {
    $settings = New-ProxyTaskSettings
    if ($settings.RestartCount -lt 1 -or $settings.RestartCount -gt 255) { throw 'invalid scheduler restart count' }
    if ($settings.ExecutionTimeLimit -ne 'PT0S') { throw 'proxy task has a time limit' }
    'PASS scheduler settings are within schema limits'
} catch { $failures.Add($_.Exception.Message) }

try {
    $path = Join-Path $root 'emydpi-proxy.ps1'
    $trigger = [pscustomobject]@{ Enabled = $true; CimClass = [pscustomobject]@{ CimClassName = 'MSFT_TaskLogonTrigger' } }
    $action = [pscustomobject]@{ Execute = (Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'); Arguments = ('-File "' + $path + '" -Mode auto') }
    $task = [pscustomobject]@{ State = 'Ready'; Settings = [pscustomobject]@{ Enabled = $true; RestartCount = 5 }; Actions = @($action); Triggers = @($trigger) }
    if (Get-TaskHealth $task $path) { throw 'valid task rejected' }
    $exe = $action.Execute
    $action.Execute = Join-Path $root 'powershell.exe'
    if (-not (Get-TaskHealth $task $path)) { throw 'unexpected executable accepted' }
    $action.Execute = $exe
    $task.State = 'Disabled'
    if (-not (Get-TaskHealth $task $path)) { throw 'disabled task accepted' }
    $task.State = 'Ready'
    if (-not (Get-TaskHealth $task (Join-Path $root 'other.ps1'))) { throw 'stale path accepted' }
    $task.Triggers = @()
    if (-not (Get-TaskHealth $task $path)) { throw 'missing logon trigger accepted' }
    'PASS startup health detects disabled, stale and missing triggers'
} catch { $failures.Add($_.Exception.Message) }
try {
    # Görevi kaydetmeden gerçek zamanlayıcı nesnelerini doğrula.
    $exe = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    $path = Join-Path $root 'emydpi-proxy.ps1'
    $action = New-ScheduledTaskAction -Execute $exe -Argument ('-NoProfile -File "' + $path + '"')
    $trigger = New-ScheduledTaskTrigger -AtLogOn -User ([Security.Principal.WindowsIdentity]::GetCurrent().Name)
    $task = New-ScheduledTask -Action $action -Trigger $trigger -Settings (New-ProxyTaskSettings)
    if (Get-TaskHealth $task $path) { throw 'generated task rejected' }
    if (-not (Get-TaskHealth $task (Join-Path $root 'emydpi.ps1'))) { throw 'outdated task path accepted' }
    'PASS generated scheduler action and logon trigger'
} catch { $failures.Add($_.Exception.Message) }
if ($failures.Count) { $failures | ForEach-Object { Write-Error $_ -ErrorAction Continue }; exit 1 }
