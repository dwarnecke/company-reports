$ErrorActionPreference = 'Stop'

[decimal]$knownSum = [decimal]2 + [decimal]3
[decimal]$knownFactor = [decimal]1
1..2 | ForEach-Object { $knownFactor = $knownFactor * ([decimal]1 + [decimal]0.10) }
if (($knownSum -ne [decimal]5) -or ($knownFactor -ne [decimal]1.21)) {
    throw 'Known-value decimal arithmetic test failed.'
}
"TEST|2 + 3 = $knownSum|1.10 x 1.10 = $knownFactor"

function Sum-DecimalArray($items) {
    [decimal]$sum = 0
    foreach ($item in $items) { $sum = $sum + [decimal]$item }
    return $sum
}

function Get-Cagr([decimal]$begin, [decimal]$ending, [int]$years) {
    if ($begin -le 0 -or $ending -le 0) { return [decimal]-1 }
    [decimal]$target = $ending / $begin
    [decimal]$low = 0
    [decimal]$high = 3
    for ($iteration = 0; $iteration -lt 120; $iteration++) {
        [decimal]$mid = ($low + $high) / 2
        [decimal]$power = 1
        for ($j = 0; $j -lt $years; $j++) { $power = $power * $mid }
        if ($power -lt $target) { $low = $mid } else { $high = $mid }
    }
    return (($low + $high) / 2) - 1
}

$segmentNames = @('BP','MC','TT','CK','PT')
$fy26Segments = [decimal[]]@(11597,1267,5296,2641,647)
$guideSegments = [decimal[]]@(13113,1261,5415,2946,660.5)
$periodEnds = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')
[decimal]$rate = 0.0918
[decimal]$shares = 268.236
[decimal]$excessAssets = 4198
[decimal]$openingIC = 21764
[decimal]$debt = 6970
[decimal]$operatingCash = 2500
[decimal]$openingNwc = -2450
[decimal]$openingDepAssets = 5665
[decimal]$openingLoanAssets = 1647
[decimal]$openingGoodwill = 13981
[decimal]$openingOtherOpAssets = 421

