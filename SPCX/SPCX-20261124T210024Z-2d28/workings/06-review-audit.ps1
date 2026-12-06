# SPCX review stage: independent checks of the refute- and compare-stage changes.
# Units are USD millions except per-share values, ratios and share counts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs from the final corrected model and the printed compare-stage table.
[decimal]$knownLeft = 0.20
[decimal]$knownRight = 0.30
[decimal]$knownExpected = 0.50
[decimal]$r = 0.0932
[decimal]$g = 0.0400
[decimal]$taxRate = 0.2500
[decimal]$interestRate = 0.0625
[decimal]$shares = 12811.991424
[decimal]$openingDebt = 38989
[decimal]$bookEquity = 176768
[decimal]$ttmRevenue = 32043
[decimal]$cash = 51294
[decimal]$shortTermSecurities = 38561
[decimal]$bitcoin = 1573
[decimal]$affiliateInvestments = 653
[decimal]$longTermGovernmentSecurities = 283
[decimal]$longTermCorporateDebtSecurities = 14
[decimal]$anthropicMonthly = 3100
[decimal]$googleMonthly = 920
[decimal]$q1GuideLow = 33000
[decimal]$q1GuideHigh = 37000

$probability = [ordered]@{
    O1=[decimal]0.20; O2=[decimal]0.25; O3=[decimal]0.15
    O4=[decimal]0.25; O5=[decimal]0.10; O6=[decimal]0.05
}
$printedValue = [ordered]@{
    O1=[decimal]48.32; O2=[decimal]15.06; O3=[decimal]74.90
    O4=[decimal]14.50; O5=[decimal]4.30; O6=[decimal]0.00
}
$earlierPreciseValue = [ordered]@{
    O1=[decimal]48.3178; O2=[decimal]15.0606; O3=[decimal]74.8995
    O4=[decimal]14.5043; O5=[decimal]4.3048; O6=[decimal]0.0000
}
$name = [ordered]@{
    O1='Integrated flywheel'; O2='Connectivity core'; O3='Terrestrial SI'
    O4='Tesla combination'; O5='Moat erosion'; O6='Financial restructuring'
}

if (($knownLeft + $knownRight) -ne $knownExpected) { throw 'Known decimal check failed.' }

# Reuse the prior script only to load its stated forecast drivers and generated
# operating rows. All discounting, terminal values, table arithmetic and checks
# below are recomputed independently in this script.
. .\05-compare-audit.ps1 | Out-Null

[decimal]$omittedAssets = $bitcoin + $affiliateInvestments + $longTermGovernmentSecurities + $longTermCorporateDebtSecurities
[decimal]$minimumCash = $ttmRevenue * 0.10
[decimal]$excessAssets = $cash + $shortTermSecurities - $minimumCash + $omittedAssets
[decimal]$openingInvestedCapital = $openingDebt + $bookEquity - $excessAssets
[decimal]$debtShare = $openingDebt / $openingInvestedCapital
[decimal]$contractAnnualRunRate = ($anthropicMonthly + $googleMonthly) * 12
[decimal]$q1MidpointAnnualized = (($q1GuideLow + $q1GuideHigh) / 2) * 4

if ($omittedAssets -ne 2523) { throw "R1 source-input sum failed: $omittedAssets" }
if ($excessAssets -ne [decimal]89173.7) { throw "Corrected excess assets failed: $excessAssets" }
if ($contractAnnualRunRate -ne 48240) { throw "R2 contract run-rate check failed: $contractAnnualRunRate" }
if ($q1MidpointAnnualized -ne 140000) { throw "C1 guide annualization failed: $q1MidpointAnnualized" }

# Confirm C1's P1 segment allocations, including the O2/O4 shared driver path.
$expectedP1 = [ordered]@{
    O1=@([decimal]8000,[decimal]25000,[decimal]107000)
    O2=@([decimal]7500,[decimal]24000,[decimal]108500)
    O3=@([decimal]7500,[decimal]23000,[decimal]109500)
    O4=@([decimal]7500,[decimal]24000,[decimal]108500)
    O5=@([decimal]6500,[decimal]20000,[decimal]25000)
}

function Absolute([decimal]$value) {
    if ($value -lt 0) { return -$value }
    return $value
}

function Round-Cents([decimal]$value) {
    return [decimal]::Round($value, 2, [System.MidpointRounding]::AwayFromZero)
}

