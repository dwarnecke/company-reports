$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/04-refute-revaluation.ps1" | Out-Null

# MarketScreener projected P&L, annual and quarterly, retrieved 2026-11-30.
# Quarter order is Q4 2026, Q1-Q4 2027, Q1-Q3 2028. Q4 2028 is a derived residual.
$consensusQuarter = [ordered]@{
    Sales=[decimal[]]@(191.9,200.7,213.3,227.7,240.8,256.6,275.4,297.4)
    EBIT=[decimal[]]@(-332.1,-301.8,-300.1,-293.9,-323.8,-335.7,-334.2,-332.8)
    Pretax=[decimal[]]@(-388.7,-330.9,-328.4,-324.9,-320.5,-321.2,-320.7,-320.3)
    NI=[decimal[]]@(-349.2,-329.4,-328.7,-325.4,-326.1,-336.3,-338.1,-341.3)
}
$consensusAnnual = [ordered]@{
    Sales=[decimal[]]@(510.5,874.1,1137); EBIT=[decimal[]]@(-1160,-1341,-1297)
    Pretax=[decimal[]]@(-1119,-1441,-1443); NI=[decimal[]]@(-864.6,-1380,-1351)
}
# Tradytics P1 coverage only, Q4 2026, Q1-Q4 2027, retrieved on the same date.
$tradyticsSales = [decimal[]]@(192.63,200.69,213.31,227.75,240.78)
$tradyticsNI = [decimal[]]@(-161.58,-153.33,-152.33,-148.99,-151.60)

# Published valuation conventions, used only on independent Refute drivers.
$miraeDiscount = [decimal[]]@(.161,.161,.151,.141,.131,.129,.127,.125,.123,.123) # FY27-35, FY36 copy.
$miraeG = [decimal]'0.03'
$miraeShares = [decimal]'455.1'
$miraeLastEbit = [decimal]'5.01'
$miraeLastTax = [decimal]'1.25'
$miraeLastFCFF = [decimal]'3.35'
$gfRate = [decimal]'0.12'
$gfTerminalG = [decimal]'0.04'
$gfTailYears = 10
$alRate = [decimal]'0.18'
$alTerminalG = [decimal]'0.03'
$alHorizon = 5
$closingFinancingProceeds = [decimal]'1990.0'
$netAfterEstimatedExpenses = [decimal]'1988.5' # October prospectus, Use of Proceeds and Underwriting.
$foregoneCashYield = [decimal]'0.0425'
$monthsSinceFinancing = [decimal]'1.5'
$snapshotShares = [decimal]'432.46'
$filedCoverShares = [decimal]'462.881896'
$balanceCash = [decimal[]]@(209.454,788.458,664.482)
$bookFunded = [decimal[]]@(65.610,28.392)
$operatingLeaseBook = [decimal]'60.252'

Near ([decimal]121 / (Multipliers ([decimal]'0.10') 2)[2]) 100 'Decimal discounting check'
$baseResult = [ordered]@{}
$expectedValue = [decimal]'6.3306103700868609699702562535'
foreach ($id in $caseIDs) { $baseResult[$id] = Revalue $operatingCases[$id] $rate $true 1 }
$baseWeighted = Sum ([decimal[]]@(foreach ($id in $caseIDs) { $operatingCases[$id].Probability * $baseResult[$id].Value }))
Near $baseWeighted $expectedValue 'Refute precision'
$open = Get-Open $true 1
$goingWeight = 1 - [decimal]$distress.Probability
$newCost = ($closingFinancingProceeds-$netAfterEstimatedExpenses)*(1 + $foregoneCashYield*$monthsSinceFinancing/12)
$deltaShare = $newCost/$shares
$correctedBase = $baseWeighted - $goingWeight*$deltaShare
$open.Excess -= $newCost
$open.Cash -= $newCost

function ApplyOfferingFees($Result) { [math]::Max([decimal]0,$Result.Raw-$deltaShare) }

