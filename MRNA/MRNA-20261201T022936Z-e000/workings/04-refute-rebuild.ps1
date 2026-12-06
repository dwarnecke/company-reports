param([switch]$Full)

$ErrorActionPreference = 'Stop'

# Read only the scenario inputs from Model. No Model functions or output run here.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$modelText = Get-Content -Raw -LiteralPath $modelPath
$inputStart = $modelText.IndexOf('# Inputs are USD millions')
$inputEnd = $modelText.IndexOf('function Get-DecimalSum')
if ($inputStart -lt 0 -or $inputEnd -le $inputStart) { throw 'Model input section was not found.' }
. ([scriptblock]::Create($modelText.Substring($inputStart, $inputEnd - $inputStart)))

# Independent reading of Moderna SEC statements and the two quoted rate sources.
# Columns: revenue, product sales, other revenue, COGS, R&D, SG&A, EBIT, NI,
# D&A, cash PP&E, SBC, bought intangibles, CFO, acquisitions, equity investments.
$actual = [ordered]@{
    FY25 = @(1944,1818,126,868,3132,1018,-3074,-2822,215,192,483,10,-1873,0,0)
    FY24 = @(3236,3109,127,1464,4543,1174,-3945,-3561,189,1051,429,0,-3004,0,0)
    FY23 = @(6848,6671,177,4693,4845,1549,-4239,-4714,621,707,305,0,-3118,85,23)
    Y26 = @(1847,1719,128,1366,1883,671,-2073,-1963,190,146,351,74,-2715,0,0)
    Y25 = @(1266,1172,94,416,2357,710,-2217,-1996,148,153,370,10,-2803,0,0)
}
# Signed movements: receivables, prepaid assets, inventory, payables, accruals,
# deferred revenue; FY23 uses original 10-K, with deferred tax listed separately.
$observedWC = [ordered]@{
    FY25 = @(156,153,-34,-92,-2,41)
    FY24 = @(534,145,83,-69,-385,-439)
    FY23 = @(493,974,747,13,-340,-2060)
    Y26 = @(-1184,-28,-159,-32,35,160)
    Y25 = @(-703,-84,-213,-114,-196,108)
}
$auditRate = [decimal]0.0493 + [decimal]0.0462
$auditShares = [decimal]404.620975 + [decimal]24
$checkWeights = [ordered]@{ A=[decimal]0.25; B=[decimal]0.45; C=[decimal]0.20; D=[decimal]0.07; E=[decimal]0.03 }
$effectiveDate = [datetime]'2026-11-09'
$commitmentExpiry = [datetime]'2029-11-24'
$securedMaturity = [datetime]'2031-11-24'
$noteMaturity = [datetime]'2032-03-01'
$commitmentFeeRates = @([decimal]0.005,[decimal]0.010,[decimal]0.015)
$sweepThresholdFlat = [decimal]5
$sweepThresholdRate = [decimal]0.0025
$recentFederalCredit = [decimal]111 - [decimal]98
$recentStateCredit = ([decimal]208 - [decimal]194) * [decimal]0.25
$lastRecentFederalCreditPeriod = 19 # November 2045, assuming the recent increase has 2025 vintage.

function Sum-Values($numbers) {
    $total = [decimal]0
    foreach ($number in $numbers) { $total += [decimal]$number }
    return $total
}

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Decimal check failed.' }
if ((Sum-Values $checkWeights.Values) -ne 1) { throw 'The probabilities do not sum to one.' }
if ($auditRate -ne $baseRate -or $auditShares -ne $shares) { throw 'Mismatch in source constants.' }

$baseline = @(for ($j=0; $j -lt $actual.FY25.Count; $j++) {
    (Sum-Values @($actual.FY25[$j], $actual.Y26[$j], -$actual.Y25[$j]))
})
$workingCapitalUse = [ordered]@{}
foreach ($key in $observedWC.Keys) { $workingCapitalUse[$key] = -(Sum-Values $observedWC[$key]) }
$ttmWorkingCapitalUse = $workingCapitalUse.FY25 + $workingCapitalUse.Y26 - $workingCapitalUse.Y25

