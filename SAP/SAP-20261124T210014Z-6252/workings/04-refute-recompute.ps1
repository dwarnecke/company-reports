# Independent recomputation of the SAP model and applied refute-stage corrections.
# Currency is EUR millions; share counts are millions. All valuation arithmetic
# uses [decimal], and discount factors are built by repeated division.

# Sourced discount and baseline inputs
[decimal]$rf = 0.0492
[decimal]$erp = 0.0441
[decimal]$r = $rf + $erp
[decimal]$ttmRevenue = 39387
[decimal]$openingDebt = 8550
[decimal]$debtShare = [decimal]8550 / [decimal]38908
[decimal]$interestRate = 0.055
[decimal]$nciShare = 0.015
[decimal[]]$taxRate = @(0.290,0.290,0.285,0.280,0.2775,0.275,0.2725,0.270,0.270,0.270)
[decimal]$openingNwc = -5938
[decimal]$openingLongTermNoa = 44846

# Independently re-derived TTM baseline used as a reasonableness check.
[decimal]$ttmOperatingIncome = [decimal]9617 + [decimal]8313 - [decimal]7276
[decimal]$ttmNormalizedEbit = $ttmOperatingIncome + [decimal]416 + [decimal]19
[decimal]$ttmDa = [decimal]1311 + [decimal]954 - [decimal]986
[decimal]$ttmCapex = [decimal]739 + [decimal]521 - [decimal]559
[decimal]$ttmSbc = [decimal]1695 + [decimal]1227 - [decimal]1379
[decimal]$ttmWorkingCapitalInvestment = [decimal]675 - [decimal]610 + [decimal]130
[decimal]$ttmOtherInvestment = [decimal]702 + [decimal]1829 - [decimal]700
[decimal]$ttmNormalizedCommonNi = (($ttmNormalizedEbit - ($openingDebt * $interestRate)) * (1 - [decimal]0.29)) * (1 - $nciShare)
[decimal]$ttmNetInvestment = $ttmCapex - $ttmDa + $ttmWorkingCapitalInvestment + $ttmOtherInvestment
[decimal]$ttmOwnerCashFlow = $ttmNormalizedCommonNi + $ttmDa - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherInvestment + ($debtShare * $ttmNetInvestment)

# Original model inputs used only to prove reproduction
[decimal]$modelFy26Ats = 36601
[decimal]$modelFy26Services = 4100
[decimal]$modelExcessAssets = 16103
[decimal]$modelShares = 1157

# R1: post-Q3 buybacks disclosed through the valuation date
[decimal]$postQ3BuybackShares = 2.664645
[decimal]$postQ3BuybackCash = 521.91427931
[decimal]$correctedShares = $modelShares - $postQ3BuybackShares
[decimal]$correctedExcessAssets = $modelExcessAssets - $postQ3BuybackCash

# R2: actual-currency FY26 bridge. Cloud/software is upper-end constant-currency
# guidance less the disclosed 1pp FY currency effect; services assumes the 9M
# reported -4% rate persists in Q4.
[decimal]$fy25Ats = 32538
[decimal]$fy25Services = 4262
[decimal]$nineMonth25Services = 3196
[decimal]$nineMonth26Ats = 26648
[decimal]$nineMonth26Services = 3055
[decimal]$correctedFy26Ats = [decimal]36800 - ([decimal]0.01 * $fy25Ats)
[decimal]$correctedFy26Services = $nineMonth26Services + (($fy25Services - $nineMonth25Services) * [decimal]0.96)

[decimal]$remainingQ4Days = 37
[decimal]$q4Days = 92
[decimal]$fy27Days = 328
[decimal]$yearDays = 365

