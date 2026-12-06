$ErrorActionPreference = 'Stop'

# Original documents checked: Synopsys FY2025 10-K, July 2026 10-Q, August 2026
# guidance/supplement, September Investor Day and October ASR 8-K. Amounts are USD millions.
$rf = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$r = $rf + $erp
$shares = [decimal]191.636646 - [decimal]1.735 + [decimal]0.783

# Forecast inputs transcribed from the Model deliverable's assumptions, independent of its script and schedules.
$sales26 = [decimal[]]@(4970,2980,1765)
$standardEDA = '13 12 11 9 8 7 6 5 4.5 4.2 4'
$standardSA = '10.8 10 9 8 7 6 5 4.5 4.2 4 3.8'
$legacyAmort = [decimal[]]@(1542.106,1383.126,1380.166,1374.666,1310,1120,1020,860,470,65,45)
$credits = [decimal[]]@(18,16,12,8,6,0,0,0,0,0)
$cases = @(
    @{
        ID='A'; Weight=[decimal]0.40; G=[decimal]0.034; R=[decimal]0.14; ExitCost=[decimal]75
        Growth=@($standardEDA,$standardSA,'14 12 10 9 8 7 6 5 4.5 4.2 4')
        Gross='83.5 87 73 / 84.2 88.1 76.5 / 83.3 87 76'; Expenses='29.1 15.7 7 / 25.5 13.7 5.1 / 27 15 5.8'
        Capital='4.48 1.85 -4.5 33 0.75 / 3.35 2.30 -4.8 32 2.60 / 2.70 2.15 -4.1 32 6.35'
        TaxInterest='21.5 5.15 / 22 5.55 / 22 5.70'
    },
    @{
        ID='B'; Weight=[decimal]0.20; G=[decimal]0.038; R=[decimal]0.16; ExitCost=[decimal]75
        Growth=@('15.5 17 16 14 12 10 8 7 6 5 4.8','13.5 15 14 13 11 9 8 7 6 5 4.8','14.5 13 12 10 9 8 7 6 5 4.8 4.6')
        Gross='84 87.3 73 / 86.5 89.5 77.5 / 85 89 77'; Expenses='29.4 15.5 6.9 / 26 13.3 5 / 26.8 14.2 5.6'
        Capital='4.65 1.85 -4.2 33 1.20 / 3.90 2.65 -4.5 33 3.40 / 3.20 2.55 -3.8 32.5 6.65'
        TaxInterest='21.5 5.15 / 22 5.50 / 22 5.55'
    },
    @{
        ID='C'; Weight=[decimal]0.15; G=[decimal]0.036; R=[decimal]0.15; ExitCost=[decimal]75
        Growth=@($standardEDA,$standardSA,'22 22 22 20 17 14 11 9 7 6 5.5')
        Gross='83.5 87 71 / 84.2 88.1 84.5 / 83.3 87 83'; Expenses='29.7 15.6 7 / 26.1 13.9 5.1 / 27.7 14.5 5.6'
        Capital='4.60 1.85 -3.6 34 0.95 / 3.60 2.35 -3.2 35 3.50 / 2.90 2.25 -3.0 34 6.50'
        TaxInterest='21.5 5.15 / 22 5.55 / 22 5.65'
    },
    @{
        ID='D'; Weight=[decimal]0.15; G=[decimal]0.028; R=[decimal]0.12; ExitCost=[decimal]95
        Growth=@($standardEDA,$standardSA,'3.5 -4 -6 -3 0 1 2 2.5 2.5 2.7 2.7')
        Gross='83.5 87 68 / 83.9 87.7 66 / 83.3 87 69'; Expenses='29.5 15.8 7.15 / 27.7 14.7 5.6 / 28.6 15.2 5.9'
        Capital='4.40 1.85 -4.3 33 0.35 / 3.20 2.18 -3.4 32 1.30 / 2.60 2.08 -3.1 32 5.30'
        TaxInterest='22 5.15 / 22.5 5.95 / 22.5 6.25'
    },
    @{
        ID='E'; Weight=[decimal]0.08; G=[decimal]0.018; R=$null; ExitCost=[decimal]100
        Growth=@('10.5 7 3 -2 -4 -2 0 1 1.5 2 2','9.5 8 6 4 3 3 3 3 3 3 3','10 7 5 3 2 2 2 2 2 2 2')
        Gross='82.8 86.8 72 / 79 85 72 / 77.5 84 73'; Expenses='29.6 15.9 7.2 / 30.8 16.4 6.9 / 31 16.1 6.8'
        Capital='4.45 1.85 -4.1 33 0.20 / 3.10 2.30 -1.7 35 0.90 / 2.50 2.15 -1.4 34 3.70'
        TaxInterest='22 5.15 / 23 6.75 / 23 7.40'
    }
)
$fWeight = [decimal]0.02
$reported = [ordered]@{ A=[decimal]267.3160; B=[decimal]377.4119; C=[decimal]315.1197; D=[decimal]214.2859; E=[decimal]111.8892; F=[decimal]0 }

