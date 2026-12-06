# SAP compare-stage calculations. Currency is EUR millions, shares are millions.
# All arithmetic uses [decimal]. Discount factors are built by repeated division.

# Valuation and corrected model inputs
[decimal]$rf = 0.0492
[decimal]$erp = 0.0441
[decimal]$r = $rf + $erp
[decimal]$shares = 1154.335355
[decimal]$excessAssets = 15581.085721
[decimal]$openingDebt = 8550
[decimal]$debtShare = [decimal]8550 / [decimal]38908
[decimal]$interestRate = 0.055
[decimal]$nciShare = 0.015
[decimal[]]$taxRate = @(0.290,0.290,0.285,0.280,0.2775,0.275,0.2725,0.270,0.270,0.270)
[decimal]$ttmRevenue = 39387
[decimal]$correctedFy26Ats = 36474.62
[decimal]$correctedFy26Services = 4078.36
[decimal]$nineMonth26Ats = 26648
[decimal]$nineMonth26Services = 3055
[decimal]$remainingQ4Days = 37
[decimal]$q4Days = 92
[decimal]$fy27Days = 328
[decimal]$yearDays = 365

# SAP-published Visible Alpha consensus, update dated 10 November 2026.
# Revenue is EUR millions; EPS is basic non-IFRS EUR per share.
[decimal]$consFy26Revenue = 40454
[decimal]$consFy27Revenue = 45226
[decimal]$consFy28Revenue = 50513
[decimal]$actualNineMonth26Revenue = 29703
[decimal]$consFy26Eps = 7.12
[decimal]$consFy27Eps = 8.39
[decimal]$consFy28Eps = 9.77
[decimal]$actualNineMonth26NonIfrsEps = 5.20

# Calendar fractions for periods ending 24 November 2027 and 2028.
[decimal]$period2Fy27Days = 37
[decimal]$period2Fy28Days = 329
[decimal]$fy28Days = 366

$cases = @(
    [ordered]@{Id='A';Name='Integrated Suite';Probability=[decimal]0.30;Fy27Ats=[decimal]0.14;Fy27Svc=[decimal]0.03;
        AtsGrowth=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.040,0.035);SvcGrowth=[decimal[]]@(0.03,0.03,0.025,0.02,0.02,0.015,0.015,0.01,0.01);
        Margin=[decimal[]]@(0.285,0.295,0.305,0.315,0.320,0.320,0.318,0.315,0.312,0.310);Da=[decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025);
        Capex=[decimal[]]@(0.018,0.019,0.020,0.021,0.021,0.021,0.020,0.020,0.020,0.020);Wc=[decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010);
        Other=[decimal[]]@(0.035,0.035,0.032,0.030,0.028,0.026,0.024,0.022,0.020,0.020);G=[decimal]0.030;R=[decimal]0.150},
    [ordered]@{Id='B';Name='Migration Utility';Probability=[decimal]0.45;Fy27Ats=[decimal]0.09;Fy27Svc=[decimal]0.00;
        AtsGrowth=[decimal[]]@(0.08,0.07,0.06,0.05,0.045,0.040,0.035,0.030,0.0275);SvcGrowth=[decimal[]]@(0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.285,0.292,0.295,0.295,0.294,0.293,0.292,0.291,0.290,0.290);Da=[decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025);
        Capex=[decimal[]]@(0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018);Wc=[decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010);
        Other=[decimal[]]@(0.025,0.025,0.023,0.021,0.020,0.019,0.018,0.017,0.015,0.015);G=[decimal]0.025;R=[decimal]0.125},
    [ordered]@{Id='C';Name='Open Interface';Probability=[decimal]0.20;Fy27Ats=[decimal]0.04;Fy27Svc=[decimal]0.02;
        AtsGrowth=[decimal[]]@(0.03,0.02,0.01,0.01,0.015,0.020,0.0225,0.025,0.025);SvcGrowth=[decimal[]]@(0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.265,0.250,0.245,0.245,0.247,0.249,0.250,0.250,0.250,0.250);Da=[decimal[]]@(0.033,0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.027,0.027);
        Capex=[decimal[]]@(0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022);Wc=[decimal[]]@(0.0070,0.0060,0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0020);
        Other=[decimal[]]@(0.040,0.040,0.038,0.035,0.033,0.031,0.029,0.027,0.025,0.025);G=[decimal]0.0225;R=$r},
    [ordered]@{Id='D';Name='Trust Reset';Probability=[decimal]0.05;Fy27Ats=[decimal]-0.08;Fy27Svc=[decimal]0.05;
        AtsGrowth=[decimal[]]@(-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.03,0.03);SvcGrowth=[decimal[]]@(0.08,0.04,0.02,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.220,0.150,0.180,0.210,0.230,0.240,0.245,0.248,0.250,0.250);Da=[decimal[]]@(0.033,0.034,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.028);
        Capex=[decimal[]]@(0.025,0.028,0.026,0.025,0.024,0.023,0.022,0.022,0.022,0.022);Wc=[decimal[]]@(0.010,0.015,0.010,0.007,0.005,0.004,0.003,0.002,0.002,0.002);
        Other=[decimal[]]@(0.020,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015);G=[decimal]0.020;R=$r}
)

