# Netflix refutation audit. All monetary figures are USD millions except per-share values.
# Reported inputs are at the top; all arithmetic uses [decimal] and repeated multiplication.

$fy2025Revenue = [decimal]'45183.036'
$nineMonth2026Revenue = [decimal]'37683.871'
$nineMonth2025Revenue = [decimal]'33132.274'
$fy2025OperatingIncome = [decimal]'13326.603'
$nineMonth2026OperatingIncome = [decimal]'12608.207'
$nineMonth2025OperatingIncome = [decimal]'10369.940'
$fy2025NetIncome = [decimal]'10981.201'
$nineMonth2026NetIncome = [decimal]'12348.132'
$nineMonth2025NetIncome = [decimal]'8562.680'
$fy2025ContentAmortization = [decimal]'16422.166'
$nineMonth2026ContentAmortization = [decimal]'12764.663'
$nineMonth2025ContentAmortization = [decimal]'11657.930'
$fy2025OtherDA = [decimal]'333.389'
$nineMonth2026OtherDA = [decimal]'306.205'
$nineMonth2025OtherDA = [decimal]'247.406'
$fy2025Capex = [decimal]'688.220'
$nineMonth2026Capex = [decimal]'693.540'
$nineMonth2025Capex = [decimal]'448.885'
$fy2025SBC = [decimal]'368.449'
$nineMonth2026SBC = [decimal]'405.440'
$nineMonth2025SBC = [decimal]'233.825'

$originalValues = [ordered]@{
    O1=[decimal]'74.615273860567156602872971367'
    O2=[decimal]'95.94111085414551779560766764'
    O3=[decimal]'47.387529827640617557700781228'
    O4=[decimal]'28.246568910218344858542968635'
    O5=[decimal]'0'
}
$probabilities = [ordered]@{O1=[decimal]'0.45';O2=[decimal]'0.15';O3=[decimal]'0.25';O4=[decimal]'0.10';O5=[decimal]'0.05'}

Write-Output "Known decimal check (100 / 4): $([decimal]100 / [decimal]4)"

# Load the corrected driver schedules, while suppressing their presentation output.
$modelPresentation = . "$PSScriptRoot\03-model-dcf.ps1"

# Re-derive the TTM baseline directly from FY2025 + 9M2026 - 9M2025.
$ttmRevenue = $fy2025Revenue + $nineMonth2026Revenue - $nineMonth2025Revenue
$ttmOperatingIncome = $fy2025OperatingIncome + $nineMonth2026OperatingIncome - $nineMonth2025OperatingIncome
$ttmNetIncome = $fy2025NetIncome + $nineMonth2026NetIncome - $nineMonth2025NetIncome
$ttmContentAmortization = $fy2025ContentAmortization + $nineMonth2026ContentAmortization - $nineMonth2025ContentAmortization
$ttmOtherDA = $fy2025OtherDA + $nineMonth2026OtherDA - $nineMonth2025OtherDA
$ttmCapex = $fy2025Capex + $nineMonth2026Capex - $nineMonth2025Capex
$ttmSBC = $fy2025SBC + $nineMonth2026SBC - $nineMonth2025SBC

