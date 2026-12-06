[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

$before = [ordered]@{ A=62.79071233636404805881210831d; B=83.54426808166470189419384973d; C=23.657071992010014285599864865d; D=28.875391771885359315032924521d; E=0d }
$publishedWeighted = 58.17d
$probability = [ordered]@{ A=0.50d; B=0.25d; C=0.20d; D=0.04d; E=0.01d }
$name = [ordered]@{ A='Scaled Subscription'; B='Distribution Platform'; C='Scale Erosion'; D='Regulatory Fragmentation'; E='Creditor Restructuring' }

if (1d / 4d + 0.75d -ne 1d) { throw 'Decimal arithmetic check failed' }

$checks = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation-check.csv'))
$fullValue = [ordered]@{}
foreach ($row in $checks) { $fullValue[$row.ID] = [decimal]$row.Rebuilt }
$fullValue.E = 0d
$original = 0d
$corrected = 0d
$printed = 0d
$totalProbability = 0d
$outcomes = foreach ($id in $name.Keys) {
    $p = $probability[$id]
    if ($p -le 0d -or $p % 0.01d -ne 0d -or ($p -ge 0.10d -and $p % 0.05d -ne 0d)) { throw "Invalid probability for $id" }
    $totalProbability += $p
    $value = [math]::Round($fullValue[$id],2,[MidpointRounding]::AwayFromZero)
    $original += $p * $before[$id]
    $corrected += $p * $fullValue[$id]
    $printed += $p * $value
    [pscustomobject]@{name=$name[$id]; probability=$p; fair_value=$value}
}

if ([math]::Abs($totalProbability - 1d) -gt 0.000000001d) { throw 'Probabilities do not sum to 1' }
if ([math]::Round($original,2) -ne $publishedWeighted -or [math]::Round($printed,2) -ne [math]::Round($corrected,2)) { throw 'Displayed valuation failed its check' }
$json = ConvertTo-Json -InputObject @($outcomes)
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $name.Count) { throw 'JSON row count is wrong' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $fields = @($parsed[$i].PSObject.Properties.Name) -join ','
    if ($fields -cne 'name,probability,fair_value' -or $parsed[$i].name -cne $outcomes[$i].name -or [decimal]$parsed[$i].probability -ne $outcomes[$i].probability -or [decimal]$parsed[$i].fair_value -ne $outcomes[$i].fair_value) { throw "JSON fails at row $i" }
}

foreach ($row in $checks) {
    $oldSchedule = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$($row.ID).csv"))
    $newSchedule = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$($row.ID).csv"))
    $first = $newSchedule[0]
    $middle = $newSchedule[4]
    $last = $newSchedule[9]
    $cashInvestmentChange = [decimal]$first.NetInvest - [decimal]$oldSchedule[0].NetInvest
    $maxBalanceGap = 0d
    foreach ($year in $newSchedule) {
        $maxBalanceGap = [math]::Max($maxBalanceGap,[math]::Abs([decimal]$year.IC - [decimal]$year.Debt - [decimal]$year.Equity))
    }
    if ($maxBalanceGap -gt 0.0000001d) { throw "Capital schedule fails for $($row.ID)" }
    '{0} Growth {1:P2}->{2:P2}; P1 delta investment {3:F6}; P1 NI {4:F4}, OCF {5:F5}; P10 interest {6:F5}, debt {7:F5}, common {8:F5}.' -f $row.ID,[decimal]$oldSchedule[0].Growth,[decimal]$first.Growth,$cashInvestmentChange,[decimal]$first.Income,[decimal]$first.CashFlow,[decimal]$last.Interest,[decimal]$last.Debt,[decimal]$last.Equity
    'P5 margin {0:P2}; P10 margin {1:P2}; P5-P10 incremental EBIT margin {2:P2}; P10 growth {3:P2}.' -f [decimal]$middle.Margin,[decimal]$last.Margin,(([decimal]$last.EBIT - [decimal]$middle.EBIT) / ([decimal]$last.Revenue - [decimal]$middle.Revenue)),[decimal]$last.Growth
    'Terminal NOPAT {0:F4}; investment {1:F4}; FCFE {2:F4}; TV {3:F4}; PV of period cash {4:F4}, PV of TV {5:F4}; sensitivities {6:F4}, {7:F4}, {8:F4}, {9:F4}.' -f [decimal]$row.NOPAT,[decimal]$row.Reinvest,[decimal]$row.TerminalFlow,[decimal]$row.Terminal,[decimal]$row.PVPeriods,[decimal]$row.PVTerminal,[decimal]$row.Down,[decimal]$row.Up,[decimal]$row.NoDebt,[decimal]$row.Freeze
    'F2 {0} {1:F2} -> {2:F2}, unrounded change {3:F7}' -f $row.ID,$before[$row.ID],$fullValue[$row.ID],($fullValue[$row.ID]-$before[$row.ID])
}

'Probability {0:F2}; original weighted {1:F9}, corrected weighted {2:F9}; F2 effect {3:F9}; table weighted {4:F6} becomes {5:F2}.' -f $totalProbability,$original,$corrected,($corrected-$original),$printed,[math]::Round($printed,2)
$json
