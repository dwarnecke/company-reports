$ErrorActionPreference = 'Stop'

# USD millions apart from per-share values. Outside estimates below are diagnostics only.
# S&P Global Market Intelligence snapshot, Simply Wall St (November 27, 2026),
# with MarketScreener annual income statement precision and below-EBIT lines.
$consensusRevenue = [decimal[]]@(36.77, 134.1, 605.0)
$consensusNetIncome = [decimal[]]@(-435.4, -354.5, -148.8)
$consensusEbit = [decimal[]]@(-507.7, -417.8, -243.8)
$consensusPretax = [decimal[]]@(-434.1, -381.8, -95.74)
$displayedConsensusEps = [decimal[]]@(-4.47,-3.56,-1.53)
$actualNineRevenue = [decimal]24.308
$actualNineNetIncome = [decimal]-325.522
$actualNineEbit = [decimal]-377.562
$actualNinePretax = [decimal]-323.649

# Simply Wall St's published discount rate, five-year-yield proxy for its terminal
# convention, and filed October basic shares as a proxy for shares on issue.
$swsDiscountRate = [decimal]0.0784
$swsStableYieldProxy = [decimal]0.0391
$basicShareProxy = [decimal]97.000813
$swsPublishedTerminal = [decimal]30900
$swsPublishedLastAnnualPv = [decimal]550.2
$swsPublishedValue = [decimal]173.66

# Use precisely the Refute engine and corrections for the base and bridge runs.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

function ConvertTo-ValuationPeriods([decimal[]]$Annual, [decimal]$NineMonths) {
    $december2026 = ($Annual[0] - $NineMonths) / 3
    return @(($december2026 + $Annual[1] * 11 / 12), (($Annual[1] + $Annual[2] * 11) / 12))
}
$known = ConvertTo-ValuationPeriods @(120,240,360) 90
if ($known[0] -ne 230 -or $known[1] -ne 350) { throw 'Known-answer calendar check failed.' }
if ((Get-DiscountDenominator ([decimal]0.1) 2) -ne [decimal]1.21) {
    throw 'Known-answer discount check failed.'
}
'Known-answer calendar and discount checks passed.'

$revenueOnRunDates = ConvertTo-ValuationPeriods $consensusRevenue $actualNineRevenue
$incomeOnRunDates = ConvertTo-ValuationPeriods $consensusNetIncome $actualNineNetIncome
$ebitOnRunDates = ConvertTo-ValuationPeriods $consensusEbit $actualNineEbit
$pretaxOnRunDates = ConvertTo-ValuationPeriods $consensusPretax $actualNinePretax

$baseRuns = @{}
[decimal]$totalWeight = $distressProbability
foreach ($key in $cases.Keys) {
    $baseRuns[$key] = Measure-Outcome $key $discountRate $false $false $true $true $true
    $totalWeight += $cases[$key].Probability
}
if ($totalWeight -ne 1) { throw 'Unconditional valuation weights do not sum to one.' }
$solventWeight = 1 - $distressProbability

for ($index = 0; $index -lt 2; $index++) {
    $rowA = $baseRuns.A.Rows[$index]
    [decimal]$weightedRevenue = 0
    [decimal]$weightedIncome = 0
    [decimal]$weightedEconomicRevenue = 0
    [decimal]$weightedOwnerCash = 0
    foreach ($key in $cases.Keys) {
        $currentRow = $baseRuns[$key].Rows[$index]
        $prob = $cases[$key].Probability
        $weightedRevenue += $prob * $currentRow.Reported
        $weightedIncome += $prob * $currentRow.NI
        $weightedEconomicRevenue += $prob * $currentRow.Recurring
        $weightedOwnerCash += $prob * $currentRow.CashToOwners
    }
    $netGap = $incomeOnRunDates[$index] - $rowA.NI
    $netMarginOnReportedRevenue = $rowA.NI / $rowA.Reported
    $scale = ($revenueOnRunDates[$index] - $rowA.Reported) * $netMarginOnReportedRevenue
    # A diagnostic of the displayed means, not an attribution of consensus investment income.
    $outsideBelowEbit = $pretaxOnRunDates[$index] - $ebitOnRunDates[$index]
    $belowEbitProxy = $outsideBelowEbit + $rowA.Interest
    $marginResidualProxy = $netGap - $belowEbitProxy - $scale
    if ([Math]::Abs($netGap - ($belowEbitProxy + $scale + $marginResidualProxy)) -gt [decimal]0.000000001) {
        throw 'Consensus gap does not reconcile.'
    }
    [pscustomobject]@{
        Period=$index+1
        ConsensusRevenue=$revenueOnRunDates[$index]; ConsensusNI=$incomeOnRunDates[$index]
        ConsensusEPS=$incomeOnRunDates[$index]/$shares
        SolventRevenue=$weightedRevenue/$solventWeight; SolventNI=$weightedIncome/$solventWeight
        SolventEPS=$weightedIncome/$solventWeight/$shares
        SolventEconomicRevenue=$weightedEconomicRevenue/$solventWeight; SolventOwnerCash=$weightedOwnerCash/$solventWeight
        ARevenue=$rowA.Reported; ANI=$rowA.NI; AEPS=$rowA.NI/$shares
        AEconomicRevenue=$rowA.Recurring; AOwnerCash=$rowA.CashToOwners
        NetGap=$netGap; ModelInterest=$rowA.Interest; OutsideBelowEbit=$outsideBelowEbit
        BasisProxy=$belowEbitProxy; ReportedNetMargin=$netMarginOnReportedRevenue
        Scale=$scale; ResidualProxy=$marginResidualProxy
    } | Format-List
}
'Native annual EPS alongside earnings divided by the run share count'
for ($i = 0; $i -lt $displayedConsensusEps.Count; $i++) {
    [pscustomobject]@{ FY=2026+$i; SourceEPS=$displayedConsensusEps[$i]; EPSOnRunShares=$consensusNetIncome[$i]/$shares }
}