# Independently recompute every owner cash flow, discount factor, terminal value,
# per-share value, balance identity and equity roll-forward from the schedule rows.
$auditRows = @()
foreach ($result in $baseResults) {
    $discountFactor = [decimal]1
    $pvExplicitAudit = [decimal]0
    $maxOwnerCashFlowDifference = [decimal]0
    $maxBalanceDifference = [decimal]0
    $maxEquityRollDifference = [decimal]0
    $openingEquityAudit = $openingOperatingEquity

    foreach ($row in $result.Rows) {
        $ownerCashFlowAudit = [decimal]$row.NetIncome - [decimal]$row.NetInvestment + [decimal]$row.NetBorrowing
        $ownerDifference = [decimal]$row.OwnerCashFlow - $ownerCashFlowAudit
        if ($ownerDifference -lt 0) { $ownerDifference = -$ownerDifference }
        if ($ownerDifference -gt $maxOwnerCashFlowDifference) { $maxOwnerCashFlowDifference = $ownerDifference }

        $discountFactor = $discountFactor * ([decimal]1 + $baseDiscountRate)
        $pvExplicitAudit += $ownerCashFlowAudit / $discountFactor

        $balanceDifference = [decimal]$row.OperatingAssets - [decimal]$row.OperatingLiabilities - [decimal]$row.Debt - [decimal]$row.Equity
        if ($balanceDifference -lt 0) { $balanceDifference = -$balanceDifference }
        if ($balanceDifference -gt $maxBalanceDifference) { $maxBalanceDifference = $balanceDifference }

        $equityRollAudit = $openingEquityAudit + [decimal]$row.NetIncome - $ownerCashFlowAudit
        $equityDifference = [decimal]$row.Equity - $equityRollAudit
        if ($equityDifference -lt 0) { $equityDifference = -$equityDifference }
        if ($equityDifference -gt $maxEquityRollDifference) { $maxEquityRollDifference = $equityDifference }
        $openingEquityAudit = [decimal]$row.Equity
    }

    $last = $result.Rows[-1]
    $period11RevenueAudit = [decimal]$last.Revenue * ([decimal]1 + [decimal]$result.G)
    $period11EBITAudit = $period11RevenueAudit * [decimal]$last.OperatingMargin
    $period11NOPATAudit = $period11EBITAudit * ([decimal]1 - $baseTaxRates[9])
    $period11NetInvestmentAudit = ([decimal]$result.G / [decimal]$result.R) * $period11NOPATAudit
    $period11InterestAudit = [decimal]$last.Debt * [decimal](($outcomes | Where-Object Id -eq $result.Id).InterestRate)
    $period11PretaxAudit = $period11EBITAudit - $period11InterestAudit
    $period11TaxAudit = [decimal]0
    if ($period11PretaxAudit -gt 0) { $period11TaxAudit = $period11PretaxAudit * $baseTaxRates[9] }
    $period11NetIncomeAudit = $period11PretaxAudit - $period11TaxAudit
    $period11NetBorrowingAudit = $debtShare * $period11NetInvestmentAudit
    $period11OwnerCashFlowAudit = $period11NetIncomeAudit - $period11NetInvestmentAudit + $period11NetBorrowingAudit
    $terminalValueAudit = $period11OwnerCashFlowAudit / ($baseDiscountRate - [decimal]$result.G)
    $pvTerminalAudit = $terminalValueAudit / $discountFactor
    $perShareAudit = ($pvExplicitAudit + $pvTerminalAudit + $excessAssets) / $shares

    $auditRows += [pscustomobject]@{
        Id=$result.Id
        Modeled=$result.PerShare
        Recomputed=$perShareAudit
        Difference=$perShareAudit-$result.PerShare
        MaxOwnerCFDifference=$maxOwnerCashFlowDifference
        MaxBalanceDifference=$maxBalanceDifference
        MaxEquityRollDifference=$maxEquityRollDifference
        P10NetInvestment=$last.NetInvestment
        P11NetInvestment=$period11NetInvestmentAudit
        P10ToP11GapPctRevenue=(($period11NetInvestmentAudit-[decimal]$last.NetInvestment)/[decimal]$last.Revenue)
    }
}

# Recompute period 1 from the 35 remaining Q4 days and 330 days of FY2027.
$periodOneChecks = @()
foreach ($outcome in $outcomes) {
    $expectedUCAN = ($q4UCAN*$remaining2026Days/$q4Days) + (($fy2026UCAN*([decimal]1+$outcome.FY27Growth[0]))*$daysFrom2027/$daysIn2027)
    $expectedEMEA = ($q4EMEA*$remaining2026Days/$q4Days) + (($fy2026EMEA*([decimal]1+$outcome.FY27Growth[1]))*$daysFrom2027/$daysIn2027)
    $expectedLATAM = ($q4LATAM*$remaining2026Days/$q4Days) + (($fy2026LATAM*([decimal]1+$outcome.FY27Growth[2]))*$daysFrom2027/$daysIn2027)
    $expectedAPAC = ($q4APAC*$remaining2026Days/$q4Days) + (($fy2026APAC*([decimal]1+$outcome.FY27Growth[3]))*$daysFrom2027/$daysIn2027)
    $expectedRevenue = $expectedUCAN+$expectedEMEA+$expectedLATAM+$expectedAPAC
    $actualRevenue = [decimal](($baseResults | Where-Object Id -eq $outcome.Id).Rows[0].Revenue)
    $periodOneChecks += [pscustomobject]@{Id=$outcome.Id;Expected=$expectedRevenue;Modeled=$actualRevenue;Difference=$expectedRevenue-$actualRevenue}
}

