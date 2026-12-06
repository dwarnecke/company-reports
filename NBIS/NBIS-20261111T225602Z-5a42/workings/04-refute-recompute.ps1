$ErrorActionPreference = 'Stop'

# NBIS refute-stage independent recomputation and sequential corrections.
# Monetary amounts are USD millions except per-share amounts. Shares are
# individual shares. Percentages and rates are decimals. No model-stage script
# is imported or dot-sourced: all reported inputs are restated below.

$known = [decimal]1.2 + [decimal]3.4
if ($known -ne [decimal]4.6) { throw 'Decimal arithmetic sanity check failed' }

function DArray([object[]]$items) {
    $result = @()
    foreach ($item in $items) { $result += [decimal]$item }
    return ,$result
}

function Pct([decimal]$x) { return $x / [decimal]100 }

function AbsD([decimal]$x) {
    if ($x -lt 0) { return -$x }
    return $x
}

function DF([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) { $factor *= ([decimal]1 + $rate) }
    return $factor
}

function F([decimal]$x, [int]$places = 2) { return $x.ToString('N' + $places) }

# Independently restated TTM inputs: FY2025 + H1 2026 - H1 2025.
$ttmInputs = @(
    [pscustomobject]@{Line='Revenue'; FY=[decimal]529.8; CY=[decimal]981.3; PY=[decimal]156.0}
    [pscustomobject]@{Line='Net income attributable to common'; FY=[decimal]82.5; CY=[decimal]430.8; PY=[decimal]470.9}
    [pscustomobject]@{Line='Net income from continuing operations'; FY=[decimal]9.8; CY=[decimal]430.8; PY=[decimal]398.2}
    [pscustomobject]@{Line='D&A'; FY=[decimal]417.9; CY=[decimal]471.7; PY=[decimal]124.3}
    [pscustomobject]@{Line='Capex'; FY=[decimal]4066.0; CY=[decimal]8130.3; PY=[decimal]1054.5}
    [pscustomobject]@{Line='Working-capital investment'; FY=[decimal]-363.4; CY=[decimal]-4152.6; PY=[decimal]325.6}
    [pscustomobject]@{Line='SBC'; FY=[decimal]83.2; CY=[decimal]137.8; PY=[decimal]32.1}
)
foreach ($x in $ttmInputs) { $x | Add-Member -NotePropertyName TTM -NotePropertyValue ($x.FY + $x.CY - $x.PY) }

# Common constants independently restated from the report and primary sources.
$treasury10y = [decimal]0.0498
$impliedErp = [decimal]0.0441
$r = $treasury10y + $impliedErp
if ($r -ne [decimal]0.0939) { throw "Rate recomputation failed: $r" }
$taxRate = [decimal]0.258
$shares = [decimal]321695845
$excessAssets = [decimal]9162.6
$operatingCurrentAssets = [decimal]2073.5
$operatingFixedAssetsJune = [decimal]16725.4
$operatingLiabilities = [decimal]9075.3
$juneDebt = [decimal]8545.7
$juneWorkingCapital = $operatingCurrentAssets - $operatingLiabilities
$juneInvestedCapital = $operatingCurrentAssets + $operatingFixedAssetsJune - $operatingLiabilities
$L = $juneDebt / $juneInvestedCapital
$stubCapex = ([decimal]22500 - [decimal]8130.3) * [decimal]134 / [decimal]184
$stubDA = [decimal]500
$stubWC = [decimal]-3000
$openingFixedAssets = $operatingFixedAssetsJune + $stubCapex - $stubDA
$openingWorkingCapital = $juneWorkingCapital + $stubWC
$openingInvestedCapital = $openingFixedAssets + $openingWorkingCapital
$exchangedCarrying = ([decimal]504.1 + [decimal]498.4) * [decimal]0.8
$openingDebtGrossNotes = $juneDebt - $exchangedCarrying + [decimal]5750 + [decimal]775
$openingDebtNetProceeds = $juneDebt - $exchangedCarrying + [decimal]5680 + [decimal]775

$periodEnds = @('2027-11-11','2028-11-11','2029-11-11','2030-11-11','2031-11-11',
                '2032-11-11','2033-11-11','2034-11-11','2035-11-11','2036-11-11')

