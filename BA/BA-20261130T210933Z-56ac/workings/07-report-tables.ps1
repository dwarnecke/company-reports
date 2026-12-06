$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# Per-share figures come from the final review. Financial statement values
# below are published or previously reconciled USD millions.
$outcomes = [ordered]@{
    'Commercial Recovery' = [decimal[]](0.55,150.39)
    'Defense Reorientation' = [decimal[]](0.20,147.85)
    'Fleet Displacement' = [decimal[]](0.20,68.07)
    'Capital Restructuring' = [decimal[]](0.05,0.00)
}
$regularClose = [decimal]171.02  # Nov. 30, 2026, Stock Analysis historical close.
$sensitivityRows = [ordered]@{
    'Commercial Recovery' = @(176.45,131.09,127.24,161.50)
    'Defense Reorientation' = @(176.96,126.61,121.91,149.28)
    'Fleet Displacement' = @(77.92,60.62,55.87,72.00)
    'Capital Restructuring' = @(0.00,0.00,$null,$null)
}
$fy2025Revenue = [decimal]89463
$segments = [ordered]@{
    'Commercial Airplanes' = [decimal[]](41494,22861,-7079)
    'Defense, Space & Security' = [decimal[]](27234,23918,-128)
    'Global Services' = [decimal[]](20923,19954,13474)
}
$unallocatedIncome = [decimal]-3031
$recentGrossDebt = [decimal]45920
$recentTotalEquity = [decimal]6562
$baseline = [ordered]@{
    'Revenue' = [decimal[]](94913,89463,66517,77794)
    'GAAP operating income' = [decimal[]](9735,4281,-10707,-773)
    'Consolidated net income' = [decimal[]](7669,2238,-11829,-2242)
    'Net income attributable to Boeing' = [decimal[]](7656,2235,-11817,-2222)
    'Net income attributable to Boeing common' = [decimal[]](7311,1890,-11875,-2222)
    'Depreciation and amortization' = [decimal[]](2289,1953,1836,1861)
    'Gross capital expenditure' = [decimal[]](3996,2942,2230,1527)
    'Operating working-capital investment' = [decimal[]](-1538,776,7627,-4717)
    'Broad changes in assets and liabilities, investment sign' = [decimal[]](-1256,1002,8768,-4089)
    'Share-based plans expense' = [decimal[]](444,426,407,690)
    'Stock-funded 401(k) contributions' = [decimal[]](1632,1530,1601,1515)
    'Cash acquisitions, net of cash acquired' = [decimal[]](1248,1248,50,70)
    'Distribution-rights purchases' = @(9,9,88,$null)
    'Net supplier-note investment' = [decimal[]](367,660,654,162)
    'Expensed research and development, net' = [decimal[]](3618,3615,3812,3377)
    'Business disposition proceeds, separate cash-flow line' = @(10550,10585,124,$null)
    'Interest and debt expense' = [decimal[]](2448,2771,2725,2459)
    'Operating cash flow' = [decimal[]](4012,1065,-12080,5960)
    'Operating cash flow less gross capex' = [decimal[]](16,-1877,-14310,4433)
}

$controlFactor = [decimal]1.10 * [decimal]1.10
if ([decimal]::Round([decimal]100/$controlFactor,4) -ne [decimal]82.6446) {
    throw 'Known discount calculation failed.'
}

function Format-PerShare {
    param([decimal]$Amount)
    $decimals = 0
    if ([math]::Abs($Amount) -lt [decimal]5) { $decimals = 2 }
    [decimal]::Round($Amount,$decimals,[MidpointRounding]::AwayFromZero).ToString("F$decimals")
}

$weighted = [decimal]0
$probability = [decimal]0
foreach ($name in $outcomes.Keys) {
    $entry = $outcomes[$name]
    $probability += $entry[0]
    $weighted += $entry[0] * $entry[1]
    Write-Output ('{0}: {1:F2}, {2}' -f $name,$entry[0],(Format-PerShare $entry[1]))
}
if ($probability -ne [decimal]1 -or [decimal]::Round($weighted,2) -ne [decimal]125.90) {
    throw 'The reviewed outcomes did not reconcile.'
}
Write-Output ('Weighted common value: {0:F4} -> {1}' -f $weighted,(Format-PerShare $weighted))
Write-Output ('Regular close: {0:F2} -> {1}' -f $regularClose,(Format-PerShare $regularClose))

foreach ($name in $segments.Keys) {
    $data = $segments[$name]
    $share = $data[0]/$fy2025Revenue
    $growth = $data[0]/$data[1]-[decimal]1
    $margin = $data[2]/$data[0]
    Write-Output ('{0}: {1:P1}, {2:P1}, {3:F2}, {4:P1}' -f $name,$share,$growth,($data[2]/[decimal]1000),$margin)
}
Write-Output ('Unallocated operating income: {0:F2}' -f ($unallocatedIncome/[decimal]1000))
Write-Output ('Book debt share: {0:P1}' -f ($recentGrossDebt/($recentGrossDebt+$recentTotalEquity)))

foreach ($line in $baseline.Keys) {
    $formatted = foreach ($amount in $baseline[$line]) {
        if ($null -eq $amount) { 'n/a' }
        else { '{0:F2}' -f ([decimal]$amount/[decimal]1000) }
    }
    Write-Output ('| ' + $line + ' | ' + ($formatted -join ' | ') + ' |')
}

foreach ($name in $sensitivityRows.Keys) {
    $formatted = foreach ($amount in $sensitivityRows[$name]) {
        if ($null -eq $amount) { 'n/a' }
        else { Format-PerShare ([decimal]$amount) }
    }
    Write-Output ('| ' + $name + ' | ' + ($formatted -join ' | ') + ' |')
}
