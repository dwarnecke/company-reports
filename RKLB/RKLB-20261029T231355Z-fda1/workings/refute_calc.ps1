[decimal]$known = ([decimal]1 + [decimal]2) * [decimal]3 / [decimal]2
Write-Output ("KNOWN|{0}" -f $known)

[decimal]$r = [decimal]0.0918
[decimal]$g = [decimal]0.03
[decimal]$shares = [decimal]691.756197
[decimal]$ttmRevenue = [decimal]601.799 + [decimal]434.414 - [decimal]267.067
[decimal]$ttmNi = [decimal]-198.209 + [decimal]-94.280 - [decimal]-127.030
[decimal]$ttmDa = [decimal]43.935 + [decimal]35.933 - [decimal]17.465
[decimal]$ttmCapex = [decimal]156.285 + [decimal]53.112 - [decimal]60.719
[decimal]$fyWc = [decimal]63.327
[decimal]$cyWc = [decimal]89.205
[decimal]$pyWc = [decimal]17.897
[decimal]$ttmWc = $fyWc + $cyWc - $pyWc
[decimal]$ttmOwner = $ttmNi + $ttmDa - $ttmCapex - $ttmWc
Write-Output ("BASELINE|Revenue={0:F3}|NI={1:F3}|DA={2:F3}|Capex={3:F3}|WC={4:F3}|Owner={5:F3}" -f $ttmRevenue,$ttmNi,$ttmDa,$ttmCapex,$ttmWc,$ttmOwner)

$closeTax = @([decimal]0.10,[decimal]0.10,[decimal]0.12,[decimal]0.15,[decimal]0.17,[decimal]0.19,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21)
$standaloneTax = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.10,[decimal]0.12,[decimal]0.15,[decimal]0.18,[decimal]0.21,[decimal]0.21)
$closeInterest = @([decimal]47,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140)
$zero = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