# Reported outcome paths, independently re-entered.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Platform Breakout'; Probability=[decimal]0.25; BorrowShare=$L; TerminalG=[decimal]0.03
        AvgMW=DArray @(350,760,1250,1650,1900,2100,2250,2375,2475,2550)
        AcvPerMW=DArray @(22,22,22,22,21.5,21,20.5,20,19.5,19)
        Platform=DArray @(700,1600,3500,6000,8500,10500,12000,13000,13600,14200)
        Avride=DArray @(50,100,200,400,700,1000,1300,1600,1900,2200)
        TripleTen=DArray @(50,60,70,80,90,100,110,120,130,140)
        Eliminations=DArray @(-50,-60,-70,-80,-90,-100,-110,-120,-145,-150)
        AdjEbitdaPct=DArray @(43,48,52,55,57,58,59,59.5,60,60)
        SbcPct=DArray @(7,6,5,4,3.5,3,2.8,2.6,2.5,2.5)
        DaPct=DArray @(26,25,23,21,20,19,18,17.5,17,17)
        CapexPct=DArray @(190,100,70,45,35,30,27,26.5,26,25.7)
        WcPct=DArray @(-25,-10,-5,0,0.5,0.7,0.8,0.9,1,1)
        InterestPct=DArray @(6,6.25,6.5,6.5,6.5,6.5,6.5,6.5,6.5,6.5)
    }
    [pscustomobject]@{
        ID='O2'; Name='Contracted Scale'; Probability=[decimal]0.40; BorrowShare=$L; TerminalG=[decimal]0.03
        AvgMW=DArray @(340,650,900,1050,1125,1200,1275,1325,1375,1425)
        AcvPerMW=DArray @(22,22,21.5,21,20.5,20,19.5,19,18.5,18)
        Platform=DArray @(400,700,1100,1500,1900,2200,2450,2650,2800,2950)
        Avride=DArray @(20,40,80,150,250,350,450,550,650,750)
        TripleTen=DArray @(50,60,70,80,90,100,110,120,130,140)
        Eliminations=DArray @(-50,-55,-60,-65,-70,-80,-90,-100,-115,-120)
        AdjEbitdaPct=DArray @(41,45,48,50,51,52,52.5,53,53,53)
        SbcPct=DArray @(7,6,5,4.5,4,3.8,3.5,3.3,3.2,3)
        DaPct=DArray @(27,26,25,24,23.5,23,22.5,22,22,22)
        CapexPct=DArray @(205,105,70,50,42,37,34,32,31.5,31)
        WcPct=DArray @(-23,-8,-3,0,0.5,0.7,0.8,0.9,1,1)
        InterestPct=DArray @(6,6.25,6.5,6.5,6.5,6.5,6.5,6.5,6.5,6.5)
    }
    [pscustomobject]@{
        ID='O3'; Name='Buildout Shortfall'; Probability=[decimal]0.17; BorrowShare=[decimal]0.35; TerminalG=[decimal]0.03
        AvgMW=DArray @(250,380,480,520,565,610,655,695,730,760)
        AcvPerMW=DArray @(21.5,21.5,21.5,21,20.5,20,19.5,19,18.5,18)
        Platform=DArray @(200,300,450,600,750,900,1050,1200,1350,1500)
        Avride=DArray @(10,20,40,70,110,160,220,270,330,400)
        TripleTen=DArray @(50,60,70,80,90,100,110,120,130,140)
        Eliminations=DArray @(-40,-45,-50,-55,-60,-70,-80,-90,-95,-100)
        AdjEbitdaPct=DArray @(24,32,38,41,43,44,45,45.5,46,46)
        SbcPct=DArray @(9,8,7,6.5,6,5.5,5,4.8,4.6,4.5)
        DaPct=DArray @(32,30,28,27,26.5,26,25.5,25,25,25)
        CapexPct=DArray @(215,120,85,60,45,38,34,32,31,30)
        WcPct=DArray @(-18,-5,0,3,2,1,0,0,0,0)
        InterestPct=DArray @(6,6.5,7,7.5,8,8,8,8,8,8)
    }
    [pscustomobject]@{
        ID='O4'; Name='Demand Reset'; Probability=[decimal]0.13; BorrowShare=[decimal]0; TerminalG=[decimal]-0.01
        AvgMW=DArray @(340,560,650,650,620,590,570,560,560,555)
        AcvPerMW=DArray @(22,21,19.5,18,17,16.5,16,15.5,15,14.5)
        Platform=DArray @(300,500,750,950,1150,1350,1550,1750,1950,2050)
        Avride=DArray @(20,40,80,130,190,260,340,420,500,550)
        TripleTen=DArray @(50,60,70,80,90,100,110,120,130,140)
        Eliminations=DArray @(-50,-55,-60,-65,-70,-80,-85,-90,-95,-100)
        AdjEbitdaPct=DArray @(30,38,41,40,40,41,42,42.5,43,43)
        SbcPct=DArray @(8,7,6,5.5,5,4.8,4.5,4.3,4.2,4)
        DaPct=DArray @(30,28,27,27,26.5,26,25.5,25,25,25)
        CapexPct=DArray @(115,70,45,30,25,23,22.5,23,24,23.8)
        WcPct=DArray @(-15,-5,2,5,3,1,0,0,0,0)
        InterestPct=DArray @(6,7,8,8.5,9,9,9,9,9,9)
    }
)

