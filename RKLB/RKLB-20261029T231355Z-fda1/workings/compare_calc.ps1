[decimal]$known = ([decimal]1 + [decimal]2) * [decimal]3 / [decimal]2
Write-Output ("KNOWN|{0}" -f $known)

[decimal]$modelRate = [decimal]0.0918
[decimal]$outsideRate = [decimal]0.11
[decimal]$growth = [decimal]0.03
[decimal]$shares = [decimal]691.756197
[decimal]$outsideShares = [decimal]700
[decimal]$ttmRevenue = [decimal]769.146

$closeTax = @([decimal]0.10,[decimal]0.10,[decimal]0.12,[decimal]0.15,[decimal]0.17,[decimal]0.19,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21)
$standaloneTax = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.10,[decimal]0.12,[decimal]0.15,[decimal]0.18,[decimal]0.21,[decimal]0.21)
$closeInterest = @([decimal]47,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140)
$zero = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

function Get-ScenarioDiagnostics {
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
        [decimal]$Excess,
        [decimal]$Debt,
        [decimal]$CorrectedP1Ebitda
    )

    $revenue = @()
    $owner = @()
    $ni = @()
    [decimal]$previousRevenue = $ttmRevenue

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$rev = $Small[$i] + $Neutron[$i] + $Space[$i] + $Network[$i]
        [decimal]$ebitda = $rev * $EbitdaPct[$i]
        if (($i -eq 0) -and ($CorrectedP1Ebitda -ne [decimal]-999)) { $ebitda = $CorrectedP1Ebitda }
        [decimal]$da = $rev * $DaPct[$i]
        [decimal]$ebit = $ebitda - $da
        [decimal]$pretax = $ebit - $Interest[$i]
        [decimal]$tax = [decimal]0
        if ($pretax -gt [decimal]0) { $tax = $pretax * $TaxPct[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$wc = ($rev - $previousRevenue) * $WcPct[$i]
        [decimal]$capex = [decimal]0
        if ($i -lt 9) { $capex = $rev * $CapexPct[$i] }
        if ($i -eq 9) {
            [decimal]$nopat10 = $ebit
            if ($ebit -gt [decimal]0) { $nopat10 = $ebit * ([decimal]1 - $TaxPct[$i]) }
            $capex = $da + ($nopat10 * ($growth / $modelRate)) - $wc
        }
        $revenue += $rev
        $ni += $netIncome
        $owner += ($netIncome + $da - $capex - $wc)
        $previousRevenue = $rev
    }

    [decimal]$rev11 = $revenue[9] * ([decimal]1 + $growth)
    [decimal]$ebit11 = ($rev11 * $EbitdaPct[9]) - ($rev11 * $DaPct[9])
    [decimal]$pretax11 = $ebit11 - $Interest[9]
    [decimal]$tax11 = [decimal]0
    if ($pretax11 -gt [decimal]0) { $tax11 = $pretax11 * $TaxPct[9] }
    [decimal]$ni11 = $pretax11 - $tax11
    [decimal]$nopat11 = $ebit11
    if ($ebit11 -gt [decimal]0) { $nopat11 = $ebit11 * ([decimal]1 - $TaxPct[9]) }
    [decimal]$owner11 = $ni11 - ($nopat11 * ($growth / $modelRate))

    [decimal]$rev6 = $revenue[4] * ([decimal]1 + $growth)
    [decimal]$ebit6 = ($rev6 * $EbitdaPct[4]) - ($rev6 * $DaPct[4])
    [decimal]$pretax6 = $ebit6 - $Interest[4]
    [decimal]$tax6 = [decimal]0
    if ($pretax6 -gt [decimal]0) { $tax6 = $pretax6 * $TaxPct[4] }
    [decimal]$ni6 = $pretax6 - $tax6
    [decimal]$nopat6 = $ebit6
    if ($ebit6 -gt [decimal]0) { $nopat6 = $ebit6 * ([decimal]1 - $TaxPct[4]) }
    [decimal]$owner6 = $ni6 - ($nopat6 * ($growth / $modelRate))

    [decimal]$factorBase = [decimal]1
    [decimal]$factorOutside = [decimal]1
    [decimal]$pvBase = [decimal]0
    [decimal]$pvOutsideRate = [decimal]0
    [decimal]$pvFiveYear = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $factorBase = $factorBase * ([decimal]1 + $modelRate)
        $factorOutside = $factorOutside * ([decimal]1 + $outsideRate)
        $pvBase = $pvBase + ($owner[$i] / $factorBase)
        $pvOutsideRate = $pvOutsideRate + ($owner[$i] / $factorOutside)
        if ($i -lt 5) { $pvFiveYear = $pvFiveYear + ($owner[$i] / $factorBase) }
        if ($i -eq 4) { [decimal]$factorFive = $factorBase }
    }

    [decimal]$terminalBase = $owner11 / ($modelRate - $growth)
    [decimal]$terminalOutsideRate = $owner11 / ($outsideRate - $growth)
    [decimal]$terminalFiveYear = $owner6 / ($modelRate - $growth)
    [decimal]$terminalExitRevenue = [decimal]9 * $revenue[9]

    [decimal]$equityBase = $pvBase + ($terminalBase / $factorBase) + $Excess - $Debt
    [decimal]$equityOutsideRate = $pvOutsideRate + ($terminalOutsideRate / $factorOutside) + $Excess - $Debt
    [decimal]$equityFiveYear = $pvFiveYear + ($terminalFiveYear / $factorFive) + $Excess - $Debt
    [decimal]$equityExitRevenue = $pvBase + ($terminalExitRevenue / $factorBase) + $Excess - $Debt

    [decimal]$perBase = $equityBase / $shares
    [decimal]$perOutsideRate = $equityOutsideRate / $shares
    [decimal]$perFiveYear = $equityFiveYear / $shares
    [decimal]$perExitRevenue = $equityExitRevenue / $shares
    [decimal]$perOutsideShares = $equityBase / $outsideShares
    if ($perBase -lt [decimal]0) { $perBase = [decimal]0 }
    if ($perOutsideRate -lt [decimal]0) { $perOutsideRate = [decimal]0 }
    if ($perFiveYear -lt [decimal]0) { $perFiveYear = [decimal]0 }
    if ($perExitRevenue -lt [decimal]0) { $perExitRevenue = [decimal]0 }
    if ($perOutsideShares -lt [decimal]0) { $perOutsideShares = [decimal]0 }

    Write-Host ("SCENARIO|{0}|Base={1:F12}|Rate11={2:F12}|FiveYear={3:F12}|Exit9xRevenue={4:F12}|Shares700={5:F12}|P1NI={6:F6}|P2NI={7:F6}|P10Rev={8:F6}" -f $Id,$perBase,$perOutsideRate,$perFiveYear,$perExitRevenue,$perOutsideShares,$ni[0],$ni[1],$revenue[9])
    return @($perBase,$perOutsideRate,$perFiveYear,$perExitRevenue,$perOutsideShares,$ni[0],$ni[1])
}