function Test-Scenario {
    param(
        [string]$Id,
        [decimal[]]$Small,
        [decimal[]]$Neutron,
        [decimal[]]$Space,
        [decimal[]]$Network,
        [decimal[]]$EbitdaPct,
        [decimal[]]$DaPct,
        [decimal[]]$CapexPct,
        [decimal[]]$WcPct,
        [decimal[]]$TaxPct,
        [decimal[]]$Interest,
        [decimal]$OriginalExcess,
        [decimal]$CorrectedExcess,
        [decimal]$Debt,
        [decimal]$CorrectedP1Ebitda
    )

    $revenues = @()
    $ownersOriginal = @()
    $ownersCorrected = @()
    [decimal]$previousRevenue = $ttmRevenue
    [decimal]$p10EbitdaPct = [decimal]0
    [decimal]$p10DaPct = [decimal]0
    [decimal]$p10TaxPct = [decimal]0
    [decimal]$p10WcPct = [decimal]0
    [decimal]$p10Revenue = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$revenue = $Small[$i] + $Neutron[$i] + $Space[$i] + $Network[$i]
        [decimal]$ebitdaOriginal = $revenue * $EbitdaPct[$i]
        [decimal]$ebitdaCorrected = $ebitdaOriginal
        if (($i -eq 0) -and ($CorrectedP1Ebitda -ne [decimal]-999)) { $ebitdaCorrected = $CorrectedP1Ebitda }
        [decimal]$da = $revenue * $DaPct[$i]
        [decimal]$wc = ($revenue - $previousRevenue) * $WcPct[$i]
        [decimal]$ebitOriginal = $ebitdaOriginal - $da
        [decimal]$ebitCorrected = $ebitdaCorrected - $da
        [decimal]$pretaxOriginal = $ebitOriginal - $Interest[$i]
        [decimal]$pretaxCorrected = $ebitCorrected - $Interest[$i]
        [decimal]$taxOriginal = [decimal]0
        [decimal]$taxCorrected = [decimal]0
        if ($pretaxOriginal -gt [decimal]0) { $taxOriginal = $pretaxOriginal * $TaxPct[$i] }
        if ($pretaxCorrected -gt [decimal]0) { $taxCorrected = $pretaxCorrected * $TaxPct[$i] }
        [decimal]$niOriginal = $pretaxOriginal - $taxOriginal
        [decimal]$niCorrected = $pretaxCorrected - $taxCorrected
        [decimal]$capex = [decimal]0
        if ($i -lt 9) { $capex = $revenue * $CapexPct[$i] }
        if ($i -eq 9) {
            [decimal]$nopat10 = $ebitOriginal
            if ($ebitOriginal -gt [decimal]0) { $nopat10 = $ebitOriginal * ([decimal]1 - $TaxPct[$i]) }
            $capex = $da + ($nopat10 * ($g / $r)) - $wc
        }
        $revenues += $revenue
        $ownersOriginal += ($niOriginal + $da - $capex - $wc)
        $ownersCorrected += ($niCorrected + $da - $capex - $wc)
        $previousRevenue = $revenue
        if ($i -eq 9) {
            $p10Revenue = $revenue
            $p10EbitdaPct = $EbitdaPct[$i]
            $p10DaPct = $DaPct[$i]
            $p10TaxPct = $TaxPct[$i]
            $p10WcPct = $WcPct[$i]
        }
    }

    [decimal]$revenue11 = $p10Revenue * ([decimal]1 + $g)
    [decimal]$ebit11 = ($revenue11 * $p10EbitdaPct) - ($revenue11 * $p10DaPct)
    [decimal]$pretax11 = $ebit11 - $Interest[9]
    [decimal]$tax11 = [decimal]0
    if ($pretax11 -gt [decimal]0) { $tax11 = $pretax11 * $p10TaxPct }
    [decimal]$ni11 = $pretax11 - $tax11
    [decimal]$nopat11 = $ebit11
    if ($ebit11 -gt [decimal]0) { $nopat11 = $ebit11 * ([decimal]1 - $p10TaxPct) }
    [decimal]$owner11 = $ni11 - ($nopat11 * ($g / $r))
    [decimal]$terminal = $owner11 / ($r - $g)

    [decimal]$factor = [decimal]1
    [decimal]$pvOriginal = [decimal]0
    [decimal]$pvCorrected = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $factor = $factor * ([decimal]1 + $r)
        $pvOriginal = $pvOriginal + ($ownersOriginal[$i] / $factor)
        $pvCorrected = $pvCorrected + ($ownersCorrected[$i] / $factor)
    }
    [decimal]$pvTerminal = $terminal / $factor
    [decimal]$originalUnfloored = $pvOriginal + $pvTerminal + $OriginalExcess - $Debt
    [decimal]$correctedUnfloored = $pvCorrected + $pvTerminal + $CorrectedExcess - $Debt
    [decimal]$originalPer = $originalUnfloored / $shares
    [decimal]$correctedPer = $correctedUnfloored / $shares
    if ($originalPer -lt [decimal]0) { $originalPer = [decimal]0 }
    if ($correctedPer -lt [decimal]0) { $correctedPer = [decimal]0 }
    Write-Host ("AUDIT|{0}|P1Orig={1:F6}|P1Corr={2:F6}|Orig={3:F12}|Corr={4:F12}|Delta={5:F12}|OrigUnfloored={6:F12}|CorrUnfloored={7:F12}" -f $Id,$ownersOriginal[0],$ownersCorrected[0],$originalPer,$correctedPer,($correctedPer-$originalPer),($originalUnfloored/$shares),($correctedUnfloored/$shares))
    return @($originalPer,$correctedPer)
}

