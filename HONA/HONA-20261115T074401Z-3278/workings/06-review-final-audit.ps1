# HONA Stage 06 final review. USD millions except per-share amounts.
# Independently rebuilds the Refute-corrected DCFs from the scenario drivers and validates
# the final outcome table and exact JSON deliverable. Valuation date: 2026-11-15.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$selfTest = [decimal]7 / [decimal]4
if ($selfTest -ne [decimal]1.75) { throw 'Decimal arithmetic self-test failed.' }

# Import only the scenario-driver register and reported comparison objects. The valuation below
# is a separate implementation and does not use Audit-Dcf or its calculated rows.
$null = . "$PSScriptRoot\04-refute-audit.ps1"

# Re-derived applied-finding inputs.
[decimal]$reviewR = [decimal]0.0515 + [decimal]0.0441
[decimal]$reviewShares = [decimal]317.7
[decimal]$reviewSharesOutstanding = [decimal]317.031836
[decimal]$reviewDividend = $reviewSharesOutstanding * [decimal]0.40
[decimal]$reviewExcessAssets = [decimal]558 - $reviewDividend
[decimal]$reviewDebtPrincipal = [decimal]16005
[decimal]$reviewDebtCarrying = [decimal]15856
[decimal]$reviewReportedIC = [decimal]12809
[decimal]$reviewPensionAsset = [decimal]9060 - [decimal]6177
[decimal]$reviewOperatingIC = $reviewReportedIC - $reviewPensionAsset
[decimal]$reviewL = $reviewDebtCarrying / $reviewOperatingIC
[decimal]$reviewOpeningWC = [decimal]2324 + [decimal]4624 + [decimal]1462 - [decimal]2931 - [decimal]1612 - [decimal]1075
[decimal[]]$reviewTrademark = @([decimal]225,[decimal]225,[decimal]225,[decimal]225,[decimal]131.25,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$reviewOldTrademark = @([decimal]225,[decimal]225,[decimal]225,[decimal]225,[decimal]225,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

# TTM rebuild retained as an untouched baseline check.
$reviewTtm = [pscustomobject]@{
    Revenue = [decimal]17404 + [decimal]13518 - [decimal]12896
    NetIncomeCommon = [decimal]2687 + [decimal]1606 - [decimal]2265
    DA = ([decimal]275+[decimal]137) + ([decimal]214+[decimal]141) - ([decimal]204+[decimal]99)
    Capex = [decimal]504 + [decimal]428 - [decimal]372
    CoreWCInvestment = [decimal]193 + ([decimal]231+[decimal]323+[decimal]95-[decimal]23-[decimal]14) - ([decimal]390+[decimal]262+[decimal]76+[decimal]57-[decimal]4)
}

function Copy-DecArray($source) { return [decimal[]]@($source | ForEach-Object { [decimal]$_ }) }

function Review-Dcf {
    param(
        [pscustomobject]$Driver,
        [decimal]$BorrowingShare,
        [decimal]$OpeningIC,
        [decimal]$ExcessAssets,
        [decimal[]]$Trademark
    )
    [decimal[][]]$growth = @(
        (Copy-DecArray $Driver.Growth[0]),
        (Copy-DecArray $Driver.Growth[1]),
        (Copy-DecArray $Driver.Growth[2])
    )
    [decimal[][]]$margin = @(
        (Copy-DecArray $Driver.Margin[0]),
        (Copy-DecArray $Driver.Margin[1]),
        (Copy-DecArray $Driver.Margin[2])
    )
    [decimal[]]$da = Copy-DecArray $Driver.DaRatio
    [decimal[]]$capex = Copy-DecArray $Driver.CapexRatio
    [decimal[]]$wc = Copy-DecArray $Driver.WcRatio
    [decimal[]]$other = Copy-DecArray $Driver.OtherRatio

    [decimal]$guidedRevenue2026 = [decimal]17716 * ([decimal]1+[decimal]0.045)
    [decimal]$guidedQ4 = $guidedRevenue2026 - [decimal]13518
    [decimal]$q4Fraction = [decimal]46/[decimal]92
    [decimal]$fy2027Fraction = [decimal]319/[decimal]365
    [decimal[]]$q3Annual = @([decimal]7136,[decimal]6060,[decimal]5380)
    [decimal]$q3AnnualTotal = [decimal]18576
    [decimal[]]$segRevenue = @(0,0,0)
    foreach ($s in 0..2) {
        [decimal]$mix = $q3Annual[$s]/$q3AnnualTotal
        $segRevenue[$s] = $q4Fraction*$guidedQ4*$mix + $fy2027Fraction*$q3Annual[$s]*([decimal]1+$growth[$s][0])
    }

    [decimal]$openingPrincipal = $reviewDebtPrincipal
    [decimal]$openingCarrying = $reviewDebtCarrying
    [decimal]$openingIC = $OpeningIC
    [decimal]$openingWC = $reviewOpeningWC
    [decimal]$df = 1
    [decimal]$pvExplicit = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    foreach ($period in 1..10) {
        [int]$i = $period-1
        if ($period -gt 1) {
            foreach ($s in 0..2) { $segRevenue[$s] *= ([decimal]1+$growth[$s][$i]) }
        }
        [decimal]$revenue = ($segRevenue | Measure-Object -Sum).Sum
        [decimal]$segmentProfit = 0
        foreach ($s in 0..2) { $segmentProfit += $segRevenue[$s]*$margin[$s][$i] }
        [decimal]$adjustedEbit = $segmentProfit - [decimal]0.008*$revenue
        [decimal]$operatingEbit = $adjustedEbit - ([decimal]0.006+[decimal]0.006+[decimal]0.005)*$revenue - $Trademark[$i]
        [decimal]$interest = $openingPrincipal*$interestRates[$i]
        [decimal]$pretax = $operatingEbit-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*$taxRates[$i] } else { 0 }
        [decimal]$ni = $pretax-$tax-[decimal]0.002*$revenue
        [decimal]$daValue = $revenue*$da[$i]
        [decimal]$capexValue = $revenue*$capex[$i]
        [decimal]$endWC = $revenue*$wc[$i]
        [decimal]$wcInvestment = $endWC-$openingWC
        [decimal]$otherInvestment = $revenue*$other[$i]
        [decimal]$netInvestment = $capexValue-$daValue+$wcInvestment+$otherInvestment
        [decimal]$netBorrowing = $BorrowingShare*$netInvestment
        [decimal]$ownerCash = $ni+$daValue-$capexValue-$wcInvestment-$otherInvestment+$netBorrowing
        [decimal]$endPrincipal = $openingPrincipal+$netBorrowing
        [decimal]$endCarrying = $openingCarrying+$netBorrowing
        [decimal]$endIC = $openingIC+$netInvestment
        [decimal]$endEquity = $endIC-$endCarrying
        [decimal]$balanceError = $endCarrying+$endEquity-$endIC
        if ([math]::Abs([double]$balanceError) -gt [math]::Abs([double]$maxBalanceError)) { $maxBalanceError=$balanceError }
        $df *= ([decimal]1+$reviewR)
        [decimal]$pv = $ownerCash/$df
        $pvExplicit += $pv
        $rows += [pscustomobject]@{Period=$period; EndDate=([datetime]'2026-11-15').AddYears($period).ToString('yyyy-MM-dd'); Revenue=$revenue
            NetIncome=$ni; OwnerCash=$ownerCash; NetBorrowing=$netBorrowing; EndPrincipal=$endPrincipal; EndCarrying=$endCarrying
            EndIC=$endIC; BalanceError=$balanceError; PV=$pv}
        $openingPrincipal=$endPrincipal; $openingCarrying=$endCarrying; $openingIC=$endIC; $openingWC=$endWC
    }

    [decimal]$g = if ($Driver.Id -eq 'O4') { 0 } else { [decimal]0.03 }
    [decimal[]]$terminalSeg = @(
        ($segRevenue[0]*([decimal]1+$g))
        ($segRevenue[1]*([decimal]1+$g))
        ($segRevenue[2]*([decimal]1+$g))
    )
    [decimal]$terminalRevenue = ($terminalSeg | Measure-Object -Sum).Sum
    [decimal]$terminalSegmentProfit = 0
    foreach ($s in 0..2) { $terminalSegmentProfit += $terminalSeg[$s]*$margin[$s][9] }
    [decimal]$terminalEbit = $terminalSegmentProfit-[decimal]0.008*$terminalRevenue-([decimal]0.006+[decimal]0.006+[decimal]0.005)*$terminalRevenue
    [decimal]$terminalInterest = $openingPrincipal*$interestRates[9]
    [decimal]$terminalPretax = $terminalEbit-$terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*$taxRates[9] } else { 0 }
    [decimal]$terminalNI = $terminalPretax-$terminalTax-[decimal]0.002*$terminalRevenue
    [decimal]$terminalDA = $terminalRevenue*$da[9]
    [decimal]$terminalCapex = $terminalRevenue*$capex[9]
    [decimal]$terminalEndWC = $terminalRevenue*$wc[9]
    [decimal]$terminalWCInvestment = $terminalEndWC-$openingWC
    [decimal]$terminalOther = $terminalRevenue*$other[9]
    [decimal]$terminalInvestment = $terminalCapex-$terminalDA+$terminalWCInvestment+$terminalOther
    [decimal]$terminalBorrowing = $BorrowingShare*$terminalInvestment
    [decimal]$terminalOwnerCash = $terminalNI+$terminalDA-$terminalCapex-$terminalWCInvestment-$terminalOther+$terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash/($reviewR-$g)
    [decimal]$pvTerminal = $terminalValue/$df
    [decimal]$equityValue = $pvExplicit+$pvTerminal+$ExcessAssets
    return [pscustomobject]@{Rows=$rows; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityValue=$equityValue
        PerShare=$equityValue/$reviewShares; TerminalOwnerCash=$terminalOwnerCash; MaxBalanceError=$maxBalanceError}
}