# Triple order FY2025, nine months FY2026, nine months FY2025. Filed statements and segment notes.
$sourceHistory = [ordered]@{
    Revenue=@(7054.178,7161.605,4799.318); EBIT=@(914.927,680.963,793.534)
    NetIncomeConsolidated=@(1333.251,627.290,884.798); NetIncomeCommon=@(1332.220,627.863,883.524)
    ContinuingNICommon=@(1336.120,627.863,887.424); DA=@(660.430,1362.021,211.307)
    Capex=@(169.454,156.089,134.908); SBC=@(893.294,712.631,655.909)
    Acquisition=@(16681.257,0,16681.257); Software=@(0,0,0); Strategic=@(4.100,1.402,4.086)
    Research=@(2479.338,2134.849,1732.496); CFO=@(1518.608,2298.603,878.870)
    AcquiredAmort=@(504.383,1210.292,99.193); Interest=@(446.729,429.313,251.977)
    ReceivablesEffect=@(-174.140,165.337,-27.989); InventoryEffect=@(-22.517,-133.944,-34.068)
    PrepaidEffect=@(66.918,-70.709,120.348); PayablesEffect=@(-13.487,90.610,31.384)
    DeferredRevenueEffect=@(235.261,116.166,-19.932); OtherLongEffect=@(-481.376,-125.304,-427.793)
    AutoRevenue=@(5302.340,5826.565,3454.617); IPRevenue=@(1751.838,1335.040,1344.701)
    AutoProfit=@(2213.526,2641.618,1447.181); IPProfit=@(419.325,302.170,363.084)
}

# Independent test of a two-period discount and a trailing-period splice.
$d = [decimal]1
1..2 | ForEach-Object { $d *= [decimal]1.1 }
if (([decimal]121 / $d) -ne 100 -or ([decimal]100 - [decimal]70 + [decimal]85) -ne 115) { throw 'Known checks failed.' }

$history = [ordered]@{}
foreach ($line in $sourceHistory.GetEnumerator()) {
    $history[$line.Key] = [decimal]$line.Value[0] - [decimal]$line.Value[2] + [decimal]$line.Value[1]
}
$history.WC = -($history.ReceivablesEffect + $history.InventoryEffect + $history.PrepaidEffect + $history.PayablesEffect + $history.DeferredRevenueEffect)
$history.WCBroad = $history.WC - $history.OtherLongEffect
$history.UnallocatedCosts = $history.AutoProfit + $history.IPProfit - $history.EBIT
$history.CFOAfterCapex = $history.CFO - $history.Capex
$history.EDA = [decimal]1135.4 + [decimal]1098.8 + [decimal]1162.4 + [decimal]1282.5
$history.Ansys = [decimal]667.7 + [decimal]885.6 + [decimal]652.4 + [decimal]711.1

