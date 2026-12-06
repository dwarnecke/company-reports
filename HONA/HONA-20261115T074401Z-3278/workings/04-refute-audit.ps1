# HONA Stage 04 refutation audit. All monetary amounts are USD millions except per-share data.
# Valuation date: 2026-11-15. This is an independent rebuild and does not import Stage 03.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$selfTest = [decimal]7 / [decimal]4
if ($selfTest -ne [decimal]1.75) { throw 'Decimal arithmetic self-test failed.' }

function Dec([double]$x) { return [decimal]$x }
function Decimal-Array([decimal[]]$x) { return [decimal[]]@($x) }

# Common constants re-derived from the primary sources.
[decimal]$treasury10y = [decimal]0.0515
[decimal]$impliedErp = [decimal]0.0441
[decimal]$r = $treasury10y + $impliedErp
[decimal]$terminalGrowth = [decimal]0.03
[decimal]$sharesDiluted = [decimal]317.7
[decimal]$sharesOutstanding = [decimal]317.031836
[decimal]$declaredDividendPerShare = [decimal]0.40
[decimal]$declaredDividend = $sharesOutstanding * $declaredDividendPerShare
[decimal]$reportedExcessCash = [decimal]558
[decimal]$correctedExcessCash = $reportedExcessCash - $declaredDividend
[decimal]$debtPrincipal0 = [decimal]16005
[decimal]$debtCarrying0 = [decimal]15856
[decimal]$reportedInvestedCapital = [decimal]12809
[decimal]$usNetPensionAsset = [decimal]2883
[decimal]$operatingInvestedCapital = $reportedInvestedCapital - $usNetPensionAsset
[decimal]$reportedL = $debtCarrying0 / $reportedInvestedCapital
[decimal]$correctedL = $debtCarrying0 / $operatingInvestedCapital
[decimal]$openingWorkingCapital = [decimal]2324 + [decimal]4624 + [decimal]1462 - [decimal]2931 - [decimal]1612 - [decimal]1075

# Required TTM rebuild: FY2025 + 2026 YTD - 2025 YTD.
$ttm = [pscustomobject]@{
    Revenue = [decimal]17404 + [decimal]13518 - [decimal]12896
    NetIncomeCommon = [decimal]2687 + [decimal]1606 - [decimal]2265
    DA = ([decimal]275 + [decimal]137) + ([decimal]214 + [decimal]141) - ([decimal]204 + [decimal]99)
    Capex = [decimal]504 + [decimal]428 - [decimal]372
    CoreWCInvestment = [decimal]193 + ([decimal]231 + [decimal]323 + [decimal]95 - [decimal]23 - [decimal]14) - ([decimal]390 + [decimal]262 + [decimal]76 + [decimal]57 - [decimal]4)
}
$ttm | Add-Member -NotePropertyName OwnerCashBeforeOtherAndBorrowing -NotePropertyValue ($ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttm.CoreWCInvestment)

# Period-one timing: one-half of Q4 2026 plus 319/365 of FY2027.
[decimal]$adjusted2025Revenue = [decimal]17716
[decimal]$guidanceGrowthMid = [decimal]0.045
[decimal]$guided2026Revenue = $adjusted2025Revenue * (1 + $guidanceGrowthMid)
[decimal]$guidedQ4Revenue = $guided2026Revenue - [decimal]13518
[decimal]$q4Remaining = [decimal]46 / [decimal]92
[decimal]$nextYearFraction = [decimal]319 / [decimal]365
[decimal[]]$q3AnnualSegmentRevenue = @([decimal]7136, [decimal]6060, [decimal]5380)
[decimal]$q3AnnualRevenue = ($q3AnnualSegmentRevenue | Measure-Object -Sum).Sum
[decimal[]]$q3Mix = @(
    $q3AnnualSegmentRevenue[0] / $q3AnnualRevenue
    $q3AnnualSegmentRevenue[1] / $q3AnnualRevenue
    $q3AnnualSegmentRevenue[2] / $q3AnnualRevenue
)