$filedLiquidity = Sum-Values @(1195,3976,2805)
$financialDebtCarrying = Sum-Values @(591,2958,27)
$nonCashWorkingCapital = (Sum-Values @(1367,313,493,87,69)) - (Sum-Values @(259,1395,268,106,139,-27,-23))
$sepFixedAssets = [decimal]2036 + [decimal]102
$otherNetAssets = (Sum-Values @(687,596,-87,-69,-102)) - (Sum-Values @(630,23,285))
$sepCapital = $nonCashWorkingCapital + $sepFixedAssets + $otherNetAssets + [decimal]500
if ($sepCapital -ne [decimal]6837 + $financialDebtCarrying - $filedLiquidity + [decimal]500) { throw 'Filed funding and asset ledgers disagree.' }
$grossFundingShare = $financialDebtCarrying / $sepCapital

$q4Sales = [decimal]1944 * [decimal]1.20 - [decimal]1847
$q4Opex = @((1700-1366),(2700-1883),(1000-671))
$q4CoreProfit = $q4Sales - (Sum-Values $q4Opex)
$q4CashAdjustments = Sum-Values @(-14,-10,62,120,-54,-9,45)
$collectionRelease = [decimal]8200 - $filedLiquidity - $q4CoreProfit - $q4CashAdjustments
$decCosts = [decimal]$q4Opex[0] * [decimal]0.25 + (Sum-Values $q4Opex[1..2]) / [decimal]3
$decCoreProfit = $q4Sales * [decimal]0.20 - $decCosts
$modeledOpeningCash = $filedLiquidity + ($q4CoreProfit - $decCoreProfit) + $q4CashAdjustments * [decimal]2 / [decimal]3 + $collectionRelease * [decimal]0.75
$startingExcess = $modeledOpeningCash - [decimal]500
$startingWC = $nonCashWorkingCapital - [decimal]0.75 * $collectionRelease
$startingFixed = $sepFixedAssets + ([decimal]54 - [decimal]62) * [decimal]2 / [decimal]3
$startingFederal = [decimal]4100 + ([decimal]1930 - ($q4CoreProfit - $decCoreProfit) + ([decimal]14 - [decimal]45) * [decimal]2 / [decimal]3) * [decimal]0.8
$startingDebt = [decimal]600 + [decimal]3000 + [decimal]21
$startingEquity = [decimal]500 + $otherNetAssets + $startingWC + $startingFixed - $startingDebt
$priorIC = [decimal]10901 + [decimal]62 - [decimal]9519 + [decimal]500
$latestFYIC = [decimal]8650 + [decimal]635 - [decimal]8135 + [decimal]500
$historicalRoic = [decimal]$actual.FY25[6] / (($priorIC + $latestFYIC) / [decimal]2)