function Recompute-Case([string]$id, [object]$result) {
    $case = $spcxCases[$id]
    [decimal]$denominator = 1
    [decimal]$pvExplicit = 0
    [decimal]$expectedSegmentRevenueSpace = $expectedP1[$id][0]
    [decimal]$expectedSegmentRevenueConnectivity = $expectedP1[$id][1]
    [decimal]$expectedSegmentRevenueSi = $expectedP1[$id][2]

    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        if ($period -gt 1) {
            $expectedSegmentRevenueSpace *= (1 + [decimal]$case.Segments.Space.Growth[$period-2])
            $expectedSegmentRevenueConnectivity *= (1 + [decimal]$case.Segments.Connectivity.Growth[$period-2])
            $expectedSegmentRevenueSi *= (1 + [decimal]$case.Segments.SI.Growth[$period-2])
        }
        [decimal]$expectedRevenue = $expectedSegmentRevenueSpace + $expectedSegmentRevenueConnectivity + $expectedSegmentRevenueSi
        [decimal]$expectedOi = ($expectedSegmentRevenueSpace * $case.Segments.Space.Margin[$i]) +
            ($expectedSegmentRevenueConnectivity * $case.Segments.Connectivity.Margin[$i]) +
            ($expectedSegmentRevenueSi * $case.Segments.SI.Margin[$i])
        $row = $result.Rows[$i]
        if ((Absolute ($expectedRevenue - $row.Revenue)) -gt [decimal]0.000001) { throw "$id P$period revenue driver mismatch" }
        if ((Absolute ($expectedOi - $row.OperatingIncome)) -gt [decimal]0.000001) { throw "$id P$period OI driver mismatch" }
        if ($row.BalanceCheck -ne 0) { throw "$id P$period balance sheet mismatch" }
        [decimal]$ownerIdentity = $row.NetIncome - $row.NetInvestment + $row.Borrowing
        if ((Absolute ($ownerIdentity - $row.OwnerCashFlow)) -gt [decimal]0.000001) { throw "$id P$period owner cash-flow mismatch" }
        $denominator *= (1 + $r)
        $pvExplicit += $row.OwnerCashFlow / $denominator
    }

    $p10 = $result.Rows[9]
    [decimal]$p11Revenue = $p10.Revenue * (1 + $g)
    [decimal]$p11Margin = $p10.OperatingIncome / $p10.Revenue
    [decimal]$p11OperatingIncome = $p11Revenue * $p11Margin
    [decimal]$p11Nopat = $p11OperatingIncome * (1 - $taxRate)
    [decimal]$p11NetInvestment = ($g / $result.R) * $p11Nopat
    [decimal]$p11PretaxIncome = $p11OperatingIncome - ($p10.Debt * $interestRate)
    [decimal]$p11Tax = 0
    if ($p11PretaxIncome -gt 0) { $p11Tax = $p11PretaxIncome * $taxRate }
    [decimal]$p11NetIncome = $p11PretaxIncome - $p11Tax
    [decimal]$p11Borrowing = $debtShare * $p11NetInvestment
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($r - $g)
    [decimal]$pvTerminal = $terminalValue / $denominator
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$equity = $unflooredEquity
    if ($equity -lt 0) { $equity = 0 }
    [decimal]$perShare = $equity / $shares

    if ((Absolute ($pvExplicit - $result.PvExplicit)) -gt [decimal]0.000001) { throw "$id explicit PV mismatch" }
    if ((Absolute ($p11NetInvestment - $result.P11NetInvestment)) -gt [decimal]0.000001) { throw "$id P11 reinvestment mismatch" }
    if ((Absolute ($terminalValue - $result.TerminalValue)) -gt [decimal]0.000001) { throw "$id terminal-value mismatch" }
    if ((Absolute ($perShare - $result.PerShare)) -gt [decimal]0.000001) { throw "$id per-share mismatch" }
    if ((Absolute ($perShare - $earlierPreciseValue[$id])) -gt [decimal]0.00005) { throw "$id earlier-stage comparison failed" }

    [decimal]$moatOiShare = 0
    if ($id -eq 'O1' -or $id -eq 'O2') {
        $moatOiShare = ($p10.SegmentOI.Space + $p10.SegmentOI.Connectivity) / $p10.OperatingIncome
    } elseif ($id -eq 'O3') {
        $moatOiShare = $p10.SegmentOI.SI / $p10.OperatingIncome
    }

    return [pscustomobject]@{
        Id=$id; PerShare=$perShare; PvExplicit=$pvExplicit; P11Nopat=$p11Nopat
        P11NetInvestment=$p11NetInvestment; P11OwnerCashFlow=$p11OwnerCashFlow
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; MoatOiShare=$moatOiShare
    }
}

$review = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $review[$id] = Recompute-Case $id $compare[$id].Base
}

# O6 was not changed, but include it in the final-table integrity checks.
[decimal]$probabilitySum = 0
[decimal]$weightedPrecise = 0
[decimal]$weightedFromPrinted = 0
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
    $probabilitySum += $probability[$id]
    [decimal]$value = 0
    if ($id -ne 'O6') { $value = $review[$id].PerShare }
    $weightedPrecise += $probability[$id] * $value
    $weightedFromPrinted += $probability[$id] * $printedValue[$id]
    if ([string]::IsNullOrWhiteSpace($name[$id])) { throw "$id missing name" }
    if (($probability[$id] * 20) -ne [decimal]::Truncate($probability[$id] * 20)) { throw "$id probability not in 0.05 steps" }
    if ((Round-Cents $value) -ne $printedValue[$id]) { throw "$id printed value mismatch" }
}
if ((Absolute ($probabilitySum - 1)) -gt [decimal]0.000000001) { throw "Probability sum failed: $probabilitySum" }
if ((Round-Cents $weightedPrecise) -ne [decimal]28.72) { throw "Precise weighted-value rounding failed: $weightedPrecise" }
if ((Round-Cents $weightedFromPrinted) -ne [decimal]28.72) { throw "Printed-table weighted-value rounding failed: $weightedFromPrinted" }