$c1 = Test-Scenario -Id 'C1' `
 -Small @([decimal]240,275,310,345,380,410,435,455,470,480) -Neutron @([decimal]0,55,112,174,300,427,558,640,715,790) -Space @([decimal]910,1100,1320,1540,1770,1980,2170,2340,2470,2580) -Network @([decimal]325,1010,1070,1140,1210,1280,1350,1415,1475,1530) `
 -EbitdaPct @([decimal]0.18,0.27,0.29,0.31,0.32,0.325,0.325,0.32,0.315,0.315) -DaPct @([decimal]0.10,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08) -CapexPct @([decimal]0.17,0.13,0.13,0.125,0.12,0.115,0.11,0.105,0.10,0) -WcPct @([decimal]0.05,0.08,0.07,0.07,0.06,0.06,0.05,0.05,0.05,0.05) -TaxPct $closeTax -Interest $closeInterest -OriginalExcess 601.388 -CorrectedExcess 601.388 -Debt 2159.458 -CorrectedP1Ebitda 70.250
$c2 = Test-Scenario -Id 'C2' `
 -Small @([decimal]240,275,310,340,365,390,410,425,440,450) -Neutron @([decimal]0,55,56,58,60,61,62,64,65,66) -Space @([decimal]910,1080,1270,1440,1600,1740,1870,1980,2070,2140) -Network @([decimal]325,1010,1060,1110,1160,1210,1260,1305,1350,1390) `
 -EbitdaPct @([decimal]0.18,0.27,0.285,0.295,0.30,0.305,0.30,0.295,0.29,0.285) -DaPct @([decimal]0.10,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08) -CapexPct @([decimal]0.16,0.125,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0) -WcPct @([decimal]0.05,0.07,0.06,0.06,0.05,0.05,0.05,0.04,0.04,0.04) -TaxPct $closeTax -Interest $closeInterest -OriginalExcess 601.388 -CorrectedExcess 601.388 -Debt 2159.458 -CorrectedP1Ebitda 93.250
$c3 = Test-Scenario -Id 'C3' `
 -Small @([decimal]240,265,285,300,320,340,360,380,400,420) -Neutron @([decimal]0,0,0,55,56,58,60,61,62,64) -Space @([decimal]910,1050,1160,1220,1280,1350,1430,1515,1600,1675) -Network @([decimal]325,1000,1050,1025,1014,1012,1020,1030,1043,1065) `
 -EbitdaPct @([decimal]0.15,0.20,0.18,0.16,0.18,0.20,0.21,0.22,0.22,0.22) -DaPct @([decimal]0.10,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08) -CapexPct @([decimal]0.19,0.18,0.17,0.16,0.14,0.12,0.11,0.10,0.095,0) -WcPct @([decimal]0.06,0.08,0.08,0.08,0.07,0.06,0.05,0.05,0.05,0.05) -TaxPct $closeTax -Interest $closeInterest -OriginalExcess 601.388 -CorrectedExcess 601.388 -Debt 2159.458 -CorrectedP1Ebitda 81.750
$c4 = Test-Scenario -Id 'C4' `
 -Small @([decimal]240,275,310,345,380,410,435,455,470,480) -Neutron @([decimal]0,55,112,174,300,427,558,640,715,780) -Space @([decimal]910,1100,1320,1540,1770,1980,2170,2340,2470,2510) -Network $zero `
 -EbitdaPct @([decimal]-0.10,-0.05,0.02,0.08,0.14,0.18,0.21,0.23,0.23,0.225) -DaPct @([decimal]0.08,0.08,0.08,0.075,0.07,0.065,0.06,0.055,0.0525,0.05) -CapexPct @([decimal]0.18,0.15,0.13,0.11,0.10,0.09,0.081,0.10,0.095,0) -WcPct @([decimal]0.10,0.10,0.09,0.08,0.07,0.06,0.06,0.05,0.05,0.05) -TaxPct $standaloneTax -Interest $zero -OriginalExcess 3811.590 -CorrectedExcess 3793.590 -Debt 1.716 -CorrectedP1Ebitda -999