function Scenario {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$EsGrowth, [decimal[]]$EpGrowth, [decimal[]]$CsGrowth,
        [decimal[]]$EsMargin, [decimal[]]$EpMargin, [decimal[]]$CsMargin,
        [decimal[]]$DaRatio, [decimal[]]$CapexRatio, [decimal[]]$WcRatio, [decimal[]]$OtherRatio
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Growth=@($EsGrowth,$EpGrowth,$CsGrowth); Margin=@($EsMargin,$EpMargin,$CsMargin)
        DaRatio=$DaRatio; CapexRatio=$CapexRatio; WcRatio=$WcRatio; OtherRatio=$OtherRatio
    }
}

$O1 = Scenario 'O1' 'Platform compounding' (Dec .25) `
    @((Dec .08),(Dec .08),(Dec .075),(Dec .07),(Dec .065),(Dec .05),(Dec .045),(Dec .04),(Dec .035),(Dec .03)) `
    @((Dec .07),(Dec .08),(Dec .075),(Dec .07),(Dec .06),(Dec .05),(Dec .045),(Dec .04),(Dec .035),(Dec .03)) `
    @((Dec .09),(Dec .09),(Dec .08),(Dec .075),(Dec .065),(Dec .05),(Dec .045),(Dec .04),(Dec .035),(Dec .03)) `
    @((Dec .310),(Dec .313),(Dec .316),(Dec .319),(Dec .322),(Dec .324),(Dec .325),(Dec .325),(Dec .325),(Dec .325)) `
    @((Dec .170),(Dec .185),(Dec .200),(Dec .210),(Dec .220),(Dec .225),(Dec .230),(Dec .230),(Dec .230),(Dec .230)) `
    @((Dec .285),(Dec .290),(Dec .295),(Dec .300),(Dec .302),(Dec .303),(Dec .305),(Dec .305),(Dec .305),(Dec .305)) `
    @((Dec .027),(Dec .028),(Dec .029),(Dec .029),(Dec .028),(Dec .027),(Dec .026),(Dec .025),(Dec .025),(Dec .025)) `
    @((Dec .038),(Dec .040),(Dec .040),(Dec .038),(Dec .035),(Dec .033),(Dec .032),(Dec .032),(Dec .032),(Dec .032)) `
    @((Dec .160),(Dec .160),(Dec .155),(Dec .150),(Dec .145),(Dec .140),(Dec .135),(Dec .130),(Dec .130),(Dec .130)) `
    @((Dec .015),(Dec .012),(Dec .010),(Dec .008),(Dec .006),(Dec .005),(Dec .004),(Dec .004),(Dec .004),(Dec .004))

$O2 = Scenario 'O2' 'Installed-base conversion' (Dec .49) `
    @((Dec .06),(Dec .06),(Dec .055),(Dec .05),(Dec .045),(Dec .04),(Dec .035),(Dec .032),(Dec .03),(Dec .03)) `
    @((Dec .05),(Dec .055),(Dec .05),(Dec .045),(Dec .04),(Dec .035),(Dec .032),(Dec .03),(Dec .03),(Dec .03)) `
    @((Dec .06),(Dec .06),(Dec .055),(Dec .05),(Dec .045),(Dec .04),(Dec .035),(Dec .032),(Dec .03),(Dec .03)) `
    @((Dec .305),(Dec .306),(Dec .307),(Dec .308),(Dec .309),(Dec .310),(Dec .310),(Dec .310),(Dec .310),(Dec .310)) `
    @((Dec .165),(Dec .175),(Dec .185),(Dec .190),(Dec .195),(Dec .200),(Dec .200),(Dec .200),(Dec .200),(Dec .200)) `
    @((Dec .285),(Dec .286),(Dec .287),(Dec .288),(Dec .289),(Dec .290),(Dec .290),(Dec .290),(Dec .290),(Dec .290)) `
    @((Dec .026),(Dec .027),(Dec .027),(Dec .027),(Dec .026),(Dec .026),(Dec .025),(Dec .025),(Dec .025),(Dec .025)) `
    @((Dec .036),(Dec .038),(Dec .037),(Dec .035),(Dec .033),(Dec .031),(Dec .030),(Dec .030),(Dec .030),(Dec .030)) `
    @((Dec .160),(Dec .160),(Dec .158),(Dec .155),(Dec .150),(Dec .148),(Dec .145),(Dec .140),(Dec .140),(Dec .140)) `
    @((Dec .012),(Dec .010),(Dec .008),(Dec .007),(Dec .006),(Dec .005),(Dec .004),(Dec .004),(Dec .004),(Dec .004))

