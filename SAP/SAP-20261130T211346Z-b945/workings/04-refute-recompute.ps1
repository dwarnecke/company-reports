param([switch]$OriginalInputs)
$ErrorActionPreference = 'Stop'
# Independent refutation model. No dependency on scripts or schedules from earlier stages.
# Audited FY25 and interim 9M26/9M25 inputs in original EURm. Study FX applied at output.
$fx = [decimal]'1.0894'
$discount = [decimal]'.0493' + [decimal]'.0441'
$minimumCashRate = [decimal]'.03'
$minorityRate = [decimal]'.015'
$ninemonth = [ordered]@{
    Revenue = 36800,29703,27116
    Cloud = 21023,18911,15413
    CloudERP = 18119,16662,13258
    Support = 10525,7342,7969
    Licenses = 990,395,538
    Services = 4262,3055,3196
    OperatingProfit = 9617,8313,7276
    PretaxIncome = 10270,8755,7715
    GroupIncome = 7326,6424,5596
    CommonIncome = 7161,6360,5481
    DA = 1311,954,986
    Capex = 739,521,559
    SBC = 1695,1227,1379
    SBCCash = 817,440,691
    RAndD = 6633,5411,4935
    AcquisitionCash = 702,1829,700
    RevenueReceivableMovement = -388,-142,679
    OtherAssetMovement = -1315,-55,-365
    PayablesProvisionMovement = -308,-564,-1676
    ContractLiabilityMovement = 1336,1371,1492
    CashTax = 2198,2063,1280
    OperatingCash = 9156,8586,7859
    Disposal = 121,85,110
    LeasePrincipal = 299,182,204
    SapFcf = 8239,7968,7205
    Restructuring = 3,16,0
    TeradataPnl = 387,29,0
    NetEquitySecurityGains = 764,680,555
}
$cashPaidOnTeradata = [decimal]408
# Opening values, face principal and latest separately disclosed lease figure.
$sept = @{
    Goodwill = 31216; Intangibles = 2796; Ppe = 4549
    Receivables = 7139; OtherAssets = 7834
    Payables = 3003; OtherNonfinancialLiabilities = 4766
    Provisions = 737; ContractLiabilities = 8371
    CashTaxAssets = 1136; CashTaxLiabilities = 2152
    DeferredTaxAssets = 2371; DeferredTaxLiabilities = 259
    Minority = 513; NetLiquidity = 2213; LeasePrincipal = 1735
    PensionAssetProxy = 19
}
[decimal[]]$faceSchedule = 500,1000,1800,1650,500,2100,1000
$modelTradeValue = [decimal]'521.90732230'
# Independently summed in 04-refute-capital.ps1 using SAP's individual daily disclosures.
$actualTradeValue = [decimal]'521.91427931'
$firstHalfIssued = [decimal]'1228.5'
$firstHalfTreasury = [decimal]'74.3'
$secondTrancheRepurchases = [decimal]'11.590531'
$q3BasicWeighted = [decimal]1150
$q3DilutedWeighted = [decimal]1157
$fy25Portfolio = [decimal]6716
$cashReserve = [decimal]250
$nonDistributableCash = [decimal]500
$matchedFunds = [decimal]100
$portfolioRecovery = [decimal]'.80'
$cashFcfApplied = [decimal]'.50'
$fy26SapFcfGuide = [decimal]10000
$firstNineMonthsCashInterest = [decimal]152

# Q4-26 estimate inputs stated in Model. Original EUR.
$q4CcyCloudGuide = [decimal]26150
$q4CloudFxPpFullYear = [decimal]'.015'
$legacyGrowthQ4 = [decimal]'-.07'
$licenseGrowthQ4 = [decimal]'-.20'
$servicesGrowthQ4 = [decimal]'-.04'
$coreShareOfServicesQ4 = [decimal]'.94'
[decimal[]]$q4GrossMargins = .745,.895,.250
[decimal[]]$q4Overhead = 1910,2490,463
[decimal[]]$nine26OverheadExTeradata = 5411,6738,1203