$correctedCases = foreach ($id in $caseIDs) {
    $case = $operatingCases[$id]
    [pscustomobject]@{
        ID=$id; Probability=$case.Probability; Before=$baseResult[$id].Value; After=(ApplyOfferingFees $baseResult[$id])
        Lower=(ApplyOfferingFees (Revalue $case ($rate-[decimal]'0.01') $true 1))
        Upper=(ApplyOfferingFees (Revalue $case ($rate+[decimal]'0.01') $true 1))
        NoBorrow=(ApplyOfferingFees (Revalue $case $rate $true 1 -Unlevered))
        Frozen=(ApplyOfferingFees (Revalue $case $rate $true 1 -Frozen))
    }
}
$correctedCases | Format-List
Near (Sum ([decimal[]]@($correctedCases | ForEach-Object { $_.Probability*$_.After }))) $correctedBase 'Fee change reconciliation'
[pscustomobject]@{ CashAdjustment=$newCost; ExcessAssets=$open.Excess; WeightedBefore=$baseWeighted; WeightedAfter=$correctedBase; WeightedEffect=$correctedBase-$baseWeighted } | Format-List

function CalendarWindows([decimal[]]$Quarters, [decimal]$FY2028) {
    $first = $Quarters[0]/3 + $Quarters[1] + $Quarters[2] + $Quarters[3] + 2*$Quarters[4]/3
    $lastQuarter = $FY2028 - (Sum $Quarters[5..7])
    $second = $Quarters[4]/3 + (Sum $Quarters[5..7]) + 2*$lastQuarter/3
    [decimal[]]@($first,$second,$lastQuarter,(Sum $Quarters[1..4]))
}

$consensus = [ordered]@{}
foreach ($row in $consensusQuarter.Keys) { $consensus[$row] = CalendarWindows $consensusQuarter[$row] $consensusAnnual[$row][2] }
$consensus | Format-List

$comparisons = for ($periodIndex=0; $periodIndex -lt 2; $periodIndex++) {
    $time = $periodIndex+1
    $mid = $baseResult['C'].Years[$time]
    $rev = $consensus.Sales[$periodIndex]
    $ni = $consensus.NI[$periodIndex]
    $op = $consensus.EBIT[$periodIndex]
    $ebt = $consensus.Pretax[$periodIndex]
    $meanSales = Sum ([decimal[]]@(foreach ($id in $caseIDs) { $operatingCases[$id].Probability * $baseResult[$id].Years[$time].Sales }))
    $meanNI = Sum ([decimal[]]@(foreach ($id in $caseIDs) { $operatingCases[$id].Probability * $baseResult[$id].Years[$time].NI }))
    $consensusNonop = $ebt-$op
    $consensusTaxNCI = $ni-$ebt
    $displacementNonop = $consensusNonop + $mid.Interest
    $displacementTaxNCI = $consensusTaxNCI + $mid.CashTax
    $basis = $displacementNonop+$displacementTaxNCI
    Near $basis (($ni-$op)-($mid.NI-$mid.EBIT)) 'Accounting-layer reconciliation'
    $gap = $ni-$mid.NI
    $scale = ($rev-$mid.Sales)*($mid.NI/$mid.Sales)
    $margin = $gap-$basis-$scale
    Near ($basis+$scale+$margin) $gap 'Net income gap reconciliation'
    [pscustomobject]@{
        Period=$time; ConsensusSales=$rev; ConsensusNI=$ni; ConsensusEPS=$ni/$shares; ConsensusEBIT=$op; ConsensusEBT=$ebt
        WeightedSalesSubtotal=$meanSales; WeightedNISubtotal=$meanNI; WeightedEPSSubtotal=$meanNI/$shares
        ConditionalSales=$meanSales/$goingWeight; ConditionalNI=$meanNI/$goingWeight; ConditionalEPS=$meanNI/($goingWeight*$shares)
        CSales=$mid.Sales; CNI=$mid.NI; CEPS=$mid.NI/$shares; CEBIT=$mid.EBIT; CInterest=$mid.Interest; CCashTax=$mid.CashTax
        Gap=$gap; Basis=$basis; OutsideNonOperating=$consensusNonop; OutsideTaxAndMinority=$consensusTaxNCI
        NonOperatingGap=$displacementNonop; TaxAndMinorityGap=$displacementTaxNCI; Scale=$scale; Margin=$margin
        CNetMargin=$mid.NI/$mid.Sales; AnnualOnlySales=($consensusAnnual.Sales[$periodIndex]+11*$consensusAnnual.Sales[$time])/12
        AnnualOnlyNI=($consensusAnnual.NI[$periodIndex]+11*$consensusAnnual.NI[$time])/12
    }
}
$comparisons | Format-List
$tradP1Sales = (CalendarWindows ($tradyticsSales + [decimal[]]@(0,0,0)) 0)[0]
$tradP1NI = (CalendarWindows ($tradyticsNI + [decimal[]]@(0,0,0)) 0)[0]
[pscustomobject]@{
    TradyticsP1Sales=$tradP1Sales; TradyticsP1NI=$tradP1NI; TradyticsP1EPS=$tradP1NI/$shares
    FiledCashAndInvestments=(Sum $balanceCash); FiledCashAndShortInvestments=$balanceCash[0]+$balanceCash[1]
    FiledFundedIncludingFinanceLeases=(Sum $bookFunded); VendorDebtIncludingOperatingLeases=(Sum $bookFunded)+$operatingLeaseBook
    FiledCoverShares=$filedCoverShares; VendorSnapshotShares=$snapshotShares; ModelDilutedShares=$shares
} | Format-List