$O3 = Scenario 'O3' 'Supplier trap' (Dec .20) `
    @((Dec .03),(Dec .02),(Dec .02),(Dec .025),(Dec .03),(Dec .035),(Dec .035),(Dec .032),(Dec .03),(Dec .03)) `
    @((Dec .01),(Dec .00),(Dec .01),(Dec .02),(Dec .025),(Dec .03),(Dec .03),(Dec .03),(Dec .03),(Dec .03)) `
    @((Dec .02),(Dec .01),(Dec .015),(Dec .025),(Dec .03),(Dec .035),(Dec .035),(Dec .032),(Dec .03),(Dec .03)) `
    @((Dec .250),(Dec .245),(Dec .245),(Dec .250),(Dec .255),(Dec .260),(Dec .265),(Dec .270),(Dec .275),(Dec .280)) `
    @((Dec .080),(Dec .070),(Dec .080),(Dec .090),(Dec .100),(Dec .110),(Dec .120),(Dec .130),(Dec .140),(Dec .150)) `
    @((Dec .230),(Dec .225),(Dec .225),(Dec .230),(Dec .235),(Dec .240),(Dec .245),(Dec .250),(Dec .255),(Dec .260)) `
    @((Dec .027),(Dec .029),(Dec .030),(Dec .031),(Dec .031),(Dec .030),(Dec .029),(Dec .028),(Dec .027),(Dec .027)) `
    @((Dec .040),(Dec .043),(Dec .043),(Dec .041),(Dec .038),(Dec .035),(Dec .032),(Dec .030),(Dec .030),(Dec .030)) `
    @((Dec .180),(Dec .200),(Dec .210),(Dec .210),(Dec .200),(Dec .190),(Dec .180),(Dec .170),(Dec .170),(Dec .170)) `
    @((Dec .020),(Dec .020),(Dec .018),(Dec .015),(Dec .012),(Dec .010),(Dec .008),(Dec .007),(Dec .006),(Dec .006))

$O4 = Scenario 'O4' 'Franchise erosion' (Dec .05) `
    @((Dec -.02),(Dec -.02),(Dec -.01),(Dec .00),(Dec .00),(Dec .00),(Dec .00),(Dec .00),(Dec .00),(Dec .00)) `
    @((Dec -.03),(Dec -.03),(Dec -.02),(Dec -.01),(Dec .00),(Dec .00),(Dec .00),(Dec .00),(Dec .00),(Dec .00)) `
    @((Dec -.01),(Dec -.02),(Dec -.02),(Dec -.01),(Dec .00),(Dec .00),(Dec .00),(Dec .00),(Dec .00),(Dec .00)) `
    @((Dec .200),(Dec .190),(Dec .180),(Dec .170),(Dec .170),(Dec .175),(Dec .180),(Dec .185),(Dec .190),(Dec .190)) `
    @((Dec .030),(Dec .010),(Dec .000),(Dec .000),(Dec .010),(Dec .020),(Dec .030),(Dec .040),(Dec .050),(Dec .050)) `
    @((Dec .180),(Dec .170),(Dec .160),(Dec .150),(Dec .150),(Dec .155),(Dec .160),(Dec .165),(Dec .170),(Dec .170)) `
    @((Dec .028),(Dec .029),(Dec .030),(Dec .030),(Dec .029),(Dec .028),(Dec .027),(Dec .026),(Dec .025),(Dec .025)) `
    @((Dec .025),(Dec .022),(Dec .020),(Dec .020),(Dec .021),(Dec .022),(Dec .023),(Dec .024),(Dec .025),(Dec .025)) `
    @((Dec .150),(Dec .145),(Dec .140),(Dec .135),(Dec .130),(Dec .130),(Dec .130),(Dec .135),(Dec .140),(Dec .140)) `
    @((Dec .030),(Dec .025),(Dec .020),(Dec .015),(Dec .012),(Dec .010),(Dec .009),(Dec .008),(Dec .008),(Dec .008))

