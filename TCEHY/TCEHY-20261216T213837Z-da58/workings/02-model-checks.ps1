$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$historical = @(
    @{ Year=2024; EBIT=208.099; BeginningDebt=348.618; BeginningEquity=873.681; EndDebt=338.615; EndEquity=1053.896 },
    @{ Year=2025; EBIT=241.562; BeginningDebt=338.615; BeginningEquity=1053.896; EndDebt=387.733; EndEquity=1241.065 }
)
$reconciliationTolerance = [decimal]0.00000001
$outputFile = Join-Path $PSScriptRoot '02-model-checks.md'
$data = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-results.json') | ConvertFrom-Json

function F([decimal]$number) { $number.ToString('F2', [cultureinfo]::InvariantCulture) }

if (([decimal]670.61 / $fx) -ne 100) { throw 'Conversion check failed' }
$output = [System.Collections.Generic.List[string]]::new()
$output.Add('## Historical funded returns')
$output.Add('')
foreach ($yr in $historical) {
    [decimal]$funded = ([decimal]$yr.BeginningDebt + [decimal]$yr.BeginningEquity + [decimal]$yr.EndDebt + [decimal]$yr.EndEquity) / 2
    [decimal]$roic = [decimal]$yr.EBIT * (1 - $taxRate) / $funded
    $output.Add("$($yr.Year) NOPAT / average debt plus book equity = $(F (100 * $roic))%")
}
$output.Add('')
$output.Add('## Outlook cross-check and sensitivities')
$output.Add('')
$output.Add('| ID | P5 vs research % | P10 vs research % | P10 margin % | R % | Reinvested NOPAT % | -100bp | +100bp | Zero new debt | Frozen P5 | Raw | Floor | Probability |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
[decimal]$weighted = 0
[decimal]$totalProbability = 0
foreach ($v in $data) {
    [decimal]$perShare = $v.Value
    [decimal]$probability = $v.Probability
    $weighted += $perShare * $probability
    $totalProbability += $probability
    if ($v.ID -eq 'H') {
        $output.Add("| H | n/a | n/a | n/a | n/a | n/a | 0.00 | 0.00 | 0.00 | 0.00 | $(F $v.Raw) | $(F $perShare) | $(F $probability) |")
        continue
    }
    [decimal]$size5 = [decimal]$v.Rows[4].Revenue / [decimal]$v.Size5 - 1
    [decimal]$size10 = [decimal]$v.Rows[9].Revenue / [decimal]$v.Size10 - 1
    if ([math]::Abs($size5) -gt 0.25 -or [math]::Abs($size10) -gt 0.25) { throw "Reconcile $($v.ID) with research size" }
    foreach ($row in $v.Rows) {
        $balance = [decimal]$row.Capital - [decimal]$row.Debt - [decimal]$row.OpEquity
        if ([math]::Abs($balance) -gt $reconciliationTolerance) { throw "$($v.ID) P$($row.Year) balance check failed" }
        $commonShare = 1 - $nciIncomeFraction
        $cashCheck = [decimal]$row.CommonNI + $commonShare * ([decimal]$row.DAndA - [decimal]$row.Capex - [decimal]$row.WorkingInvestment - [decimal]$row.Other + [decimal]$row.Borrowing)
        if ([math]::Abs($cashCheck - [decimal]$row.CashFlow) -gt $reconciliationTolerance) { throw "$($v.ID) P$($row.Year) cash flow check failed" }
    }
    if ([math]::Abs([decimal]$v.Rows[9].Growth - $g) -gt 0.02) { throw "$($v.ID) needs a longer forecast" }
    $numbers = @((100*$size5),(100*$size10),(100*[decimal]$v.Rows[9].Margin),(100*[decimal]$v.R),(100*[decimal]$v.g/[decimal]$v.R),$v.Minus,$v.Plus,$v.NoBorrow,$v.Freeze,$v.Raw,$v.Value,$v.Probability)
    $output.Add('| ' + $v.ID + ' | ' + (($numbers | ForEach-Object { F $_ }) -join ' | ') + ' |')
}
if ($totalProbability -ne 1) { throw 'Probability check failed' }
$output.Add('')
$output.Add("Weighted value per ADS $(F $weighted). All modeled balance sheets and cash-flow reconciliations pass.")
Set-Content -LiteralPath $outputFile -Value $output -Encoding UTF8
$output