$probabilitySum = [decimal]0.05
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Probability sum failed: $probabilitySum" }

# Refute correction R2: latest H1 adjusted-EBITDA losses annualized in P1,
# linearly faded to breakeven by P5; no positive contribution thereafter without
# disclosed unit economics. These are adjusted-EBITDA contributions, so SBC is
# still separately expensed below.
$avrideAdjEbitda = DArray @(-148.4,-111.3,-74.2,-37.1,0,0,0,0,0,0)
$tripleTenAdjEbitda = DArray @(-39.6,-29.7,-19.8,-9.9,0,0,0,0,0,0)

function Get-RatioIndex([int]$periodIndex, [bool]$holdPeriod6Ratios) {
    if ($holdPeriod6Ratios -and $periodIndex -gt 5) { return 5 }
    return $periodIndex
}

function Get-Schedule(
    [pscustomobject]$o,
    [bool]$removeAttachedPlatform,
    [bool]$separateNonCore,
    [decimal]$openingDebt,
    [bool]$holdPeriod6Ratios = $false,
    [bool]$holdPeriod6Growth = $false
) {
    $rows = @()
    $debtOpen = $openingDebt
    $fixedOpen = $openingFixedAssets
    $wcOpen = $openingWorkingCapital
    for ($i = 0; $i -lt 10; $i++) {
        $ri = Get-RatioIndex $i $holdPeriod6Ratios
        $platform = if ($removeAttachedPlatform -and $o.ID -ne 'O1') { [decimal]0 } else { $o.Platform[$i] }
        $infra = $o.AvgMW[$i] * $o.AcvPerMW[$i]
        $revenue = $infra + $platform + $o.Avride[$i] + $o.TripleTen[$i] + $o.Eliminations[$i]
        if ($holdPeriod6Growth -and $i -gt 5) {
            $period6Growth = $rows[5].Revenue / $rows[4].Revenue - [decimal]1
            $revenue = $rows[$i-1].Revenue * ([decimal]1 + $period6Growth)
        }
        if ($separateNonCore) {
            $coreRevenue = $revenue - $o.Avride[$i] - $o.TripleTen[$i]
            $adjEbitda = $coreRevenue * (Pct $o.AdjEbitdaPct[$ri]) + $avrideAdjEbitda[$i] + $tripleTenAdjEbitda[$i]
        } else {
            $adjEbitda = $revenue * (Pct $o.AdjEbitdaPct[$ri])
        }
        $sbc = $revenue * (Pct $o.SbcPct[$ri])
        $da = $revenue * (Pct $o.DaPct[$ri])
        $ebit = $adjEbitda - $sbc - $da
        $interest = $debtOpen * (Pct $o.InterestPct[$ri])
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $capex = $revenue * (Pct $o.CapexPct[$ri])
        $wcInvestment = $revenue * (Pct $o.WcPct[$ri])
        $netInvestment = $capex - $da + $wcInvestment
        $netBorrowing = $o.BorrowShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
        $fixedClose = $fixedOpen + $capex - $da
        $wcClose = $wcOpen + $wcInvestment
        $investedCapital = $fixedClose + $wcClose
        $debtClose = $debtOpen + $netBorrowing
        $nopat = if ($ebit -gt 0) { $ebit * ([decimal]1 - $taxRate) } else { $ebit }
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; Revenue=$revenue; Infra=$infra; Platform=$platform
            Avride=$o.Avride[$i]; TripleTen=$o.TripleTen[$i]; AdjEbitda=$adjEbitda; SBC=$sbc; DA=$da
            EBIT=$ebit; DebtOpen=$debtOpen; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            Capex=$capex; WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; FixedAssets=$fixedClose; OperatingWC=$wcClose; InvestedCapital=$investedCapital
            DebtClose=$debtClose; OperatingEquity=($investedCapital-$debtClose); NOPAT=$nopat; RatioIndex=$ri
        }
        $bridge = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
        if ((AbsD ($bridge - $ownerCash)) -gt [decimal]0.000001) { throw "$($o.ID) bridge failure P$($i+1)" }
        if ((AbsD ($investedCapital - $fixedClose - $wcClose)) -gt [decimal]0.000001) { throw "$($o.ID) IC failure P$($i+1)" }
        if ((AbsD (($debtClose + ($investedCapital-$debtClose)) - $investedCapital)) -gt [decimal]0.000001) { throw "$($o.ID) balance failure P$($i+1)" }
        $debtOpen = $debtClose
        $fixedOpen = $fixedClose
        $wcOpen = $wcClose
    }
    return ,$rows
}