$c5 = Test-Scenario -Id 'C5' `
 -Small @([decimal]240,275,305,330,350,370,390,405,420,430) -Neutron @([decimal]0,0,0,55,56,58,60,61,62,64) -Space @([decimal]910,1080,1250,1400,1500,1600,1680,1750,1810,1860) -Network $zero `
 -EbitdaPct @([decimal]-0.08,-0.03,0.03,0.09,0.13,0.16,0.18,0.19,0.19,0.18) -DaPct @([decimal]0.08,0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.0475,0.045) -CapexPct @([decimal]0.14,0.11,0.09,0.075,0.07,0.065,0.085,0.09,0.085,0) -WcPct @([decimal]0.10,0.09,0.08,0.07,0.06,0.06,0.05,0.05,0.05,0.05) -TaxPct $standaloneTax -Interest $zero -OriginalExcess 3811.590 -CorrectedExcess 3793.590 -Debt 1.716 -CorrectedP1Ebitda -999

[decimal]$c6P1Original = [decimal]-251.601
[decimal]$c6P1Corrected = [decimal]-287.851
[decimal]$c6P2 = [decimal]-427
[decimal]$c6P3 = [decimal]-420
[decimal]$factor = [decimal]1
[decimal]$c6PvOriginal = [decimal]0
[decimal]$c6PvCorrected = [decimal]0
foreach ($pair in @(@($c6P1Original,$c6P1Corrected),@($c6P2,$c6P2),@($c6P3,$c6P3))) {
    $factor = $factor * ([decimal]1 + $r)
    $c6PvOriginal = $c6PvOriginal + ([decimal]$pair[0] / $factor)
    $c6PvCorrected = $c6PvCorrected + ([decimal]$pair[1] / $factor)
}
[decimal]$c6OrigUnfloored = ($c6PvOriginal + [decimal]601.388 - [decimal]2159.458) / $shares
[decimal]$c6CorrUnfloored = ($c6PvCorrected + [decimal]601.388 - [decimal]2159.458) / $shares
Write-Output ("AUDIT|C6|P1Orig={0:F6}|P1Corr={1:F6}|Orig=0.000000000000|Corr=0.000000000000|Delta=0.000000000000|OrigUnfloored={2:F12}|CorrUnfloored={3:F12}" -f $c6P1Original,$c6P1Corrected,$c6OrigUnfloored,$c6CorrUnfloored)

[decimal[]]$prob = @([decimal]0.34431120,[decimal]0.24932880,[decimal]0.23086000,[decimal]0.09166500,[decimal]0.05383500,[decimal]0.03000000)
[decimal[]]$orig = @([decimal]$c1[0],[decimal]$c2[0],[decimal]$c3[0],[decimal]$c4[0],[decimal]$c5[0],[decimal]0)
[decimal[]]$corr = @([decimal]$c1[1],[decimal]$c2[1],[decimal]$c3[1],[decimal]$c4[1],[decimal]$c5[1],[decimal]0)
[decimal]$probSum = [decimal]0
[decimal]$weightedOrig = [decimal]0
[decimal]$weightedCorr = [decimal]0
for ($i = 0; $i -lt 6; $i++) {
    $probSum = $probSum + $prob[$i]
    $weightedOrig = $weightedOrig + ($prob[$i] * $orig[$i])
    $weightedCorr = $weightedCorr + ($prob[$i] * $corr[$i])
}
Write-Output ("TOTAL|Prob={0:F8}|Orig={1:F12}|Corr={2:F12}|Delta={3:F12}" -f $probSum,$weightedOrig,$weightedCorr,($weightedCorr-$weightedOrig))

# Unapplied adverse joint bound: $100m additional post-June spend in all paths,
# full $229.236m no-close transaction cost, and the omitted $1.716m Rocket debt in close paths.
[decimal]$closeBound = -([decimal]101.716 / $shares)
[decimal]$noCloseBound = -([decimal]329.236 / $shares)
[decimal]$jointWeighted = ([decimal]0.34431120 + [decimal]0.24932880) * $closeBound + ([decimal]0.091665 + [decimal]0.053835) * $noCloseBound
Write-Output ("JOINTBOUND|ClosePer={0:F12}|NoClosePer={1:F12}|Weighted={2:F12}" -f $closeBound,$noCloseBound,$jointWeighted)