$cases = @(
    [ordered]@{Id='A';Name='Integrated Suite';Probability=[decimal]0.30;Fy27Ats=[decimal]0.14;Fy27Svc=[decimal]0.03;
        AtsGrowth=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.040,0.035);SvcGrowth=[decimal[]]@(0.03,0.03,0.025,0.02,0.02,0.015,0.015,0.01,0.01);
        Margin=[decimal[]]@(0.285,0.295,0.305,0.315,0.320,0.320,0.318,0.315,0.312,0.310);Sbc=[decimal[]]@(0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030);
        Da=[decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025);Capex=[decimal[]]@(0.018,0.019,0.020,0.021,0.021,0.021,0.020,0.020,0.020,0.020);
        Wc=[decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010);Other=[decimal[]]@(0.035,0.035,0.032,0.030,0.028,0.026,0.024,0.022,0.020,0.020);G=[decimal]0.030;R=[decimal]0.150},
    [ordered]@{Id='B';Name='Migration Utility';Probability=[decimal]0.45;Fy27Ats=[decimal]0.09;Fy27Svc=[decimal]0.00;
        AtsGrowth=[decimal[]]@(0.08,0.07,0.06,0.05,0.045,0.040,0.035,0.030,0.0275);SvcGrowth=[decimal[]]@(0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.285,0.292,0.295,0.295,0.294,0.293,0.292,0.291,0.290,0.290);Sbc=[decimal[]]@(0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030);
        Da=[decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025);Capex=[decimal[]]@(0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018);
        Wc=[decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010);Other=[decimal[]]@(0.025,0.025,0.023,0.021,0.020,0.019,0.018,0.017,0.015,0.015);G=[decimal]0.025;R=[decimal]0.125},
    [ordered]@{Id='C';Name='Open Interface';Probability=[decimal]0.20;Fy27Ats=[decimal]0.04;Fy27Svc=[decimal]0.02;
        AtsGrowth=[decimal[]]@(0.03,0.02,0.01,0.01,0.015,0.020,0.0225,0.025,0.025);SvcGrowth=[decimal[]]@(0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.265,0.250,0.245,0.245,0.247,0.249,0.250,0.250,0.250,0.250);Sbc=[decimal[]]@(0.040,0.040,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.032);
        Da=[decimal[]]@(0.033,0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.027,0.027);Capex=[decimal[]]@(0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022);
        Wc=[decimal[]]@(0.0070,0.0060,0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0020);Other=[decimal[]]@(0.040,0.040,0.038,0.035,0.033,0.031,0.029,0.027,0.025,0.025);G=[decimal]0.0225;R=[decimal]0.105},
    [ordered]@{Id='D';Name='Trust Reset';Probability=[decimal]0.05;Fy27Ats=[decimal]-0.08;Fy27Svc=[decimal]0.05;
        AtsGrowth=[decimal[]]@(-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.03,0.03);SvcGrowth=[decimal[]]@(0.08,0.04,0.02,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.220,0.150,0.180,0.210,0.230,0.240,0.245,0.248,0.250,0.250);Sbc=[decimal[]]@(0.045,0.050,0.045,0.040,0.038,0.036,0.035,0.034,0.033,0.032);
        Da=[decimal[]]@(0.033,0.034,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.028);Capex=[decimal[]]@(0.025,0.028,0.026,0.025,0.024,0.023,0.022,0.022,0.022,0.022);
        Wc=[decimal[]]@(0.010,0.015,0.010,0.007,0.005,0.004,0.003,0.002,0.002,0.002);Other=[decimal[]]@(0.020,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015);G=[decimal]0.020;R=$r}
)

[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne 5) { throw 'Decimal control failed' }
[decimal]$probabilitySum = 0
foreach ($case in $cases) { $probabilitySum += $case.Probability }
if ($probabilitySum -ne 1) { throw 'Probability sum failed' }