$julyCash = [decimal]3607.669
$cashMinimum = [decimal]850
$saleReceivable = [decimal]22.202
$equitySecurity = [decimal]0.684
$bookDebt = [decimal]1020.247 + [decimal]9017.113
$bookCapital = [decimal]31151.379 + $bookDebt + [decimal]170.462 - ($julyCash - $cashMinimum) - $saleReceivable - $equitySecurity
$l = $bookDebt / $bookCapital
$stubCapex = [decimal]225 - [decimal]156.089 + [decimal]500 / 12
$stubSharePlan = ([decimal]124.585 - [decimal]262.761) * 4 / 9
$novCash = $julyCash + ([decimal]2800 - [decimal]2298.603) + [decimal]240 - $stubCapex + $stubSharePlan - [decimal]1000 - [decimal]11.057
$excess = $novCash - $cashMinimum - [decimal]400 - [decimal]85 + $saleReceivable + $equitySecurity
$openDebt = [decimal]10110.449 - [decimal]11.057
$grossWCAssets = [decimal]1318.747 + [decimal]479.129 + [decimal]1238.791 + [decimal]364.2 - $saleReceivable + [decimal]150
$grossWCLiabs = [decimal]1480.598 - [decimal]170.462 + [decimal]2715.109
$julyLegacy = [decimal]11458.656
$openLegacy = $julyLegacy - [decimal]401.849 - $legacyAmort[0] / 12
$openNetPPE = [decimal]749.598 + $stubCapex - [decimal]65
$fixedAssets = [decimal]26834.774 + [decimal]694.603
$fixedLiabs = [decimal]804.429 + [decimal]1537.388 - [decimal]850.250
$openTaxLiab = [decimal]850.250 - ($julyLegacy - $openLegacy) * [decimal]0.06
$openOtherAssets = [decimal]1248.781 - [decimal]364.2 - $equitySecurity + [decimal]95.515
$openOperatingAssets = $fixedAssets + $openNetPPE + $openLegacy + $openOtherAssets + $cashMinimum + $grossWCAssets
$openOperatingLiabs = $fixedLiabs + $grossWCLiabs + $openTaxLiab
$openEquity = $openOperatingAssets - $openOperatingLiabs - $openDebt

# Annual statements, using the same operating-cash convention as the historical benchmark.
$historicalCashRatio = $cashMinimum / [decimal]9715
$fiscal23Capital = [decimal]6153.258 + [decimal]18.078 - [decimal]1585.605 + [decimal]5318.014 * $historicalCashRatio - ([decimal]114.654 + [decimal]908.759 - [decimal]286.244 - [decimal]33.257)
$fiscal24Capital = [decimal]8993.206 + [decimal]15.601 - [decimal]4050.401 + [decimal]6127.436 * $historicalCashRatio
$fiscal25Capital = [decimal]28327.015 + [decimal]13484.515 - [decimal]2960.959 + [decimal]7054.178 * $historicalCashRatio
$cadence24Capital = [decimal]4673.578 + [decimal]2476.183 - [decimal]2644.030 + [decimal]4641.264 * $historicalCashRatio
$cadence25Capital = [decimal]5474.181 + [decimal]2480.150 - [decimal]3001.317 + [decimal]5296.759 * $historicalCashRatio
$normalizedTaxFactor = [decimal]0.78
$fiscal24Return = [decimal]1355.711 * $normalizedTaxFactor / (($fiscal23Capital + $fiscal24Capital) / 2)
$ttmReturn = $history.EBIT * $normalizedTaxFactor / (($fiscal25Capital + $bookCapital) / 2)
$cadence25Return = [decimal]1492.042 * $normalizedTaxFactor / (($cadence24Capital + $cadence25Capital) / 2)
$smallDealRate = ([decimal]422.374 + [decimal]297.692 + [decimal]156.947) / ([decimal]4615.714 + [decimal]5318.014 + [decimal]6127.436)

function Get-Ratios([string]$definition,[int]$period) {
    $anchors = $definition -split '\s*/\s*'
    $offset = 0
    $interval = 5
    $distance = $period - 1
    if ($period -gt 6) { $offset = 1; $interval = 4; $distance = $period - 6 }
    $early = $anchors[$offset] -split ' '
    $late = $anchors[$offset + 1] -split ' '
    for ($column = 0; $column -lt $early.Length; $column++) {
        (([decimal]$early[$column] * ($interval - $distance)) + ([decimal]$late[$column] * $distance)) / ($interval * 100)
    }
}