$scenarios = @($O1,$O2,$O3,$O4)
[decimal[]]$taxRates = @((Dec .190),(Dec .195),(Dec .200),(Dec .205),(Dec .210),(Dec .210),(Dec .210),(Dec .210),(Dec .210),(Dec .210))
[decimal[]]$interestRates = @((Dec .050),(Dec .050),(Dec .051),(Dec .052),(Dec .053),(Dec .054),(Dec .054),(Dec .054),(Dec .054),(Dec .054))
[decimal]$corporateRatio = [decimal]0.008
[decimal]$sbcRatio = [decimal]0.006
[decimal]$amortRatio = [decimal]0.006
[decimal]$environmentRatio = [decimal]0.005
[decimal]$nciRatio = [decimal]0.002
[decimal[]]$modeledTrademark = @([decimal]225,[decimal]225,[decimal]225,[decimal]225,[decimal]225,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$correctTrademark = @([decimal]225,[decimal]225,[decimal]225,[decimal]225,[decimal]131.25,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

function Audit-Dcf {
    param(
        [pscustomobject]$Scenario,
        [decimal]$BorrowingShare,
        [decimal]$OpeningIC,
        [decimal]$ExcessAssets,
        [decimal[]]$Trademark,
        [decimal]$DiscountRate = $r,
        [switch]$PreFade
    )
    [decimal[][]]$growth = @(
        (Decimal-Array $Scenario.Growth[0]), (Decimal-Array $Scenario.Growth[1]), (Decimal-Array $Scenario.Growth[2])
    )
    [decimal[][]]$margin = @(
        (Decimal-Array $Scenario.Margin[0]), (Decimal-Array $Scenario.Margin[1]), (Decimal-Array $Scenario.Margin[2])
    )
    [decimal[]]$daRatio = Decimal-Array $Scenario.DaRatio
    [decimal[]]$capexRatio = Decimal-Array $Scenario.CapexRatio
    [decimal[]]$wcRatio = Decimal-Array $Scenario.WcRatio
    [decimal[]]$otherRatio = Decimal-Array $Scenario.OtherRatio
    if ($PreFade) {
        foreach ($i in 5..9) {
            foreach ($segment in 0..2) { $growth[$segment][$i]=$growth[$segment][4]; $margin[$segment][$i]=$margin[$segment][4] }
            $daRatio[$i]=$daRatio[4]; $capexRatio[$i]=$capexRatio[4]; $wcRatio[$i]=$wcRatio[4]; $otherRatio[$i]=$otherRatio[4]
        }
    }

    [decimal[]]$segmentRevenue = @(0,0,0)
    foreach ($segment in 0..2) {
        [decimal]$remaining2026 = $q4Remaining * $guidedQ4Revenue * $q3Mix[$segment]
        [decimal]$annual2027 = $q3AnnualSegmentRevenue[$segment] * (1 + $growth[$segment][0])
        $segmentRevenue[$segment] = $remaining2026 + $nextYearFraction * $annual2027
    }

    # Principal debt drives contractual interest; carrying debt is separately rolled for the balance sheet.
    [decimal]$openingDebtPrincipal = $debtPrincipal0
    [decimal]$openingDebtCarrying = $debtCarrying0
    [decimal]$openingWC = $openingWorkingCapital
    [decimal]$openingInvestedCapital = $OpeningIC
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    foreach ($period in 1..10) {
        [int]$i = $period - 1
        if ($period -gt 1) {
            foreach ($segment in 0..2) { $segmentRevenue[$segment] *= (1 + $growth[$segment][$i]) }
        }
        [decimal]$revenue = ($segmentRevenue | Measure-Object -Sum).Sum
        [decimal]$segmentProfit = 0
        foreach ($segment in 0..2) { $segmentProfit += $segmentRevenue[$segment] * $margin[$segment][$i] }
        [decimal]$adjustedEbit = $segmentProfit - $corporateRatio*$revenue
        [decimal]$normalizedOperatingEbit = $adjustedEbit - ($sbcRatio+$amortRatio+$environmentRatio)*$revenue - $Trademark[$i]
        [decimal]$interest = $openingDebtPrincipal*$interestRates[$i]
        [decimal]$pretax = $normalizedOperatingEbit-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*$taxRates[$i] } else { 0 }
        [decimal]$netIncomeCommon = $pretax-$tax-$nciRatio*$revenue
        [decimal]$da = $revenue*$daRatio[$i]
        [decimal]$capex = $revenue*$capexRatio[$i]
        [decimal]$endingWC = $revenue*$wcRatio[$i]
        [decimal]$wcInvestment = $endingWC-$openingWC
        [decimal]$otherReinvestment = $revenue*$otherRatio[$i]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$otherReinvestment
        [decimal]$netBorrowing = $BorrowingShare*$netInvestment
        [decimal]$ownerCash = $netIncomeCommon+$da-$capex-$wcInvestment-$otherReinvestment+$netBorrowing
        [decimal]$endingDebtPrincipal = $openingDebtPrincipal+$netBorrowing
        [decimal]$endingDebtCarrying = $openingDebtCarrying+$netBorrowing
        [decimal]$endingIC = $openingInvestedCapital+$netInvestment
        [decimal]$endingEquityCapital = $endingIC-$endingDebtCarrying
        [decimal]$balanceCheck = $endingDebtCarrying+$endingEquityCapital-$endingIC
        $discountFactor *= (1+$DiscountRate)
        [decimal]$pv = $ownerCash/$discountFactor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$period; EndDate=([datetime]'2026-11-15').AddYears($period).ToString('yyyy-MM-dd')
            ES=$segmentRevenue[0]; EP=$segmentRevenue[1]; CS=$segmentRevenue[2]; Revenue=$revenue
            AdjustedEBIT=$adjustedEbit; NormalizedOperatingEBIT=$normalizedOperatingEbit
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncomeCommon=$netIncomeCommon
            DA=$da; Capex=$capex; EndWC=$endingWC; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            EndDebtPrincipal=$endingDebtPrincipal; EndDebtCarrying=$endingDebtCarrying; EndIC=$endingIC
            EndEquityCapital=$endingEquityCapital; BalanceCheck=$balanceCheck; PV=$pv
        }
        $openingDebtPrincipal=$endingDebtPrincipal; $openingDebtCarrying=$endingDebtCarrying
        $openingWC=$endingWC; $openingInvestedCapital=$endingIC
    }

    [decimal]$g = if ($Scenario.Id -eq 'O4') { 0 } else { $terminalGrowth }
    [decimal[]]$terminalSegmentRevenue = @(
        $segmentRevenue[0]*(1+$g)
        $segmentRevenue[1]*(1+$g)
        $segmentRevenue[2]*(1+$g)
    )
    [decimal]$terminalRevenue = ($terminalSegmentRevenue | Measure-Object -Sum).Sum
    [decimal]$terminalSegmentProfit = 0
    foreach ($segment in 0..2) { $terminalSegmentProfit += $terminalSegmentRevenue[$segment]*$margin[$segment][9] }
    [decimal]$terminalAdjustedEbit = $terminalSegmentProfit-$corporateRatio*$terminalRevenue
    [decimal]$terminalOperatingEbit = $terminalAdjustedEbit-($sbcRatio+$amortRatio+$environmentRatio)*$terminalRevenue
    [decimal]$terminalInterest = $openingDebtPrincipal*$interestRates[9]
    [decimal]$terminalPretax = $terminalOperatingEbit-$terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax*$taxRates[9] } else { 0 }
    [decimal]$terminalNi = $terminalPretax-$terminalTax-$nciRatio*$terminalRevenue
    [decimal]$terminalDA = $terminalRevenue*$daRatio[9]
    [decimal]$terminalCapex = $terminalRevenue*$capexRatio[9]
    [decimal]$terminalWC = $terminalRevenue*$wcRatio[9]
    [decimal]$terminalWCInvestment = $terminalWC-$openingWC
    [decimal]$terminalOther = $terminalRevenue*$otherRatio[9]
    [decimal]$terminalNetInvestment = $terminalCapex-$terminalDA+$terminalWCInvestment+$terminalOther
    [decimal]$terminalNetBorrowing = $BorrowingShare*$terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNi+$terminalDA-$terminalCapex-$terminalWCInvestment-$terminalOther+$terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash/($DiscountRate-$g)
    [decimal]$pvTerminal = $terminalValue/$discountFactor
    [decimal]$equityValue = $pvExplicit+$pvTerminal+$ExcessAssets
    [decimal]$perShare = $equityValue/$sharesDiluted
    [decimal]$terminalNopat = $terminalOperatingEbit*(1-$taxRates[9])
    [decimal]$reinvestmentRate = $terminalNetInvestment/$terminalNopat
    [decimal]$ronic = if ($reinvestmentRate -ne 0) { $g/$reinvestmentRate } else { 0 }
    [decimal]$balanceSheetRonic = $terminalNopat/$openingInvestedCapital
    [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; PerShare=$perShare; EquityValue=$equityValue
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; DiscountFactor=$discountFactor
        Terminal=[pscustomobject]@{Growth=$g; Revenue=$terminalRevenue; OperatingEBIT=$terminalOperatingEbit; NOPAT=$terminalNopat
            NICommon=$terminalNi; DA=$terminalDA; Capex=$terminalCapex; WCInvestment=$terminalWCInvestment
            OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing
            OwnerCash=$terminalOwnerCash; Value=$terminalValue; ReinvestmentRate=$reinvestmentRate
            RONIC=$ronic; BalanceSheetRONIC=$balanceSheetRonic}
    }
}