function Get-ForecastOperations($case, [int]$period) {
    $i = $period - 1
    $price = [decimal]$case.Price[$i]
    if ($period -eq 1) {
        $calendarSales = @(for ($k=0; $k -lt 4; $k++) {
            [decimal]$case.FY27Doses[$k] * [decimal]$regularVaccinePrice[$k]
        }) + @([decimal]$case.FY27Other)
        $sales = [decimal]0
        for ($k=0; $k -lt 5; $k++) {
            $sales += $calendarSales[$k] * (1 - [decimal]$dec27SalesFractions[$k]) + [decimal]$q4Rev[$k] / [decimal]5
        }
        $grossCost = [decimal]$q4Opex[0] / [decimal]4 + (Sum-Values $calendarSales) * [decimal]$case.VaccineCos[0] * [decimal]0.9
        $paidPatients = [decimal]$case.FY27Melanoma * [decimal]0.8
        $rdSpend = [decimal]$q4Opex[1] / [decimal]3 + [decimal]$case.FY27RD * [decimal]11 / [decimal]12
        $adminSpend = [decimal]$q4Opex[2] / [decimal]3 + [decimal]$case.FY27SGA * [decimal]11 / [decimal]12
        $depreciation = [decimal]62 / [decimal]3 + [decimal]$case.FY27DA * [decimal]11 / [decimal]12
        $investment = [decimal]54 / [decimal]3 + [decimal]$case.FY27Capex * [decimal]11 / [decimal]12
    } else {
        $j = $i - 1
        $volumes = @($case.US[$j],$case.Contracts[$j],$case.OtherCovid[$j],$case.NewVaccines[$j])
        $sales = [decimal]$case.Other[$j]
        for ($k=0; $k -lt 4; $k++) { $sales += [decimal]$volumes[$k] * [decimal]$case.VaccinePrice[$k] }
        $grossCost = $sales * [decimal]$case.VaccineCos[$i]
        $paidPatients = (Sum-Values @($case.Melanoma[$i],$case.OtherCancer[$i]))
        $rdSpend = [decimal]$case.RD[$i]
        $adminSpend = [decimal]$case.SGA[$i]
        $depreciation = [decimal]$case.DA[$i]
        $investment = [decimal]0
        if ($period -lt 10) { $investment = [decimal]$case.Capex[$i] }
    }
    $therapySales = $paidPatients * $price / [decimal]2
    $combinedSales = $sales + $therapySales
    $operatingProfit = $combinedSales - $grossCost - $therapySales * [decimal]$case.CancerCos[$i] - $rdSpend - $adminSpend
    $endingWC = $sales * [decimal]$case.WC[$i] + $therapySales * [decimal]$case.CancerWC
    if ($period -eq 10) {
        $terminalGrowth = [decimal]$case.Growth
        $investment = $depreciation + [decimal]0.75 * $operatingProfit * $terminalGrowth / $auditRate - $endingWC * $terminalGrowth / (1 + $terminalGrowth)
    }
    return [pscustomobject]@{ Revenue=$combinedSales; EBIT=$operatingProfit; DA=$depreciation; Capex=$investment; CloseWC=$endingWC; Other=[decimal]$case.OtherInv[$i] }
}

function Get-CommitmentFee([datetime]$start, [datetime]$end, [decimal]$undrawn) {
    $fee = [decimal]0
    for ($k=0; $k -lt 3; $k++) {
        $from = $effectiveDate.AddYears($k)
        if ($k -gt 0) { $from = $from.AddDays(1) }
        $to = $effectiveDate.AddYears($k+1).AddDays(1)
        if ($k -eq 2) { $to = $commitmentExpiry }
        if ($start -gt $from) { $from = $start }
        if ($end -lt $to) { $to = $end }
        if ($to -gt $from) { $fee += $undrawn * $commitmentFeeRates[$k] * [decimal]($to-$from).Days / [decimal]360 }
    }
    return $fee
}

function Get-Interest([int]$period, [datetime]$start, [datetime]$end, [decimal]$oldTerm, [decimal]$oldNote, [decimal]$refiRate, [decimal]$noteRepay, [bool]$exact) {
    $interest = ($oldTerm + $oldNote) * $refiRate
    if ($period -le 5) { $interest = $oldTerm * [decimal]0.0848 }
    if ($period -eq 6) { $interest = ($oldTerm + ($oldNote - $noteRepay) * [decimal]0.75) * $refiRate }
    if ($exact -and $period -le 5) {
        $lastOldDay = $end
        if ($lastOldDay -gt $securedMaturity) { $lastOldDay = $securedMaturity }
        $interest = $oldTerm * [decimal]0.0848 * [decimal]($lastOldDay-$start).Days / [decimal]360
        $interest += $oldTerm * $refiRate * [decimal]($end-$lastOldDay).Days / [decimal]($end-$start).Days
    }
    if ($exact -and $period -eq 6) {
        $interest = $oldTerm * $refiRate + ($oldNote - $noteRepay) * $refiRate * [decimal]($end-$noteMaturity).Days / [decimal]($end-$start).Days
    }
    if ($period -eq 1) { $interest += [decimal]1 }
    return $interest
}