# Restore the original reinvestment arrays (and O2 R) to reproduce the submitted
# model before applying any finding. This separates arithmetic reproduction from
# the later assumption corrections.
$originalCashContent = [ordered]@{
    O1=[decimal[]]@('0.370','0.360','0.355','0.350','0.345','0.340','0.338','0.335','0.333','0.330')
    O2=[decimal[]]@('0.380','0.375','0.370','0.365','0.360','0.355','0.350','0.347','0.343','0.340')
    O3=[decimal[]]@('0.375','0.370','0.365','0.362','0.360','0.358','0.357','0.356','0.355','0.355')
    O4=[decimal[]]@('0.360','0.320','0.300','0.300','0.320','0.340','0.360','0.380','0.395','0.405')
}
$originalRecomputations = @()
foreach ($outcome in $outcomes) {
    $originalOutcome = $outcome.PSObject.Copy()
    $originalOutcome.CashContent = $originalCashContent[$outcome.Id]
    if ($outcome.Id -eq 'O2') { $originalOutcome.R = [decimal]'0.2000' }
    $originalResult = Invoke-OutcomeModel $originalOutcome $baseDiscountRate $true $false
    $originalLast = $originalResult.Rows[-1]
    $originalRecomputations += [pscustomobject]@{
        Id=$outcome.Id
        Submitted=$originalValues[$outcome.Id]
        Recomputed=$originalResult.PerShare
        Difference=$originalResult.PerShare-$originalValues[$outcome.Id]
        P10NetInvestment=$originalLast.NetInvestment
        P11NetInvestment=$originalResult.Period11NetInvestment
        Gap=$originalResult.Period11NetInvestment-$originalLast.NetInvestment
        GapPctRevenue=(($originalResult.Period11NetInvestment-$originalLast.NetInvestment)/$originalLast.Revenue)
    }
}

# Isolate the O2 R correction before applying the reinvestment-convergence correction.
$o2Current = $outcomes | Where-Object Id -eq 'O2'
$o2RCorrectionOnly = $o2Current.PSObject.Copy()
$o2RCorrectionOnly.R = [decimal]'0.1800'
$o2RCorrectionOnly.CashContent = [decimal[]]@('0.380','0.375','0.370','0.365','0.360','0.355','0.350','0.347','0.343','0.340')
$o2RCorrectionOnlyResult = Invoke-OutcomeModel $o2RCorrectionOnly $baseDiscountRate $true $false

# Recreate the old no-new-borrowing error for O4: it suppressed repayments as
# well as new debt. Operating drivers come from the corrected sensitivity run.
function Get-LegacyNoBorrowingValue {
    param($Outcome)
    $correctNoBorrow = Invoke-OutcomeModel $Outcome $baseDiscountRate $false $false
    $legacyDebt = $adjustedDebt
    $legacyPVExplicit = [decimal]0
    $legacyDiscountFactor = [decimal]1
    foreach ($row in $correctNoBorrow.Rows) {
        $legacyInterest = $legacyDebt * [decimal]$Outcome.InterestRate
        $legacyPretax = [decimal]$row.EBIT - $legacyInterest
        $legacyTax = [decimal]0
        if ($legacyPretax -gt 0) { $legacyTax = $legacyPretax * $baseTaxRates[[int]$row.Period-1] }
        $legacyNetIncome = $legacyPretax - $legacyTax
        $legacyOwnerCashFlow = $legacyNetIncome - [decimal]$row.NetInvestment
        $legacyDiscountFactor = $legacyDiscountFactor * ([decimal]1 + $baseDiscountRate)
        $legacyPVExplicit += $legacyOwnerCashFlow / $legacyDiscountFactor
    }
    $legacyLast = $correctNoBorrow.Rows[-1]
    $legacyP11Revenue = [decimal]$legacyLast.Revenue * ([decimal]1 + [decimal]$Outcome.G)
    $legacyP11EBIT = $legacyP11Revenue * [decimal]$legacyLast.OperatingMargin
    $legacyTerminalR = [decimal]$Outcome.R
    if (-not $Outcome.HasMoat) { $legacyTerminalR = $baseDiscountRate }
    $legacyP11NOPAT = $legacyP11EBIT * ([decimal]1-$baseTaxRates[9])
    $legacyP11NetInvestment = ([decimal]$Outcome.G/$legacyTerminalR)*$legacyP11NOPAT
    $legacyP11Pretax = $legacyP11EBIT - ($legacyDebt*[decimal]$Outcome.InterestRate)
    $legacyP11Tax = [decimal]0
    if ($legacyP11Pretax -gt 0) { $legacyP11Tax = $legacyP11Pretax*$baseTaxRates[9] }
    $legacyP11OwnerCashFlow = ($legacyP11Pretax-$legacyP11Tax)-$legacyP11NetInvestment
    $legacyTerminalValue = $legacyP11OwnerCashFlow/($baseDiscountRate-[decimal]$Outcome.G)
    return ($legacyPVExplicit+($legacyTerminalValue/$legacyDiscountFactor)+$excessAssets)/$shares
}