# Forecast drivers in percent, copied from stated assumptions, including FY27 and P5/P10 anchors.
# Revenue vector order: underlying cloud, support, licenses, ATS services, Core Services.
$cases = [ordered]@{
    A = @{
        Probability='0.65'; G='2.5'; R='16'; Coupon='4.0'
        Cloud='22.5,18.5,15,12.5,10,8.5,7.5,6.5,5,4'
        Support='-10,-12,-14,-14,-13,-10,-8,-6,-4,-3'
        License='-20,-20,-18,-15,-13,-11,-9,-7,-5,-3'
        Ats='-2,-1,0,1,2,2,2,2,2,2'; Core='-2,-1,0,1,1.5,2,2,2,2,2'
        AddOn='0,0,0,0,0,0,0,0,0,0'
        Gross27='74.7,88.6,25.1'; CostMultipliers='88,66,65'
        Cost5='76.2,88,26,16.4,20.2,3.5'; Cost10='77.1,88,26.3,16.1,19.5,3.4'
        Invest1='3,3.2,-4.5,2.9'; Invest5='3.2,3,-5.5,3.1'; Invest10='3.3,2.9,-6.5'
    }
    B = @{
        Probability='0.20'; G='3'; R='18'; Coupon='4.1'
        Cloud='23,19,16,14,12,10,8.5,7,5.5,4.5'
        Support='-11,-14,-17,-17,-14,-11,-8,-6,-4,-3'
        License='-20,-20,-18,-15,-13,-11,-9,-7,-5,-3'
        Ats='-2,0,1,2.5,3,3,3,3,3,3'; Core='-2,-1,0,1,2,2.5,2.5,2.5,2.5,2.5'
        AddOn='1.3,3,5,7,8.5,10,11,12,12.5,12.5'
        Gross27='74.4,88.5,24.7'; CostMultipliers='105,77,68'
        Cost5='76.1,87.5,25,17.6,19.7,3.3'; Cost10='78.1,87.5,26,16.7,18,3.2'
        Invest1='3.5,3.2,-5,4.5'; Invest5='3.8,3.4,-7,4.1'; Invest10='3.7,3,-8.5'
    }
    C = @{
        Probability='0.10'; G='2'; R='12'; Coupon='4.7'
        Cloud='14.5,11.5,9,7.5,6.5,5.5,5,4.2,3.5,3.3'
        Support='-12,-16,-19,-20,-19,-15,-11,-8,-6,-5'
        License='-25,-24,-20,-20,-17,-15,-12,-10,-8,-6'
        Ats='-4,-3,-2,-1,0,1,1.5,1.5,1.5,1.5'; Core='-4,-3,-2,-1,0,1,1.5,1.5,1.5,1.5'
        AddOn='0,0,0,0,0,0,0,0,0,0'
        Gross27='73.5,87.1,23.7'; CostMultipliers='85,50,55'
        Cost5='73.3,84,22.6,17.3,21.2,4.1'; Cost10='74.6,84.5,23.6,16.9,20.7,3.8'
        Invest1='2.9,3.1,-3.5,2.2'; Invest5='2.8,3,-3.7,2.5'; Invest10='2.9,2.7,-4'
    }
    D = @{
        Probability='0.04'; G='1.5'; R=''; Coupon='5.8'
        Cloud='12,7,4,1,-2,-3,-2,0,2,2.5'
        Support='-12,-16,-20,-24,-24,-22,-18,-14,-9,-5'
        License='-25,-24,-20,-20,-18,-15,-12,-10,-7,-5'
        Ats='-6,-6,-5,-4,-3,-2,-1,0,1,1.5'; Core='-6,-6,-5,-4,-3,-2,-1,0,1,1.5'
        AddOn='0,0,0,0,0,0,0,0,0,0'
        Gross27='72.8,86.9,23.1'; CostMultipliers='155,83,85'
        Cost5='69.2,81,19.3,19.9,23.2,4.7'; Cost10='71.1,82,21.5,18.3,20.6,4.1'
        Invest1='3.1,3.2,-3,2'; Invest5='3,3.1,-1,1.5'; Invest10='2.7,2.5,-2.5'
    }
}
[decimal[]]$bookTax = .29,.285,.28,.275,.275,.27,.27,.27,.27,.27
[decimal[]]$usedTaxCredits = 35,25,15,0,0,0,0,0,0,0
$probE = [decimal]'.01'

