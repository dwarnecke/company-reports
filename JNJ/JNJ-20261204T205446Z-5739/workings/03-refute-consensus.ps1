# Calendar and earnings-basis diagnostics. USD billions, shares in billions.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
function Dec($Value) { [decimal]$Value }
[decimal]$shares = 2.446310266
$valuation = [datetime]'2026-12-04'
$fiscalEnd = @([datetime]'2027-01-03',[datetime]'2028-01-02',[datetime]'2028-12-31')
$q3End = [datetime]'2026-09-27'
$assumedSpin = [datetime]'2027-07-04'
[decimal]$ytdRevenue = 74.771
[decimal]$ytdNetIncome = 10.979
$fyRevenue = [decimal[]]@(101.199,107.538,116.559)
$fyNetIncome = [decimal[]]@(18.081,24.025,27.320)
$fyNetInterest = [decimal[]]@(-.1811,-.2754,-.2526)
[decimal]$ytdNetInterest = -.136
[decimal]$separateQ4IncomePanel = 5.876
[decimal]$spinDebt = 4
[decimal]$spinCoupon = .055
$closeMargin = [decimal[]]@(.168,.170)
$ordinaryTax = [decimal[]]@(.19,((Dec .19)+(Dec .01)/(Dec 9)))
[decimal]$fy25Revenue = 94.193
[decimal]$fy25Ortho = 9.258
[decimal]$outsideRevenueGrowth = .068

$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$ledger = Import-Csv (Join-Path $PSScriptRoot '03-refute-audit-ledger.csv')
$period1End = $valuation.AddYears(1)
$period2End = $valuation.AddYears(2)
[decimal]$q4Fraction = (Dec ($fiscalEnd[0]-$valuation).Days)/(Dec ($fiscalEnd[0]-$q3End).Days)
[decimal]$fy27First = (Dec ($period1End-$fiscalEnd[0]).Days)/(Dec ($fiscalEnd[1]-$fiscalEnd[0]).Days)
[decimal]$fy27Last = 1-$fy27First
[decimal]$fy28First = (Dec ($period2End-$fiscalEnd[1]).Days)/(Dec ($fiscalEnd[2]-$fiscalEnd[1]).Days)
[decimal]$postClose = (Dec ($period1End-$assumedSpin).Days)/(Dec ($period1End-$valuation).Days)
$streetSales = @(
    (($fyRevenue[0]-$ytdRevenue)*$q4Fraction + $fyRevenue[1]*$fy27First),
    ($fyRevenue[1]*$fy27Last + $fyRevenue[2]*$fy28First)
)
$streetNI = @(
    (($fyNetIncome[0]-$ytdNetIncome)*$q4Fraction + $fyNetIncome[1]*$fy27First),
    ($fyNetIncome[1]*$fy27Last + $fyNetIncome[2]*$fy28First)
)
$streetFinancing = @(
    (($fyNetInterest[0]-$ytdNetInterest)*$q4Fraction + $fyNetInterest[1]*$fy27First),
    ($fyNetInterest[1]*$fy27Last + $fyNetInterest[2]*$fy28First)
)
$rows = for ($period=1; $period -le 2; $period++) {
    $idx = $period-1
    [decimal]$weightedParentSales = 0
    [decimal]$weightedParentIncome = 0
    [decimal]$weightedEconomicSales = 0
    [decimal]$weightedEconomicIncome = 0
    [decimal]$spinInterest = $spinDebt*$spinCoupon
    if ($period -eq 1) { $spinInterest *= $postClose }
    foreach ($case in $values) {
        if ($case.ID -eq 'H') { continue }
        $current = $ledger.Where({$_.ID -eq $case.ID -and (Dec $_.P) -eq $period})[0]
        if ($null -eq $current) { throw "Missing cash schedule for $($case.ID), period $period" }
        [decimal]$parentSales = Dec $current.Revenue
        [decimal]$economicSales = Dec $current.EconomicSales
        [decimal]$economicIncome = Dec $current.NI
        [decimal]$parentIncome = $economicIncome
        [decimal]$parentFinancing = -(Dec $current.Interest)
        [decimal]$spinSales = $economicSales-$parentSales
        [decimal]$spinIncome = 0
        if ($case.ID -ne 'G') {
            $spinIncome = ($spinSales*$closeMargin[$idx]-$spinInterest)*(1-$ordinaryTax[$idx])
            $parentIncome -= $spinIncome
            $parentFinancing += $spinInterest
        }
        [decimal]$p = Dec $case.Probability
        $weightedParentSales += $p*$parentSales
        $weightedParentIncome += $p*$parentIncome
        $weightedEconomicSales += $p*$economicSales
        $weightedEconomicIncome += $p*$economicIncome
        if ($case.ID -eq 'A') {
            [decimal]$aSales = $parentSales
            [decimal]$aIncome = $parentIncome
            [decimal]$aEconomicSales = $economicSales
            [decimal]$aEconomicIncome = $economicIncome
            [decimal]$aFinancing = $parentFinancing
            [decimal]$aSpinSales = $spinSales
            [decimal]$aSpinIncome = $spinIncome
        }
    }
    [decimal]$gap = $streetNI[$idx]-$aIncome
    [decimal]$scale = ($streetSales[$idx]-$aSales)*$aIncome/$aSales
    [decimal]$residual = $gap-$scale
    [pscustomobject][ordered]@{
        Period=$period; StreetSales=$streetSales[$idx]; StreetNI=$streetNI[$idx]; StreetEPS=$streetNI[$idx]/$shares;
        WeightedSales=$weightedParentSales; WeightedNI=$weightedParentIncome; WeightedEPS=$weightedParentIncome/$shares;
        ASales=$aSales; ANI=$aIncome; AEPS=$aIncome/$shares;
        WeightedEconomicSales=$weightedEconomicSales; WeightedEconomicNI=$weightedEconomicIncome; WeightedEconomicEPS=$weightedEconomicIncome/$shares;
        AEconomicSales=$aEconomicSales; AEconomicNI=$aEconomicIncome; AEconomicEPS=$aEconomicIncome/$shares;
        ASpinSales=$aSpinSales; ASpinIncome=$aSpinIncome; StreetFinancing=$streetFinancing[$idx];
        AParentFinancing=$aFinancing; Gap=$gap; Scale=$scale; BasisPlusMargin=$residual
    }
}
$rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$rows | Format-List
[decimal]$growthFactor = 1
foreach($year in 1..5) { $growthFactor *= 1+$outsideRevenueGrowth }
Write-Output "Fiscal fractions are Q4 $q4Fraction, FY27 $fy27First and $fy27Last, FY28 $fy28First."
Write-Output ("Q4 income panel impact on P1 = {0}" -f (($separateQ4IncomePanel-($fyNetIncome[0]-$ytdNetIncome))*$q4Fraction))
Write-Output ("FY30 if 6.8% is interpreted as five compound annual increments from fiscal 2025 ex-Ortho = {0}" -f (($fy25Revenue-$fy25Ortho)*$growthFactor))