function Get-AdjustedYear($Row, [string]$Basis, $Pool, [int]$Year) {
    switch ($Basis) {
        'Owner' {
            $null = Taxes ($Row.EBIT-$Row.Interest) $Pool (2026+$Year)
            $Row.OCF
        }
        'Enterprise' {
            $cashTax = Taxes $Row.EBIT $Pool (2026+$Year)
            $Row.EBIT - $cashTax - $Row.NetInvestment
        }
        'OperatingFreeCash' {
            $null = Taxes ($Row.EBIT-$Row.Interest) $Pool (2026+$Year)
            $research = [math]::Min([decimal]'14.175',[math]::Max([decimal]0,$open.Prepaid-($Year-1)*[decimal]'14.175'))
            $software = $Row.Other + $research
            if ($Year -eq 1) { $software += $open.Refund }
            $Row.OCF + $Row.Spending[3] + $software - $Row.Borrow
        }
        'Earnings' {
            $null = Taxes ($Row.EBIT-$Row.Interest) $Pool (2026+$Year)
            $Row.NI
        }
    }
}

function DiagnosticValue([decimal[]]$Curve, [decimal]$TerminalRate, [decimal]$Denominator, [string]$Basis='Owner',
    [int]$Horizon=10, [decimal]$Stub=0, [int]$TailLimit=0, [decimal]$GrowthOverride=-1, [decimal]$ReturnOverride=-1,
    [switch]$WithoutAssets) {
    [decimal]$total = 0
    foreach ($id in $caseIDs) {
        $case = $operatingCases[$id]
        $operating = $baseResult[$id].Years
        $g = $case.G
        $newReturn = $rate
        if ($null -ne $case.R) { $newReturn = $case.R }
        if ($GrowthOverride -ge 0) { $g = $GrowthOverride }
        if ($ReturnOverride -ge 0) { $newReturn = $ReturnOverride }
        $pool = @{Loss=$open.Loss; Credit=$open.Credit}
        $assets = $open.Excess
        if ($Basis -eq 'Enterprise') { $assets -= $open.Debt + $open.Minority }
        if ($WithoutAssets) { $assets = [decimal]0 }
        [decimal]$factor = 1
        [decimal]$present = 0
        for ($t=1; $t -le $Horizon; $t++) {
            $factor *= 1 + $Curve[$t-1]
            $present += (Get-AdjustedYear $operating[$t] $Basis $pool $t) / $factor
        }
        $end = $operating[$Horizon]
        $endSales = $end.Sales
        $endEBIT = $end.CoreEBIT
        $endDebt = $end.Loan
        $endSbc = $end.Spending[3]
        if ($Stub -gt 0) {
            # One-month calendar stub. Interpolate the adjacent Nov-Nov model periods; simple prorated discounting.
            $next = $operating[$Horizon+1]
            $stubPool = $pool.Clone()
            $factor *= 1 + $TerminalRate * $Stub
            $present += $Stub * (Get-AdjustedYear $next $Basis $stubPool ($Horizon+1)) / $factor
            $pool.Loss += ($stubPool.Loss-$pool.Loss)*$Stub
            $pool.Credit += ($stubPool.Credit-$pool.Credit)*$Stub
            $endSales += ($next.Sales-$end.Sales)*$Stub
            $endEBIT += ($next.CoreEBIT-$end.CoreEBIT)*$Stub
            $endDebt += ($next.Loan-$end.Loan)*$Stub
            $endSbc += ($next.Spending[3]-$end.Spending[3])*$Stub
        }
        $nextOp = $endEBIT * (1+$g)
        $nextNopat = $nextOp - [math]::Max([decimal]0,$nextOp)*$taxBook
        $nextPre = $nextOp-$endDebt*$borrowingCost
        $nextNI = $nextPre-[math]::Max([decimal]0,$nextPre)*$taxBook-[math]::Max([decimal]0,$nextNopat)*[decimal]'0.01'
        $netInvest = $g/$newReturn*$nextNopat
        $nextFlow = $nextNI-(1-$debtShare)*$netInvest
        switch ($Basis) {
            'Enterprise' { $nextPre = $nextOp; $nextFlow = $nextNopat-$netInvest }
            'OperatingFreeCash' { $nextFlow = $nextNI-$netInvest+($endSbc+$endSales*$case.Software[3])*(1+$g) }
            'Earnings' { $nextFlow = $nextNI }
        }
        $term = $nextFlow/($TerminalRate-$g)
        $regularFactors = Multipliers $TerminalRate 40
        if ($TailLimit -gt 0) {
            $term = [decimal]0
            $annualFlow = $nextFlow
            for ($n=1; $n -le $TailLimit; $n++) {
                $term += $annualFlow/$regularFactors[$n]
                $annualFlow *= 1+$g
            }
        }
        $taxYears = 40
        if ($TailLimit -gt 0) { $taxYears = $TailLimit }
        [decimal]$shield = 0
        if ($nextPre -gt 0) {
            for ($n=1; $n -le $taxYears -and ($pool.Loss -gt 0 -or $pool.Credit -gt 0); $n++) {
                $relief = $nextPre*$taxBook-(Taxes $nextPre $pool (2026+$Horizon+$n))
                $shield += [math]::Max([decimal]0,$relief)/$regularFactors[$n]
                $nextPre *= 1+$g
            }
        }
        $weightedValue = ($present + ($term+$shield)/$factor + $assets)/$Denominator
        $total += $case.Probability * [math]::Max([decimal]0,$weightedValue)
    }
    $total # The case F residual remains negative at every positive discount rate in this diagnostic.
}