function Sum-Decimal([decimal[]]$items) {
    [decimal]$value = 0
    foreach ($item in $items) { $value += $item }
    $value
}
function Rates([string]$csv) {
    foreach ($token in $csv.Split(',')) { [decimal]$token / 100 }
}
function Factor([decimal]$rate, [int]$years) {
    [decimal]$value = 1
    foreach ($year in 1..$years) { $value *= 1 + $rate }
    $value
}
function Interpolate([decimal[]]$from, [decimal[]]$to, [decimal]$fraction) {
    for ($i = 0; $i -lt $from.Count; $i++) {
        $from[$i] * (1 - $fraction) + $to[$i] * $fraction
    }
}
function Get-Gross([decimal[]]$sales, [decimal[]]$margins) {
    ($sales[0] + $sales[5]) * $margins[0] +
        ($sales[1] + $sales[2]) * $margins[1] +
        ($sales[3] + $sales[4]) * $margins[2]
}
if (([decimal]121 / (Factor ([decimal]'.10') 2)) -ne [decimal]100) {
    throw 'Known DCF check failed'
}
if ((100 * $fx) -ne [decimal]'108.94') { throw 'Known FX check failed' }

$ttm = [ordered]@{}
foreach ($line in $ninemonth.GetEnumerator()) {
    $ttm[$line.Key] = [decimal]$line.Value[0] + $line.Value[1] - $line.Value[2]
}
$ttm['WorkingInvestment'] = -(Sum-Decimal @($ttm.RevenueReceivableMovement,
    $ttm.OtherAssetMovement,$ttm.PayablesProvisionMovement,$ttm.ContractLiabilityMovement))
$ttm['EbitBeforeIdentifiedCharges'] = $ttm.OperatingProfit + $ttm.TeradataPnl + $ttm.Restructuring
$ttm['SapFcfBeforeTeradataCash'] = $ttm.SapFcf + $cashPaidOnTeradata
'TTM item|EURm|USDm'
foreach ($line in $ttm.GetEnumerator()) {
    '{0}|{1}|{2:F4}' -f $line.Key,$line.Value,($line.Value * $fx)
}

[decimal[]]$q4Sales = @(
    ($q4CcyCloudGuide - $q4CloudFxPpFullYear * $ninemonth.Cloud[0] - $ninemonth.Cloud[1]),
    (([decimal]$ninemonth.Support[0] - $ninemonth.Support[2]) * (1 + $legacyGrowthQ4)),
    (([decimal]$ninemonth.Licenses[0] - $ninemonth.Licenses[2]) * (1 + $licenseGrowthQ4)),
    (([decimal]$ninemonth.Services[0] - $ninemonth.Services[2]) * (1 + $servicesGrowthQ4) * (1 - $coreShareOfServicesQ4)),
    (([decimal]$ninemonth.Services[0] - $ninemonth.Services[2]) * (1 + $servicesGrowthQ4) * $coreShareOfServicesQ4),
    0
)
[decimal[]]$ytd26Sales = 18911,7342,395,171,2884,0
[decimal[]]$fy26Sales = foreach ($i in 0..5) { $q4Sales[$i] + $ytd26Sales[$i] }
[decimal[]]$fy26Overhead = foreach ($i in 0..2) { $q4Overhead[$i] + $nine26OverheadExTeradata[$i] }
$fy26Group = Sum-Decimal $fy26Sales
$q4Ebit = (Get-Gross $q4Sales $q4GrossMargins) - (Sum-Decimal $q4Overhead)
$fy26Ebit = $q4Ebit + $ninemonth.OperatingProfit[1] + $ninemonth.TeradataPnl[1] + $ninemonth.Restructuring[1]
[decimal[]]$dec26 = foreach ($i in 0..5) {
    if ($i -eq 2) { $q4Sales[$i] / 2 } else { $q4Sales[$i] / 3 }
}
$faceDebt = Sum-Decimal $faceSchedule
$debt0 = $faceDebt + $sept.LeasePrincipal
$fixed0 = [decimal]$sept.Ppe + $sept.Intangibles + $sept.Goodwill
$workingAsset0 = [decimal]$sept.Receivables + $sept.OtherAssets
$workingLiability0 = Sum-Decimal @($sept.Payables,$sept.OtherNonfinancialLiabilities,
    $sept.Provisions,$sept.ContractLiabilities)