[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne 5) { throw 'Decimal control failed' }
[decimal]$probabilitySum = 0
foreach ($case in $cases) { $probabilitySum += $case.Probability }
if ($probabilitySum -ne 1) { throw 'Probability sum failed' }

function Measure-Case {
    param([System.Collections.IDictionary]$Case,[bool]$MorningstarFade=$false)
    [decimal]$q4Ats = $correctedFy26Ats - $nineMonth26Ats
    [decimal]$q4Services = $correctedFy26Services - $nineMonth26Services
    [decimal]$ats = ($q4Ats * $remainingQ4Days / $q4Days) + ($correctedFy26Ats * (1 + $Case.Fy27Ats) * $fy27Days / $yearDays)
    [decimal]$services = ($q4Services * $remainingQ4Days / $q4Days) + ($correctedFy26Services * (1 + $Case.Fy27Svc) * $fy27Days / $yearDays)
    [decimal]$debt = $openingDebt
    [decimal]$df = 1
    [decimal]$discountStep = [decimal]1 / ([decimal]1 + $r)
    [decimal]$pv = 0
    [decimal]$lastRevenue = 0
    [decimal]$p1Revenue = 0
    [decimal]$p1Ni = 0
    [decimal]$p2Revenue = 0
    [decimal]$p2Ni = 0

    for ($p=1; $p -le 10; $p++) {
        [int]$i = $p - 1
        if ($p -gt 1) {
            $ats *= 1 + $Case.AtsGrowth[$p-2]
            $services *= 1 + $Case.SvcGrowth[$p-2]
        }
        [decimal]$revenue = $ats + $services
        [decimal]$ebit = $revenue * $Case.Margin[$i]
        [decimal]$interest = $debt * $interestRate
        [decimal]$pbt = $ebit - $interest
        [decimal]$tax = 0
        if ($pbt -gt 0) { $tax = $pbt * $taxRate[$i] }
        [decimal]$commonNi = ($pbt - $tax) * (1 - $nciShare)
        [decimal]$da = $revenue * $Case.Da[$i]
        [decimal]$capex = $revenue * $Case.Capex[$i]
        [decimal]$wcInvestment = $revenue * $Case.Wc[$i]
        [decimal]$otherInvestment = $revenue * $Case.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowingShare = $debtShare
        if (($Case.Id -eq 'D') -and ($p -le 3)) { $borrowingShare = 0 }
        [decimal]$netBorrowing = $borrowingShare * $netInvestment
        [decimal]$ownerCash = $commonNi + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $df *= $discountStep
        $pv += $ownerCash * $df
        $debt += $netBorrowing
        if ($p -eq 1) { $p1Revenue=$revenue; $p1Ni=$commonNi }
        if ($p -eq 2) { $p2Revenue=$revenue; $p2Ni=$commonNi }
        $lastRevenue = $revenue
    }

    if ($MorningstarFade -and (($Case.Id -eq 'A') -or ($Case.Id -eq 'B'))) {
        # Diagnostic Morningstar-style Stage II: keep period-10 margin and g,
        # but fade RONIC linearly from the model R in P11 to r in P20.
        for ($p=11; $p -le 20; $p++) {
            [decimal]$fadeFraction = [decimal]($p - 11) / [decimal]9
            [decimal]$ronic = $Case.R - (($Case.R - $r) * $fadeFraction)
            $lastRevenue *= 1 + $Case.G
            [decimal]$ebit = $lastRevenue * $Case.Margin[9]
            [decimal]$nopat = $ebit * (1 - $taxRate[9])
            [decimal]$investment = ($Case.G / $ronic) * $nopat
            [decimal]$ni = (($ebit - ($debt * $interestRate)) * (1 - $taxRate[9])) * (1 - $nciShare)
            [decimal]$ownerCash = $ni - $investment + ($debtShare * $investment)
            $df *= $discountStep
            $pv += $ownerCash * $df
            $debt += $debtShare * $investment
        }
        [decimal]$revenue21 = $lastRevenue * (1 + $Case.G)
        [decimal]$ebit21 = $revenue21 * $Case.Margin[9]
        [decimal]$nopat21 = $ebit21 * (1 - $taxRate[9])
        [decimal]$investment21 = ($Case.G / $r) * $nopat21
        [decimal]$ni21 = (($ebit21 - ($debt * $interestRate)) * (1 - $taxRate[9])) * (1 - $nciShare)
        [decimal]$ownerCash21 = $ni21 - $investment21 + ($debtShare * $investment21)
        [decimal]$terminalValue = $ownerCash21 / ($r - $Case.G)
        [decimal]$perShare = ($pv + ($terminalValue * $df) + $excessAssets) / $shares
        return [pscustomobject]@{Id=$Case.Id;PerShare=$perShare;P1Revenue=$p1Revenue;P1Ni=$p1Ni;P2Revenue=$p2Revenue;P2Ni=$p2Ni}
    }

    [decimal]$revenue11 = $lastRevenue * (1 + $Case.G)
    [decimal]$ebit11 = $revenue11 * $Case.Margin[9]
    [decimal]$nopat11 = $ebit11 * (1 - $taxRate[9])
    [decimal]$investment11 = ($Case.G / $Case.R) * $nopat11
    [decimal]$ni11 = (($ebit11 - ($debt * $interestRate)) * (1 - $taxRate[9])) * (1 - $nciShare)
    [decimal]$ownerCash11 = $ni11 - $investment11 + ($debtShare * $investment11)
    [decimal]$terminalValue = $ownerCash11 / ($r - $Case.G)
    [decimal]$perShare = ($pv + ($terminalValue * $df) + $excessAssets) / $shares
    return [pscustomobject]@{Id=$Case.Id;PerShare=$perShare;P1Revenue=$p1Revenue;P1Ni=$p1Ni;P2Revenue=$p2Revenue;P2Ni=$p2Ni}
}