$c1 = Get-ScenarioDiagnostics -Id 'C1' `
 -Small @([decimal]240,275,310,345,380,410,435,455,470,480) -Neutron @([decimal]0,55,112,174,300,427,558,640,715,790) -Space @([decimal]910,1100,1320,1540,1770,1980,2170,2340,2470,2580) -Network @([decimal]325,1010,1070,1140,1210,1280,1350,1415,1475,1530) `
 -EbitdaPct @([decimal]0.18,0.27,0.29,0.31,0.32,0.325,0.325,0.32,0.315,0.315) -DaPct @([decimal]0.10,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08) -CapexPct @([decimal]0.17,0.13,0.13,0.125,0.12,0.115,0.11,0.105,0.10,0) -WcPct @([decimal]0.05,0.08,0.07,0.07,0.06,0.06,0.05,0.05,0.05,0.05) -TaxPct $closeTax -Interest $closeInterest -Excess 601.388 -Debt 2159.458 -CorrectedP1Ebitda 70.250
$c2 = Get-ScenarioDiagnostics -Id 'C2' `
 -Small @([decimal]240,275,310,340,365,390,410,425,440,450) -Neutron @([decimal]0,55,56,58,60,61,62,64,65,66) -Space @([decimal]910,1080,1270,1440,1600,1740,1870,1980,2070,2140) -Network @([decimal]325,1010,1060,1110,1160,1210,1260,1305,1350,1390) `
 -EbitdaPct @([decimal]0.18,0.27,0.285,0.295,0.30,0.305,0.30,0.295,0.29,0.285) -DaPct @([decimal]0.10,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08) -CapexPct @([decimal]0.16,0.125,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0) -WcPct @([decimal]0.05,0.07,0.06,0.06,0.05,0.05,0.05,0.04,0.04,0.04) -TaxPct $closeTax -Interest $closeInterest -Excess 601.388 -Debt 2159.458 -CorrectedP1Ebitda 93.250
$c3 = Get-ScenarioDiagnostics -Id 'C3' `
 -Small @([decimal]240,265,285,300,320,340,360,380,400,420) -Neutron @([decimal]0,0,0,55,56,58,60,61,62,64) -Space @([decimal]910,1050,1160,1220,1280,1350,1430,1515,1600,1675) -Network @([decimal]325,1000,1050,1025,1014,1012,1020,1030,1043,1065) `
 -EbitdaPct @([decimal]0.15,0.20,0.18,0.16,0.18,0.20,0.21,0.22,0.22,0.22) -DaPct @([decimal]0.10,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.085,0.08) -CapexPct @([decimal]0.19,0.18,0.17,0.16,0.14,0.12,0.11,0.10,0.095,0) -WcPct @([decimal]0.06,0.08,0.08,0.08,0.07,0.06,0.05,0.05,0.05,0.05) -TaxPct $closeTax -Interest $closeInterest -Excess 601.388 -Debt 2159.458 -CorrectedP1Ebitda 81.750