$nwc0 = $workingAsset0 - $workingLiability0
$tax0 = [decimal]$sept.CashTaxAssets - $sept.CashTaxLiabilities + $sept.DeferredTaxAssets - $sept.DeferredTaxLiabilities
$cash0 = $minimumCashRate * $fy26Group
$ic0 = $fixed0 + $nwc0 + $tax0 + $cash0 + $sept.PensionAssetProxy
$equity0 = $ic0 - $sept.Minority - $debt0
$leverage = $debt0 / $ic0
$shares = $firstHalfIssued - $firstHalfTreasury - $secondTrancheRepurchases +
    $q3DilutedWeighted - $q3BasicWeighted

function New-Sales([decimal[]]$previous, $growth, [int]$index) {
    [decimal[]]$newSales = @(0,0,0,0,0,0)
    for ($i = 0; $i -lt 5; $i++) { $newSales[$i] = $previous[$i] * (1 + $growth[$i][$index]) }
    $newSales[5] = $newSales[0] * $growth[5][$index]
    $newSales
}
function Forecast($case, [decimal]$r, [decimal]$excess, [bool]$noBorrow, [bool]$noFade) {
    [decimal]$funding = $leverage
    if ($noBorrow) { $funding = 0 }
    $longGrowth = [decimal]$case.G / 100
    $coupon = [decimal]$case.Coupon / 100
    $newReturn = $discount
    $terminalReturn = $r
    if ($case.R) {
        $newReturn = [decimal]$case.R / 100
        $terminalReturn = $newReturn
    }
    $growth = @(
        @(Rates $case.Cloud), @(Rates $case.Support), @(Rates $case.License),
        @(Rates $case.Ats), @(Rates $case.Core), @(Rates $case.AddOn)
    )
    [decimal[]]$fiscal27 = New-Sales $fy26Sales $growth 0
    $fy27Group = Sum-Decimal $fiscal27
    $fiscalGrowth = $fy27Group / $fy26Group - 1
    [decimal[]]$janToNov = foreach ($i in 0..5) {
        if ($i -eq 2) { $fiscal27[$i] * [decimal]'.75' }
        else { $fiscal27[$i] * 11 / 12 }
    }
    [decimal[]]$sales = foreach ($i in 0..5) { $dec26[$i] + $janToNov[$i] }
    [decimal[]]$gross27 = Rates $case.Gross27
    [decimal[]]$multipliers = Rates $case.CostMultipliers
    [decimal[]]$annualOverhead = foreach ($i in 0..2) {
        $fy26Overhead[$i] * (1 + $fiscalGrowth * $multipliers[$i])
    }
    [decimal[]]$p1Overhead = foreach ($i in 0..2) { $q4Overhead[$i] / 3 + $annualOverhead[$i] * 11 / 12 }
    $fiscal27Ebit = (Get-Gross $fiscal27 $gross27) - (Sum-Decimal $annualOverhead)
    $fiscal27ExpenseGrowth = ($fy27Group - $fiscal27Ebit) / ($fy26Group - $fy26Ebit) - 1
    $p1Revenue = Sum-Decimal $sales
    $p1Gross = (Get-Gross $dec26 $q4GrossMargins) + (Get-Gross $janToNov $gross27)
    [decimal[]]$cost1 = @($gross27) + @($p1Overhead | ForEach-Object { $_ / $p1Revenue })
    [decimal[]]$cost5 = Rates $case.Cost5
    [decimal[]]$cost10 = Rates $case.Cost10
    [decimal[]]$inv1 = Rates $case.Invest1
    [decimal[]]$inv5 = Rates $case.Invest5
    [decimal[]]$inv10 = @(Rates $case.Invest10) + @([decimal]0)

    [decimal[]]$p10Mix = $sales.Clone()
    foreach ($index in 1..9) { $p10Mix = New-Sales $p10Mix $growth $index }
    $p10EbitRate = (Get-Gross $p10Mix $cost10[0..2]) / (Sum-Decimal $p10Mix) -
        (Sum-Decimal $cost10[3..5])
    $inv10[3] = $longGrowth / $newReturn * $p10EbitRate * (1 - $bookTax[9]) -
        ($inv10[0] - $inv10[1]) -
        ($inv10[2] + $minimumCashRate) * $longGrowth / (1 + $longGrowth)

    $capital = $ic0
    $debt = $debt0
    $commonCapital = $equity0
    $fixed = $fixed0
    $taxAsset = $tax0
    $previousWorking = $nwc0 + $cash0
    $previousRevenue = $fy26Group
    [decimal]$p5Margin = 0
    [decimal]$priorNopat = 0
    [decimal]$priorInvestment = 0
    [decimal]$pv = 0
    [decimal]$maxCheck = 0
    [decimal]$minCoverage = [decimal]10000
    $audit = @(
        foreach ($period in 1..10) {
            if ($period -gt 1) { $sales = New-Sales $sales $growth ($period - 1) }
            $revenue = Sum-Decimal $sales
            if ($period -le 5) {
                [decimal[]]$cost = Interpolate $cost1 $cost5 ([decimal]($period - 1) / 4)
                [decimal[]]$inv = Interpolate $inv1 $inv5 ([decimal]($period - 1) / 4)
            } else {
                [decimal[]]$cost = Interpolate $cost5 $cost10 ([decimal]($period - 5) / 5)
                [decimal[]]$inv = Interpolate $inv5 $inv10 ([decimal]($period - 5) / 5)
            }
            $gross = Get-Gross $sales $cost[0..2]
            if ($period -eq 1) { $gross = $p1Gross }
            $ebit = $gross - $revenue * (Sum-Decimal $cost[3..5])
            if ($period -eq 5) { $p5Margin = $ebit / $revenue }
            if ($noFade -and $period -gt 5) {
                $ebit = $p5Margin * $revenue
                for ($i = 0; $i -le 2; $i++) { $inv[$i] = $inv5[$i] }
            }
            $interest = $debt * $coupon
            if ($ebit / $interest -lt $minCoverage) { $minCoverage = $ebit / $interest }
            $tax = $bookTax[$period - 1] * ($ebit - $interest)
            $groupIncome = $ebit - $interest - $tax
            $income = $groupIncome * (1 - $minorityRate)
            $nopat = $ebit * (1 - $bookTax[$period - 1])
            $nextWorking = $revenue * ($inv[2] + $minimumCashRate)
            $workingInvestment = $nextWorking - $previousWorking - $usedTaxCredits[$period - 1]
            $capex = $revenue * $inv[0]
            $da = $revenue * $inv[1]
            $other = $revenue * $inv[3]
            $investment = $capex - $da + $workingInvestment + $other
            $loan = $funding * $investment
            $owner = $income + $da - $capex - $workingInvestment - $other + $loan
            $discounted = $owner / (Factor $r $period)
            $pv += $discounted

            # Rebuild both sides from their own movements and reconcile to invested capital.
            $debt += $loan
            $commonCapital += ($income - $owner)
            $fixed += ($capex - $da + $other)
            $taxAsset -= $usedTaxCredits[$period - 1]
            $grossWorkingAssets = $workingAsset0 * $revenue / $fy26Group
            $operatingLiabilities = $grossWorkingAssets - $revenue * $inv[2]
            $operatingAssets = $fixed + $taxAsset + $sept.PensionAssetProxy +
                $grossWorkingAssets + $revenue * $minimumCashRate
            $openingCapital = $capital
            $capital = $operatingAssets - $operatingLiabilities
            $error = $capital - $debt - $commonCapital - $sept.Minority
            foreach ($check in @($error, ($capital - $openingCapital - $investment))) {
                [decimal]$absolute = $check
                if ($absolute -lt 0) { $absolute = -$absolute }
                if ($absolute -gt $maxCheck) { $maxCheck = $absolute }
                if ($absolute -gt [decimal]'.0000000001') { throw "Balance failed, period $period" }
            }

            $incrementalReturn = [decimal]0
            if ($period -gt 1) { $incrementalReturn = ($nopat - $priorNopat) / $priorInvestment }
            [pscustomobject][ordered]@{
                P=$period; Revenue=$revenue; RevenueGrowth=($revenue/$previousRevenue-1)
                Ebit=$ebit; EbitMargin=($ebit/$revenue); Interest=$interest; CommonIncome=$income; Gross=$gross
                Nopat=$nopat; Capex=$capex; DA=$da; WorkingInvestment=$workingInvestment
                OtherReinvestment=$other; NetInvestment=$investment; NetBorrow=$loan
                OwnerCash=$owner; DiscountedCash=$discounted; Capital=$capital
                OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities
                Debt=$debt; CommonCapital=$commonCapital; BalanceError=$error
                IncrementalReturn=$incrementalReturn
            }
            $previousRevenue = $revenue
            $previousWorking = $nextWorking
            $priorNopat = $nopat
            $priorInvestment = $investment
        }
    )

    $last = $audit[9]
    $terminalEbit = $last.Ebit * (1 + $longGrowth)
    $terminalNopat = $terminalEbit * (1 - $bookTax[9])
    $terminalCommon = ($terminalEbit - $debt * $coupon) * (1 - $bookTax[9]) * (1 - $minorityRate)
    $terminalNetInvestment = $terminalNopat * $longGrowth / $terminalReturn
    $terminalOwnerCash = $terminalCommon - $terminalNetInvestment + $funding * $terminalNetInvestment
    $terminal = $terminalOwnerCash / ($r - $longGrowth)
    $pvTerminal = $terminal / (Factor $r 10)
    $value = ($pv + $pvTerminal + $excess) * $fx / $shares
    if ($value -lt 0) { $value = 0 }
    [decimal]$growthGap = $last.RevenueGrowth - $longGrowth
    if ($growthGap -lt 0) { $growthGap = -$growthGap }
    if ($growthGap -gt [decimal]'.02') { throw 'Terminal growth does not converge' }
    [pscustomobject]@{
        Value=$value; P1=$audit[0]; P5=$audit[4]; P10=$last; Audit=$audit
        Calendar27Growth=$fiscalGrowth; Calendar27ExpenseGrowth=$fiscal27ExpenseGrowth
        ExplicitPv=$pv; TerminalPv=$pvTerminal; TerminalValue=$terminal; TerminalNopat=$terminalNopat
        TerminalInvestment=$terminalNetInvestment; TerminalCommon=$terminalCommon
        TerminalOwnerCash=$terminalOwnerCash; ReinvestmentRate=($longGrowth / $terminalReturn)
        MaxBalanceError=$maxCheck; MinCoverage=$minCoverage
    }
}