# Reproduce the compare-stage weighted effect against the refute conclusion.
[decimal]$refuteWeighted = 20.0189
[decimal]$c1Effect = $weightedPrecise - $refuteWeighted
if ((Round-Cents $c1Effect) -ne [decimal]8.70) { throw "C1 effect failed: $c1Effect" }

# Reweight the sequential refute-stage result sets instead of relying on their
# printed effects, then verify every applied finding's signed weighted effect.
function Weight-RefuteSet([object]$set) {
    [decimal]$answer = 0
    foreach ($id in @('O1','O2','O3','O4','O5')) {
        $answer += $probability[$id] * $set[$id].PerShare
    }
    return $answer
}
[decimal]$reviewOriginalWeighted = Weight-RefuteSet $original
[decimal]$reviewAfterR1Weighted = Weight-RefuteSet $afterR1
[decimal]$reviewAfterR2Weighted = Weight-RefuteSet $afterR2
[decimal]$reviewAfterR3Weighted = Weight-RefuteSet $correctedBase
[decimal]$r1Effect = $reviewAfterR1Weighted - $reviewOriginalWeighted
[decimal]$r2Effect = $reviewAfterR2Weighted - $reviewAfterR1Weighted
[decimal]$r3Effect = $reviewAfterR3Weighted - $reviewAfterR2Weighted
if ((Round-Cents $r1Effect) -ne [decimal]0.23) { throw "R1 effect failed: $r1Effect" }
if ((Round-Cents $r2Effect) -ne [decimal]1.31) { throw "R2 effect failed: $r2Effect" }
if ((Round-Cents $r3Effect) -ne [decimal]-1.07) { throw "R3 effect failed: $r3Effect" }

# Parse the exact final JSON payload and check its schema and table match.
$finalJson = @'
[
  {"name": "Integrated flywheel", "probability": 0.20, "fair_value": 48.32},
  {"name": "Connectivity core", "probability": 0.25, "fair_value": 15.06},
  {"name": "Terrestrial SI", "probability": 0.15, "fair_value": 74.90},
  {"name": "Tesla combination", "probability": 0.25, "fair_value": 14.50},
  {"name": "Moat erosion", "probability": 0.10, "fair_value": 4.30},
  {"name": "Financial restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@
$parsedJson = $finalJson | ConvertFrom-Json
if ($parsedJson.Count -ne 6) { throw 'Final JSON outcome count failed.' }
$ids = @('O1','O2','O3','O4','O5','O6')
for ($i = 0; $i -lt $parsedJson.Count; $i++) {
    $id = $ids[$i]
    $propertyNames = @($parsedJson[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "$id JSON schema failed" }
    if ($parsedJson[$i].name -ne $name[$id]) { throw "$id JSON name mismatch" }
    if ([decimal]$parsedJson[$i].probability -ne $probability[$id]) { throw "$id JSON probability mismatch" }
    if ([decimal]$parsedJson[$i].fair_value -ne $printedValue[$id]) { throw "$id JSON value mismatch" }
}

Write-Output ("Known decimal check: {0:N2} + {1:N2} = {2:N2}" -f $knownLeft,$knownRight,($knownLeft+$knownRight))
Write-Output ("R1: omitted assets={0:N1}; excess assets={1:N1}; IC={2:N1}; L={3:P6}" -f $omittedAssets,$excessAssets,$openingInvestedCapital,$debtShare)
Write-Output ("R2: contract annual run rate={0:N1}; C1: guide midpoint annualized={1:N1}" -f $contractAnnualRunRate,$q1MidpointAnnualized)
Write-Output ("Applied effects: R1={0:+0.000000;-0.000000}; R2={1:+0.000000;-0.000000}; R3={2:+0.000000;-0.000000}; C1={3:+0.000000;-0.000000}" -f $r1Effect,$r2Effect,$r3Effect,$c1Effect)
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $x = $review[$id]
    Write-Output ("{0}: value={1:N6}; explicit PV={2:N1}; P11 NOPAT={3:N1}; P11 net investment={4:N1}; P11 OCF={5:N1}; TV={6:N1}; PV TV={7:N1}; equity={8:N1}; moat OI share={9:P4}" -f $id,$x.PerShare,$x.PvExplicit,$x.P11Nopat,$x.P11NetInvestment,$x.P11OwnerCashFlow,$x.TerminalValue,$x.PvTerminal,$x.UnflooredEquity,$x.MoatOiShare)
}
Write-Output ("Probability sum={0:N12}; weighted precise={1:N6}; weighted from printed table={2:N6}; both round to={3:N2}; C1 effect={4:+0.000000;-0.000000}" -f $probabilitySum,$weightedPrecise,$weightedFromPrinted,(Round-Cents $weightedPrecise),$c1Effect)
Write-Output ("Final JSON parsed with {0} outcomes and exact name/probability/fair_value schema." -f $parsedJson.Count)