$scenarios = @{
    PF = @{
        Name='Platform Flywheel'; Probability=[decimal]0.25; Fy27Mult=[decimal[]]@(1.01,1.00,1.005,1.015,1.00); Q1=[decimal]4313; Q1Growth=[decimal]0.105
        Growth=@(
            [decimal[]]@(0.12,0.11,0.10,0.09,0.08,0.07,0.065,0.06,0.055),
            [decimal[]]@(0.04,0.05,0.06,0.06,0.05,0.04,0.04,0.035,0.035),
            [decimal[]]@(0.06,0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.03),
            [decimal[]]@(0.12,0.11,0.10,0.09,0.08,0.07,0.06,0.055,0.05),
            [decimal[]]@(0.03,0.03,0.03,0.025,0.025,0.02,0.02,0.02,0.02)
        )
        Op=[decimal[]]@(0.320,0.330,0.340,0.350,0.360,0.370,0.378,0.385,0.390,0.395)
        Tax=[decimal[]]@(0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24)
        Da=[decimal[]]@(0.037,0.035,0.032,0.029,0.026,0.024,0.023,0.022,0.021,0.020)
        Capex=[decimal[]]@(0.011,0.012,0.013,0.015,0.018,0.020,0.022,0.024,0.026,0.028)
        Wc=[decimal[]]@(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)
        Loan=[decimal[]]@(0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015)
        Other=[decimal[]]@(0,0,0,0.005,0.005,0.010,0.012,0.014,0.015,0.016)
        Sbc=[decimal[]]@(0.087,0.085,0.080,0.078,0.076,0.074,0.072,0.071,0.070,0.070)
        G=[decimal]0.035
    }
    CC = @{
        Name='Core Carries'; Probability=[decimal]0.49; Fy27Mult=[decimal[]]@(1.00,0.995,0.99,1.00,1.00); Q1=[decimal]4303.5; Q1Growth=[decimal]0.085
        Growth=@(
            [decimal[]]@(0.10,0.09,0.08,0.075,0.07,0.06,0.055,0.05,0.05),
            [decimal[]]@(-0.02,-0.01,0,0.01,0.01,0.01,0.01,0.01,0.01),
            [decimal[]]@(0.01,0.01,0.015,0.015,0.02,0.02,0.02,0.02,0.02),
            [decimal[]]@(0.05,0.04,0.04,0.04,0.035,0.035,0.03,0.03,0.03),
            [decimal[]]@(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)
        )
        Op=[decimal[]]@(0.318,0.325,0.330,0.335,0.340,0.345,0.350,0.353,0.356,0.360)
        Tax=[decimal[]]@(0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24)
        Da=[decimal[]]@(0.037,0.035,0.032,0.029,0.026,0.024,0.023,0.022,0.021,0.020)
        Capex=[decimal[]]@(0.011,0.012,0.013,0.015,0.017,0.019,0.021,0.023,0.025,0.027)
        Wc=[decimal[]]@(0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008)
        Loan=[decimal[]]@(0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012)
        Other=[decimal[]]@(0,0,0.0025,0.005,0.0075,0.010,0.012,0.013,0.014,0.015)
        Sbc=[decimal[]]@(0.087,0.085,0.080,0.079,0.078,0.077,0.076,0.075,0.075,0.075)
        G=[decimal]0.030
    }
    CO = @{
        Name='Consumer Offset'; Probability=[decimal]0.08; Fy27Mult=[decimal[]]@(0.96,0.98,1.03,1.04,1.00); Q1=[decimal]4250; Q1Growth=[decimal]0.065
        Growth=@(
            [decimal[]]@(0.03,0.02,0.01,0,-0.01,0,0.01,0.015,0.02),
            [decimal[]]@(-0.02,-0.01,0,0,0.01,0.01,0.015,0.02,0.02),
            [decimal[]]@(0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.03),
            [decimal[]]@(0.13,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.04),
            [decimal[]]@(0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        )
        Op=[decimal[]]@(0.310,0.315,0.320,0.325,0.330,0.335,0.340,0.340,0.340,0.340)
        Tax=[decimal[]]@(0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25)
        Da=[decimal[]]@(0.037,0.035,0.032,0.029,0.026,0.024,0.023,0.022,0.021,0.020)
        Capex=[decimal[]]@(0.011,0.012,0.013,0.015,0.017,0.019,0.021,0.023,0.025,0.027)
        Wc=[decimal[]]@(0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006,0.006)
        Loan=[decimal[]]@(0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008,0.008)
        Other=[decimal[]]@(0,0,0.0025,0.005,0.010,0.018,0.028,0.037,0.043,0.0485)
        Sbc=[decimal[]]@(0.090,0.088,0.086,0.084,0.082,0.081,0.080,0.080,0.080,0.080)
        G=[decimal]0.025
    }
    CE = @{
        Name='Core Erosion'; Probability=[decimal]0.17; Fy27Mult=[decimal[]]@(0.91,0.95,0.94,0.90,0.98); Q1=[decimal]4050; Q1Growth=[decimal]0.01
        Growth=@(
            [decimal[]]@(0,-0.02,-0.02,-0.01,0,0.01,0.01,0.015,0.015),
            [decimal[]]@(-0.08,-0.07,-0.05,-0.04,-0.03,-0.02,-0.01,0,0),
            [decimal[]]@(-0.05,-0.04,-0.03,-0.02,-0.01,0,0,0.005,0.005),
            [decimal[]]@(-0.03,-0.03,-0.02,-0.01,0,0.01,0.01,0.01,0.01),
            [decimal[]]@(0,0,0,0,0,0,0,0,0)
        )
        Op=[decimal[]]@(0.240,0.230,0.220,0.210,0.200,0.200,0.205,0.210,0.215,0.220)
        Tax=[decimal[]]@(0.26,0.26,0.26,0.26,0.26,0.26,0.26,0.26,0.26,0.26)
        Da=[decimal[]]@(0.038,0.035,0.032,0.030,0.028,0.026,0.024,0.022,0.020,0.018)
        Capex=[decimal[]]@(0.008,0.009,0.010,0.012,0.014,0.016,0.018,0.020,0.023,0.024)
        Wc=[decimal[]]@(0.005,-0.005,-0.005,0,0.002,0.002,0.002,0.003,0.003,0.003)
        Loan=[decimal[]]@(0.005,0.004,0.003,0.002,0.002,0.002,0.002,0.002,0.002,0.002)
        Other=[decimal[]]@(0,0,0.0025,0.005,0.0075,0.010,0.011,0.0115,0.012,0.0125)
        Sbc=[decimal[]]@(0.095,0.097,0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100)
        G=[decimal]0.010
    }
    FD = @{
        Name='Franchise Distress'; Probability=[decimal]0.01; Fy27Mult=[decimal[]]@(0.85,0.90,0.88,0.80,0.95); Q1=[decimal]4000; Q1Growth=[decimal]-0.05
        Growth=@(
            [decimal[]]@(-0.15,-0.70,-1,0,0,0,0,0,0),
            [decimal[]]@(-0.15,-0.70,-1,0,0,0,0,0,0),
            [decimal[]]@(-0.15,-0.70,-1,0,0,0,0,0,0),
            [decimal[]]@(-0.15,-0.70,-1,0,0,0,0,0,0),
            [decimal[]]@(-0.15,-0.70,-1,0,0,0,0,0,0)
        )
        Op=[decimal[]]@(0.10,0,-0.20,0,0,0,0,0,0,0)
        Tax=[decimal[]]@(0.24,0,0,0,0,0,0,0,0,0)
        Da=[decimal[]]@(0.040,0.030,0.020,0,0,0,0,0,0,0)
        Capex=[decimal[]]@(0.010,0.008,0.005,0,0,0,0,0,0,0)
        Wc=[decimal[]]@(0.020,0.030,0.040,0,0,0,0,0,0,0)
        Loan=[decimal[]]@(0.020,0.025,0.030,0,0,0,0,0,0,0)
        Other=[decimal[]]@(0,0.030,0.495,0,0,0,0,0,0,0)
        Sbc=[decimal[]]@(0.10,0.12,0.15,0,0,0,0,0,0,0)
        G=[decimal]0
    }
}

$results = @{}
foreach ($id in @('PF','CC','CO','CE','FD')) {
    $s = $scenarios[$id]
    $fy27 = [decimal[]]@(0,0,0,0,0)
    for ($i=0; $i -lt 5; $i++) { $fy27[$i] = $guideSegments[$i] * $s.Fy27Mult[$i] }
    [decimal]$fy27Total = Sum-DecimalArray $fy27
    [decimal]$p1Total = $fy27Total + ([decimal]90/[decimal]92) * ($s.Q1 * (1 + $s.Q1Growth) - $s.Q1)
    $rawP1 = [decimal[]]@(0,0,0,0,0)
    for ($i=0; $i -lt 5; $i++) { $rawP1[$i] = $fy27[$i] * (1 + ([decimal]90/[decimal]365) * $s.Growth[$i][0]) }
    [decimal]$rawP1Total = Sum-DecimalArray $rawP1
    [decimal]$p1Scale = $p1Total / $rawP1Total
    $segments = @()
    for ($t=0; $t -lt 10; $t++) { $segments += ,([decimal[]]@(0,0,0,0,0)) }
    for ($i=0; $i -lt 5; $i++) { $segments[0][$i] = $rawP1[$i] * $p1Scale }
    for ($t=1; $t -lt 10; $t++) {
        for ($i=0; $i -lt 5; $i++) { $segments[$t][$i] = $segments[$t-1][$i] * (1 + $s.Growth[$i][$t-1]) }
    }

    $revenue=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $opIncome=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $interest=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $taxExpense=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $netIncome=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $sbc=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $da=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $capex=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $wc=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $loan=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $other=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $ocf=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $netReinv=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $nopat=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $ic=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $discount=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $pv=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $nwcBalance=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $depAssetBalance=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $loanAssetBalance=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $otherOpAssetBalance=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $ownerCapitalRoll=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $distribution=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $ownerFunding=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    $balanceCheck=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    [decimal]$runningIC = $openingIC
    [decimal]$runningNwc = $openingNwc
    [decimal]$runningDepAssets = $openingDepAssets
    [decimal]$runningLoanAssets = $openingLoanAssets
    [decimal]$runningOtherOpAssets = $openingOtherOpAssets
    [decimal]$runningOwnerCapital = $openingIC - $debt
    [decimal]$factor = 1
    [decimal]$pvFlows = 0
    for ($t=0; $t -lt 10; $t++) {
        $revenue[$t] = Sum-DecimalArray $segments[$t]
        $opIncome[$t] = $revenue[$t] * $s.Op[$t]
        if ($id -eq 'FD') {
            if ($t -eq 0) { $interest[$t]=350 } elseif ($t -eq 1) { $interest[$t]=500 } elseif ($t -eq 2) { $interest[$t]=800 } else { $interest[$t]=0 }
        } else { if ($t -eq 0) { $interest[$t]=330 } else { $interest[$t]=350 } }
        [decimal]$preTax = $opIncome[$t] - $interest[$t]
        if ($preTax -gt 0) { $taxExpense[$t] = $preTax * $s.Tax[$t] } else { $taxExpense[$t] = 0 }
        $netIncome[$t] = $preTax - $taxExpense[$t]
        $sbc[$t] = $revenue[$t] * $s.Sbc[$t]
        $da[$t] = $revenue[$t] * $s.Da[$t]
        $capex[$t] = $revenue[$t] * $s.Capex[$t]
        $wc[$t] = $revenue[$t] * $s.Wc[$t]
        $loan[$t] = $revenue[$t] * $s.Loan[$t]
        $other[$t] = $revenue[$t] * $s.Other[$t]
        $ocf[$t] = $netIncome[$t] + $da[$t] - $capex[$t] - $wc[$t] - $loan[$t] - $other[$t]
        $netReinv[$t] = $capex[$t] - $da[$t] + $wc[$t] + $loan[$t] + $other[$t]
        $nopat[$t] = $opIncome[$t] * (1 - $s.Tax[$t])
        $runningIC = $runningIC + $netReinv[$t]
        $ic[$t] = $runningIC
        $runningNwc = $runningNwc + $wc[$t]
        $runningDepAssets = $runningDepAssets + $capex[$t] - $da[$t]
        $runningLoanAssets = $runningLoanAssets + $loan[$t]
        $runningOtherOpAssets = $runningOtherOpAssets + $other[$t]
        if ($ocf[$t] -ge 0) { $distribution[$t]=$ocf[$t]; $ownerFunding[$t]=0 } else { $distribution[$t]=0; $ownerFunding[$t]=-$ocf[$t] }
        $runningOwnerCapital = $runningOwnerCapital + $netIncome[$t] - $distribution[$t] + $ownerFunding[$t]
        $nwcBalance[$t]=$runningNwc; $depAssetBalance[$t]=$runningDepAssets; $loanAssetBalance[$t]=$runningLoanAssets; $otherOpAssetBalance[$t]=$runningOtherOpAssets; $ownerCapitalRoll[$t]=$runningOwnerCapital
        $balanceCheck[$t]=$operatingCash+$runningNwc+$runningDepAssets+$runningLoanAssets+$openingGoodwill+$runningOtherOpAssets-$debt-$runningOwnerCapital
        $factor = $factor * (1 + $rate)
        $discount[$t] = 1 / $factor
        $pv[$t] = $ocf[$t] * $discount[$t]
        if (($id -ne 'FD') -or ($t -lt 3)) { $pvFlows = $pvFlows + $pv[$t] }
    }

    [decimal]$terminalValue=0; [decimal]$pvTerminal=0; [decimal]$terminalOcf=0; [decimal]$terminalNetReinv=0; [decimal]$terminalNopat=0; [decimal]$terminalIC=0
    [decimal]$terminalRevenue=0; [decimal]$terminalDA=0; [decimal]$terminalCapex=0; [decimal]$terminalWC=0; [decimal]$terminalLoan=0; [decimal]$terminalOther=0
    [decimal]$unfloored=0; [decimal]$perShare=0; [decimal]$reinvRate=0; [decimal]$ronic=0; [decimal]$bsRonic=0
    $sens = @{}
    [decimal]$preFadePerShare=0
    if ($id -ne 'FD') {
        [decimal]$rev11=$revenue[9]*(1+$s.G)
        $terminalRevenue=$rev11
        [decimal]$op11=$rev11*$s.Op[9]
        [decimal]$preTax11=$op11-350
        [decimal]$tax11=0
        if ($preTax11 -gt 0) { $tax11=$preTax11*$s.Tax[9] }
        [decimal]$ni11=$preTax11-$tax11
        [decimal]$da11=$rev11*$s.Da[9]
        [decimal]$capex11=$rev11*$s.Capex[9]
        [decimal]$wc11=$rev11*$s.Wc[9]
        [decimal]$loan11=$rev11*$s.Loan[9]
        [decimal]$other11=$rev11*$s.Other[9]
        $terminalDA=$da11; $terminalCapex=$capex11; $terminalWC=$wc11; $terminalLoan=$loan11; $terminalOther=$other11
        $terminalOcf=$ni11+$da11-$capex11-$wc11-$loan11-$other11
        $terminalNetReinv=$capex11-$da11+$wc11+$loan11+$other11
        $terminalNopat=$op11*(1-$s.Tax[9])
        $terminalIC=$ic[9]+$terminalNetReinv
        $terminalValue=$terminalOcf/($rate-$s.G)
        $pvTerminal=$terminalValue*$discount[9]
        $unfloored=($pvFlows+$pvTerminal+$excessAssets)/$shares
        if ($unfloored -gt 0) { $perShare=$unfloored } else { $perShare=0 }
        if ($nopat[9] -ne 0) { $reinvRate=$terminalNetReinv/$nopat[9] }
        if ($reinvRate -ne 0) { $ronic=$s.G/$reinvRate }
        if ($terminalNetReinv -ne 0) { $bsRonic=($terminalNopat-$nopat[9])/$terminalNetReinv }

        [decimal[]]$sensitivityRates = @(($rate-[decimal]0.01),$rate,($rate+[decimal]0.01))
        foreach ($rr in $sensitivityRates) {
            [decimal]$ff=1; [decimal]$pvf=0
            for ($t=0;$t -lt 10;$t++) { $ff=$ff*(1+$rr); $pvf=$pvf+$ocf[$t]/$ff }
            [decimal]$tvf=$terminalOcf/($rr-$s.G)
            [decimal]$value=($pvf+$tvf/$ff+$excessAssets)/$shares
            $sens[('{0:P2}' -f $rr)]=$value
        }

        [decimal]$ffAlt=1; [decimal]$pvAlt=0
        for ($t=0;$t -lt 10;$t++) {
            [int]$u=$t
            if ($t -gt 4) { $u=4 }
            [decimal]$opAlt=$revenue[$t]*$s.Op[$u]
            [decimal]$preAlt=$opAlt-$interest[$t]
            [decimal]$taxAlt=0
            if ($preAlt -gt 0) { $taxAlt=$preAlt*$s.Tax[$u] }
            [decimal]$niAlt=$preAlt-$taxAlt
            [decimal]$ocfAlt=$niAlt+$revenue[$t]*$s.Da[$u]-$revenue[$t]*$s.Capex[$u]-$revenue[$t]*$s.Wc[$u]-$revenue[$t]*$s.Loan[$u]-$revenue[$t]*$s.Other[$u]
            $ffAlt=$ffAlt*(1+$rate)
            $pvAlt=$pvAlt+$ocfAlt/$ffAlt
        }
        [decimal]$rev11Alt=$revenue[9]*(1+$s.G)
        [decimal]$op11Alt=$rev11Alt*$s.Op[4]
        [decimal]$pre11Alt=$op11Alt-350
        [decimal]$tax11Alt=0
        if ($pre11Alt -gt 0) { $tax11Alt=$pre11Alt*$s.Tax[4] }
        [decimal]$ni11Alt=$pre11Alt-$tax11Alt
        [decimal]$ocf11Alt=$ni11Alt+$rev11Alt*$s.Da[4]-$rev11Alt*$s.Capex[4]-$rev11Alt*$s.Wc[4]-$rev11Alt*$s.Loan[4]-$rev11Alt*$s.Other[4]
        [decimal]$tvAlt=$ocf11Alt/($rate-$s.G)
        $preFadePerShare=($pvAlt+$tvAlt/$ffAlt+$excessAssets)/$shares
    } else {
        $unfloored=$pvFlows/$shares
        if ($unfloored -gt 0) { $perShare=$unfloored } else { $perShare=0 }
        [decimal[]]$distressRates = @(($rate-[decimal]0.01),$rate,($rate+[decimal]0.01))
        foreach ($rr in $distressRates) {
            [decimal]$ff=1; [decimal]$pvf=0
            for ($t=0;$t -lt 3;$t++) { $ff=$ff*(1+$rr); $pvf=$pvf+$ocf[$t]/$ff }
            $sens[('{0:P2}' -f $rr)]=($pvf/$shares)
        }
    }

    $results[$id]=@{
        Segments=$segments; Revenue=$revenue; OpIncome=$opIncome; Interest=$interest; TaxExpense=$taxExpense; NetIncome=$netIncome; SBC=$sbc
        DA=$da; Capex=$capex; WC=$wc; Loan=$loan; Other=$other; OCF=$ocf; NetReinv=$netReinv; NOPAT=$nopat; IC=$ic; Discount=$discount; PV=$pv
        Fy27=$fy27; Fy27Total=$fy27Total; P1Total=$p1Total; PVFlows=$pvFlows; TerminalOcf=$terminalOcf; TerminalNetReinv=$terminalNetReinv
        TerminalNopat=$terminalNopat; TerminalIC=$terminalIC; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; Unfloored=$unfloored; PerShare=$perShare
        TerminalRevenue=$terminalRevenue; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC; TerminalLoan=$terminalLoan; TerminalOther=$terminalOther
        ReinvRate=$reinvRate; Ronic=$ronic; BsRonic=$bsRonic; Sens=$sens; PreFadePerShare=$preFadePerShare
        NwcBalance=$nwcBalance; DepAssetBalance=$depAssetBalance; LoanAssetBalance=$loanAssetBalance; OtherOpAssetBalance=$otherOpAssetBalance
        OwnerCapitalRoll=$ownerCapitalRoll; Distribution=$distribution; OwnerFunding=$ownerFunding; BalanceCheck=$balanceCheck
        BizCagr5=(Get-Cagr $fy26Segments[0] $segments[4][0] 5); BizCagr10=(Get-Cagr $segments[4][0] $segments[9][0] 5)
        ConsumerCagr5=(Get-Cagr ($fy26Segments[2]+$fy26Segments[3]+$fy26Segments[4]) ($segments[4][2]+$segments[4][3]+$segments[4][4]) 5)
        ConsumerCagr10=(Get-Cagr ($segments[4][2]+$segments[4][3]+$segments[4][4]) ($segments[9][2]+$segments[9][3]+$segments[9][4]) 5)
    }
}

$partition = @{
    PF=@{
        Customers=[decimal[]]@(9.2,9.6,10.0,10.6,11.2,11.7,12.2,12.7,13.1,13.5); Retention=[decimal[]]@(83,83,82.5,82.5,82,82,81.5,81,80.5,80)
        Pay=[decimal[]]@(112,125,140,158,178,198,218,238,258,278); Payroll=[decimal[]]@(105,111,118,126,135,144,153,162,171,180); Mid=[decimal[]]@(120,142,166,192,220,250,280,310,340,370)
        Units=[decimal[]]@(39.0,39.3,39.7,40.1,40.5,40.9,41.2,41.5,41.8,42.0); Share=[decimal[]]@(100.2,100.5,100.8,101,101.2,101.4,101.5,101.6,101.8,102)
        NewShare=[decimal[]]@(45,48,52,56,60,62,64,66,68,70); CKNet=[decimal[]]@(-50,0,50,125,250,350,450,550,650,750); Distress=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); B=1; C=1
    }
    CC=@{
        Customers=[decimal[]]@(9.0,9.15,9.3,9.45,9.6,9.75,9.9,10.0,10.1,10.2); Retention=[decimal[]]@(82.5,82,81.5,81,80.5,80.5,80,79,78,77)
        Pay=[decimal[]]@(108,116,124,132,140,148,156,164,172,180); Payroll=[decimal[]]@(102,104,107,110,113,116,119,122,125,128); Mid=[decimal[]]@(110,120,131,143,155,167,179,191,203,215)
        Units=[decimal[]]@(38.6,38.4,38.2,38.0,37.8,37.6,37.5,37.4,37.3,37.2); Share=[decimal[]]@(99.5,99,98.5,98,97.5,97,96.8,96.5,96.2,96)
        NewShare=[decimal[]]@(30,32,35,38,40,42,43,44,45,45); CKNet=[decimal[]]@(-100,-125,-150,-175,-200,-200,-180,-160,-140,-120); Distress=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); B=1; C=0
    }
    CO=@{
        Customers=[decimal[]]@(8.9,8.8,8.7,8.65,8.6,8.55,8.5,8.5,8.45,8.4); Retention=[decimal[]]@(82,81,80,79,78,77,76,75,74,73)
        Pay=[decimal[]]@(104,108,112,116,120,124,128,132,136,140); Payroll=[decimal[]]@(99,98,97,96,95,94,93,92,91,90); Mid=[decimal[]]@(102,100,98,96,94,92,90,88,86,84)
        Units=[decimal[]]@(39.2,39.8,40.5,41.3,42.0,42.7,43.3,43.8,44.2,44.5); Share=[decimal[]]@(100.5,101,101.5,102,102.5,103,103.2,103.5,103.8,104)
        NewShare=[decimal[]]@(52,55,58,62,65,67,69,70,71,72); CKNet=[decimal[]]@(0,75,150,250,375,500,625,750,875,1000); Distress=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); B=0; C=1
    }
    CE=@{
        Customers=[decimal[]]@(8.6,8.2,7.8,7.5,7.2,7.0,6.9,6.8,6.7,6.6); Retention=[decimal[]]@(80,77,73,70,68,66,65,64,63,62)
        Pay=[decimal[]]@(98,95,92,89,86,84,82,80,78,76); Payroll=[decimal[]]@(97,94,91,88,85,82,79,76,73,70); Mid=[decimal[]]@(98,96,94,92,90,88,86,84,82,80)
        Units=[decimal[]]@(37.5,36.0,34.8,33.7,32.8,32.0,31.5,31.0,30.7,30.5); Share=[decimal[]]@(97,94,92,90,88,86,84,82,81,80)
        NewShare=[decimal[]]@(20,18,15,12,10,8,5,5,5,5); CKNet=[decimal[]]@(-150,-250,-350,-450,-550,-600,-650,-700,-750,-800); Distress=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); B=0; C=0
    }
    FD=@{
        Customers=[decimal[]]@(8.5,7.0,0,0,0,0,0,0,0,0); Retention=[decimal[]]@(70,50,0,0,0,0,0,0,0,0)
        Pay=[decimal[]]@(90,60,0,0,0,0,0,0,0,0); Payroll=[decimal[]]@(90,60,0,0,0,0,0,0,0,0); Mid=[decimal[]]@(90,60,0,0,0,0,0,0,0,0)
        Units=[decimal[]]@(35,25,0,0,0,0,0,0,0,0); Share=[decimal[]]@(90,60,0,0,0,0,0,0,0,0)
        NewShare=[decimal[]]@(10,0,0,0,0,0,0,0,0,0); CKNet=[decimal[]]@(-300,-700,-1200,0,0,0,0,0,0,0); Distress=[decimal[]]@(0,0,1,1,1,1,1,1,1,1); B=0; C=0
    }
}

