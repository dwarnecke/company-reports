param([switch]$PrintYears)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/03-model-inputs.ps1" # Published scenario assumptions and original filed inputs only.

# Source checks are independent of the model solver and output schedules.
# Columns are FY25, 9M26, 9M25. Statements of operations/cash flows, FY25 10-K and 3Q26 10-Q.
$history = [ordered]@{
    Sales = [decimal[]]@(130.016,318.549,68.126); EBIT = [decimal[]]@(-633.715,-1041.825,-405.084)
    Direct = [decimal[]]@(77.488,245.168,33.895); Profit = [decimal[]]@(-512.121,-500.876,-1265.394)
    Common = [decimal[]]@(-510.378,-498.425,-1264.045); DA = [decimal[]]@(82.004,216.858,41.359)
    Capex = [decimal[]]@(16.417,34.924,7.628); SBC = [decimal[]]@(312.032,417.268,205.366)
    CFO = [decimal[]]@(-283.187,-570.318,-208.677); AcquisitionCash = [decimal[]]@(-0.523,926.230,13.100)
}
$historicalWorkingCash = @(
    [decimal[]]@(-37.667,0,-72.171,-7.636,7.382,9.285),
    [decimal[]]@(-18.469,-32.018,-141.537,6.114,-47.398,15.098),
    [decimal[]]@(-15.849,0,-42.572,-17.413,27.777,0.268)
)
$treasuryPar = [decimal]'0.0493'
$impliedPremium = [decimal]'0.0462'
$taxBook = [decimal]'0.238'
$paidMaturity = [decimal]'1.998'
$noncashQuarterResearch = [decimal]'3.5'
$cashCreditReceivable = [decimal]'19.778'
$septemberPrepaid = [decimal]'131.529'
$septemberFixedNet = [decimal]'-30.646'
$longTermMaterials = [decimal]'10.431'
$minCash = [decimal]150
$directSbc = [decimal[]]@(21.806,46.289,7.125)
$peerKla = [ordered]@{ Sales=[decimal]'13579.476'; Direct=[decimal]'5255.060'; RD=[decimal]'1532.118'; Admin=[decimal]'1131.518'; NetCapital=[decimal[]]@(6082.087,7334.827) }
$peerGfs = [ordered]@{ EBIT=[decimal]1129; Tax=[decimal]66; Pretax=[decimal]1084; NetCapital=[decimal[]]@(9470,10017) }
$referenceValues = [decimal[]]@(14.2424959719553509,5.3411851803375797,5.8819455685699075,6.3775595680982550,4.2438940285985459,0)
$referenceSensitivity = @(
    [decimal[]]@(17.3703,12.0076,14.2007,12.9191), [decimal[]]@(5.9423,4.8843,5.3271,3.6493),
    [decimal[]]@(6.3511,5.5422,5.8771,4.8994), [decimal[]]@(6.8528,6.0086,6.3683,4.6003),
    [decimal[]]@(4.2742,4.2273,4.2477,3.6964)
)

function Sum([decimal[]]$Numbers) {
    [decimal]$total = 0
    foreach ($number in $Numbers) { $total += $number }
    $total
}

function Near([decimal]$Actual, [decimal]$Expected, [string]$Name) {
    if ([math]::Abs($Actual - $Expected) -gt [decimal]'0.0000001') { throw "${Name}: $Actual vs $Expected" }
}

function Baseline($Amounts) { $Amounts[0] + $Amounts[1] - $Amounts[2] }

function Multipliers([decimal]$Rate, [int]$Years) {
    [decimal]$factor = 1
    for ($n = 0; $n -le $Years; $n++) {
        $factor
        $factor *= 1 + $Rate
    }
}