function Measure-IndependentCase($case,[decimal]$discount,[switch]$NoNew,[switch]$Freeze) {
    # Build period revenues independently from sequences of fiscal growth factors.
    $groups = @()
    foreach ($sector in 0..2) {
        $fiscal = New-Object 'System.Collections.Generic.List[decimal]'
        $fiscal.Add($sales26[$sector])
        foreach ($number in ($case.Growth[$sector] -split ' ')) {
            $fiscal.Add($fiscal[$fiscal.Count - 1] * (1 + [decimal]$number / 100))
        }
        $groups += ,$fiscal
    }
    $purchases = New-Object 'System.Collections.Generic.List[decimal]'
    $records = New-Object 'System.Collections.Generic.List[object]'
    $previousWorking = $cashMinimum + $grossWCAssets - $grossWCLiabs
    $debt = $openDebt
    $equity = $openEquity
    $operatingAssets = $openOperatingAssets
    $otherAssets = $openOtherAssets
    $currentTaxLiab = $openTaxLiab
    $legacyNet = $openLegacy
    $ppe = $openNetPPE
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $largestResidual = [decimal]0
    for ($period = 1; $period -le 10; $period++) {
        $groupRevenue = [decimal[]]@(0,0,0)
        foreach ($sector in 0..2) {
            $series = $groups[$sector]
            $groupRevenue[$sector] = (11 * $series[$period] + $series[$period + 1]) / 12
        }
        $sales = $groupRevenue[0] + $groupRevenue[1] + $groupRevenue[2]
        $grossRatios = @(Get-Ratios $case.Gross $period)
        $expenseRatios = @(Get-Ratios $case.Expenses $period)
        $capitalRatios = @(Get-Ratios $case.Capital $period)
        $taxInterest = @(Get-Ratios $case.TaxInterest $period)
        $grossProfit = [decimal]0
        foreach ($sector in 0..2) { $grossProfit += $groupRevenue[$sector] * $grossRatios[$sector] }
        $oldAmort = (11 * $legacyAmort[$period - 1] + $legacyAmort[$period]) / 12
        $newAmort = [decimal]0
        foreach ($cohort in ($purchases | Select-Object -Last 8)) { $newAmort += $cohort / 20 }
        $purchases.Add($sales * $capitalRatios[4])
        $taxRunoff = $oldAmort * [decimal]0.06
        $currentTaxLiab -= $taxRunoff
        $exitExpense = [decimal]0
        if ($period -eq 1) { $exitExpense = $case.ExitCost * 11 / 12 }
        $ebit = $grossProfit - $sales * ($expenseRatios[0] + $expenseRatios[1] + $expenseRatios[2]) - $exitExpense - $oldAmort - $newAmort
        $capex = $sales * $capitalRatios[0]
        $plantDA = $sales * $capitalRatios[1]
        $da = $plantDA + $oldAmort + $newAmort
        $operatingCash = $sales * [decimal]0.078
        $working = $operatingCash + $sales * $capitalRatios[2]
        if ($Freeze -and $period -ge 7) {
            $six = $records[5]
            $ebit = $six.EBIT / $six.Sales * $sales
            $capex = $six.Capex / $six.Sales * $sales
            $da = $six.DA / $six.Sales * $sales
            $working = $six.Working / $six.Sales * $sales
            $oldAmort = [Math]::Min($legacyNet,[Math]::Max([decimal]0,$da - $plantDA - $newAmort))
            $plantDA = $da - $oldAmort - $newAmort
        }
        $interest = $debt * $taxInterest[1]
        $bookTax = [Math]::Max([decimal]0,($ebit - $interest) * $taxInterest[0])
        $common = $ebit - $interest - $bookTax
        $otherInvestment = $purchases[$period - 1] + $taxRunoff - $credits[$period - 1]
        $workingInvestment = $working - $previousWorking
        $netInvestment = $capex + $workingInvestment + $otherInvestment - $da
        $debtFlow = $netInvestment * $l
        if ($NoNew) { $debtFlow = [Math]::Min([decimal]0,$debtFlow) }
        $cashFlow = $common + $da - $capex - $workingInvestment - $otherInvestment + $debtFlow
        $discountFactor /= 1 + $discount
        $pv += $cashFlow * $discountFactor

        # Build gross operating assets and liabilities from independent subaccounts.
        $wcAssets = $sales * $capitalRatios[3]
        $wcLiabs = $wcAssets + $operatingCash - $working
        $otherAssets += $purchases[$period - 1] - $newAmort - $credits[$period - 1]
        $ppe += $capex - $plantDA
        $legacyNet -= $oldAmort
        $operatingAssets = $fixedAssets + $operatingCash + $wcAssets + $otherAssets + $ppe + $legacyNet
        $operatingLiabs = $fixedLiabs + $wcLiabs + $currentTaxLiab
        $debt += $debtFlow
        $equity += $common - $cashFlow
        $residual = [Math]::Abs($operatingAssets - $operatingLiabs - $debt - $equity)
        $largestResidual = [Math]::Max($largestResidual,$residual)
        if ($residual -gt [decimal]0.0000001) { throw "Balance mismatch $($case.ID) P${period}: $residual" }
        $records.Add([pscustomobject]@{
            Sales=$sales; Automation=($groupRevenue[0]+$groupRevenue[1]); Gross=$grossProfit; EBIT=$ebit; Interest=$interest; Tax=$bookTax; NI=$common; DA=$da; Capex=$capex; AcquiredAmort=($oldAmort+$newAmort)
            Working=$working; Other=$otherInvestment; WcFlow=$workingInvestment; DebtFlow=$debtFlow; CashFlow=$cashFlow
            Assets=$operatingAssets; OpLiabs=$operatingLiabs; Debt=$debt; Equity=$equity; BookTaxRate=$taxInterest[0]; DebtRate=$taxInterest[1]; PPE=$ppe; Legacy=$legacyNet
        })
        $previousWorking = $working
    }
    $ten = $records[9]
    $returnOnNew = $discount
    if ($null -ne $case.R) { $returnOnNew = $case.R }
    $ebit11 = $ten.EBIT * (1 + $case.G)
    $nopat11 = $ebit11 * (1 - $ten.BookTaxRate)
    $investment11 = $case.G * $nopat11 / $returnOnNew
    $borrow11 = $l * $investment11
    if ($NoNew) { $borrow11 = [decimal]0 }
    $owner11 = $nopat11 - $ten.Debt * $ten.DebtRate * (1 - $ten.BookTaxRate) - $investment11 + $borrow11
    $tv = $owner11 / ($discount - $case.G)
    $raw = ($pv + $tv * $discountFactor + $excess) / $shares
    [pscustomobject]@{
        Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Rows=$records; PVEarly=$pv; PVT=$tv * $discountFactor
        NOPAT11=$nopat11; Investment11=$investment11; CF11=$owner11; TV=$tv; MaxResidual=$largestResidual
        FY27=($groups[0][1]+$groups[1][1]+$groups[2][1])
    }
}