foreach ($id in @('PF','CC','CO','CE','FD')) {
    $r=$results[$id]; $s=$scenarios[$id]
    "RESULT $id $($s.Name)"
    "P1=$('{0:N3}' -f $r.P1Total) FY27=$('{0:N3}' -f $r.Fy27Total) Value=$('{0:N4}' -f $r.PerShare) Unfloored=$('{0:N4}' -f $r.Unfloored)"
    "PVFlows=$('{0:N3}' -f $r.PVFlows) PVTerminal=$('{0:N3}' -f $r.PVTerminal) TerminalOCF=$('{0:N3}' -f $r.TerminalOcf) PreFade=$('{0:N4}' -f $r.PreFadePerShare)"
    "CAGR B5=$('{0:P4}' -f $r.BizCagr5) B10=$('{0:P4}' -f $r.BizCagr10) C5=$('{0:P4}' -f $r.ConsumerCagr5) C10=$('{0:P4}' -f $r.ConsumerCagr10)"
    "Terminal reinvest=$('{0:N3}' -f $r.TerminalNetReinv) rate=$('{0:P4}' -f $r.ReinvRate) RONIC=$('{0:P4}' -f $r.Ronic) BS_RONIC=$('{0:P4}' -f $r.BsRonic) IC11=$('{0:N3}' -f $r.TerminalIC)"
    "Terminal rev=$('{0:N3}' -f $r.TerminalRevenue) DA=$('{0:N3}' -f $r.TerminalDA) capex=$('{0:N3}' -f $r.TerminalCapex) WC=$('{0:N3}' -f $r.TerminalWC) loan=$('{0:N3}' -f $r.TerminalLoan) other=$('{0:N3}' -f $r.TerminalOther) NOPAT=$('{0:N3}' -f $r.TerminalNopat)"
    "Sens low/base/high=$('{0:N4}' -f $r.Sens['8.18%'])/$('{0:N4}' -f $r.Sens['9.18%'])/$('{0:N4}' -f $r.Sens['10.18%'])"
    "SCHEDULE"
    for ($t=0;$t -lt 10;$t++) {
        $seg=$r.Segments[$t]
        "P$($t+1)|$($periodEnds[$t])|$('{0:N1}' -f $seg[0])|$('{0:N1}' -f $seg[1])|$('{0:N1}' -f $seg[2])|$('{0:N1}' -f $seg[3])|$('{0:N1}' -f $seg[4])|$('{0:N1}' -f $r.Revenue[$t])|$('{0:P2}' -f $s.Op[$t])|$('{0:N1}' -f $r.OpIncome[$t])|$('{0:N1}' -f $r.Interest[$t])|$('{0:N1}' -f $r.TaxExpense[$t])|$('{0:N1}' -f $r.NetIncome[$t])|$('{0:N1}' -f $r.SBC[$t])"
    }
    "CASH"
    for ($t=0;$t -lt 10;$t++) {
        [decimal]$margin=0
        if ($r.Revenue[$t] -ne 0) { $margin=$r.OCF[$t]/$r.Revenue[$t] }
        "P$($t+1)|$('{0:N1}' -f $r.DA[$t])|$('{0:N1}' -f $r.Capex[$t])|$('{0:N1}' -f $r.WC[$t])|$('{0:N1}' -f $r.Loan[$t])|$('{0:N1}' -f $r.Other[$t])|$('{0:N1}' -f $r.OCF[$t])|$('{0:P2}' -f $margin)|$('{0:N1}' -f $r.NetReinv[$t])|$('{0:N1}' -f $r.NOPAT[$t])|$('{0:N1}' -f $r.IC[$t])|$('{0:N1}' -f ($r.IC[$t]-$operatingCash))|$('{0:N1}' -f $debt)|$('{0:N1}' -f ($r.IC[$t]-$debt))|$('{0:N4}' -f $r.Discount[$t])|$('{0:N1}' -f $r.PV[$t])"
    }
    "BALANCE"
    for ($t=0;$t -lt 10;$t++) {
        "P$($t+1)|$('{0:N1}' -f $operatingCash)|$('{0:N1}' -f $r.NwcBalance[$t])|$('{0:N1}' -f $r.DepAssetBalance[$t])|$('{0:N1}' -f $r.LoanAssetBalance[$t])|$('{0:N1}' -f $openingGoodwill)|$('{0:N1}' -f $r.OtherOpAssetBalance[$t])|$('{0:N1}' -f $r.IC[$t])|$('{0:N1}' -f $debt)|$('{0:N1}' -f $r.OwnerCapitalRoll[$t])|$('{0:N1}' -f $r.Distribution[$t])|$('{0:N1}' -f $r.OwnerFunding[$t])|$('{0:N4}' -f $r.BalanceCheck[$t])"
    }
}