function Review-Set([decimal]$L,[decimal]$IC,[decimal]$Excess,[decimal[]]$Trademark) {
    $set=@{}
    foreach ($driver in $scenarios) { $set[$driver.Id]=Review-Dcf $driver $L $IC $Excess $Trademark }
    return $set
}

function Review-Weighted([hashtable]$set,[decimal]$o5Value) {
    [decimal]$answer=0
    foreach ($driver in $scenarios) { $answer += $driver.Probability*$set[$driver.Id].PerShare }
    return $answer+[decimal]0.01*$o5Value
}

[decimal]$reportedLReview = $reviewDebtCarrying/$reviewReportedIC
$reviewOriginal = Review-Set $reportedLReview $reviewReportedIC ([decimal]558) $reviewOldTrademark
$reviewAfterR1 = Review-Set $reportedLReview $reviewReportedIC ([decimal]558) $reviewTrademark
$reviewAfterR2 = Review-Set $reportedLReview $reviewReportedIC $reviewExcessAssets $reviewTrademark
$reviewFinal = Review-Set $reviewL $reviewOperatingIC $reviewExcessAssets $reviewTrademark

[decimal]$o5Df1=1+$reviewR
[decimal]$o5Df2=$o5Df1*(1+$reviewR)
[decimal]$reviewO5Unfloored=([decimal]-1137.5/$o5Df1+[decimal]-975/$o5Df2)/$reviewShares
[decimal]$reviewO5=if ($reviewO5Unfloored -gt 0) { $reviewO5Unfloored } else { 0 }