function Get-CashTaxes([decimal]$pretax, [decimal]$revenue, [int]$period, $accounts, [bool]$keepRecentCredits) {
    if ($period -eq 4 -and $keepRecentCredits) {
        $accounts.FederalCredit = [math]::Min($accounts.FederalCredit,$recentFederalCredit)
        $accounts.StateCredit = [math]::Min($accounts.StateCredit,$recentStateCredit)
    }
    $taxMinimum = [math]::Max([decimal]8,[decimal]0.009*$revenue)
    $usaProfit = [decimal]0.8 * $pretax
    if ($usaProfit -le 0) {
        $accounts.Federal -= $usaProfit
        return $taxMinimum
    }
    $deductionFederal = [math]::Min($accounts.Federal,[decimal]0.8*$usaProfit)
    $deductionState = [math]::Min($accounts.State,[decimal]0.5*$usaProfit)
    $accounts.Federal -= $deductionFederal
    $accounts.State -= $deductionState
    $federalDue = ($usaProfit-$deductionFederal) * [decimal]0.21
    $stateDue = ($usaProfit-$deductionState) * [decimal]0.04
    if ($period -le 3 -or $keepRecentCredits) {
        $federalOffset = [math]::Min($accounts.FederalCredit, $federalDue / [decimal]4)
        $stateOffset = [math]::Min($accounts.StateCredit, $stateDue / [decimal]4)
        $accounts.FederalCredit -= $federalOffset
        $accounts.StateCredit -= $stateOffset
        $federalDue -= $federalOffset
        $stateDue -= $stateOffset
    }
    return ($federalDue + $stateDue + [math]::Max($taxMinimum,[decimal]0.05*$pretax))
}

function Get-NolContinuation([decimal]$federal, [decimal]$state, [decimal]$credit, [decimal]$terminalEbit, [decimal]$interest, [decimal]$g, [decimal]$rate) {
    $discount = [decimal]1
    $unleveredProfit = $terminalEbit
    $value = [decimal]0
    $periods = 0
    while ($federal -gt 0 -or $state -gt 0 -or $credit -gt 0) {
        $periods++
        if ($periods -gt 1000) { throw 'Terminal NOL calculation did not converge.' }
        $discount *= 1 + $rate
        $domestic = [math]::Max([decimal]0, ($unleveredProfit - $interest) * [decimal]0.8)
        $federalDeduction = [math]::Min($federal, $domestic * [decimal]0.8)
        $stateDeduction = [math]::Min($state, $domestic * [decimal]0.5)
        $federal -= $federalDeduction
        $state -= $stateDeduction
        $creditUsed = [decimal]0
        if ($periods + 10 -le $lastRecentFederalCreditPeriod) {
            $creditUsed = [math]::Min($credit, ($domestic-$federalDeduction) * [decimal]0.21 / [decimal]4)
            $credit -= $creditUsed
        } else {
            $credit = [decimal]0
        }
        $value += ($federalDeduction * [decimal]0.21 + $stateDeduction * [decimal]0.04 + $creditUsed) / $discount
        $unleveredProfit *= 1 + $g
    }
    return @{ Value=$value; Years=$periods }
}