function Recovery([decimal]$r) {
    $proceeds = 900 + [decimal]'.45' * $fy25Portfolio + [decimal]'.55' * $sept.Receivables +
        [decimal]'.10' * $sept.OtherAssets + [decimal]'.30' * $sept.Ppe +
        [decimal]'.10' * ($sept.Goodwill + $sept.Intangibles)
    $claims = $debt0 + $sept.Payables + $sept.OtherNonfinancialLiabilities + $sept.Provisions +
        $sept.CashTaxLiabilities + [decimal]'.35' * $sept.ContractLiabilities + 500
    $raw = ($proceeds - $claims) * $fx / (Factor $r 4) / $shares
    [pscustomobject]@{ Proceeds=$proceeds; Claims=$claims; Unfloored=$raw; Value= $(if ($raw -lt 0) { 0 } else { $raw }) }
}
function Excess-Assets([decimal]$repurchases) {
    $sept.NetLiquidity + $faceDebt + ($fy26SapFcfGuide - $ninemonth.SapFcf[1]) * $cashFcfApplied -
        $firstNineMonthsCashInterest * 2 / 9 - $cashReserve - $nonDistributableCash -
        $matchedFunds - $repurchases - $cash0 + $fy25Portfolio * $portfolioRecovery
}

$decimalTest = 'Passed decimal known tests: 121/(1.1)^2 = 100 and 100 EUR translates to 108.94 USD'
$decimalTest
$tradeValue = $actualTradeValue
if ($OriginalInputs) { $tradeValue = $modelTradeValue }
$excess = Excess-Assets $tradeValue
'OPENING | rate {0:P4} | shares m {1:F9} | debt USDm {2:F6} | capital USDm {3:F6} | L {4:P9} | excess USDm {5:F9}' -f
    $discount,$shares,($debt0*$fx),($ic0*$fx),$leverage,($excess*$fx)