Near (121 / (Multipliers ([decimal]'0.10') 2)[2]) 100 'Known discount check'
$rate = $treasuryPar + $impliedPremium
$probabilities = [decimal[]]@($operatingCases.Values.Probability) + [decimal]$distress.Probability
Near (Sum $probabilities) 1 'Scenario probability sum'
$trailing = [ordered]@{}
foreach ($line in $history.Keys) { $trailing[$line] = Baseline $history[$line] }
$trailing.WC = -(Sum $historicalWorkingCash[0]) - (Sum $historicalWorkingCash[1]) + (Sum $historicalWorkingCash[2])
$trailing.GrossMargin = ($trailing.Sales - $trailing.Direct) / $trailing.Sales
$trailing.GrossMarginExSbc = ($trailing.Sales - $trailing.Direct + (Baseline $directSbc)) / $trailing.Sales
$trailing.OperatingFreeCash = $trailing.CFO - $trailing.Capex
[pscustomobject]$trailing | Format-List
$klaReturn = ($peerKla.Sales-$peerKla.Direct-$peerKla.RD-$peerKla.Admin) * (1-$taxBook) / ((Sum $peerKla.NetCapital)/2)
$gfsReturn = $peerGfs.EBIT * (1-$peerGfs.Tax/$peerGfs.Pretax) / ((Sum $peerGfs.NetCapital)/2)
$gfsReTaxed = $peerGfs.EBIT * (1-$taxBook) / ((Sum $peerGfs.NetCapital)/2)

# September operating balance, using filed categories. Vendor financing and customer liabilities retain original policy.
$nonoperatingClaims = [decimal]'3.984'
$startingWC = [decimal]'165.076' + [decimal]'57.230' + [decimal]'317.919' - [decimal]'71.598' - [decimal]'14.126' - [decimal]'14.175' -
    ([decimal]'69.581' + [decimal]'175.268' - [decimal]'2.305' - [decimal]'3.142' - [decimal]'14.034' + [decimal]'109.291' + [decimal]'132.519')
$principal = Sum ([decimal[]]@(30.533,36.581,28.392))
$sepCapital = (Sum ([decimal[]]@(150,859.423,1145.061,3222.103,131.529,19.778,-30.646))) + $startingWC
$debtShare = $principal / $sepCapital
$borrowingCost = ([decimal]'30.533' * [decimal]'0.0344' + [decimal]'36.581' * [decimal]'0.111' + [decimal]'28.392' * [decimal]'0.094') / $principal
Near $sepCapital ([decimal]'5470.396') 'Balance sheet opening capital'

$quarter = [decimal[]]@(49,37,10,32,0)
$quarter[4] = (([decimal]505 + 515) / 2 - [decimal]'318.549') - (Sum $quarter)
$december = [decimal[]]@(($quarter[0]/3),($quarter[1]/3),($quarter[2]/2),($quarter[3]/3),($quarter[4]/3))
$elapsed = for ($i = 0; $i -lt 5; $i++) { $quarter[$i] - $december[$i] }

function Dot([decimal[]]$Left, [decimal[]]$Right) {
    [decimal]$sum = 0
    for ($i = 0; $i -lt $Left.Count; $i++) { $sum += $Left[$i] * $Right[$i] }
    $sum
}

$earnedGross = Dot $elapsed $q4GrossRates
$pastExpense = [decimal]215 * 2 / 3
$pastInterest = $principal * $borrowingCost / 6
$pastMarketable = Sum ([decimal[]]@(209.454,788.458,664.482))
$pastTreasuryInterest = ([decimal]'0.0425' / 12) * (2 * $pastMarketable + [decimal]1990 * [decimal]'1.5')
$pastRepayment = ($paidMaturity + [decimal]'1.131' - [decimal]'28.392' * [decimal]'0.094' / 4) * 2 / 3
$pastWC = [decimal]40 * 2 / 3
$pastCapex = [decimal]31 * 2 / 3
$pastSoftware = [decimal]4 * 2 / 3
$pastResearch = $noncashQuarterResearch * 2 / 3
$pastDep = [decimal]88 * 2 / 3
$elisityAmort = [decimal]230 / 14 / 12
$pastAmort = [decimal]47 * 2 / 3 + $elisityAmort