function Step([string]$Source,[string]$Change,[decimal]$Previous,[decimal]$Value) {
    [pscustomobject]@{Source=$Source; Change=$Change; Value=$Value; Effect=$Value-$Previous}
}

$fixed = [decimal[]]@((,$rate)*10)
Near (DiagnosticValue $fixed $rate $shares) $correctedBase 'Bridge rebuild exactly equals Compare base'
$miraeLastRate = $miraeDiscount[-1]
$miraeNopat = $miraeLastEbit-$miraeLastTax
$miraeR = $miraeG*$miraeNopat/($miraeNopat-$miraeLastFCFF)
$oneMonth = [decimal]1/12
$m1 = DiagnosticValue $miraeDiscount $miraeLastRate $shares
$m2 = DiagnosticValue $miraeDiscount $miraeLastRate $miraeShares
$m3 = DiagnosticValue $miraeDiscount $miraeLastRate $miraeShares -Basis Enterprise
$m4 = DiagnosticValue $miraeDiscount $miraeLastRate $miraeShares -Basis Enterprise -Horizon 9 -Stub $oneMonth
$m5 = DiagnosticValue $miraeDiscount $miraeLastRate $miraeShares -Basis Enterprise -Horizon 9 -Stub $oneMonth -GrowthOverride $miraeG
$m6 = DiagnosticValue $miraeDiscount $miraeLastRate $miraeShares -Basis Enterprise -Horizon 9 -Stub $oneMonth -GrowthOverride $miraeG -ReturnOverride $miraeR
$gfCurve = [decimal[]]@((,$gfRate)*10)
$g1 = DiagnosticValue $gfCurve $gfRate $shares
$g2 = DiagnosticValue $gfCurve $gfRate $shares -TailLimit $gfTailYears
$g3 = DiagnosticValue $gfCurve $gfRate $shares -TailLimit $gfTailYears -GrowthOverride $gfTerminalG
$g4 = DiagnosticValue $gfCurve $gfRate $shares -TailLimit $gfTailYears -GrowthOverride $gfTerminalG -Basis OperatingFreeCash
$g5 = DiagnosticValue $gfCurve $gfRate $shares -TailLimit $gfTailYears -GrowthOverride $gfTerminalG -Basis OperatingFreeCash -WithoutAssets
$alCurve = [decimal[]]@((,$alRate)*10)
$a1 = DiagnosticValue $alCurve $alRate $shares
$a2 = DiagnosticValue $alCurve $alRate $shares -Basis Earnings
$a3 = DiagnosticValue $alCurve $alRate $shares -Basis Earnings -Horizon $alHorizon
$a4 = DiagnosticValue $alCurve $alRate $shares -Basis Earnings -Horizon $alHorizon -GrowthOverride $alTerminalG
$a5 = DiagnosticValue $alCurve $alRate $shares -Basis Earnings -Horizon $alHorizon -GrowthOverride $alTerminalG -WithoutAssets