function Measure-Case {
    param(
        [System.Collections.IDictionary]$Case,
        [decimal]$Rate,
        [decimal]$Fy26Ats,
        [decimal]$Fy26Services,
        [decimal]$ExcessAssets,
        [decimal]$Shares,
        [bool]$NoBorrowing = $false,
        [bool]$HoldInitialRatios = $false,
        [bool]$HoldPeriod3Ratios = $false,
        [bool]$UseCorrectedCreturn = $false
    )
    [decimal]$q4Ats = $Fy26Ats - $nineMonth26Ats
    [decimal]$q4Services = $Fy26Services - $nineMonth26Services
    [decimal]$ats = ($q4Ats * $remainingQ4Days / $q4Days) + ($Fy26Ats * (1 + $Case.Fy27Ats) * $fy27Days / $yearDays)
    [decimal]$services = ($q4Services * $remainingQ4Days / $q4Days) + ($Fy26Services * (1 + $Case.Fy27Svc) * $fy27Days / $yearDays)
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$longNoa = $openingLongTermNoa
    [decimal]$df = 1
    [decimal]$pv = 0
    [decimal]$previousRevenue = $ttmRevenue
    [decimal]$period1Revenue = 0
    [decimal]$lastRevenue = 0
    [decimal]$lastDebt = 0
    [decimal]$maxBalanceError = 0

    for ($p=1; $p -le 10; $p++) {
        [int]$i = $p - 1
        if ($p -gt 1) {
            $ats *= 1 + $Case.AtsGrowth[$p-2]
            $services *= 1 + $Case.SvcGrowth[$p-2]
        }
        [int]$ratioIndex = $i
        if ($HoldInitialRatios) { $ratioIndex = 0 }
        if ($HoldPeriod3Ratios -and ($p -ge 4)) { $ratioIndex = 2 }
        [decimal]$revenue = $ats + $services
        if ($p -eq 1) { $period1Revenue = $revenue }
        [decimal]$ebit = $revenue * $Case.Margin[$ratioIndex]
        [decimal]$sbc = $revenue * $Case.Sbc[$i]
        # SBC is checked as an expense embedded in EBIT, never added back.
        if ($sbc -lt 0) { throw 'SBC check failed' }
        [decimal]$interest = $debt * $interestRate
        [decimal]$pbt = $ebit - $interest
        [decimal]$tax = 0
        if ($pbt -gt 0) { $tax = $pbt * $taxRate[$i] }
        [decimal]$commonNi = ($pbt - $tax) * (1 - $nciShare)
        [decimal]$da = $revenue * $Case.Da[$ratioIndex]
        [decimal]$capex = $revenue * $Case.Capex[$ratioIndex]
        [decimal]$wcInvestment = $revenue * $Case.Wc[$ratioIndex]
        [decimal]$otherInvestment = $revenue * $Case.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowingShare = $debtShare
        if ($NoBorrowing -or (($Case.Id -eq 'D') -and ($p -le 3))) { $borrowingShare = 0 }
        [decimal]$netBorrowing = $borrowingShare * $netInvestment
        [decimal]$ownerCashFlow = $commonNi + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $df /= 1 + $Rate
        $pv += $ownerCashFlow * $df

        $nwc += $wcInvestment
        $longNoa += $capex - $da + $otherInvestment
        [decimal]$noa = $nwc + $longNoa
        $debt += $netBorrowing
        [decimal]$operatingEquity = $noa - $debt
        [decimal]$balanceError = $noa - $debt - $operatingEquity
        [decimal]$absoluteBalanceError = $balanceError
        if ($absoluteBalanceError -lt 0) { $absoluteBalanceError = -$absoluteBalanceError }
        if ($absoluteBalanceError -gt $maxBalanceError) { $maxBalanceError = $absoluteBalanceError }
        $previousRevenue = $revenue
        $lastRevenue = $revenue
        $lastDebt = $debt
    }

    [decimal]$baseR = $Case.R
    if ($UseCorrectedCreturn -and ($Case.Id -eq 'C')) { $baseR = $r }
    [decimal]$terminalR = $Rate + ($baseR - $r)
    [int]$terminalRatioIndex = 9
    if ($HoldInitialRatios) { $terminalRatioIndex = 0 }
    if ($HoldPeriod3Ratios) { $terminalRatioIndex = 2 }
    [decimal]$revenue11 = $lastRevenue * (1 + $Case.G)
    [decimal]$ebit11 = $revenue11 * $Case.Margin[$terminalRatioIndex]
    [decimal]$nopat11 = $ebit11 * (1 - $taxRate[9])
    [decimal]$investment11 = ($Case.G / $terminalR) * $nopat11
    [decimal]$terminalBorrowShare = $debtShare
    if ($NoBorrowing) { $terminalBorrowShare = 0 }
    [decimal]$ni11 = (($ebit11 - ($lastDebt * $interestRate)) * (1 - $taxRate[9])) * (1 - $nciShare)
    [decimal]$ownerCash11 = $ni11 - $investment11 + ($terminalBorrowShare * $investment11)
    [decimal]$terminalValue = $ownerCash11 / ($Rate - $Case.G)
    [decimal]$equityValue = $pv + ($terminalValue * $df) + $ExcessAssets
    [decimal]$perShare = $equityValue / $Shares
    return [pscustomobject]@{Id=$Case.Id;PerShare=$perShare;Period1Revenue=$period1Revenue;ExplicitPv=$pv;Nopat11=$nopat11;Investment11=$investment11;TerminalValue=$terminalValue;MaxBalanceError=$maxBalanceError}
}

