$ErrorActionPreference = 'Stop'
Add-Type -Path (Join-Path (Split-Path -Parent $PSScriptRoot) 'emydpi-proxy.cs')
$flags = [Reflection.BindingFlags]'NonPublic,Static'
$plan = [EmyProxy].GetMethod('UpdateAttempts', $flags)
if (!$plan) { throw 'UpdateAttempts missing' }
$methods = [System.Collections.Generic.List[int]]::new()
foreach ($i in 0, -2, -3, 4) { $methods.Add($i) }
foreach ($n in 1, 2, 5, 8) {
    $result = $plan.Invoke($null, @($methods, $n, ($n - 1)))
    $seen = @{}
    foreach ($pair in $result) {
        $method, $address = $pair
        if ($method -notin $methods -or $address -lt 0 -or $address -ge $n) { throw "Invalid pair $pair" }
        $key = "$method/$address"
        if ($seen.ContainsKey($key)) { throw "Duplicate $key" }
        $seen[$key] = $true
    }
    if ($seen.Count -ne ($methods.Count * [Math]::Min(5, $n))) { throw "Missing pair for $n addresses" }
    if ($result[0][0] -ne 0 -or $result[0][1] -ne ($n - 1)) { throw 'Preferred pair changed' }
}
if ($plan.Invoke($null, @($methods, 0, 0)).Count -ne 0) { throw 'Empty DNS result' }
'PASS update methods cover each selected address once'