$steps = @(
    (Step 'Mirae' 'Declining WACC' $correctedBase $m1)
    (Step 'Mirae' '455.1m shares' $m1 $m2)
    (Step 'Mirae' 'Firm cash flow and funded claims' $m2 $m3)
    (Step 'Mirae' 'End December 2035' $m3 $m4)
    (Step 'Mirae' '3% terminal growth' $m4 $m5)
    (Step 'Mirae' 'Implied terminal incremental return' $m5 $m6)
    (Step 'GuruFocus' '12% discount rate' $correctedBase $g1)
    (Step 'GuruFocus' 'Ten years of terminal cash flows' $g1 $g2)
    (Step 'GuruFocus' '4% terminal growth' $g2 $g3)
    (Step 'GuruFocus' 'CFO less physical capex proxy' $g3 $g4)
    (Step 'GuruFocus' 'Remove separate excess assets' $g4 $g5)
    (Step 'AL Capital' '18% discount rate' $correctedBase $a1)
    (Step 'AL Capital' 'Use earnings basis' $a1 $a2)
    (Step 'AL Capital' 'Five explicit years' $a2 $a3)
    (Step 'AL Capital' '3% terminal growth' $a3 $a4)
    (Step 'AL Capital' 'Remove separate excess assets' $a4 $a5)
)
$steps | Format-Table -AutoSize
[pscustomobject]@{Baseline=$correctedBase; MiraeTerminalReturn=$miraeR; MiraeTerminalReinvestment=($miraeNopat-$miraeLastFCFF); MiraeShareOnly=$correctedBase*$shares/$miraeShares} | Format-List