function Get-Terminal(
    [pscustomobject]$o,
    [object[]]$rows,
    [bool]$removeAttachedPlatform,
    [bool]$separateNonCore,
    [bool]$holdPeriod6Ratios = $false
) {
    $last = $rows[9]
    $ri = if ($holdPeriod6Ratios) { 5 } else { 9 }
    $revenue = $last.Revenue * ([decimal]1 + $o.TerminalG)
    $avrideTerminal = $o.Avride[9] * ([decimal]1 + $o.TerminalG)
    $tripleTenTerminal = $o.TripleTen[9] * ([decimal]1 + $o.TerminalG)
    if ($separateNonCore) {
        $coreRevenue = $revenue - $avrideTerminal - $tripleTenTerminal
        $adjEbitda = $coreRevenue * (Pct $o.AdjEbitdaPct[$ri])
    } else {
        $adjEbitda = $revenue * (Pct $o.AdjEbitdaPct[$ri])
    }
    $sbc = $revenue * (Pct $o.SbcPct[$ri])
    $da = $revenue * (Pct $o.DaPct[$ri])
    $ebit = $adjEbitda - $sbc - $da
    $interest = $last.DebtClose * (Pct $o.InterestPct[$ri])
    $pretax = $ebit - $interest
    $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
    $netIncome = $pretax - $tax
    $capex = $revenue * (Pct $o.CapexPct[$ri])
    $wcInvestment = $revenue * (Pct $o.WcPct[$ri])
    $netInvestment = $capex - $da + $wcInvestment
    $netBorrowing = $o.BorrowShare * $netInvestment
    $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
    $nopat = if ($ebit -gt 0) { $ebit * ([decimal]1-$taxRate) } else { $ebit }
    $reinvestmentRate = if ($nopat -ne 0) { $netInvestment / $nopat } else { $null }
    $impliedRonic = if ($null -ne $reinvestmentRate -and $reinvestmentRate -ne 0) { $o.TerminalG / $reinvestmentRate } else { $null }
    # Correct book RONIC is P10-to-terminal, not P9-to-P10.
    $bookRonic = if ($netInvestment -ne 0) { ($nopat - $last.NOPAT) / $netInvestment } else { $null }
    return [pscustomobject]@{
        Revenue=$revenue; AdjEbitda=$adjEbitda; SBC=$sbc; DA=$da; EBIT=$ebit; Interest=$interest
        Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; Capex=$capex; WCInvestment=$wcInvestment
        NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; NOPAT=$nopat
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic; BookRONIC=$bookRonic
    }
}