function Run-Set([decimal]$L,[decimal]$IC,[decimal]$Excess,[decimal[]]$Trademark) {
    $result=@{}
    foreach ($scenario in $scenarios) { $result[$scenario.Id]=Audit-Dcf $scenario $L $IC $Excess $Trademark }
    $result
}

# Sequential corrections permit each ledger effect to reconcile exactly to the final values.
$modeled = Run-Set $reportedL $reportedInvestedCapital $reportedExcessCash $modeledTrademark
$afterTrademark = Run-Set $reportedL $reportedInvestedCapital $reportedExcessCash $correctTrademark
$afterDividend = Run-Set $reportedL $reportedInvestedCapital $correctedExcessCash $correctTrademark
$corrected = Run-Set $correctedL $operatingInvestedCapital $correctedExcessCash $correctTrademark

# Accepted policy sensitivities and fade test on the corrected schedules.
$noBorrowing=@{}; $preFade=@{}
foreach ($scenario in $scenarios) {
    $noBorrowing[$scenario.Id]=Audit-Dcf $scenario 0 $operatingInvestedCapital $correctedExcessCash $correctTrademark
    $preFade[$scenario.Id]=Audit-Dcf $scenario $correctedL $operatingInvestedCapital $correctedExcessCash $correctTrademark -PreFade
}