function Invoke-AuditCase([string]$id, [int]$level, [decimal]$rate, [bool]$noDraw=$false, [bool]$held=$false) {
    $case = $scenarios[$id]
    $now = [datetime]'2026-11-30'
    $term = [decimal]600; $notes = [decimal]3000; $lease = [decimal]21
    $wc = $startingWC; $fixedAssets = $startingFixed; $equity = $startingEquity
    $taxAccount = @{ Federal=$startingFederal; State=[decimal]990; FederalCredit=[decimal]111; StateCredit=[decimal]52 }
    $g = [decimal]$case.Growth
    $refiRate = [decimal]$case.RefiRate
    $discountFactor = [decimal]1
    $pvOwners = [decimal]0; $grossDraws = [decimal]0
    $cumulative = [decimal]0; $funding = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($p=1; $p -le 10; $p++) {
        $start = $now.AddYears($p-1)
        $end = $now.AddYears($p)
        $op = Get-ForecastOperations $case $p
        if ($p -eq 8) {
            $freezeRatios = @{ EBIT=$op.EBIT/$op.Revenue; Capex=$op.Capex/$op.Revenue; DA=$op.DA/$op.Revenue; WC=$op.CloseWC/$op.Revenue }
        }
        if ($held -and $p -gt 8) {
            $op.EBIT = $op.Revenue * $freezeRatios.EBIT
            $op.Capex = $op.Revenue * $freezeRatios.Capex
            $op.DA = $op.Revenue * $freezeRatios.DA
            $op.CloseWC = $op.Revenue * $freezeRatios.WC
        }
        $changeInWC = $op.CloseWC - $wc
        $realNetInvestment = $op.Capex + $changeInWC + $op.Other - $op.DA
        $newLoan = [decimal]0
        if (!$noDraw -and $p -le 2 -and $realNetInvestment -gt 0) {
            $newLoan = [math]::Min([decimal]$case.DrawLimit - $grossDraws, $grossFundingShare * $realNetInvestment)
        }
        $leaseRepayment = [decimal]0
        if ($p -eq 1) { $leaseRepayment = $lease }
        $noteRepayment = [decimal]0
        if ($p -eq 6) { $noteRepayment = [decimal]$case.NotePaydown }
        $fee = [decimal]0
        if ($level -ge 1) { $fee = Get-CommitmentFee $start $end ([decimal]900 - $grossDraws) }
        $interest = Get-Interest $p $start $end $term $notes $refiRate $noteRepayment ($level -ge 2)

        $assetPrepayment = [decimal]0
        if ($level -ge 3 -and $id -eq 'D' -and $op.Other -lt 0) {
            $eligibleProceeds = -$op.Other - [math]::Max($sweepThresholdFlat,$sweepThresholdRate*$op.Revenue)
            $assetPrepayment = [math]::Min($term,[math]::Max([decimal]0,$eligibleProceeds))
        }
        $pretax = $op.EBIT - $interest - $fee
        $tax = Get-CashTaxes $pretax $op.Revenue $p $taxAccount ($level -ge 5)
        $earnings = $pretax - $tax
        $borrowing = $newLoan - $leaseRepayment - $noteRepayment - $assetPrepayment
        $owners = $earnings - $realNetInvestment + $borrowing

        $grossDraws += $newLoan
        $term += $newLoan - $assetPrepayment
        $notes -= $noteRepayment
        $lease -= $leaseRepayment
        $debt = $term + $notes + $lease
        $wc = $op.CloseWC
        $fixedAssets += $op.Capex + $op.Other - $op.DA
        $equity += $earnings - $owners
        $operatingAssets = [decimal]500 + $otherNetAssets + $wc + $fixedAssets
        if ([math]::Abs($operatingAssets - $debt - $equity) -gt [decimal]0.000001) { throw "Operating balance failure in $id period $p." }
        $discountFactor *= 1 + $rate
        $discountedOwners = $owners / $discountFactor
        $pvOwners += $discountedOwners
        $cumulative += $owners
        $funding = [math]::Max($funding,[decimal]650-$cumulative)
        $rows.Add([pscustomobject]@{ P=$p; Revenue=$op.Revenue; EBIT=$op.EBIT; Interest=$interest; AresFee=$fee; Sweep=$assetPrepayment; Taxes=$tax; Earnings=$earnings; DA=$op.DA; Capex=$op.Capex; DeltaWC=$changeInWC; OtherI=$op.Other; Borrowing=$borrowing; Owner=$owners; PV=$discountedOwners; IC=$operatingAssets; Debt=$debt; Equity=$equity })
    }

    $p11Ebit = $rows[9].EBIT * (1 + $g)
    $p11Nopat = $p11Ebit * [decimal]0.75
    $p11Investment = $p11Nopat * $g / $rate
    $afterTaxInterest = $debt * $refiRate * [decimal]0.75
    $p11Owner = $p11Nopat - $p11Investment - $afterTaxInterest
    $gordon = $p11Owner / ($rate-$g)
    $fixedDebtCorrection = [decimal]0
    if ($level -ge 2) { $fixedDebtCorrection = $afterTaxInterest / ($rate-$g) - $afterTaxInterest / $rate }
    $tailShields = @{ Value=[decimal]0; Years=0 }
    if ($level -ge 4) {
        $remainingCredit = [decimal]0
        if ($level -ge 5) { $remainingCredit = $taxAccount.FederalCredit }
        $tailShields = Get-NolContinuation $taxAccount.Federal $taxAccount.State $remainingCredit $p11Ebit ($debt * $refiRate) $g $rate
    }
    $p10Value = $gordon + $fixedDebtCorrection + $tailShields.Value
    $legalValue = [decimal]650 / (1 + $rate)
    $raw = ($startingExcess - $legalValue + $pvOwners + $p10Value / $discountFactor) / $auditShares
    return [pscustomobject]@{
        Rows=$rows; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Discount=$discountFactor; PVYears=$pvOwners; PVTerminal=$p10Value/$discountFactor
        Gordon=$gordon; FinancingPV=$fixedDebtCorrection/$discountFactor; ShieldPV=$tailShields.Value/$discountFactor; ShieldYears=$tailShields.Years
        NOPAT=$p11Nopat; NetInvestment=$p11Investment; NetIncome=$p11Nopat-$afterTaxInterest; Owner11=$p11Owner
        FederalNOL=$taxAccount.Federal; StateNOL=$taxAccount.State; GrossDraws=$grossDraws; Funding=$funding; Year10Debt=$debt; Freeze=$freezeRatios
    }
}