$c4 = Get-ScenarioDiagnostics -Id 'C4' `
 -Small @([decimal]240,275,310,345,380,410,435,455,470,480) -Neutron @([decimal]0,55,112,174,300,427,558,640,715,780) -Space @([decimal]910,1100,1320,1540,1770,1980,2170,2340,2470,2510) -Network $zero `
 -EbitdaPct @([decimal]-0.10,-0.05,0.02,0.08,0.14,0.18,0.21,0.23,0.23,0.225) -DaPct @([decimal]0.08,0.08,0.08,0.075,0.07,0.065,0.06,0.055,0.0525,0.05) -CapexPct @([decimal]0.18,0.15,0.13,0.11,0.10,0.09,0.081,0.10,0.095,0) -WcPct @([decimal]0.10,0.10,0.09,0.08,0.07,0.06,0.06,0.05,0.05,0.05) -TaxPct $standaloneTax -Interest $zero -Excess 3793.590 -Debt 1.716 -CorrectedP1Ebitda -999
$c5 = Get-ScenarioDiagnostics -Id 'C5' `
 -Small @([decimal]240,275,305,330,350,370,390,405,420,430) -Neutron @([decimal]0,0,0,55,56,58,60,61,62,64) -Space @([decimal]910,1080,1250,1400,1500,1600,1680,1750,1810,1860) -Network $zero `
 -EbitdaPct @([decimal]-0.08,-0.03,0.03,0.09,0.13,0.16,0.18,0.19,0.19,0.18) -DaPct @([decimal]0.08,0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.0475,0.045) -CapexPct @([decimal]0.14,0.11,0.09,0.075,0.07,0.065,0.085,0.09,0.085,0) -WcPct @([decimal]0.10,0.09,0.08,0.07,0.06,0.06,0.05,0.05,0.05,0.05) -TaxPct $standaloneTax -Interest $zero -Excess 3793.590 -Debt 1.716 -CorrectedP1Ebitda -999

[decimal[]]$probability = @([decimal]0.34431120,[decimal]0.24932880,[decimal]0.23086000,[decimal]0.09166500,[decimal]0.05383500,[decimal]0.03000000)
$results = @()
$results += ,$c1
$results += ,$c2
$results += ,$c3
$results += ,$c4
$results += ,$c5
[decimal[]]$c6 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]-112.750,[decimal]-185.000)
$results += ,$c6

[decimal[]]$weighted = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
for ($i = 0; $i -lt 6; $i++) {
    for ($j = 0; $j -lt 7; $j++) { $weighted[$j] = $weighted[$j] + ($probability[$i] * [decimal]$results[$i][$j]) }
}
Write-Output ("WEIGHTED|Base={0:F12}|Rate11={1:F12}|FiveYear={2:F12}|Exit9xRevenue={3:F12}|Shares700={4:F12}|P1NI={5:F6}|P2NI={6:F6}|P1EPS={7:F12}|P2EPS={8:F12}" -f $weighted[0],$weighted[1],$weighted[2],$weighted[3],$weighted[4],$weighted[5],$weighted[6],($weighted[5]/$shares),($weighted[6]/$shares))
Write-Output ("EFFECTS|Rate11={0:F12}|FiveYear={1:F12}|Exit9xRevenue={2:F12}|Shares700={3:F12}" -f ($weighted[1]-$weighted[0]),($weighted[2]-$weighted[0]),($weighted[3]-$weighted[0]),($weighted[4]-$weighted[0]))

# Calendar alignment of annual GAAP consensus to periods ending October 28.
# FY26/FY27 EPS are explicitly GAAP; FY28 is the accessible analyst net-income consensus.
[decimal]$fy26ConsensusEps = [decimal]-0.27
[decimal]$fy27ConsensusEps = [decimal]-0.09
[decimal]$fy28ConsensusNi = [decimal]82.3
[decimal]$fy26ConsensusNiFixedShares = $fy26ConsensusEps * $shares
[decimal]$fy27ConsensusNiFixedShares = $fy27ConsensusEps * $shares
[decimal]$consensusP1Ni = ($fy26ConsensusNiFixedShares * ([decimal]64/[decimal]365)) + ($fy27ConsensusNiFixedShares * ([decimal]301/[decimal]365))
[decimal]$consensusP2Ni = ($fy27ConsensusNiFixedShares * ([decimal]64/[decimal]366)) + ($fy28ConsensusNi * ([decimal]302/[decimal]366))
Write-Output ("CONSENSUS|FY26FixedNI={0:F6}|FY27FixedNI={1:F6}|P1NI={2:F6}|P1EPS={3:F12}|P2NI={4:F6}|P2EPS={5:F12}" -f $fy26ConsensusNiFixedShares,$fy27ConsensusNiFixedShares,$consensusP1Ni,($consensusP1Ni/$shares),$consensusP2Ni,($consensusP2Ni/$shares))