function Get-Open([bool]$ResearchFix, [int]$CreditYear) {
    $cash = $pastMarketable + 1990 + [decimal]'14.126' + $earnedGross - $pastExpense - $pastWC - $pastCapex - $pastSoftware -
        $pastInterest - $pastRepayment + $pastTreasuryInterest - [decimal]1 / 6
    $pastBookLoss = $pastExpense + $pastDep + $pastAmort + $pastInterest + 100 - $earnedGross
    if ($ResearchFix) { $pastBookLoss += $pastResearch } else { $cash += $pastResearch }
    $base = @{
        Cash=$cash; Excess=$cash-$minCash + ([decimal]'71.598' * [decimal]'0.85' + [decimal]'178.135' * [decimal]'0.5') - $nonoperatingClaims
        WC=$startingWC+$pastWC; PP=[decimal]'859.423'+$pastCapex-$pastDep; IA=[decimal]'1145.061'+230+$pastSoftware-$pastAmort
        Prepaid=$septemberPrepaid-$pastResearch; Refund=$cashCreditReceivable; Goodwill=[decimal]'4142.103'; Other=$septemberFixedNet
        Debt=$principal-$pastRepayment; Loss=500+[decimal]'0.4'*([decimal]'960.274'+$pastBookLoss); Credit=20; Minority=[decimal]'34.066'
        CreditYear=$CreditYear
    }
    $base.Capital = Sum ([decimal[]]@($minCash,$base.WC,$base.PP,$base.IA,$base.Prepaid,$base.Refund,$base.Goodwill,$base.Other))
    $base.Common = $base.Capital - $base.Minority - $base.Debt
    $base
}

function Bridge($Claims, [int]$Column, [int]$Year) {
    $i = [math]::Min(2, [int][math]::Floor(($Year - 1) / [decimal]3))
    if ($Year -eq 10) { return [decimal]$Claims[3][$Column] }
    $f = [decimal](($Year - 1) % 3) / 3
    (1 - $f) * [decimal]$Claims[$i][$Column] + $f * [decimal]$Claims[$i+1][$Column]
}

function Scalar($Claims, [int]$Year) {
    Bridge @(($Claims[0],0),($Claims[1],0),($Claims[2],0),($Claims[3],0)) 0 $Year
}

function Taxes([decimal]$Pre, $TaxPool, [int]$CalendarYear) {
    if ($Pre -le 0) { $TaxPool.Loss -= [decimal]'0.4' * $Pre; return [decimal]1 }
    $domestic = [decimal]'0.8' * $Pre
    $shield = [math]::Min([decimal]$TaxPool.Loss, [math]::Min([decimal]200, [decimal]'0.8' * $domestic))
    $TaxPool.Loss -= $shield
    $federal = [decimal]'0.21' * ($domestic - $shield)
    if ($CalendarYear -gt 2045) { $TaxPool.Credit = [decimal]0 }
    $credit = [math]::Min([decimal]$TaxPool.Credit, [math]::Min([decimal]5, [decimal]'0.25' * $federal))
    $TaxPool.Credit -= $credit
    [math]::Max([decimal]1, $federal - $credit + [decimal]'0.07' * $Pre)
}

