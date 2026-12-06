[decimal]$known = ([decimal]1 + [decimal]2) * [decimal]3 / [decimal]2
Write-Output ("KNOWN|{0}" -f $known)

[decimal]$r = [decimal]0.0918
[decimal]$g = [decimal]0.03
[decimal]$shares = [decimal]691.756197
[decimal]$ttmRevenue = [decimal]769.146
[decimal]$standaloneExcess = [decimal]3811.590
[decimal]$standaloneDebt = [decimal]1.716
[decimal]$closeResidualExcess = [decimal]601.388
[decimal]$closeDebt = [decimal]2159.458
[decimal]$reinvestmentRate = $g / $r

[decimal]$unrestrictedJune = [decimal]2387.590
[decimal]$septemberAtm = [decimal]1944.000
[decimal]$postJuneSpend = [decimal]120.000
[decimal]$rocketMinimumCash = [decimal]400.000
[decimal]$targetCash = [decimal]97.853
[decimal]$cashConsideration = [decimal]2860.819
[decimal]$transactionCosts = [decimal]229.236
[decimal]$equityIssuanceCosts = [decimal]18.000
[decimal]$combinedMinimumCash = [decimal]600.000
Write-Output ("CASHBRIDGE|Standalone={0:F3}|Close={1:F3}" -f ($unrestrictedJune+$septemberAtm-$postJuneSpend-$rocketMinimumCash),($unrestrictedJune+$septemberAtm-$postJuneSpend+$targetCash-$cashConsideration-$transactionCosts-$equityIssuanceCosts-$combinedMinimumCash))

$historyYears = @(2021,2022,2023,2024,2025)
$historyRevenue = @([decimal]62.237,[decimal]210.996,[decimal]244.592,[decimal]436.214,[decimal]601.799)
$historyGross = @([decimal]-1.893,[decimal]18.990,[decimal]51.409,[decimal]116.149,[decimal]207.181)
$historyCapex = @([decimal]25.699,[decimal]42.412,[decimal]54.707,[decimal]67.093,[decimal]156.285)
$historyDa = @([decimal]10.851,[decimal]29.947,[decimal]29.744,[decimal]33.655,[decimal]43.935)
$historyWc = @([decimal]7.402,[decimal]47.686,[decimal]7.293,[decimal]-45.790,[decimal]58.777)
$historySbc = @([decimal]32.557,[decimal]55.649,[decimal]53.461,[decimal]56.816,[decimal]71.099)
for ($i = 0; $i -lt 5; $i++) {
    Write-Output ("HISTORY|{0}|GM={1:P4}|Capex={2:P4}|DA={3:P4}|WC={4:P4}|SBC={5:P4}" -f $historyYears[$i],($historyGross[$i]/$historyRevenue[$i]),($historyCapex[$i]/$historyRevenue[$i]),($historyDa[$i]/$historyRevenue[$i]),($historyWc[$i]/$historyRevenue[$i]),($historySbc[$i]/$historyRevenue[$i]))
}