Write-Output ('Inputs: r={0:F6} probability sum={1:F2} shares={2:F6} IC={3:F3} L={4:F9} opening cash={5:F3} excess={6:F3}' -f $r,($cases[0].Weight+$cases[1].Weight+$cases[2].Weight+$cases[3].Weight+$cases[4].Weight+$fWeight),$shares,$bookCapital,$l,$novCash,$excess)
Write-Output ('TTM: ' + (($history.GetEnumerator() | ForEach-Object { '{0}={1:F3}' -f $_.Key,$_.Value }) -join ' '))
Write-Output ('Benchmarks: FY24 SNPS {0:P4}; TTM SNPS {1:P4}; FY25 Cadence {2:P4}; FY22-24 SNPS cash acquisitions / sales {3:P4}' -f $fiscal24Return,$ttmReturn,$cadence25Return,$smallDealRate)
$total = [decimal]0
$baseAutomationP3 = [decimal]0
foreach ($case in $cases) {
    $base = Measure-IndependentCase $case $r
    $low = Measure-IndependentCase $case ($r - [decimal]0.01)
    $high = Measure-IndependentCase $case ($r + [decimal]0.01)
    $noBorrow = Measure-IndependentCase $case $r -NoNew
    $frozen = Measure-IndependentCase $case $r -Freeze
    $total += $base.Value * $case.Weight
    if ([Math]::Abs($reported[$case.ID] - $base.Value) -gt [decimal]0.000051) { throw "Value discrepancy in $($case.ID)." }
    $one = $base.Rows[0]
    $six = $base.Rows[5]
    $ten = $base.Rows[9]
    $rate = ($ten.Sales / $base.Rows[8].Sales) - 1
    $incEarly = ($six.EBIT - $one.EBIT) / ($six.Sales - $one.Sales)
    $incLate = ($ten.EBIT - $six.EBIT) / ($ten.Sales - $six.Sales)
    $incLateBeforeAcquiredAmort = ($ten.EBIT + $ten.AcquiredAmort - $six.EBIT - $six.AcquiredAmort) / ($ten.Sales - $six.Sales)
    $grossLeverageProxy = $one.Debt / ($one.EBIT + $one.DA)
    if ($case.ID -eq 'A') { $baseAutomationP3 = $base.Rows[2].Automation }
    if ($case.ID -eq 'B') { Write-Output ('B less A period-3 Design Automation sales: {0:F3}' -f ($base.Rows[2].Automation - $baseAutomationP3)) }
    $steadyRate = $case.G
    if ([Math]::Abs($rate - $steadyRate) -gt [decimal]0.02) { throw "Growth fade failed in $($case.ID)." }
    $fundingAtG = $ten.Debt * $case.G
    $borrowing11 = $base.Investment11 * $l
    Write-Output ('{0}: modeled {1:F4}, recomputed {2:F8}; -100bp {3:F6}; +100bp {4:F6}; zero new {5:F6}; frozen {6:F6}; balance residual {7:F10}' -f $case.ID,$reported[$case.ID],$base.Value,$low.Value,$high.Value,$noBorrow.Value,$frozen.Value,$base.MaxResidual)
    Write-Output ('FY27 {0:F3} P1 sales {1:F3} margin {2:P2} owner flow {3:F3}; P10 growth {4:P2} margin {5:P2} net inv {6:F3}; incremental EBIT P1-6 {7:P2}, P6-10 {8:P2}' -f $base.FY27,$one.Sales,($one.EBIT/$one.Sales),$one.CashFlow,$rate,($ten.EBIT/$ten.Sales),($ten.Capex-$ten.DA+$ten.WcFlow+$ten.Other),$incEarly,$incLate)
    Write-Output ('P1 gross debt / unadjusted EBITDA {0:F3}x; P6-10 incremental EBIT before acquired amortization {1:P2}; P11 NOPAT reinvested {2:P2}' -f $grossLeverageProxy,$incLateBeforeAcquiredAmort,($base.Investment11/$base.NOPAT11))
    Write-Output ('Owner cash by annual period: ' + (($base.Rows | ForEach-Object { '{0:F2}' -f $_.CashFlow }) -join ' / '))
    Write-Output ('TV NOPAT {0:F3}; net inv {1:F3}; owner CF {2:F3}; TV {3:F3}; PV explicit {4:F3}; PV TV {5:F3}; borrow minus constant-debt-ratio increment {6:F3}' -f $base.NOPAT11,$base.Investment11,$base.CF11,$base.TV,$base.PVEarly,$base.PVT,($borrowing11-$fundingAtG))
    Write-Output ('Value sensitivity of +100 eligible opening net excess assets: {0:F6}' -f ([decimal]100 / $shares))
}
$distressedCF = [decimal]6500 * [decimal]0.12 * (1 - [decimal]0.23) - [decimal]50
foreach ($discount in @($r,($r-[decimal]0.01),($r+[decimal]0.01))) {
    $enterprise = $distressedCF / $discount
    $residual = $enterprise + [decimal]400 - $openDebt - [decimal]450
    $rawRecovery = $residual / (1 + $discount) / $shares
    Write-Output ('F: r={0:P2}; E={1:F3}; estate residual={2:F3}; unfloored={3:F6}; floored={4:F6}' -f $discount,$enterprise,$residual,$rawRecovery,[Math]::Max([decimal]0,$rawRecovery))
}
Write-Output ('Unadjusted probability-weighted value: {0:F8}' -f $total)