function Revalue($Case, [decimal]$Discount, [bool]$ResearchFix, [int]$CreditYear, [switch]$Unlevered, [switch]$Frozen) {
    $opening = Get-Open $ResearchFix $CreditYear
    $state = $opening.Clone()
    $fundedShare = $debtShare
    if ($Unlevered) { $fundedShare = [decimal]0 }
    $economicReturn = $Discount
    $baseReturn = $rate
    if ($null -ne $Case.R) { $economicReturn = $Case.R; $baseReturn = $Case.R }
    $growth = $Case.G
    $streams = @($Case.Hardware,$Case.Services,$Case.Security,$Case.Advanced,$Case.CMOS)
    $revenue = @{}
    $revenue[1] = [decimal[]]@(for ($j=0; $j -lt 5; $j++) { $december[$j] + $Case.FY27[$j] * 11 / 12 })
    for ($t=2; $t -le 10; $t++) {
        $revenue[$t] = [decimal[]]@(for ($j=0; $j -lt 5; $j++) { $revenue[$t-1][$j] * (1 + $streams[$j][$t-2]) })
    }
    $finalSales = Sum $revenue[10]
    $finalDA = $finalSales * $Case.Dep[3] + $Case.Amort[3]
    $lastCore = (Dot $revenue[10] $Case.Gross[3]) - $finalSales * (Sum $Case.Spend[3]) - $finalDA
    $steadyCapex = $finalDA / $finalSales + ($growth / $baseReturn) * (1 - $taxBook) * $lastCore / $finalSales -
        $Case.WC[3] * $growth / (1 + $growth) - $Case.Software[3]
    $capexRate = $Case.Capex + $steadyCapex
    $spend = @($Case.Spend[0],$Case.Spend[1],$Case.Spend[2],([decimal[]]@($Case.Spend[3] | ForEach-Object { [decimal]$_ * $finalSales })))
    $factors = Multipliers $Discount 50
    $period = @{}
    [decimal]$presentFlow = 0
    [decimal]$cumulative = 0
    [decimal]$trough = 0
    for ($t=1; $t -le 10; $t++) {
        $sales = Sum $revenue[$t]
        $margins = [decimal[]]@(for ($j=0; $j -lt 5; $j++) { Bridge $Case.Gross $j $t })
        $spending = [decimal[]]@(for ($j=0; $j -lt 4; $j++) { Bridge $spend $j $t })
        $gross = Dot $revenue[$t] $margins
        $capex = $sales * (Scalar $capexRate $t)
        $dep = $sales * (Scalar $Case.Dep $t)
        $amort = Scalar $Case.Amort $t
        $software = $sales * (Scalar $Case.Software $t)
        $newWC = $sales * (Scalar $Case.WC $t)
        $research = [math]::Min([decimal]$state.Prepaid,[decimal]'14.175')
        $creditCash = [decimal]0
        if ($t -eq $CreditYear) { $creditCash = $state.Refund }
        if ($t -eq 1) {
            $fySales = Sum $Case.FY27
            $gross = (Dot $december $q4GrossRates) + (Dot $Case.FY27 $margins) * 11 / 12
            for ($j=0; $j -lt 4; $j++) { $spending[$j] = $q4Cost[$j] / 3 + $spending[$j] * 11 / 12 }
            $spending[2] += [decimal]20 / 3
            $capex = [decimal]31 / 3 + $fySales * $Case.Capex[0] * 11 / 12
            $dep = [decimal]88 / 3 + $fySales * $Case.Dep[0] * 11 / 12
            $amort = [decimal]47 / 3 + $elisityAmort + $amort * 11 / 12
            $software = [decimal]4 / 3 + $fySales * $Case.Software[0] * 11 / 12
        }
        if ($Frozen -and $t -gt 7) {
            $freeze = $period[7]
            $ratio = $sales / $freeze.Sales
            $gross = $freeze.Gross * $ratio
            $spending = [decimal[]]@($freeze.Spending | ForEach-Object { $_ * $ratio })
            $capex = $freeze.Capex * $ratio
            $dep = $freeze.Dep * $ratio
            $amort = $freeze.Amort * $ratio
            $newWC = $freeze.WC * $ratio
        }
        $coreOp = $gross - (Sum $spending) - $dep - $amort
        $op = $coreOp
        if ($ResearchFix) { $op -= $research }
        $interest = $state.Debt * $borrowingCost
        $taxCharge = Taxes ($op - $interest) $state (2026 + $t)
        $minority = [math]::Max([decimal]0, [decimal]'0.01' * $op * (1 - $taxBook))
        $netCommon = $op - $interest - $taxCharge - $minority
        $changeWC = $newWC - $state.WC
        $other = $software - $research - $creditCash
        $netInv = $capex - $dep - $amort + $changeWC + $other
        $netDebt = [math]::Max(-[decimal]$state.Debt, $fundedShare * $netInv)
        $owner = $netCommon - $netInv + $netDebt
        $presentFlow += $owner / $factors[$t]
        $cumulative += $owner
        $trough = [math]::Min($trough,$cumulative)
        $state.Debt += $netDebt
        $state.Common += $netCommon - $owner
        $state.WC = $newWC
        $state.PP += $capex - $dep
        $state.IA += $software - $amort
        $state.Prepaid -= $research
        $state.Refund -= $creditCash
        $newCapital = Sum ([decimal[]]@($minCash,$state.WC,$state.PP,$state.IA,$state.Goodwill,$state.Prepaid,$state.Refund,$state.Other))
        Near ($newCapital - $state.Capital) $netInv "$($Case.Name) year $t investment roll"
        Near $newCapital ($state.Common+$state.Debt+$state.Minority) "$($Case.Name) year $t funded capital"
        $state.Capital = $newCapital
        $period[$t] = [pscustomobject]@{
            Year=$t; Sales=$sales; Gross=$gross; Spending=$spending; Capex=$capex; Dep=$dep; Amort=$amort; WC=$newWC; WCUse=$changeWC
            Other=$other; NetInvestment=$netInv; EBIT=$op; CoreEBIT=$coreOp; Interest=$interest; CashTax=$taxCharge; NI=$netCommon; Borrow=$netDebt
            OCF=$owner; PV=$owner/$factors[$t]; Capital=$newCapital; Common=$state.Common; Loan=$state.Debt; NOL=$state.Loss
        }
    }
    $end = $period[10]
    $endGrowth = $end.Sales / $period[9].Sales - 1
    if ([math]::Abs($endGrowth - $growth) -gt [decimal]'0.02') { throw 'Year-ten growth misses terminal tolerance.' }
    # The ten-year margin used in the perpetuity excludes the final charge on the now depleted prepayment.
    $op11 = $end.CoreEBIT * (1 + $growth)
    $pre11 = $op11 - $state.Debt * $borrowingCost
    $nopat11 = $op11 - [math]::Max([decimal]0,$op11) * $taxBook
    $nci11 = [decimal]'0.01' * [math]::Max([decimal]0,$nopat11)
    $net11 = $pre11 - [math]::Max([decimal]0,$pre11) * $taxBook - $nci11
    $invest11 = ($growth/$economicReturn) * $nopat11
    if ($Discount -eq $rate -and !$Frozen) {
        $impliedInvest = ($end.Capex-$end.Dep-$end.Amort+$end.Sales*$Case.Software[3])*(1+$growth) + $end.WC*$growth
        Near $invest11 $impliedInvest 'Year 11 net investment tests against period 10 cost ratios and return'
    }
    $annual11 = $net11 - (1 - $fundedShare) * $invest11
    $stopValue = $annual11 / ($Discount - $growth)
    [decimal]$taxValue = 0
    $hypothetical = $pre11
    if ($pre11 -gt 0) {
        for ($t=11; $t -le 50 -and ($state.Loss -gt 0 -or $state.Credit -gt 0); $t++) {
            $offset = $hypothetical * $taxBook - (Taxes $hypothetical $state (2026+$t))
            $taxValue += [math]::Max([decimal]0,$offset) / $factors[$t]
            $hypothetical *= 1 + $growth
        }
    }
    $shareValue = ($opening.Excess + $presentFlow + $stopValue/$factors[10] + $taxValue) / $shares
    [pscustomobject]@{
        Value=[math]::Max([decimal]0,$shareValue); Raw=$shareValue; Years=$period; PV10=$presentFlow; PVTV=$stopValue/$factors[10]
        PVTax=$taxValue; Trough=$trough; TV=$stopValue; NOPAT11=$nopat11; Invest11=$invest11; OCF11=$annual11
        MarginalEBIT=($end.EBIT-$period[7].EBIT)/($end.Sales-$period[7].Sales); EndGrowth=$endGrowth
    }
}