function Measure-Bridge(
    [decimal]$PVRate, [decimal]$ReturnOnNewCapital, [decimal]$Denominator,
    [decimal]$GrowthOverride, [bool]$ShowNoSeparateExcess, [bool]$Unlever
) {
    $originalFace = $faceDebt
    $equityBridge = $excess
    if ($ShowNoSeparateExcess) { $equityBridge = 0 }
    if ($Unlever) {
        $faceDebt = [decimal]0
        $equityBridge -= $originalFace
    }
    [decimal]$weightedShareValue = 0
    foreach ($key in $cases.Keys) {
        $case = $cases[$key]
        $originalGrowth = $case.G
        try {
            if ($GrowthOverride -ge 0) { $case.G = $GrowthOverride }
            $run = Measure-Outcome $key $PVRate $Unlever $false $true $true $true
            # Refute linked R to the discount rate. Hold R fixed in this diagnostic
            # by adjusting only the normalized reinvestment and the QDMTT overlay.
            $reinvestmentAdjustment = (1 - $case.G / $ReturnOnNewCapital) / (1 - $case.G / $PVRate)
            $terminal = ($run.NormalTV - $run.Topup10) * $reinvestmentAdjustment + $run.Shield10 - $run.Offset10
            $equity = $equityBridge + $run.ExplicitPV + $terminal / (Get-DiscountDenominator $PVRate 10)
            $weightedShareValue += $case.Probability * [Math]::Max([decimal]0,$equity) / $Denominator
        } finally {
            $case.G = $originalGrowth
        }
    }
    # E has no going-concern cash-flow forecast and its equity recovery stays floored at zero.
    return $weightedShareValue
}

$weightedBase = Measure-Bridge $discountRate $discountRate $shares -1 $false $false
if ([Math]::Abs($weightedBase - $weighted[3]) -gt [decimal]0.000000000001) {
    throw 'Comparison base does not reproduce the corrected Refute value.'
}

$discountOnly = Measure-Bridge $swsDiscountRate $discountRate $shares -1 $false $false
$growthNext = Measure-Bridge $swsDiscountRate $discountRate $shares $swsStableYieldProxy $false $false
$shareCountNext = Measure-Bridge $swsDiscountRate $discountRate $basicShareProxy $swsStableYieldProxy $false $false
$cashPresentationNext = Measure-Bridge $swsDiscountRate $discountRate $basicShareProxy $swsStableYieldProxy $true $false
$unleveredBasis = Measure-Bridge $discountRate $discountRate $shares -1 $false $true

# Confirm consistency of the published yield proxy with the vendor's rounded terminal display.
$outsideYearTen = $swsPublishedLastAnnualPv * (Get-DiscountDenominator $swsDiscountRate 10)
$outsideTerminalCheck = $outsideYearTen * (1 + $swsStableYieldProxy) / ($swsDiscountRate - $swsStableYieldProxy)
if ([Math]::Abs($outsideTerminalCheck - $swsPublishedTerminal) -gt [decimal]75) {
    throw 'Simply Wall St terminal proxy does not reproduce the rounded terminal display.'
}

[pscustomobject]@{
    RefuteBase=$weightedBase
    SWSRate=$discountOnly; SWSRateEffect=$discountOnly-$weightedBase
    SWSGrowth=$growthNext; SWSGrowthEffect=$growthNext-$discountOnly
    SWSShares=$shareCountNext; SWSSharesEffect=$shareCountNext-$growthNext
    SWSCashPresentation=$cashPresentationNext; SWSCashPresentationEffect=$cashPresentationNext-$shareCountNext
    SWSOutsideLastCash=$outsideYearTen; SWSTerminalCheck=$outsideTerminalCheck
    SWSUnbridged=$swsPublishedValue-$cashPresentationNext
    MorningstarUnleveredProxy=$unleveredBasis; MorningstarUnleveredEffect=$unleveredBasis-$weightedBase
} | Format-List