$ends = @("2027-10-28","2028-10-28","2029-10-28","2030-10-28","2031-10-28","2032-10-28","2033-10-28","2034-10-28","2035-10-28","2036-10-28")

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal[]]$Small,
        [decimal[]]$Neutron,
        [decimal[]]$Space,
        [decimal[]]$Network,
        [decimal[]]$EbitdaPct,
        [decimal[]]$GrossPct,
        [decimal[]]$DaPct,
        [decimal[]]$CapexPct,
        [decimal[]]$WcPct,
        [decimal[]]$TaxPct,
        [decimal[]]$SbcPct,
        [decimal[]]$Interest,
        [decimal]$Excess,
        [decimal]$Debt,
        [decimal]$OpeningNwc,
        [decimal]$OpeningDepAssets,
        [decimal]$GoodwillOther
    )

    $revenue = @()
    $ebitda = @()
    $grossProfit = @()
    $cashOpex = @()
    $da = @()
    $ebit = @()
    $tax = @()
    $netIncome = @()
    $nopat = @()
    $wc = @()
    $capex = @()
    $owner = @()
    $sbc = @()
    $nwc = @()
    $depAssets = @()
    $invested = @()
    $cumOwner = @()
    [decimal]$previousRevenue = $ttmRevenue
    [decimal]$nwcBalance = $OpeningNwc
    [decimal]$depBalance = $OpeningDepAssets
    [decimal]$ownerBalance = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$rev = $Small[$i] + $Neutron[$i] + $Space[$i] + $Network[$i]
        $revenue += $rev
        [decimal]$gp = $rev * $GrossPct[$i]
        [decimal]$eb = $rev * $EbitdaPct[$i]
        [decimal]$d = $rev * $DaPct[$i]
        [decimal]$e = $eb - $d
        [decimal]$pt = $e - $Interest[$i]
        [decimal]$t = [decimal]0
        if ($pt -gt [decimal]0) { $t = $pt * $TaxPct[$i] }
        [decimal]$ni = $pt - $t
        [decimal]$n = $e
        if ($e -gt [decimal]0) { $n = $e * ([decimal]1 - $TaxPct[$i]) }
        [decimal]$w = ($rev - $previousRevenue) * $WcPct[$i]
        [decimal]$c = [decimal]0
        if ($i -lt 9) { $c = $rev * $CapexPct[$i] }
        if ($i -eq 9) {
            [decimal]$terminalNetReinvestment = $n * $reinvestmentRate
            $c = $d + $terminalNetReinvestment - $w
        }
        [decimal]$ocf = $ni + $d - $c - $w
        $grossProfit += $gp
        $ebitda += $eb
        $cashOpex += ($gp - $eb)
        $da += $d
        $ebit += $e
        $tax += $t
        $netIncome += $ni
        $nopat += $n
        $wc += $w
        $capex += $c
        $owner += $ocf
        $sbc += ($rev * $SbcPct[$i])
        $nwcBalance = $nwcBalance + $w
        $depBalance = $depBalance + $c - $d
        $ownerBalance = $ownerBalance + $ocf
        $nwc += $nwcBalance
        $depAssets += $depBalance
        $invested += ($nwcBalance + $depBalance + $GoodwillOther)
        $cumOwner += $ownerBalance
        $previousRevenue = $rev
    }

    [decimal]$rev11 = $revenue[9] * ([decimal]1 + $g)
    [decimal]$ebitda11 = $rev11 * $EbitdaPct[9]
    [decimal]$da11 = $rev11 * $DaPct[9]
    [decimal]$ebit11 = $ebitda11 - $da11
    [decimal]$pt11 = $ebit11 - $Interest[9]
    [decimal]$tax11 = [decimal]0
    if ($pt11 -gt [decimal]0) { $tax11 = $pt11 * $TaxPct[9] }
    [decimal]$ni11 = $pt11 - $tax11
    [decimal]$nopat11 = $ebit11
    if ($ebit11 -gt [decimal]0) { $nopat11 = $ebit11 * ([decimal]1 - $TaxPct[9]) }
    [decimal]$wc11 = ($rev11 - $revenue[9]) * $WcPct[9]
    [decimal]$netReinvestment11 = $nopat11 * $reinvestmentRate
    [decimal]$capex11 = $da11 + $netReinvestment11 - $wc11
    [decimal]$owner11 = $ni11 + $da11 - $capex11 - $wc11
    [decimal]$terminal = $owner11 / ($r - $g)

    [decimal]$factor = [decimal]1
    [decimal]$pvOwner = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $factor = $factor * ([decimal]1 + $r)
        $pvOwner = $pvOwner + ($owner[$i] / $factor)
    }
    [decimal]$pvTerminal = $terminal / $factor
    [decimal]$unfloored = $pvOwner + $pvTerminal + $Excess - $Debt
    [decimal]$equity = $unfloored
    if ($equity -lt [decimal]0) { $equity = [decimal]0 }
    [decimal]$perShare = $equity / $shares

    Write-Output ("SCENARIO|{0}|{1}" -f $Id,$Name)
    Write-Output "SCHEDULE|P|End|Small|Neutron|Space|Network|Revenue|GrossProfit|CashOpexInclSBC|EBITDA|D&A|EBIT|Interest|Tax|NetIncome|SBC|Capex|WCInvestment|OwnerCash|NWC|DepAssets|InvestedCapital|CumOwnerCash"
    for ($i = 0; $i -lt 10; $i++) {
        Write-Output ("ROW|{0}|{1}|{2:F3}|{3:F3}|{4:F3}|{5:F3}|{6:F3}|{7:F3}|{8:F3}|{9:F3}|{10:F3}|{11:F3}|{12:F3}|{13:F3}|{14:F3}|{15:F3}|{16:F3}|{17:F3}|{18:F3}|{19:F3}|{20:F3}|{21:F3}|{22:F3}" -f ($i+1),$ends[$i],$Small[$i],$Neutron[$i],$Space[$i],$Network[$i],$revenue[$i],$grossProfit[$i],$cashOpex[$i],$ebitda[$i],$da[$i],$ebit[$i],$Interest[$i],$tax[$i],$netIncome[$i],$sbc[$i],$capex[$i],$wc[$i],$owner[$i],$nwc[$i],$depAssets[$i],$invested[$i],$cumOwner[$i])
    }
    Write-Output ("TERMINAL|Revenue11={0:F3}|EBIT11={1:F3}|NOPAT11={2:F3}|D&A11={3:F3}|WC11={4:F3}|NetReinvestment11={5:F3}|Capex11={6:F3}|Owner11={7:F3}|TV={8:F3}|ReinvRate={9:P6}|RONIC={10:P6}" -f $rev11,$ebit11,$nopat11,$da11,$wc11,$netReinvestment11,$capex11,$owner11,$terminal,$reinvestmentRate,($g/$reinvestmentRate))
    Write-Output ("VALUE|PVOwner={0:F3}|PVTerminal={1:F3}|Excess={2:F3}|Debt={3:F3}|Unfloored={4:F3}|Equity={5:F3}|PerShare={6:F4}" -f $pvOwner,$pvTerminal,$Excess,$Debt,$unfloored,$equity,$perShare)

    foreach ($rate in @([decimal]0.0818,[decimal]0.0918,[decimal]0.1018)) {
        [decimal]$f = [decimal]1
        [decimal]$pv = [decimal]0
        for ($i = 0; $i -lt 10; $i++) {
            $f = $f * ([decimal]1 + $rate)
            $pv = $pv + ($owner[$i] / $f)
        }
        [decimal]$tvRate = $owner11 / ($rate - $g)
        [decimal]$u = $pv + ($tvRate / $f) + $Excess - $Debt
        [decimal]$q = $u / $shares
        if ($q -lt [decimal]0) { $q = [decimal]0 }
        Write-Output ("RATE|{0:P2}|{1:F4}" -f $rate,$q)
    }

    # Pre-fade sensitivity: hold P7 operating, D&A, capex and working-capital ratios through P8-P10.
    [decimal]$prePv = [decimal]0
    [decimal]$preFactor = [decimal]1
    [decimal]$preOwner10 = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$pm = $EbitdaPct[$i]
        [decimal]$pd = $DaPct[$i]
        [decimal]$pc = $CapexPct[$i]
        [decimal]$pw = $WcPct[$i]
        [decimal]$ptax = $TaxPct[$i]
        if ($i -ge 7) {
            $pm = $EbitdaPct[6]
            $pd = $DaPct[6]
            $pc = $CapexPct[6]
            $pw = $WcPct[6]
            $ptax = $TaxPct[6]
        }
        [decimal]$pEb = $revenue[$i] * $pm
        [decimal]$pDa = $revenue[$i] * $pd
        [decimal]$pEbit = $pEb - $pDa
        [decimal]$pPretax = $pEbit - $Interest[$i]
        [decimal]$pTaxAmount = [decimal]0
        if ($pPretax -gt [decimal]0) { $pTaxAmount = $pPretax * $ptax }
        [decimal]$pNi = $pPretax - $pTaxAmount
        [decimal]$pPrevRev = $ttmRevenue
        if ($i -gt 0) { $pPrevRev = $revenue[$i-1] }
        [decimal]$pWc = ($revenue[$i] - $pPrevRev) * $pw
        [decimal]$pCapex = $revenue[$i] * $pc
        [decimal]$pOwner = $pNi + $pDa - $pCapex - $pWc
        if ($i -eq 9) { $preOwner10 = $pOwner }
        $preFactor = $preFactor * ([decimal]1 + $r)
        $prePv = $prePv + ($pOwner / $preFactor)
    }
    [decimal]$preOwner11 = $preOwner10 * ([decimal]1 + $g)
    [decimal]$preTv = $preOwner11 / ($r - $g)
    [decimal]$preUnfloored = $prePv + ($preTv / $preFactor) + $Excess - $Debt
    [decimal]$prePerShare = $preUnfloored / $shares
    if ($prePerShare -lt [decimal]0) { $prePerShare = [decimal]0 }
    Write-Output ("PREFADE|P7_EBITDA={0:P2}|P7_DA={1:P2}|P7_CAPEX={2:P2}|P7_WC={3:P2}|PerShare={4:F4}" -f $EbitdaPct[6],$DaPct[6],$CapexPct[6],$WcPct[6],$prePerShare)
}

