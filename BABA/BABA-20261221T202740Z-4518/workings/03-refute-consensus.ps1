$ErrorActionPreference = 'Stop'

# MarketScreener US listing, projected quarterly/annual income statements, retrieved 2026-12-21.
# All source amounts are RMB billions. The net-income row matches GAAP common income in actuals.
$date = [datetime]'2026-12-21'
$fy27 = [pscustomobject]@{ Revenue=@(304.496,269.349); Income=@(33.788,25.364) }
$fy28 = [pscustomobject]@{ Revenue=@(289.289,291.480,347.256,317.112); Income=@(26.634,22.658,35.718,32.648) }
$fy29RevenueAnnual = 1415.570
$fy29RevenueFirstHalf = @(325.161,321.874)
$fy29IncomeAnnual = 177.492
$fx = 7.1782/1.0707
$ads = 2.50409999525
$latestSeptemberCmr = 75.033
$latestQuarterRevenue = 271.519
$latestQuarterEbit = 29.116

function Sum($values) { ($values | Measure-Object -Sum).Sum }
function Fmt($value) { [string]::Format([cultureinfo]::InvariantCulture,'{0:0.00}',$value) }

$preDecember = ($date - [datetime]'2026-09-30').Days / 92
$postDecember = 1 - $preDecember
$fy29RevenueThird = ($fy29RevenueAnnual - (Sum $fy29RevenueFirstHalf)) * $fy28.Revenue[2]/($fy28.Revenue[2] + $fy28.Revenue[3])
$fy29Income = @($fy28.Income | ForEach-Object { $_ * $fy29IncomeAnnual / (Sum $fy28.Income) })
$consensusRmb = @(
    [pscustomobject]@{Revenue=$postDecember*$fy27.Revenue[0]+$fy27.Revenue[1]+$fy28.Revenue[0]+$fy28.Revenue[1]+$preDecember*$fy28.Revenue[2]; NI=$postDecember*$fy27.Income[0]+$fy27.Income[1]+$fy28.Income[0]+$fy28.Income[1]+$preDecember*$fy28.Income[2]},
    [pscustomobject]@{Revenue=$postDecember*$fy28.Revenue[2]+$fy28.Revenue[3]+(Sum $fy29RevenueFirstHalf)+$preDecember*$fy29RevenueThird; NI=$postDecember*$fy28.Income[2]+$fy28.Income[3]+$fy29Income[0]+$fy29Income[1]+$preDecember*$fy29Income[2]}
)
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
$cases = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$prior = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$rebuilt = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-values.json') | ConvertFrom-Json
$rebuildYears = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuilt-annual.csv')
$consensus = @('| Period | Series | Revenue | Net income to common | EPS per ADS |','|---|---|---:|---:|---:|')
$comparison = @('| ID | P5 prior / rebuilt / research | P10 prior / rebuilt / research | Rebuilt P1 EBIT | Rebuilt final EBIT margin |','|---|---:|---:|---:|---:|')
$working = @('| Outcome | Modeled value | Independently recomputed value |','|---|---:|---:|')
$research = @{A1=@(225,320); A2=@(285,455); A3=@(191,246); A4=@(190,249); A5=@(204,273); A6=@(225,320)}
foreach ($old in $prior) {
    $id = $old.ID
    $cross = $rebuilt | Where-Object ID -eq $id
    $working += "| $id $($old.Name) | $(Fmt ([double]$old.Value)) | $(Fmt $cross.Value) |"
    if ($id -eq 'A7') {continue}
    $old5 = $annual | Where-Object {$_.ID -eq $id -and $_.Year -eq '5'}
    $old10 = $annual | Where-Object {$_.ID -eq $id -and $_.Year -eq '10'}
    $rebuiltP1 = $rebuildYears | Where-Object {$_.ID -eq $id -and $_.Year -eq '1'}
    $comparison += "| $id | $(Fmt ([double]$old5.Revenue)) / $(Fmt $cross.P5) / $($research[$id][0]) | $(Fmt ([double]$old10.Revenue)) / $(Fmt $cross.P10) / $($research[$id][1]) | $(Fmt ([double]$rebuiltP1.EBIT)) | $(Fmt (100*$cross.LastMargin))% |"
}
for ($period=1;$period -le 2;$period++) {
    $avail = $annual | Where-Object { $_.Year -eq [string]$period }
    $revenue = 0.0
    $income = 0.0
    for ($i=0;$i -lt $prior.Count;$i++) {
        $id = $prior[$i].ID
        if ($id -eq 'A7') { $id = 'A3' }
        $point = $avail | Where-Object ID -eq $id
        $revenue += [double]$point.Revenue*$cases[$i].probability
        $income += [double]$point.NI*$cases[$i].probability
    }
    $model = $avail | Where-Object ID -eq 'A1'
    $estimate = $consensusRmb[$period-1]
    $consensus += "| P$period | MarketScreener consensus rebased | $(Fmt ($estimate.Revenue/$fx)) | $(Fmt ($estimate.NI/$fx)) | $(Fmt ($estimate.NI/$fx/$ads)) |"
    $consensus += "| P$period | Probability-weighted model | $(Fmt $revenue) | $(Fmt $income) | $(Fmt ($income/$ads)) |"
    $consensus += "| P$period | A1 Hybrid Cloud Adoption | $(Fmt ([double]$model.Revenue)) | $(Fmt ([double]$model.NI)) | $(Fmt ([double]$model.NI/$ads)) |"
}
$working | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-workings.md')
$comparison | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-scale-check.md')
$consensus | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md')
$consensusRmb | Format-Table
"FY29 December proxy: Revenue $fy29RevenueThird, net income $($fy29Income[2]); reported September EBIT margin $($latestQuarterEbit/$latestQuarterRevenue)." 
$comparison
$working
$consensus
