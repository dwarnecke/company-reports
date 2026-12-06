# PayPal compare-stage calculations.
# Re-bases outside consensus to the November 24 annual periods used by the model,
# decomposes the net-income gap, and changes only the discount-rate convention for
# outside-method bridge diagnostics. Units are USD millions except per-share data.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------

[decimal]$DaysPreviousFiscalYear = 37
[decimal]$DaysCurrentFiscalYear = 328
[decimal]$DaysInYear = 365

# S&P Global consensus displayed by MarketScreener / Simply Wall St on 2026-11-24.
$Consensus = [ordered]@{
    '2026' = [ordered]@{ Revenue=[decimal]34534; EBIT=[decimal]6133; EBT=[decimal]5506; NetIncome=[decimal]4444 }
    '2027' = [ordered]@{ Revenue=[decimal]35910; EBIT=[decimal]5969; EBT=[decimal]5817; NetIncome=[decimal]4621 }
    '2028' = [ordered]@{ Revenue=[decimal]37529; EBIT=[decimal]5934; EBT=[decimal]5894; NetIncome=[decimal]4642 }
}

[decimal]$ModelTaxRate = 0.21
[decimal]$FundamentalyticsFirmRate = 0.085
[decimal]$ChartMillDiscountRate = 0.099
[decimal]$MorningstarFairValue = 80.00
[decimal]$MoschovakisFairValue = 72.50
[decimal]$FundamentalyticsDcfValue = 130.00
[decimal]$ChartMillFairValue = 79.17
[decimal]$RefuteWeightedValue = 91.98

# Import the independently rebuilt model and its corrected inputs/functions.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# ---------- Known-value checks ----------

if (($DaysPreviousFiscalYear + $DaysCurrentFiscalYear) -ne [decimal]365) {
    throw 'Period-day check failed.'
}
[decimal]$KnownFactor = [decimal]1
$KnownFactor *= [decimal]1.10
$KnownFactor *= [decimal]1.10
if ($KnownFactor -ne [decimal]1.21) { throw 'Repeated-multiplication check failed.' }
Write-Output "CHECK|days=$($DaysPreviousFiscalYear + $DaysCurrentFiscalYear)|factor=$KnownFactor|PASS"

function Rebase-Period([string]$PreviousYear, [string]$CurrentYear) {
    $previous = $Consensus[$PreviousYear]
    $current = $Consensus[$CurrentYear]
    return [pscustomobject]@{
        Revenue = (($DaysPreviousFiscalYear * $previous.Revenue) + ($DaysCurrentFiscalYear * $current.Revenue)) / $DaysInYear
        EBIT = (($DaysPreviousFiscalYear * $previous.EBIT) + ($DaysCurrentFiscalYear * $current.EBIT)) / $DaysInYear
        EBT = (($DaysPreviousFiscalYear * $previous.EBT) + ($DaysCurrentFiscalYear * $current.EBT)) / $DaysInYear
        NetIncome = (($DaysPreviousFiscalYear * $previous.NetIncome) + ($DaysCurrentFiscalYear * $current.NetIncome)) / $DaysInYear
    }
}

function F2([decimal]$Value) { return $Value.ToString('0.00', [cultureinfo]::InvariantCulture) }

$baseA = Run-Case 'A'
$baseB = Run-Case 'B'
$baseC = Run-Case 'C'
$baseById = @{ A=$baseA; B=$baseB; C=$baseC }
$operatingWeights = @{ A=[decimal]0.25; B=[decimal]0.49; C=[decimal]0.25 }

function Weighted-OperatingRow([int]$Period) {
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    foreach ($id in @('A','B','C')) {
        $row = $baseById[$id].Rows[$Period - 1]
        $revenue += $operatingWeights[$id] * $row.Revenue
        $netIncome += $operatingWeights[$id] * $row.NetIncome
    }
    return [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome }
}