$zero = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
$closeInterest = @([decimal]47,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140,[decimal]140)
$standaloneInterest = $zero
$closeTax = @([decimal]0.10,[decimal]0.10,[decimal]0.12,[decimal]0.15,[decimal]0.17,[decimal]0.19,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21)
$standaloneTax = @([decimal]0,[decimal]0,[decimal]0,[decimal]0.05,[decimal]0.10,[decimal]0.12,[decimal]0.15,[decimal]0.18,[decimal]0.21,[decimal]0.21)
$closeSbc = @([decimal]0.065,[decimal]0.055,[decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.028,[decimal]0.026,[decimal]0.025)
$standaloneSbc = @([decimal]0.075,[decimal]0.070,[decimal]0.060,[decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.028,[decimal]0.025)

New-Scenario -Id "C1" -Name "Full-stack network" `
 -Small @([decimal]240,[decimal]275,[decimal]310,[decimal]345,[decimal]380,[decimal]410,[decimal]435,[decimal]455,[decimal]470,[decimal]480) `
 -Neutron @([decimal]0,[decimal]55,[decimal]112,[decimal]174,[decimal]300,[decimal]427,[decimal]558,[decimal]640,[decimal]715,[decimal]790) `
 -Space @([decimal]910,[decimal]1100,[decimal]1320,[decimal]1540,[decimal]1770,[decimal]1980,[decimal]2170,[decimal]2340,[decimal]2470,[decimal]2580) `
 -Network @([decimal]325,[decimal]1010,[decimal]1070,[decimal]1140,[decimal]1210,[decimal]1280,[decimal]1350,[decimal]1415,[decimal]1475,[decimal]1530) `
 -EbitdaPct @([decimal]0.18,[decimal]0.27,[decimal]0.29,[decimal]0.31,[decimal]0.32,[decimal]0.325,[decimal]0.325,[decimal]0.32,[decimal]0.315,[decimal]0.315) `
 -GrossPct @([decimal]0.38,[decimal]0.44,[decimal]0.45,[decimal]0.46,[decimal]0.47,[decimal]0.47,[decimal]0.47,[decimal]0.465,[decimal]0.46,[decimal]0.455) `
 -DaPct @([decimal]0.10,[decimal]0.12,[decimal]0.115,[decimal]0.11,[decimal]0.105,[decimal]0.10,[decimal]0.095,[decimal]0.09,[decimal]0.085,[decimal]0.08) `
 -CapexPct @([decimal]0.17,[decimal]0.13,[decimal]0.13,[decimal]0.125,[decimal]0.12,[decimal]0.115,[decimal]0.11,[decimal]0.105,[decimal]0.10,[decimal]0) `
 -WcPct @([decimal]0.05,[decimal]0.08,[decimal]0.07,[decimal]0.07,[decimal]0.06,[decimal]0.06,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.05) `
 -TaxPct $closeTax -SbcPct $closeSbc -Interest $closeInterest -Excess $closeResidualExcess -Debt $closeDebt `
 -OpeningNwc ([decimal]93.268) -OpeningDepAssets ([decimal]6970.717) -GoodwillOther ([decimal]2500.856)

New-Scenario -Id "C2" -Name "Network-led prime" `
 -Small @([decimal]240,[decimal]275,[decimal]310,[decimal]340,[decimal]365,[decimal]390,[decimal]410,[decimal]425,[decimal]440,[decimal]450) `
 -Neutron @([decimal]0,[decimal]55,[decimal]56,[decimal]58,[decimal]60,[decimal]61,[decimal]62,[decimal]64,[decimal]65,[decimal]66) `
 -Space @([decimal]910,[decimal]1080,[decimal]1270,[decimal]1440,[decimal]1600,[decimal]1740,[decimal]1870,[decimal]1980,[decimal]2070,[decimal]2140) `
 -Network @([decimal]325,[decimal]1010,[decimal]1060,[decimal]1110,[decimal]1160,[decimal]1210,[decimal]1260,[decimal]1305,[decimal]1350,[decimal]1390) `
 -EbitdaPct @([decimal]0.18,[decimal]0.27,[decimal]0.285,[decimal]0.295,[decimal]0.30,[decimal]0.305,[decimal]0.30,[decimal]0.295,[decimal]0.29,[decimal]0.285) `
 -GrossPct @([decimal]0.38,[decimal]0.44,[decimal]0.45,[decimal]0.455,[decimal]0.46,[decimal]0.46,[decimal]0.455,[decimal]0.45,[decimal]0.445,[decimal]0.44) `
 -DaPct @([decimal]0.10,[decimal]0.12,[decimal]0.115,[decimal]0.11,[decimal]0.105,[decimal]0.10,[decimal]0.095,[decimal]0.09,[decimal]0.085,[decimal]0.08) `
 -CapexPct @([decimal]0.16,[decimal]0.125,[decimal]0.12,[decimal]0.115,[decimal]0.11,[decimal]0.105,[decimal]0.10,[decimal]0.095,[decimal]0.09,[decimal]0) `
 -WcPct @([decimal]0.05,[decimal]0.07,[decimal]0.06,[decimal]0.06,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.04,[decimal]0.04,[decimal]0.04) `
 -TaxPct $closeTax -SbcPct $closeSbc -Interest $closeInterest -Excess $closeResidualExcess -Debt $closeDebt `
 -OpeningNwc ([decimal]93.268) -OpeningDepAssets ([decimal]6970.717) -GoodwillOther ([decimal]2500.856)

New-Scenario -Id "C3" -Name "Acquisition strain" `
 -Small @([decimal]240,[decimal]265,[decimal]285,[decimal]300,[decimal]320,[decimal]340,[decimal]360,[decimal]380,[decimal]400,[decimal]420) `
 -Neutron @([decimal]0,[decimal]0,[decimal]0,[decimal]55,[decimal]56,[decimal]58,[decimal]60,[decimal]61,[decimal]62,[decimal]64) `
 -Space @([decimal]910,[decimal]1050,[decimal]1160,[decimal]1220,[decimal]1280,[decimal]1350,[decimal]1430,[decimal]1515,[decimal]1600,[decimal]1675) `
 -Network @([decimal]325,[decimal]1000,[decimal]1050,[decimal]1025,[decimal]1014,[decimal]1012,[decimal]1020,[decimal]1030,[decimal]1043,[decimal]1065) `
 -EbitdaPct @([decimal]0.15,[decimal]0.20,[decimal]0.18,[decimal]0.16,[decimal]0.18,[decimal]0.20,[decimal]0.21,[decimal]0.22,[decimal]0.22,[decimal]0.22) `
 -GrossPct @([decimal]0.37,[decimal]0.40,[decimal]0.39,[decimal]0.38,[decimal]0.39,[decimal]0.40,[decimal]0.405,[decimal]0.41,[decimal]0.41,[decimal]0.405) `
 -DaPct @([decimal]0.10,[decimal]0.12,[decimal]0.115,[decimal]0.11,[decimal]0.105,[decimal]0.10,[decimal]0.095,[decimal]0.09,[decimal]0.085,[decimal]0.08) `
 -CapexPct @([decimal]0.19,[decimal]0.18,[decimal]0.17,[decimal]0.16,[decimal]0.14,[decimal]0.12,[decimal]0.11,[decimal]0.10,[decimal]0.095,[decimal]0) `
 -WcPct @([decimal]0.06,[decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.05) `
 -TaxPct $closeTax -SbcPct $closeSbc -Interest $closeInterest -Excess $closeResidualExcess -Debt $closeDebt `
 -OpeningNwc ([decimal]93.268) -OpeningDepAssets ([decimal]6970.717) -GoodwillOther ([decimal]2500.856)

New-Scenario -Id "C4" -Name "Independent medium-lift" `
 -Small @([decimal]240,[decimal]275,[decimal]310,[decimal]345,[decimal]380,[decimal]410,[decimal]435,[decimal]455,[decimal]470,[decimal]480) `
 -Neutron @([decimal]0,[decimal]55,[decimal]112,[decimal]174,[decimal]300,[decimal]427,[decimal]558,[decimal]640,[decimal]715,[decimal]780) `
 -Space @([decimal]910,[decimal]1100,[decimal]1320,[decimal]1540,[decimal]1770,[decimal]1980,[decimal]2170,[decimal]2340,[decimal]2470,[decimal]2510) `
 -Network $zero `
 -EbitdaPct @([decimal]-0.10,[decimal]-0.05,[decimal]0.02,[decimal]0.08,[decimal]0.14,[decimal]0.18,[decimal]0.21,[decimal]0.23,[decimal]0.23,[decimal]0.225) `
 -GrossPct @([decimal]0.37,[decimal]0.39,[decimal]0.41,[decimal]0.43,[decimal]0.44,[decimal]0.45,[decimal]0.46,[decimal]0.46,[decimal]0.455,[decimal]0.45) `
 -DaPct @([decimal]0.08,[decimal]0.08,[decimal]0.08,[decimal]0.075,[decimal]0.07,[decimal]0.065,[decimal]0.06,[decimal]0.055,[decimal]0.0525,[decimal]0.05) `
 -CapexPct @([decimal]0.18,[decimal]0.15,[decimal]0.13,[decimal]0.11,[decimal]0.10,[decimal]0.09,[decimal]0.081,[decimal]0.10,[decimal]0.095,[decimal]0) `
 -WcPct @([decimal]0.10,[decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.06,[decimal]0.05,[decimal]0.05,[decimal]0.05) `
 -TaxPct $standaloneTax -SbcPct $standaloneSbc -Interest $standaloneInterest -Excess $standaloneExcess -Debt $standaloneDebt `
 -OpeningNwc ([decimal]65.378) -OpeningDepAssets ([decimal]714.361) -GoodwillOther ([decimal]299.072)

New-Scenario -Id "C5" -Name "Electron-space core" `
 -Small @([decimal]240,[decimal]275,[decimal]305,[decimal]330,[decimal]350,[decimal]370,[decimal]390,[decimal]405,[decimal]420,[decimal]430) `
 -Neutron @([decimal]0,[decimal]0,[decimal]0,[decimal]55,[decimal]56,[decimal]58,[decimal]60,[decimal]61,[decimal]62,[decimal]64) `
 -Space @([decimal]910,[decimal]1080,[decimal]1250,[decimal]1400,[decimal]1500,[decimal]1600,[decimal]1680,[decimal]1750,[decimal]1810,[decimal]1860) `
 -Network $zero `
 -EbitdaPct @([decimal]-0.08,[decimal]-0.03,[decimal]0.03,[decimal]0.09,[decimal]0.13,[decimal]0.16,[decimal]0.18,[decimal]0.19,[decimal]0.19,[decimal]0.18) `
 -GrossPct @([decimal]0.37,[decimal]0.39,[decimal]0.40,[decimal]0.41,[decimal]0.42,[decimal]0.43,[decimal]0.43,[decimal]0.43,[decimal]0.425,[decimal]0.42) `
 -DaPct @([decimal]0.08,[decimal]0.08,[decimal]0.075,[decimal]0.07,[decimal]0.065,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.0475,[decimal]0.045) `
 -CapexPct @([decimal]0.14,[decimal]0.11,[decimal]0.09,[decimal]0.075,[decimal]0.07,[decimal]0.065,[decimal]0.085,[decimal]0.09,[decimal]0.085,[decimal]0) `
 -WcPct @([decimal]0.10,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.06,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.05) `
 -TaxPct $standaloneTax -SbcPct $standaloneSbc -Interest $standaloneInterest -Excess $standaloneExcess -Debt $standaloneDebt `
 -OpeningNwc ([decimal]65.378) -OpeningDepAssets ([decimal]714.361) -GoodwillOther ([decimal]299.072)

# C6 is valued on the restructuring mechanism: pre-event owner funding and zero common recovery at P4.
[decimal[]]$c6Revenue = @([decimal]1475,[decimal]2250,[decimal]2300,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$c6Ebitda = @([decimal]118,[decimal]225,[decimal]138,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$c6Da = @([decimal]147.5,[decimal]270,[decimal]264.5,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$c6Interest = @([decimal]47,[decimal]140,[decimal]140,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$c6Ni = @([decimal]-76.5,[decimal]-185,[decimal]-266.5,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$c6Capex = @([decimal]280.25,[decimal]450,[decimal]414,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$c6Wc = @([decimal]42.351,[decimal]62,[decimal]4,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
[decimal[]]$c6Owner = @()
for ($i = 0; $i -lt 10; $i++) { $c6Owner += ($c6Ni[$i] + $c6Da[$i] - $c6Capex[$i] - $c6Wc[$i]) }
[decimal]$c6Factor = [decimal]1
[decimal]$c6Pv = [decimal]0
for ($i = 0; $i -lt 10; $i++) {
    $c6Factor = $c6Factor * ([decimal]1 + $r)
    $c6Pv = $c6Pv + ($c6Owner[$i] / $c6Factor)
}
[decimal]$c6Unfloored = $c6Pv + $closeResidualExcess - $closeDebt
[decimal]$c6Per = $c6Unfloored / $shares
Write-Output "SCENARIO|C6|Capital impairment"
Write-Output "C6SCHEDULE|P|End|Revenue|EBITDA|D&A|EBIT|Interest|NetIncome|Capex|WCInvestment|OwnerCash|CapitalEvent"
for ($i = 0; $i -lt 10; $i++) {
    [decimal]$c6Ebit = $c6Ebitda[$i] - $c6Da[$i]
    [string]$event = "0"
    if ($i -eq 3) { $event = "1" }
    Write-Output ("C6ROW|{0}|{1}|{2:F3}|{3:F3}|{4:F3}|{5:F3}|{6:F3}|{7:F3}|{8:F3}|{9:F3}|{10:F3}|{11}" -f ($i+1),$ends[$i],$c6Revenue[$i],$c6Ebitda[$i],$c6Da[$i],$c6Ebit,$c6Interest[$i],$c6Ni[$i],$c6Capex[$i],$c6Wc[$i],$c6Owner[$i],$event)
}
Write-Output ("C6VALUE|PVOwner={0:F3}|Excess={1:F3}|Debt={2:F3}|Recovery=0.000|Unfloored={3:F3}|FlooredPerShare=0.0000|UnflooredPerShare={4:F4}" -f $c6Pv,$closeResidualExcess,$closeDebt,$c6Unfloored,$c6Per)

[decimal]$probabilitySum = [decimal]0.34431120 + [decimal]0.24932880 + [decimal]0.230860 + [decimal]0.091665 + [decimal]0.053835 + [decimal]0.030000
Write-Output ("PROBSUM|{0}" -f $probabilitySum)
[decimal]$weightedValue = [decimal]0.34431120 * [decimal]6.7313 + [decimal]0.24932880 * [decimal]3.6770 + [decimal]0.230860 * [decimal]0 + [decimal]0.091665 * [decimal]8.9609 + [decimal]0.053835 * [decimal]7.1254 + [decimal]0.030000 * [decimal]0
Write-Output ("WEIGHTED|{0:F6}" -f $weightedValue)