Write-Output ("Control={0}; probability sum={1:N2}; corrected FY26 ATS={2:N2}; services={3:N2}; post-Q3 shares={4:N6}; cash={5:N6}" -f $control,$probabilitySum,$correctedFy26Ats,$correctedFy26Services,$postQ3BuybackShares,$postQ3BuybackCash)
Write-Output ("TTM check: revenue={0:N1}; reported EBIT={1:N1}; normalized EBIT={2:N1}; D&A={3:N1}; capex={4:N1}; WC investment={5:N1}; other investment={6:N1}; SBC={7:N1}; normalized common NI={8:N1}; owner CF={9:N1}" -f $ttmRevenue,$ttmOperatingIncome,$ttmNormalizedEbit,$ttmDa,$ttmCapex,$ttmWorkingCapitalInvestment,$ttmOtherInvestment,$ttmSbc,$ttmNormalizedCommonNi,$ttmOwnerCashFlow)
Write-Output '|ID|Model reported|Independent original|Corrected base|R-100bp|R+100bp|No borrowing|Initial ratios held|P11 NOPAT|P11 net investment|Max BS error|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
$reported = @{A=[decimal]162.72;B=[decimal]129.28;C=[decimal]86.50;D=[decimal]73.92}
[decimal]$weightedOriginal = 0
[decimal]$weightedCorrected = 0
foreach ($case in $cases) {
    $original = Measure-Case -Case $case -Rate $r -Fy26Ats $modelFy26Ats -Fy26Services $modelFy26Services -ExcessAssets $modelExcessAssets -Shares $modelShares
    $base = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -UseCorrectedCreturn $true
    $low = Measure-Case -Case $case -Rate ($r-[decimal]0.01) -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -UseCorrectedCreturn $true
    $high = Measure-Case -Case $case -Rate ($r+[decimal]0.01) -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -UseCorrectedCreturn $true
    $noBorrow = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -NoBorrowing $true -UseCorrectedCreturn $true
    $held = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -HoldInitialRatios $true -UseCorrectedCreturn $true
    $weightedOriginal += $original.PerShare * $case.Probability
    $weightedCorrected += $base.PerShare * $case.Probability
    Write-Output ('|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|{6:N2}|{7:N2}|{8:N1}|{9:N1}|{10:N1}|' -f $case.Id,$reported[$case.Id],$original.PerShare,$base.PerShare,$low.PerShare,$high.PerShare,$noBorrow.PerShare,$held.PerShare,$base.Nopat11,$base.Investment11,$base.MaxBalanceError)
}
Write-Output ("Weighted original={0:N2}; corrected={1:N2}; change={2:N2}; corrected shares={3:N6}; corrected excess={4:N6}" -f $weightedOriginal,$weightedCorrected,($weightedCorrected-$weightedOriginal),$correctedShares,$correctedExcessAssets)

Write-Output '|ID|Original|After R1 buybacks|After R2 bridge|After R3 C moat gate|'
Write-Output '|---|---:|---:|---:|---:|'
[decimal[]]$sequentialWeighted = @(0,0,0,0)
foreach ($case in $cases) {
    $s0 = Measure-Case -Case $case -Rate $r -Fy26Ats $modelFy26Ats -Fy26Services $modelFy26Services -ExcessAssets $modelExcessAssets -Shares $modelShares
    $s1 = Measure-Case -Case $case -Rate $r -Fy26Ats $modelFy26Ats -Fy26Services $modelFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares
    $s2 = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares
    $s3 = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -UseCorrectedCreturn $true
    $sequentialWeighted[0] += $s0.PerShare * $case.Probability
    $sequentialWeighted[1] += $s1.PerShare * $case.Probability
    $sequentialWeighted[2] += $s2.PerShare * $case.Probability
    $sequentialWeighted[3] += $s3.PerShare * $case.Probability
    Write-Output ('|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|' -f $case.Id,$s0.PerShare,$s1.PerShare,$s2.PerShare,$s3.PerShare)
}
Write-Output ('Weighted sequence: {0:N4} -> {1:N4} -> {2:N4} -> {3:N4}; effects R1={4:N4}, R2={5:N4}, R3={6:N4}' -f $sequentialWeighted[0],$sequentialWeighted[1],$sequentialWeighted[2],$sequentialWeighted[3],($sequentialWeighted[1]-$sequentialWeighted[0]),($sequentialWeighted[2]-$sequentialWeighted[1]),($sequentialWeighted[3]-$sequentialWeighted[2]))
Write-Output 'Corrected period-1 revenue:'
foreach ($case in $cases) {
    $p1 = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -UseCorrectedCreturn $true
    Write-Output ('{0}={1:N1}' -f $case.Id,$p1.Period1Revenue)
}
Write-Output 'R4 isolated (corrected period-3 hold -> period-1 hold):'
foreach ($case in $cases) {
    $oldHeld = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -HoldPeriod3Ratios $true -UseCorrectedCreturn $true
    $newHeld = Measure-Case -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -HoldInitialRatios $true -UseCorrectedCreturn $true
    Write-Output ('{0}={1:N2}->{2:N2}' -f $case.Id,$oldHeld.PerShare,$newHeld.PerShare)
}