$expectedCents=@{O1=[decimal]209.02;O2=[decimal]168.50;O3=[decimal]108.13;O4=[decimal]25.92;O5=[decimal]0.00}
$probabilities=@{O1=[decimal]0.25;O2=[decimal]0.49;O3=[decimal]0.20;O4=[decimal]0.05;O5=[decimal]0.01}
[decimal]$probabilitySum=($probabilities.Values | Measure-Object -Sum).Sum
if ([math]::Abs([double]($probabilitySum-1)) -gt 1e-9) { throw 'Probability sum failed.' }

[decimal]$weightedUnrounded=Review-Weighted $reviewFinal $reviewO5
[decimal]$weightedFromTable=0
foreach ($id in 'O1','O2','O3','O4','O5') { $weightedFromTable += $probabilities[$id]*$expectedCents[$id] }

# Exact JSON deliverable validation: bare array, five objects, only the requested fields,
# and values matching the final rounded table.
$jsonText = @'
[
  {"name": "Platform compounding", "probability": 0.25, "fair_value": 209.02},
  {"name": "Installed-base conversion", "probability": 0.49, "fair_value": 168.50},
  {"name": "Supplier trap", "probability": 0.20, "fair_value": 108.13},
  {"name": "Franchise erosion", "probability": 0.05, "fair_value": 25.92},
  {"name": "Debt restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$json = $jsonText | ConvertFrom-Json
if ($json.Count -ne 5) { throw 'JSON outcome count failed.' }
$names=@('Platform compounding','Installed-base conversion','Supplier trap','Franchise erosion','Debt restructuring')
$ids=@('O1','O2','O3','O4','O5')
foreach ($i in 0..4) {
    $fields=@($json[$i].PSObject.Properties.Name | Sort-Object)
    if (($fields -join ',') -ne 'fair_value,name,probability') { throw "JSON schema failed at index $i." }
    if ($json[$i].name -ne $names[$i]) { throw "JSON name failed at index $i." }
    if ([decimal]$json[$i].probability -ne $probabilities[$ids[$i]]) { throw "JSON probability failed at index $i." }
    if ([decimal]$json[$i].fair_value -ne $expectedCents[$ids[$i]]) { throw "JSON fair value failed at index $i." }
}

Write-Output 'RE-DERIVED CORRECTION INPUTS'
[pscustomobject]@{R=$reviewR; Dividend=$reviewDividend; ExcessAssets=$reviewExcessAssets; PensionAsset=$reviewPensionAsset
    OperatingIC=$reviewOperatingIC; DebtPrincipal=$reviewDebtPrincipal; DebtCarrying=$reviewDebtCarrying; L=$reviewL
    TrademarkP5=$reviewTrademark[4]} | Format-List
$reviewTtm | Format-List

Write-Output 'INDEPENDENT OUTCOME RECOMPUTATION'
foreach ($driver in $scenarios) {
    [decimal]$reviewValue=$reviewFinal[$driver.Id].PerShare
    [decimal]$priorValue=$corrected[$driver.Id].PerShare
    [pscustomobject]@{ID=$driver.Id; PriorUnrounded=$priorValue; ReviewUnrounded=$reviewValue; Difference=$reviewValue-$priorValue
        ReviewRounded=[math]::Round([double]$reviewValue,2,[MidpointRounding]::AwayFromZero); ExpectedRounded=$expectedCents[$driver.Id]
        PVExplicit=$reviewFinal[$driver.Id].PVExplicit; PVTerminal=$reviewFinal[$driver.Id].PVTerminal
        MaxBalanceError=$reviewFinal[$driver.Id].MaxBalanceError; P1End=$reviewFinal[$driver.Id].Rows[0].EndDate; P10End=$reviewFinal[$driver.Id].Rows[9].EndDate} | Format-List
}
[pscustomobject]@{O5Unfloored=$reviewO5Unfloored; O5Floored=$reviewO5; ProbabilitySum=$probabilitySum
    WeightedUnrounded=$weightedUnrounded; WeightedRounded=[math]::Round([double]$weightedUnrounded,2,[MidpointRounding]::AwayFromZero)
    WeightedFromRoundedTable=$weightedFromTable; WeightedTableRounded=[math]::Round([double]$weightedFromTable,2,[MidpointRounding]::AwayFromZero)} | Format-List

Write-Output 'APPLIED-FINDING EFFECT RECHECK'
foreach ($driver in $scenarios) {
    [pscustomobject]@{ID=$driver.Id
        R1=$reviewAfterR1[$driver.Id].PerShare-$reviewOriginal[$driver.Id].PerShare
        R2=$reviewAfterR2[$driver.Id].PerShare-$reviewAfterR1[$driver.Id].PerShare
        R3=$reviewFinal[$driver.Id].PerShare-$reviewAfterR2[$driver.Id].PerShare} | Format-List
}
[pscustomobject]@{R1Weighted=(Review-Weighted $reviewAfterR1 $reviewO5)-(Review-Weighted $reviewOriginal $reviewO5)
    R2Weighted=(Review-Weighted $reviewAfterR2 $reviewO5)-(Review-Weighted $reviewAfterR1 $reviewO5)
    R3Weighted=(Review-Weighted $reviewFinal $reviewO5)-(Review-Weighted $reviewAfterR2 $reviewO5)} | Format-List

Write-Output 'VALIDATED JSON'
Write-Output $jsonText
