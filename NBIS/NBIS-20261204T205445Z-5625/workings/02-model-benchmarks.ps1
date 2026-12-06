$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# FY2025 20-F and September 2026 6-K. Apply the same operating cash reserve convention at both dates.
$fy25Equity = [decimal]4.5940
$fy25Debt = [decimal]4.1277
$fy25Safe = [decimal]0.1027
$fy25Cash = [decimal]3.6781
$fy25Investments = [decimal]0.8477
$ttmNopat = [decimal]-0.5035
# Amazon 2025 10-K, Note 10. An after-tax return on average gross segment assets proxy.
$awsOperatingIncome = [decimal]45.606
$awsPriorAssets = [decimal]155.953
$awsLatestAssets = [decimal]252.588
# IREN/MSFT contract disclosure and Applied Digital November 23 investor presentation.
$irenRunRate = [decimal]1.94
$irenEquipment = [decimal]5.8
$irenITGw = [decimal]0.2
$apldPF1Lease = [decimal]10.71
$apldPF1Years = [decimal]15
$apldPF1Gw = [decimal]0.4
$pue = [decimal]1.20
$annualHours = [decimal]8760
$q3AccumulatedCapex = [decimal]15.4307
$targetCapex = [decimal]27
$q4Days = [decimal]92
$q4RemainingDays = [decimal]27
$fy27Revenue = [decimal]12.50
$fy26RevenueMid = [decimal]3.10
$reportedNineMonthRevenue = [decimal]1.9621
$effectiveFY27Days = [decimal]338
$fy27Days = [decimal]365

$fy25IC = $fy25Equity + $fy25Debt + $fy25Safe - ($fy25Cash - $minimumCash) - $fy25Investments
$sepIC = $latestEquity + $latestDebt + $otherShortDebt + $avrideSafe - ($latestCash - $minimumCash) - $investmentBook
'FY25 invested operating capital: {0:N4}' -f $fy25IC
'TTM return on two-date average operating capital: {0:P2}' -f ($ttmNopat / (($fy25IC + $sepIC) / [decimal]2))
'AWS carry-through after-tax return on average reported AWS segment assets: {0:P2}' -f ($awsOperatingIncome * (1 - $taxRate) / (($awsPriorAssets + $awsLatestAssets) / [decimal]2))
'IREN implied contract revenue per IT kW-year in USD thousands: {0:N2}' -f ($irenRunRate / $irenITGw)
'IREN equipment cost per IT GW, USD bn: {0:N2}' -f ($irenEquipment / $irenITGw)
'Applied Digital PF1 base rent per critical IT GW-year in USD bn: {0:N2}' -f ($apldPF1Lease / $apldPF1Years / $apldPF1Gw)
'Effective power price represented by the model, USD per MWh: {0:N2}' -f ($effectivePowerCost * [decimal]1000000 / ($annualHours * $pue))
'Opening capex stub fraction of planned Q4: {0:P2}' -f ($stubCapex / ($targetCapex - $q3AccumulatedCapex))
'Period-1 guidance bridge, before project-specific differences: {0:N3}' -f (($fy26RevenueMid - $reportedNineMonthRevenue) * $q4RemainingDays / $q4Days + $fy27Revenue * $effectiveFY27Days / $fy27Days)