$consensusP1 = Rebase-Period 2026 2027
$consensusP2 = Rebase-Period 2027 2028
$weightedP1 = Weighted-OperatingRow 1
$weightedP2 = Weighted-OperatingRow 2

for ($period = 1; $period -le 2; $period++) {
    $cons = if ($period -eq 1) { $consensusP1 } else { $consensusP2 }
    $weightedRow = if ($period -eq 1) { $weightedP1 } else { $weightedP2 }
    $b = $baseB.Rows[$period - 1]
    Write-Output ("CONSENSUS|P{0}|Revenue={1}|NI={2}|EPS={3}" -f $period,(F2 $cons.Revenue),(F2 $cons.NetIncome),(F2 ($cons.NetIncome/$Shares)))
    Write-Output ("WEIGHTED|P{0}|Revenue={1}|NI={2}|EPS={3}" -f $period,(F2 $weightedRow.Revenue),(F2 $weightedRow.NetIncome),(F2 ($weightedRow.NetIncome/$Shares)))
    Write-Output ("B|P{0}|Revenue={1}|NI={2}|EPS={3}" -f $period,(F2 $b.Revenue),(F2 $b.NetIncome),(F2 ($b.NetIncome/$Shares)))

    [decimal]$gap = $cons.NetIncome - $b.NetIncome
    [decimal]$consensusNonOperating = $cons.EBT - $cons.EBIT
    [decimal]$modelPretax = $b.NetIncome / (1 - $ModelTaxRate)
    [decimal]$modelNonOperating = $modelPretax - $b.EBIT
    [decimal]$basis = ($consensusNonOperating - $modelNonOperating) * (1 - $ModelTaxRate)
    [decimal]$scale = ($cons.Revenue - $b.Revenue) * ($b.NetIncome / $b.Revenue)
    [decimal]$margin = $gap - $basis - $scale
    Write-Output ("GAP|P{0}|Total={1}|Basis={2}|Scale={3}|Margin={4}|Check={5}" -f $period,(F2 $gap),(F2 $basis),(F2 $scale),(F2 $margin),(F2 ($basis+$scale+$margin)))
}

function Get-WeightedValueAtRate([decimal]$Rate) {
    $a = Run-Case 'A' $Rate
    $b = Run-Case 'B' $Rate
    $c = Run-Case 'C' $Rate
    return ([decimal]0.25*$a.PerShare)+([decimal]0.49*$b.PerShare)+([decimal]0.25*$c.PerShare)
}

[decimal]$valueAt85 = Get-WeightedValueAtRate $FundamentalyticsFirmRate
[decimal]$valueAt99 = Get-WeightedValueAtRate $ChartMillDiscountRate
Write-Output ("BRIDGE|FundamentalyticsRate|Value={0}|Effect={1}" -f (F2 $valueAt85),(F2 ($valueAt85-$RefuteWeightedValue)))
Write-Output ("BRIDGE|ChartMillRate|Value={0}|Effect={1}" -f (F2 $valueAt99),(F2 ($valueAt99-$RefuteWeightedValue)))
Write-Output ("OUTSIDE|Morningstar|Value={0}|Effect={1}" -f (F2 $MorningstarFairValue),(F2 ($MorningstarFairValue-$RefuteWeightedValue)))
Write-Output ("OUTSIDE|Moschovakis|Value={0}|Effect={1}" -f (F2 $MoschovakisFairValue),(F2 ($MoschovakisFairValue-$RefuteWeightedValue)))
Write-Output ("OUTSIDE|Fundamentalytics|Value={0}|Effect={1}" -f (F2 $FundamentalyticsDcfValue),(F2 ($FundamentalyticsDcfValue-$RefuteWeightedValue)))
Write-Output ("OUTSIDE|ChartMill|Value={0}|Effect={1}" -f (F2 $ChartMillFairValue),(F2 ($ChartMillFairValue-$RefuteWeightedValue)))