$legacyO4NoBorrowingValue = Get-LegacyNoBorrowingValue ($outcomes | Where-Object Id -eq 'O4')
$correctO4NoBorrowingValue = [decimal](($sensitivityResults | Where-Object Id -eq 'O4').NoNewBorrowing)

$probabilitySum = [decimal]0
$weightedBefore = [decimal]0
$weightedAfter = [decimal]0
foreach ($id in $probabilities.Keys) {
    $probabilitySum += $probabilities[$id]
    $weightedBefore += $probabilities[$id]*$originalValues[$id]
    if ($id -eq 'O5') { $weightedAfter += $probabilities[$id]*[decimal]0 }
    else { $weightedAfter += $probabilities[$id]*[decimal](($baseResults | Where-Object Id -eq $id).PerShare) }
}

$r2WeightedEffect = $probabilities.O2*($o2RCorrectionOnlyResult.PerShare-$originalValues.O2)
$r1WeightedEffect = $probabilities.O1*(($baseResults|Where-Object Id -eq 'O1').PerShare-$originalValues.O1) +
    $probabilities.O2*(($baseResults|Where-Object Id -eq 'O2').PerShare-$o2RCorrectionOnlyResult.PerShare) +
    $probabilities.O3*(($baseResults|Where-Object Id -eq 'O3').PerShare-$originalValues.O3) +
    $probabilities.O4*(($baseResults|Where-Object Id -eq 'O4').PerShare-$originalValues.O4)

Write-Output ("TTM baseline: revenue {0:F3}; operating income {1:F3}; net income {2:F3}; total D&A {3:F3}; capex {4:F3}; SBC {5:F3}" -f $ttmRevenue,$ttmOperatingIncome,$ttmNetIncome,($ttmContentAmortization+$ttmOtherDA),$ttmCapex,$ttmSBC)
Write-Output ("r check: {0} + {1} = {2}" -f $treasury10Y,$equityRiskPremium,($treasury10Y+$equityRiskPremium))
Write-Output ("Probability sum: {0}" -f $probabilitySum)
Write-Output "Period 1 checks"
$periodOneChecks | Format-Table -AutoSize
Write-Output "Independent DCF and balance checks"
$auditRows | Format-Table -AutoSize
Write-Output "Submitted-model reproduction and original terminal-fade gaps"
$originalRecomputations | Format-Table -AutoSize
Write-Output ("O2 after R correction only: {0:F9}" -f $o2RCorrectionOnlyResult.PerShare)
Write-Output ("O4 no-borrowing sensitivity, legacy versus corrected: {0:F9} -> {1:F9}" -f $legacyO4NoBorrowingValue,$correctO4NoBorrowingValue)
Write-Output ("Weighted value: {0:F9} -> {1:F9}" -f $weightedBefore,$weightedAfter)
Write-Output ("R1 weighted effect: {0:F9}" -f $r1WeightedEffect)
Write-Output ("R2 weighted effect: {0:F9}" -f $r2WeightedEffect)
Write-Output ("R1 + R2 reconciliation: {0:F9}" -f ($r1WeightedEffect+$r2WeightedEffect))