[decimal]$weighted=0
[decimal]$probabilitySum=0
foreach ($id in @('PF','CC','CO','CE','FD')) {
    $probabilitySum = $probabilitySum + $scenarios[$id].Probability
    $weighted = $weighted + $scenarios[$id].Probability * $results[$id].PerShare
}
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities sum to $probabilitySum, not 1." }
"PROBABILITY_SUM=$probabilitySum"
"WEIGHTED=$('{0:N6}' -f $weighted)"

foreach ($id in @('PF','CC','CO','CE','FD')) {
    $r=$results[$id]; $p=$partition[$id]
    "PARTITION $id B=$($p.B) C=$($p.C)"
    $biz=''; $consumer=''
    for ($t=0;$t -lt 10;$t++) {
        if ($t -gt 0) { $biz=$biz+'|'; $consumer=$consumer+'|' }
        $biz=$biz+('{0:N1}' -f $r.Segments[$t][0])
        $consumer=$consumer+('{0:N1}' -f ($r.Segments[$t][2]+$r.Segments[$t][3]+$r.Segments[$t][4]))
    }
    "BizRev|$biz"; "ConsumerRev|$consumer"
    foreach ($metric in @('Customers','Retention','Pay','Payroll','Mid','Units','Share','NewShare','CKNet','Distress')) {
        $line=''
        for ($t=0;$t -lt 10;$t++) { if ($t -gt 0) { $line=$line+'|' }; $line=$line+('{0:N1}' -f $p[$metric][$t]) }
        "$metric|$line"
    }
}