$lossProceeds = $distress.Cash + $distress.ReceivableRate * ([decimal]'165.076' + [decimal]'57.230') +
    $distress.InventoryRate * ([decimal]'100.076' + [decimal]'35.281') +
    $distress.PPESaleRate * ([decimal]'859.423' - [decimal]'28.185') + $distress.LeaseAssetNetProceeds +
    $distress.IntangibleRate * ([decimal]'1145.061' + 230) + $distress.StrategicRate * ([decimal]'71.598' + [decimal]'178.135')
$allClaims = $principal + ([decimal]'69.581' + [decimal]'175.268' - [decimal]'2.305' - [decimal]'14.034' - [decimal]'3.142') +
    $distress.CustomerClaimRate * ([decimal]'109.291' + [decimal]'132.519') + $distress.LeaseRejectionRate * [decimal]'60.252' +
    $nonoperatingClaims + [decimal]'7.269' + $distress.WindDown + $distress.OtherClaims
$rawBeforeF = ($lossProceeds-$allClaims)/(Multipliers $rate $distress.Year)[$distress.Year]/$shares
$addedRecoveryF = $longTermMaterials * $distress.InventoryRate
$rawF = ($lossProceeds+$addedRecoveryF-$allClaims)/(Multipliers $rate $distress.Year)[$distress.Year]/$shares
Near $rawBeforeF ([decimal]'-0.0742411081614180132301065556') 'Published outcome F recovery'
$openingUncorrected = Get-Open $false 1
$openingCorrected = Get-Open $true 1
$caseIDs = @('A','B','C','D','E')
$results = for ($i=0; $i -lt 5; $i++) {
    $id = $caseIDs[$i]
    $c = $operatingCases[$id]
    $initial = Revalue $c $rate $false 1
    Near $initial.Value $referenceValues[$i] "Published outcome $id"
    $corrected = Revalue $c $rate $true 1
    $frozenBeforeFix = Revalue $c $rate $false 1 -Frozen
    $unadjustedSensitivity = [decimal[]]@(
        (Revalue $c ($rate-[decimal]'0.01') $false 1).Value, (Revalue $c ($rate+[decimal]'0.01') $false 1).Value,
        (Revalue $c $rate $false 1 -Unlevered).Value, $frozenBeforeFix.Value
    )
    for ($test=0; $test -lt 4; $test++) {
        Near ([math]::Round($unadjustedSensitivity[$test],4)) $referenceSensitivity[$i][$test] "Published outcome $id sensitivity $test"
    }
    [pscustomobject]@{
        ID=$id; Probability=$c.Probability; Before=$initial.Value; After=$corrected.Value
        WeightedEffect=$c.Probability*($corrected.Value-$initial.Value)
        Lower=(Revalue $c ($rate-[decimal]'0.01') $true 1).Value; Upper=(Revalue $c ($rate+[decimal]'0.01') $true 1).Value
        NoBorrow=(Revalue $c $rate $true 1 -Unlevered).Value; Frozen=(Revalue $c $rate $true 1 -Frozen).Value; PrevFrozen=$frozenBeforeFix.Value
        Sales1=$corrected.Years[1].Sales; OCF1=$corrected.Years[1].OCF; OCF10=$corrected.Years[10].OCF
        PV10=$corrected.PV10; PVTV=$corrected.PVTV; PVTax=$corrected.PVTax; Trough=$corrected.Trough
        NOPAT11=$corrected.NOPAT11; Invest11=$corrected.Invest11; OCF11=$corrected.OCF11; TV=$corrected.TV; MarginalEBIT=$corrected.MarginalEBIT
        EBIT10=$corrected.Years[10].EBIT; CoreEBIT10=$corrected.Years[10].CoreEBIT; Sales10=$corrected.Years[10].Sales; Growth10=$corrected.EndGrowth
        Sales7=$corrected.Years[7].Sales; EBIT7=$corrected.Years[7].EBIT; Capital10=$corrected.Years[10].Capital; Debt10=$corrected.Years[10].Loan
        OpenNOL=$openingCorrected.Loss; CreditYear2=(Revalue $c $rate $true 2).Value
        LiquidityBeyondReserve=$openingCorrected.Cash-$minCash+$corrected.Trough
        ExcessAfterTrough=$openingCorrected.Excess+$corrected.Trough
    }
    if ($PrintYears) {
        $yearColumns = @('Year','Sales','EBIT','NI','Capex','WCUse','Other','Borrow','OCF','PV','Capital','Loan','Common')
        Write-Host "Annual schedule $id"
        Write-Host ($yearColumns -join ',')
        foreach ($annual in ($corrected.Years.Values | Sort-Object Year)) {
            $cells = foreach ($column in $yearColumns) { ([decimal]$annual.$column).ToString('F6',[cultureinfo]::InvariantCulture) }
            Write-Host ($cells -join ',')
        }
    }
}
$results | Format-List
[pscustomobject]@{
    Rate=$rate; Probability=(Sum $probabilities); L=$debtShare; Q4Revenue=(Sum $quarter); December=(Sum $december)
    ExcessBefore=$openingUncorrected.Excess; ExcessAfter=$openingCorrected.Excess; LiquidAssets=$openingCorrected.Cash
    KlaROIC=$klaReturn; GfsROIC=$gfsReturn; GfsAtIonQTax=$gfsReTaxed
    FRawBefore=$rawBeforeF; FRaw=$rawF; FAddedRecovery=$addedRecoveryF; FProceeds=$lossProceeds+$addedRecoveryF; FClaims=$allClaims
    WeightedBefore=(Sum ([decimal[]]@($results | ForEach-Object { $_.Before * $_.Probability })))
    WeightedAfter=(Sum ([decimal[]]@($results | ForEach-Object { $_.After * $_.Probability }))); WeightedChange=(Sum $results.WeightedEffect)
} | Format-List