'NEAR TERM | Q4 revenue USDm {0:F6} | Q4 EBIT USDm {1:F6} | FY26 revenue USDm {2:F6} | FY26 EBIT USDm {3:F6} | Dec26 USDm {4:F6}' -f
    ((Sum-Decimal $q4Sales)*$fx),($q4Ebit*$fx),($fy26Group*$fx),($fy26Ebit*$fx),((Sum-Decimal $dec26)*$fx)
[decimal]$weight = $probE
[decimal]$weighted = 0
foreach ($line in $cases.GetEnumerator()) {
    $case = $line.Value
    $p = [decimal]$case.Probability
    $base = Forecast $case $discount $excess $false $false
    $down = Forecast $case ($discount - [decimal]'.01') $excess $false $false
    $up = Forecast $case ($discount + [decimal]'.01') $excess $false $false
    $unleveredGrowth = Forecast $case $discount $excess $true $false
    $holdP5 = Forecast $case $discount $excess $false $true
    $weight += $p
    $weighted += $p * $base.Value

    "AUDIT $($line.Key) | annual USDm"
    'P|Revenue|EBIT|Common income|D&A|Capex|Working capex|Other|Net borrowing|Owner cash|PV|Operating assets|Operating liabilities|Debt|Common equity|Balance error EURm'
    foreach ($row in $base.Audit) {
        '{0}|{1:F3}|{2:F3}|{3:F3}|{4:F3}|{5:F3}|{6:F3}|{7:F3}|{8:F3}|{9:F3}|{10:F3}|{11:F3}|{12:F3}|{13:F3}|{14:F3}|{15:G}' -f
            $row.P,($row.Revenue*$fx),($row.Ebit*$fx),($row.CommonIncome*$fx),($row.DA*$fx),
            ($row.Capex*$fx),($row.WorkingInvestment*$fx),($row.OtherReinvestment*$fx),
            ($row.NetBorrow*$fx),($row.OwnerCash*$fx),($row.DiscountedCash*$fx),
            ($row.OperatingAssets*$fx),($row.OperatingLiabilities*$fx),($row.Debt*$fx),
            ($row.CommonCapital*$fx),$row.BalanceError
    }
    'DETAIL {0} P1 revenue {1:F6} owner {2:F6} | P10 owner {3:F6} | terminal invest {4:F6} on NOPAT {5:F6} | PV explicit {6:F6} terminal {7:F6} | buy R {8:P5} | P10 NOPAT increment / P9 investment {9:P2} | P5 margin {10:P2} | min EBIT/interest {11:F3} | Max balance error {12:G}' -f
        $line.Key,($base.P1.Revenue*$fx),($base.P1.OwnerCash*$fx),($base.P10.OwnerCash*$fx),
        ($base.TerminalInvestment*$fx),($base.TerminalNopat*$fx),($base.ExplicitPv*$fx),
        ($base.TerminalPv*$fx),$base.ReinvestmentRate,$base.P10.IncrementalReturn,
        $base.P5.EbitMargin,$base.MinCoverage,$base.MaxBalanceError
    'MARGINS {0} P1 and P10 gross {1:P3}, {2:P3}; P1 and P10 overhead {3:P3}, {4:P3}; P1 to P10 incremental EBIT on sales {5:P3}; FY27 sales growth {6:P3} and expense growth {7:P3}' -f
        $line.Key,($base.P1.Gross / $base.P1.Revenue),($base.P10.Gross / $base.P10.Revenue),
        (($base.P1.Gross-$base.P1.Ebit)/$base.P1.Revenue), (($base.P10.Gross-$base.P10.Ebit)/$base.P10.Revenue),
        (($base.P10.Ebit-$base.P1.Ebit)/($base.P10.Revenue-$base.P1.Revenue)),
        $base.Calendar27Growth,$base.Calendar27ExpenseGrowth
    'SUMMARY {0} | probability {1:F2} | Base {2:F9} | low {3:F9} | high {4:F9} | no-debt {5:F9} | pre-fade {6:F9}' -f
        $line.Key,$p,$base.Value,$down.Value,$up.Value,$unleveredGrowth.Value,$holdP5.Value
}
$distress = Recovery $discount
if ($weight -ne [decimal]1) { throw "Probability check failed: $weight" }
$weighted += $probE * $distress.Value
'SUMMARY E | probability {0:F2} | recovery proceeds {1:F6} and claims {2:F6} USDm | Unfloored {3:F9} | Base {4:F9}' -f
    $probE,($distress.Proceeds*$fx),($distress.Claims*$fx),$distress.Unfloored,$distress.Value
'WEIGHTED {0:F9} | probability total {1:F2}' -f $weighted,$weight
'Trade correction USD per going-concern ADR {0:F12}; weighted USD per ADR {1:F12}' -f (
    ($modelTradeValue-$actualTradeValue)*$fx/$shares
),((1-$probE)*($modelTradeValue-$actualTradeValue)*$fx/$shares)