[decimal]$consQ4Revenue = $consFy26Revenue - $actualNineMonth26Revenue
[decimal]$consQ4Eps = $consFy26Eps - $actualNineMonth26NonIfrsEps
[decimal]$consP1Revenue = ($consQ4Revenue * $remainingQ4Days / $q4Days) + ($consFy27Revenue * $fy27Days / $yearDays)
[decimal]$consP1Eps = ($consQ4Eps * $remainingQ4Days / $q4Days) + ($consFy27Eps * $fy27Days / $yearDays)
[decimal]$consP1Ni = $consP1Eps * $shares
[decimal]$consP2Revenue = ($consFy27Revenue * $period2Fy27Days / $yearDays) + ($consFy28Revenue * $period2Fy28Days / $fy28Days)
[decimal]$consP2Eps = ($consFy27Eps * $period2Fy27Days / $yearDays) + ($consFy28Eps * $period2Fy28Days / $fy28Days)
[decimal]$consP2Ni = $consP2Eps * $shares

[decimal]$weightedP1Revenue=0; [decimal]$weightedP1Ni=0; [decimal]$weightedP2Revenue=0; [decimal]$weightedP2Ni=0
[decimal]$weightedBase=0; [decimal]$weightedMorningstarFade=0
$results = @{}
foreach ($case in $cases) {
    $base = Measure-Case -Case $case
    $fade = Measure-Case -Case $case -MorningstarFade $true
    $results[$case.Id] = $base
    $weightedP1Revenue += $case.Probability * $base.P1Revenue
    $weightedP1Ni += $case.Probability * $base.P1Ni
    $weightedP2Revenue += $case.Probability * $base.P2Revenue
    $weightedP2Ni += $case.Probability * $base.P2Ni
    $weightedBase += $case.Probability * $base.PerShare
    $weightedMorningstarFade += $case.Probability * $fade.PerShare
}