$distressValue = [decimal]0
$distressDiscount = [decimal]1
for ($p=1; $p -le 6; $p++) { $distressDiscount *= 1+$auditRate }
$distressAssets = Sum-Values @(900,650,250,600)
$distressClaims = Sum-Values @(600,3000,250,1300)
$distressPriorToFloor = ($distressAssets-$distressClaims)/$distressDiscount/$auditShares
$previous = @{ A=[decimal]21.224276; B=[decimal]12.465768; C=[decimal]13.322281; D=[decimal]3.111969 }
$weighted = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$run = @{}
foreach ($id in @('A','B','C','D')) {
    $run[$id] = @(for ($level=0; $level -le 5; $level++) { Invoke-AuditCase $id $level $auditRate })
    if ([math]::Abs($run[$id][0].Value - $previous[$id]) -gt [decimal]0.000002) { throw "Independent uncorrected $id does not reproduce Model." }
    for ($level=0; $level -le 5; $level++) { $weighted[$level] += $checkWeights[$id] * $run[$id][$level].Value }
}

Write-Output ('Rates|Shares|September capital|Debt share: {0}|{1}|{2}|{3}' -f $auditRate,$auditShares,$sepCapital,$grossFundingShare)
Write-Output ('TTM revenue|product|other|COGS|R&D|SG&A|EBIT|NI|DA|PP&E|SBC|intangibles|CFO|acq|equity: {0}' -f ($baseline -join '|'))
Write-Output ('WC FY23|FY24|FY25|Y26|Y25|TTM: {0}|{1}|{2}|{3}|{4}|{5}' -f $workingCapitalUse.FY23,$workingCapitalUse.FY24,$workingCapitalUse.FY25,$workingCapitalUse.Y26,$workingCapitalUse.Y25,$ttmWorkingCapitalUse)
Write-Output ('Q425 CFO|Q425 WC release|Q426 revenue low/mid/high: {0}|{1}|{2}|{3}|{4}' -f ($actual.FY25[12]-$actual.Y25[12]),($workingCapitalUse.Y25-$workingCapitalUse.FY25),([decimal]1944*[decimal]1.15-1847),$q4Sales,([decimal]1944*[decimal]1.25-1847))
Write-Output ('Q426 WC release|Nov liquid|Excess|Nov WC|Nov fixed|Opening NOL: {0:F4}|{1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}' -f $collectionRelease,$modeledOpeningCash,$startingExcess,$startingWC,$startingFixed,$startingFederal)
Write-Output ('FY24 operating capital|FY25 operating capital|FY25 historical ROIC: {0}|{1}|{2:P4}' -f $priorIC,$latestFYIC,$historicalRoic)
Write-Output ('Distress assets|claims|raw/share|floored: {0}|{1}|{2:F8}|{3}' -f $distressAssets,$distressClaims,$distressPriorToFloor,$distressValue)
for ($level=0; $level -le 5; $level++) {
    $delta = [decimal]0
    if ($level -gt 0) { $delta = $weighted[$level] - $weighted[$level-1] }
    Write-Output ('Stage {0} weighted {1:F8}; delta {2:F8}' -f $level,$weighted[$level],$delta)
}
foreach ($id in @('A','B','C','D')) {
    $final = $run[$id][5]
    Write-Output ('{0} values L0 to L5: {1}' -f $id,(($run[$id] | ForEach-Object { $_.Value.ToString('F8',[cultureinfo]::InvariantCulture) }) -join '|'))
    $sens = @((Invoke-AuditCase $id 5 ($auditRate-[decimal]0.01)), (Invoke-AuditCase $id 5 ($auditRate+[decimal]0.01)), (Invoke-AuditCase $id 5 $auditRate $true), (Invoke-AuditCase $id 5 $auditRate $false $true))
    Write-Output ('{0} corrected sensitivities: {1}' -f $id,(($sens | ForEach-Object { $_.Value.ToString('F8',[cultureinfo]::InvariantCulture) }) -join '|'))
    Write-Output ('{0} PvYears|PvTerminal|P11NOPAT|P11netI|P11NI|P11Owner|FinancingPV|ShieldPV|TailYears|FedNOL|StateNOL|PeakFunding|P10Debt: {1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}|{7:F4}|{8:F4}|{9}|{10:F4}|{11:F4}|{12:F4}|{13:F4}' -f $id,$final.PVYears,$final.PVTerminal,$final.NOPAT,$final.NetInvestment,$final.NetIncome,$final.Owner11,$final.FinancingPV,$final.ShieldPV,$final.ShieldYears,$final.FederalNOL,$final.StateNOL,$final.Funding,$final.Year10Debt)
    Write-Output ('{0} P1–P3 commitment fees: {1:F4}|{2:F4}|{3:F4}' -f $id,$final.Rows[0].AresFee,$final.Rows[1].AresFee,$final.Rows[2].AresFee)
    Write-Output ('{0} base fade hold: {1:F8}' -f $id,(Invoke-AuditCase $id 0 $auditRate $false $true).Value)
    Write-Output ('{0} P1–P10 OCF: {1}' -f $id,(($final.Rows | ForEach-Object { $_.Owner.ToString('F2',[cultureinfo]::InvariantCulture) }) -join '|'))
    Write-Output ('{0} P1–P10 EBIT margin: {1}' -f $id,(($final.Rows | ForEach-Object { ($_.EBIT/$_.Revenue).ToString('P2',[cultureinfo]::InvariantCulture) }) -join '|'))
    $fromP1toP8 = ($final.Rows[7].EBIT-$final.Rows[0].EBIT) / ($final.Rows[7].Revenue-$final.Rows[0].Revenue)
    $fromP8toP10 = ($final.Rows[9].EBIT-$final.Rows[7].EBIT) / ($final.Rows[9].Revenue-$final.Rows[7].Revenue)
    $totalCapex = Sum-Values ($final.Rows | ForEach-Object { $_.Capex })
    Write-Output ('{0} incremental EBIT/revenue P1–8|P8–10|total capex: {1:P2}|{2:P2}|{3:F2}' -f $id,$fromP1toP8,$fromP8toP10,$totalCapex)
    if ($Full) { $final.Rows | ConvertTo-Csv -NoTypeInformation | Write-Output }
}