# O5 is the independently discounted two-year funding path; the equity floor remains binding.
[decimal]$df1=1+$r
[decimal]$df2=$df1*(1+$r)
[decimal]$o5OwnerCash1=[decimal]17500*(Dec -.065)
[decimal]$o5OwnerCash2=[decimal]15000*(Dec -.065)
[decimal]$o5Unfloored=($o5OwnerCash1/$df1+$o5OwnerCash2/$df2)/$sharesDiluted
[decimal]$o5=if ($o5Unfloored -gt 0) { $o5Unfloored } else { 0 }

[decimal]$probabilitySum=($scenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum+[decimal]0.01
if ([math]::Abs([double]($probabilitySum-1)) -gt 1e-9) { throw 'Probability audit failed.' }

function Weighted([hashtable]$set) {
    [decimal]$v=0
    foreach ($scenario in $scenarios) { $v += $scenario.Probability*$set[$scenario.Id].PerShare }
    $v+[decimal]0.01*$o5
}

Write-Output 'CONSTANTS AND BASELINE'
[pscustomobject]@{Treasury=$treasury10y; ERP=$impliedErp; R=$r; Shares=$sharesDiluted; Dividend=$declaredDividend
    ReportedExcess=$reportedExcessCash; CorrectedExcess=$correctedExcessCash; ReportedIC=$reportedInvestedCapital
    PensionAssetExcluded=$usNetPensionAsset; CorrectedIC=$operatingInvestedCapital; ReportedL=$reportedL; CorrectedL=$correctedL} | Format-List
$ttm | Format-List

Write-Output 'SEQUENTIAL VALUE AUDIT'
foreach ($scenario in $scenarios) {
    [pscustomobject]@{
        ID=$scenario.Id; Modeled=$modeled[$scenario.Id].PerShare
        AfterTrademark=$afterTrademark[$scenario.Id].PerShare; R1=$afterTrademark[$scenario.Id].PerShare-$modeled[$scenario.Id].PerShare
        AfterDividend=$afterDividend[$scenario.Id].PerShare; R2=$afterDividend[$scenario.Id].PerShare-$afterTrademark[$scenario.Id].PerShare
        Corrected=$corrected[$scenario.Id].PerShare; R3=$corrected[$scenario.Id].PerShare-$afterDividend[$scenario.Id].PerShare
        NoBorrowing=$noBorrowing[$scenario.Id].PerShare; PreFade=$preFade[$scenario.Id].PerShare
    } | Format-List
}
[pscustomobject]@{ModeledWeighted=(Weighted $modeled); AfterTrademarkWeighted=(Weighted $afterTrademark)
    AfterDividendWeighted=(Weighted $afterDividend); CorrectedWeighted=(Weighted $corrected)
    R1Weighted=(Weighted $afterTrademark)-(Weighted $modeled)
    R2Weighted=(Weighted $afterDividend)-(Weighted $afterTrademark)
    R3Weighted=(Weighted $corrected)-(Weighted $afterDividend); ProbabilitySum=$probabilitySum
    O5Unfloored=$o5Unfloored; O5Floored=$o5} | Format-List

Write-Output 'CORRECTED VALUATION DECOMPOSITION AND SENSITIVITIES'
[decimal]$zeroBorrowingWeightedEffect=0
foreach ($scenario in $scenarios) {
    [decimal]$zeroEffect=$noBorrowing[$scenario.Id].PerShare-$corrected[$scenario.Id].PerShare
    $zeroBorrowingWeightedEffect += $scenario.Probability*$zeroEffect
    [pscustomobject]@{ID=$scenario.Id; PVExplicit=$corrected[$scenario.Id].PVExplicit; PVTerminal=$corrected[$scenario.Id].PVTerminal
        ExcessAssets=$correctedExcessCash; EquityValue=$corrected[$scenario.Id].EquityValue; PerShare=$corrected[$scenario.Id].PerShare
        ZeroBorrowingEffect=$zeroEffect; PreFadeEffect=$preFade[$scenario.Id].PerShare-$corrected[$scenario.Id].PerShare} | Format-List
}
[pscustomobject]@{ZeroBorrowingWeightedEffect=$zeroBorrowingWeightedEffect; CorrectedWeighted=(Weighted $corrected)} | Format-List

Write-Output 'PERIOD ONE AUDIT'
foreach ($scenario in $scenarios) {
    $p1=$corrected[$scenario.Id].Rows[0]
    [pscustomobject]@{ID=$scenario.Id; Revenue=$p1.Revenue; RevenueVsQ3Annualized=$p1.Revenue/$q3AnnualRevenue-1
        NormalizedOperatingMargin=$p1.NormalizedOperatingEBIT/$p1.Revenue; Capex=$p1.Capex; CapexRatio=$p1.Capex/$p1.Revenue
        DA=$p1.DA; DARatio=$p1.DA/$p1.Revenue; Tax=$p1.Tax; EffectiveTax=$p1.Tax/$p1.Pretax
        BalanceCheck=$p1.BalanceCheck} | Format-List
}
[pscustomobject]@{Guided2026Revenue=$guided2026Revenue; GuidedQ4=$guidedQ4Revenue; Q3AnnualizedRevenue=$q3AnnualRevenue
    Q3CapexAnnualized=([decimal]428-[decimal]260)*4; Q3DAAnnualized=(([decimal]214+[decimal]141)-([decimal]145+[decimal]88))*4
    Q3TaxRate=[decimal]164/[decimal]901} | Format-List

Write-Output 'CORRECTED SCHEDULES'
foreach ($scenario in $scenarios) {
    Write-Output ("SCHEDULE {0}" -f $scenario.Id)
    $corrected[$scenario.Id].Rows | Select-Object Period,EndDate,ES,EP,CS,Revenue,AdjustedEBIT,NormalizedOperatingEBIT,Interest,Tax,NetIncomeCommon,DA,Capex,WCInvestment,OtherReinvestment,NetInvestment,NetBorrowing,OwnerCash,EndDebtPrincipal,EndDebtCarrying,EndIC,EndEquityCapital,BalanceCheck,PV | Format-Table -AutoSize
    Write-Output ("TERMINAL {0}" -f $scenario.Id)
    $corrected[$scenario.Id].Terminal | Format-List
}