$b = $results['B']
[decimal]$gapP1 = $consP1Ni - $b.P1Ni
[decimal]$gapP2 = $consP2Ni - $b.P2Ni
[decimal]$scaleP1 = ($consP1Revenue - $b.P1Revenue) * ($b.P1Ni / $b.P1Revenue)
[decimal]$scaleP2 = ($consP2Revenue - $b.P2Revenue) * ($b.P2Ni / $b.P2Revenue)
[decimal]$basisPlusMarginP1 = $gapP1 - $scaleP1
[decimal]$basisPlusMarginP2 = $gapP2 - $scaleP2

# Known FY2026 basis slice only: midpoint remaining acquisition/restructuring/
# Teradata adjustment, tax- and NCI-adjusted, for the 37 days in P1.
[decimal]$fy26AdjustmentMidpoint = 380 + 10 + 29
[decimal]$nineMonth26Adjustments = 281 + 16 + 29
[decimal]$knownP1Fy26Basis = (($fy26AdjustmentMidpoint - $nineMonth26Adjustments) * $remainingQ4Days / $q4Days) * (1-[decimal]0.29) * (1-$nciShare)

Write-Output ("Control={0}; probabilities={1:N2}; r={2:P2}" -f $control,$probabilitySum,$r)
Write-Output '|Period|Series|Revenue|Net income|EPS|'
Write-Output '|---|---|---:|---:|---:|'
Write-Output ('|P1|Visible Alpha rebased|{0:N1}|{1:N1}|{2:N2}|' -f $consP1Revenue,$consP1Ni,$consP1Eps)
Write-Output ('|P1|Probability-weighted model|{0:N1}|{1:N1}|{2:N2}|' -f $weightedP1Revenue,$weightedP1Ni,($weightedP1Ni/$shares))
Write-Output ('|P1|Most likely B|{0:N1}|{1:N1}|{2:N2}|' -f $b.P1Revenue,$b.P1Ni,($b.P1Ni/$shares))
Write-Output ('|P2|Visible Alpha rebased|{0:N1}|{1:N1}|{2:N2}|' -f $consP2Revenue,$consP2Ni,$consP2Eps)
Write-Output ('|P2|Probability-weighted model|{0:N1}|{1:N1}|{2:N2}|' -f $weightedP2Revenue,$weightedP2Ni,($weightedP2Ni/$shares))
Write-Output ('|P2|Most likely B|{0:N1}|{1:N1}|{2:N2}|' -f $b.P2Revenue,$b.P2Ni,($b.P2Ni/$shares))
Write-Output ("P1 gap={0:N1}; quantified basis={1:N1}; scale={2:N1}; margin residual={3:N1}; unquantified basis remains in margin residual" -f $gapP1,$knownP1Fy26Basis,$scaleP1,($basisPlusMarginP1-$knownP1Fy26Basis))
Write-Output ("P2 gap={0:N1}; quantified basis=0.0; scale={1:N1}; margin residual={2:N1}; unquantified basis remains in margin residual" -f $gapP2,$scaleP2,$basisPlusMarginP2)
Write-Output '|ID|Base|Morningstar-style finite fade|Effect|'
Write-Output '|---|---:|---:|---:|'
foreach ($case in $cases) {
    $base = Measure-Case -Case $case
    $fade = Measure-Case -Case $case -MorningstarFade $true
    Write-Output ('|{0}|{1:N2}|{2:N2}|{3:N2}|' -f $case.Id,$base.PerShare,$fade.PerShare,($fade.PerShare-$base.PerShare))
}
Write-Output ("Weighted base={0:N4}; finite-fade={1:N4}; effect={2:N4}" -f $weightedBase,$weightedMorningstarFade,($weightedMorningstarFade-$weightedBase))