function Get-Value(
    [pscustomobject]$o,
    [bool]$removeAttachedPlatform,
    [bool]$separateNonCore,
    [decimal]$openingDebt,
    [bool]$holdPeriod6Ratios = $false,
    [decimal]$discountRate = $r,
    [bool]$holdPeriod6Growth = $false
) {
    $rows = Get-Schedule $o $removeAttachedPlatform $separateNonCore $openingDebt $holdPeriod6Ratios $holdPeriod6Growth
    $terminal = Get-Terminal $o $rows $removeAttachedPlatform $separateNonCore $holdPeriod6Ratios
    $pvFlows = [decimal]0
    foreach ($row in $rows) { $pvFlows += $row.OwnerCash / (DF $discountRate $row.Period) }
    $terminalValue = $terminal.OwnerCash / ($discountRate - $o.TerminalG)
    $pvTerminal = $terminalValue / (DF $discountRate 10)
    $unflooredEquity = $pvFlows + $pvTerminal + $excessAssets
    $unflooredPerShare = $unflooredEquity * [decimal]1000000 / $shares
    $perShare = if ($unflooredPerShare -gt 0) { $unflooredPerShare } else { [decimal]0 }
    return [pscustomobject]@{
        Rows=$rows; Terminal=$terminal; PVFlows=$pvFlows; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

# Independent reproduction and sequential finding states.
$states = @{}
foreach ($o in $outcomes) {
    $s0 = Get-Value $o $false $false $openingDebtGrossNotes $false
    $s1 = Get-Value $o $true  $false $openingDebtGrossNotes $false
    $s2 = Get-Value $o $true  $true  $openingDebtGrossNotes $false
    $debtCheck = Get-Value $o $false $false $openingDebtNetProceeds $false
    $reportedPreFade = $null
    # Reproduce the model's incomplete terminal-only P6-ratio sensitivity.
    $baseRows = $s0.Rows
    $ri = 5
    $last = $baseRows[9]
    $termRevenue = $last.Revenue * ([decimal]1+$o.TerminalG)
    $termAdjEbitda = $termRevenue*(Pct $o.AdjEbitdaPct[$ri])
    $termSbc = $termRevenue*(Pct $o.SbcPct[$ri])
    $termDa = $termRevenue*(Pct $o.DaPct[$ri])
    $termEbit = $termAdjEbitda-$termSbc-$termDa
    $termInterest = $last.DebtClose*(Pct $o.InterestPct[$ri])
    $termPretax = $termEbit-$termInterest
    $termTax = if($termPretax -gt 0){$termPretax*$taxRate}else{[decimal]0}
    $termNI = $termPretax-$termTax
    $termCapex = $termRevenue*(Pct $o.CapexPct[$ri])
    $termWC = $termRevenue*(Pct $o.WcPct[$ri])
    $termNetInv = $termCapex-$termDa+$termWC
    $termNB = $o.BorrowShare*$termNetInv
    $termOCF = $termNI+$termDa-$termCapex-$termWC+$termNB
    $reportedPreFadeEquity = $s0.PVFlows + ($termOCF/($r-$o.TerminalG))/(DF $r 10) + $excessAssets
    $reportedPreFadeUnfloored = $reportedPreFadeEquity*[decimal]1000000/$shares
    $reportedPreFade = if($reportedPreFadeUnfloored -gt 0){$reportedPreFadeUnfloored}else{[decimal]0}
    $properPreFadeOriginal = Get-Value $o $false $false $openingDebtGrossNotes $true
    $properPreFadeCorrected = Get-Value $o $true $true $openingDebtGrossNotes $true
    $fullPreFadeCorrected = Get-Value $o $true $true $openingDebtGrossNotes $true $r $true
    $correctedLowRate = Get-Value $o $true $true $openingDebtGrossNotes $false ($r-[decimal]0.01)
    $correctedHighRate = Get-Value $o $true $true $openingDebtGrossNotes $false ($r+[decimal]0.01)
    $zeroO = $o.PSObject.Copy()
    $zeroO.BorrowShare = [decimal]0
    $correctedZeroBorrow = Get-Value $zeroO $true $true $openingDebtGrossNotes $false
    $states[$o.ID] = [pscustomobject]@{
        Original=$s0; PlatformCorrected=$s1; Final=$s2; NetDebtCheck=$debtCheck
        ReportedPreFade=$reportedPreFade; ReportedPreFadeUnfloored=$reportedPreFadeUnfloored
        ProperPreFadeOriginal=$properPreFadeOriginal; ProperPreFadeCorrected=$properPreFadeCorrected
        FullPreFadeCorrected=$fullPreFadeCorrected
        CorrectedLowRate=$correctedLowRate; CorrectedHighRate=$correctedHighRate
        CorrectedZeroBorrow=$correctedZeroBorrow
    }
}

# O5 is independently recomputed from the stated event cash flows.
$o5Pv = [decimal]-1000/(DF $r 1) + [decimal]-750/(DF $r 2)
$o5Unfloored = $o5Pv*[decimal]1000000/$shares
$o5Reported = [decimal]0

function Weighted([string]$stateName) {
    $w=[decimal]0
    foreach($o in $outcomes){ $w += $o.Probability*$states[$o.ID].$stateName.PerShare }
    return $w + [decimal]0.05*$o5Reported
}

$weightedOriginal = Weighted 'Original'
$weightedPlatform = Weighted 'PlatformCorrected'
$weightedFinal = Weighted 'Final'
$weightedDebtCheck = [decimal]0
foreach($o in $outcomes){ $weightedDebtCheck += $o.Probability*$states[$o.ID].NetDebtCheck.PerShare }
$nolDeferredTaxAsset = [decimal]206.0
$nolUpperBoundPerShare = $nolDeferredTaxAsset*[decimal]1000000/$shares
$nolUpperBoundWeighted = [decimal]0.95*$nolUpperBoundPerShare

Write-Output 'DECIMAL AND BASELINE CHECKS'
Write-Output ("1.2 + 3.4 = {0}" -f (F $known 1))
Write-Output ("r = {0} + {1} = {2}" -f (F $treasury10y 4),(F $impliedErp 4),(F $r 4))
Write-Output ("Probability sum including O5 = {0}" -f (F $probabilitySum 9))
foreach($x in $ttmInputs){ Write-Output ("TTM {0}: {1} + {2} - {3} = {4}" -f $x.Line,(F $x.FY 1),(F $x.CY 1),(F $x.PY 1),(F $x.TTM 1)) }
Write-Output ("June invested capital = {0}; L = {1}" -f (F $juneInvestedCapital 1),(F $L 9))
Write-Output ("Opening invested capital = {0}; opening debt gross-note convention = {1}; net-proceeds check = {2}" -f (F $openingInvestedCapital 1),(F $openingDebtGrossNotes 1),(F $openingDebtNetProceeds 1))
Write-Output ''
Write-Output 'REPRODUCTION AND SEQUENTIAL CORRECTIONS'
Write-Output ('{0,-4} {1,12} {2,12} {3,12} {4,12} {5,12} {6,12}' -f 'ID','Original','After R1','After R2','R1 effect','R2 effect','Final unfloor')
foreach($o in $outcomes){
    $s=$states[$o.ID]
    Write-Output ('{0,-4} {1,12:N2} {2,12:N2} {3,12:N2} {4,12:N2} {5,12:N2} {6,12:N2}' -f $o.ID,$s.Original.PerShare,$s.PlatformCorrected.PerShare,$s.Final.PerShare,($s.PlatformCorrected.PerShare-$s.Original.PerShare),($s.Final.PerShare-$s.PlatformCorrected.PerShare),$s.Final.UnflooredPerShare)
}
Write-Output ('O5  reported={0:N2}; independently recomputed unfloored={1:N2}' -f $o5Reported,$o5Unfloored)
Write-Output ("Weighted original={0}; after R1={1}; final={2}; R1 effect={3}; R2 effect={4}" -f (F $weightedOriginal 2),(F $weightedPlatform 2),(F $weightedFinal 2),(F ($weightedPlatform-$weightedOriginal) 2),(F ($weightedFinal-$weightedPlatform) 2))
Write-Output ''
Write-Output 'UNFLOORED SEQUENTIAL EFFECTS'
foreach($o in $outcomes){
    $s=$states[$o.ID]
    Write-Output ("{0}: R1={1}; R2={2}" -f $o.ID,(F ($s.PlatformCorrected.UnflooredPerShare-$s.Original.UnflooredPerShare) 2),(F ($s.Final.UnflooredPerShare-$s.PlatformCorrected.UnflooredPerShare) 2))
}
Write-Output ''
Write-Output 'DEBT NET-PROCEEDS CHECK (not applied)'
foreach($o in $outcomes){
    $s=$states[$o.ID]
    Write-Output ("{0}: reported effect={1}; unfloored effect={2}" -f $o.ID,(F ($s.NetDebtCheck.PerShare-$s.Original.PerShare) 2),(F ($s.NetDebtCheck.UnflooredPerShare-$s.Original.UnflooredPerShare) 2))
}
Write-Output ("Weighted debt-check effect={0}" -f (F ($weightedDebtCheck-$weightedOriginal) 2))
Write-Output ("NOL gross-DTA undiscounted upper bound per operating outcome={0}; weighted upper bound={1}" -f (F $nolUpperBoundPerShare 2),(F $nolUpperBoundWeighted 2))
Write-Output ''
Write-Output 'PRE-FADE SENSITIVITY CHECK'
Write-Output ('{0,-4} {1,18} {2,22} {3,22} {4,25}' -f 'ID','Reported terminal-only','P7-P10 P6 ratios','Corrected P7-P10 P6','Corrected growth+ratios P6')
foreach($o in $outcomes){
    $s=$states[$o.ID]
    Write-Output ('{0,-4} {1,18:N2} {2,22:N2} {3,22:N2} {4,25:N2}' -f $o.ID,$s.ReportedPreFadeUnfloored,$s.ProperPreFadeOriginal.UnflooredPerShare,$s.ProperPreFadeCorrected.UnflooredPerShare,$s.FullPreFadeCorrected.UnflooredPerShare)
}
Write-Output ''
Write-Output 'TERMINAL RETURN CHECK ON CORRECTED PATH'
foreach($o in $outcomes){
    $ot=$states[$o.ID].Original.Terminal
    $t=$states[$o.ID].Final.Terminal
    Write-Output ("{0}: original P10-to-terminal book RONIC={1}%; corrected-path reinvestment={2}%; g/reinvestment={3}%; corrected-path P10-to-terminal book RONIC={4}%; r={5}%" -f $o.ID,(F ([decimal]100*$ot.BookRONIC) 2),(F ([decimal]100*$t.ReinvestmentRate) 2),(F ([decimal]100*$t.ImpliedRONIC) 2),(F ([decimal]100*$t.BookRONIC) 2),(F ([decimal]100*$r) 2))
}
Write-Output ''
Write-Output 'CORRECTED PERIOD-1 AND TERMINAL SUMMARY'
foreach($o in $outcomes){
    $v=$states[$o.ID].Final
    $p1=$v.Rows[0]
    $t=$v.Terminal
    Write-Output ("{0}: P1 revenue={1}, adjEBITDA={2}, margin={3}%, D&A={4}, NI={5}, capex={6}, WCinv={7}, netborrow={8}, ownercash={9}; Terminal revenue={10}, ownercash={11}; PV explicit={12}, PV terminal={13}, value={14}, unfloored={15}" -f $o.ID,(F $p1.Revenue 1),(F $p1.AdjEbitda 1),(F ([decimal]100*$p1.AdjEbitda/$p1.Revenue) 2),(F $p1.DA 1),(F $p1.NetIncome 1),(F $p1.Capex 1),(F $p1.WCInvestment 1),(F $p1.NetBorrowing 1),(F $p1.OwnerCash 1),(F $t.Revenue 1),(F $t.OwnerCash 1),(F $v.PVFlows 1),(F $v.PVTerminal 1),(F $v.PerShare 2),(F $v.UnflooredPerShare 2))
}
Write-Output ''
Write-Output 'CORRECTED RATE AND ZERO-BORROWING SENSITIVITIES'
foreach($o in $outcomes){
    $s=$states[$o.ID]
    Write-Output ("{0}: r-100={1} (unfloored {2}); base={3}; r+100={4} (unfloored {5}); zero-net-borrowing={6} (unfloored {7})" -f $o.ID,(F $s.CorrectedLowRate.PerShare 2),(F $s.CorrectedLowRate.UnflooredPerShare 2),(F $s.Final.PerShare 2),(F $s.CorrectedHighRate.PerShare 2),(F $s.CorrectedHighRate.UnflooredPerShare 2),(F $s.CorrectedZeroBorrow.PerShare 2),(F $s.CorrectedZeroBorrow.UnflooredPerShare 2))
}
