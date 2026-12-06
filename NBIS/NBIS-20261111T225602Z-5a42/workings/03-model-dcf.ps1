$ErrorActionPreference = 'Stop'

# Nebius Group N.V. (NBIS) model-stage DCF.
# Monetary amounts are USD millions unless explicitly labelled. Share counts are
# individual shares. Percentages are represented as decimals. The script uses
# decimal arithmetic throughout; no [math]::Pow is used for discount factors.

$known = [decimal]1.2 + [decimal]3.4
if ($known -ne [decimal]4.6) { throw 'Decimal arithmetic sanity check failed' }

function DArray([object[]]$items) {
    $result = @()
    foreach ($item in $items) { $result += [decimal]$item }
    return ,$result
}

function Pct([decimal]$x) { return $x / [decimal]100 }

function Abs-Decimal([decimal]$x) {
    if ($x -lt 0) { return -$x }
    return $x
}

function F([decimal]$x, [int]$places = 1) {
    return $x.ToString('N' + $places)
}

function Discount-Factor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($i = 1; $i -le $period; $i++) { $factor *= ([decimal]1 + $rate) }
    return $factor
}

# ---------------------------------------------------------------------------
# Common valuation constants
# ---------------------------------------------------------------------------
$valuationDate = '2026-11-11'
$periodEnds = @('2027-11-11','2028-11-11','2029-11-11','2030-11-11','2031-11-11',
                '2032-11-11','2033-11-11','2034-11-11','2035-11-11','2036-11-11')
$treasury10y = [decimal]0.0498       # Treasury, 2026-11-10
$impliedErp = [decimal]0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10y + $impliedErp
if ($r -ne [decimal]0.0939) { throw "Unexpected hurdle rate: $r" }
$statutoryTax = [decimal]0.258

# Full-award valuation-date point count from the weigh-stage post-exchange
# update. New convertible-note shares are excluded because the notes are debt.
$shares = [decimal]321695845
$excessCash = [decimal]7542.1
$separateInvestments = [decimal]1620.5
$excessAssets = $excessCash + $separateInvestments

# June 30, 2026 operating balance sheet. Restricted cash remains in operating
# current assets because it is unavailable to owners and supports the build.
$operatingCurrentAssets = [decimal](500.0 + 288.6 + 121.5 + 89.6 + 1073.8)
$operatingFixedAndOtherAssets = [decimal](13045.2 + 83.9 + 605.6 + 1855.1 + 11.4 + 1124.2)
$operatingLiabilities = [decimal](1301.0 + 59.0 + 979.4 + 1510.4 + 4995.8 + 229.7)
$juneOperatingWorkingCapital = $operatingCurrentAssets - $operatingLiabilities
$juneInvestedCapital = $operatingCurrentAssets + $operatingFixedAndOtherAssets - $operatingLiabilities
$juneDebt = [decimal]8545.7
$L = $juneDebt / $juneInvestedCapital

# June 30 to valuation-date roll-forward. Capex is the H2 guide-midpoint
# residual, prorated for 134/184 days. D&A and working capital are judgments
# informed by Q2 run rate and the >$9bn 2026 customer-prepayment target.
$stubCapex = ([decimal]22500 - [decimal]8130.3) * [decimal]134 / [decimal]184
$stubDa = [decimal]500.0
$stubWcInvestment = [decimal]-3000.0
$openingFixedAssets = $operatingFixedAndOtherAssets + $stubCapex - $stubDa
$openingOperatingWorkingCapital = $juneOperatingWorkingCapital + $stubWcInvestment
$openingInvestedCapital = $openingFixedAssets + $openingOperatingWorkingCapital

# Estimated valuation-date debt carrying reference: June carrying debt, less
# 80% of the carrying amounts of the two exchanged series, plus the $5.75bn new
# notes and $775m secured facility. Citi is excluded because no draw is known.
$exchangedCarrying = ([decimal]504.1 + [decimal]498.4) * [decimal]0.8
$openingDebt = $juneDebt - $exchangedCarrying + [decimal]5750 + [decimal]775

# ---------------------------------------------------------------------------
# Outcome assumptions. Revenue = monetized MW * ACV/MW + platform/software +
# Avride + TripleTen + eliminations. Margin arrays are percentages.
# ---------------------------------------------------------------------------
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
    },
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
    },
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
    },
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
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum" }

function Get-Schedule([pscustomobject]$o, [decimal]$borrowShare) {
    $rows = @()
    $debtOpen = $openingDebt
    $fixedOpen = $openingFixedAssets
    $wcOpen = $openingOperatingWorkingCapital
    for ($i = 0; $i -lt 10; $i++) {
        $infra = $o.AvgMW[$i] * $o.AcvPerMW[$i]
        $revenue = $infra + $o.Platform[$i] + $o.Avride[$i] + $o.TripleTen[$i] + $o.Eliminations[$i]
        $adjEbitda = $revenue * (Pct $o.AdjEbitdaPct[$i])
        $sbc = $revenue * (Pct $o.SbcPct[$i])
        $ebitdaAfterSbc = $adjEbitda - $sbc
        $da = $revenue * (Pct $o.DaPct[$i])
        $ebit = $ebitdaAfterSbc - $da
        $interest = $debtOpen * (Pct $o.InterestPct[$i])
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * $statutoryTax } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $capex = $revenue * (Pct $o.CapexPct[$i])
        $wcInvestment = $revenue * (Pct $o.WcPct[$i])
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $borrowShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $fixedClose = $fixedOpen + $capex - $da + $otherReinvestment
        $wcClose = $wcOpen + $wcInvestment
        $investedCapital = $fixedClose + $wcClose
        $debtClose = $debtOpen + $netBorrowing
        $operatingEquity = $investedCapital - $debtClose
        $nopat = if ($ebit -gt 0) { $ebit * ([decimal]1 - $statutoryTax) } else { $ebit }
        $discountFactor = Discount-Factor $r ($i + 1)
        $pvOwnerCash = $ownerCash / $discountFactor
        $growth = if ($i -eq 0) { $null } else { $revenue / $rows[$i-1].Revenue - [decimal]1 }
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]; AvgMW=$o.AvgMW[$i]; AcvPerMW=$o.AcvPerMW[$i]
            InfraRevenue=$infra; PlatformRevenue=$o.Platform[$i]; AvrideRevenue=$o.Avride[$i]
            TripleTenRevenue=$o.TripleTen[$i]; Eliminations=$o.Eliminations[$i]; Revenue=$revenue; Growth=$growth
            AdjEbitda=$adjEbitda; AdjEbitdaPct=$o.AdjEbitdaPct[$i]; SBC=$sbc; SbcPct=$o.SbcPct[$i]
            EbitdaAfterSbc=$ebitdaAfterSbc; DA=$da; DaPct=$o.DaPct[$i]; EBIT=$ebit
            DebtOpen=$debtOpen; InterestRate=$o.InterestPct[$i]; Interest=$interest; Pretax=$pretax
            Tax=$tax; NetIncome=$netIncome; Capex=$capex; CapexPct=$o.CapexPct[$i]
            WCInvestment=$wcInvestment; WcPct=$o.WcPct[$i]; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            FixedAssets=$fixedClose; OperatingWC=$wcClose; InvestedCapital=$investedCapital
            DebtClose=$debtClose; OperatingEquity=$operatingEquity; NOPAT=$nopat
            DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash
        }
        $fixedOpen = $fixedClose
        $wcOpen = $wcClose
        $debtOpen = $debtClose
    }
    return ,$rows
}

function Get-Terminal([pscustomobject]$o, [object[]]$rows, [decimal]$borrowShare, [int]$ratioIndex = 9) {
    $last = $rows[9]
    $growth = $o.TerminalG
    $revenue = $last.Revenue * ([decimal]1 + $growth)
    $adjEbitda = $revenue * (Pct $o.AdjEbitdaPct[$ratioIndex])
    $sbc = $revenue * (Pct $o.SbcPct[$ratioIndex])
    $da = $revenue * (Pct $o.DaPct[$ratioIndex])
    $ebit = $adjEbitda - $sbc - $da
    $interest = $last.DebtClose * (Pct $o.InterestPct[$ratioIndex])
    $pretax = $ebit - $interest
    $tax = if ($pretax -gt 0) { $pretax * $statutoryTax } else { [decimal]0 }
    $netIncome = $pretax - $tax
    $capex = $revenue * (Pct $o.CapexPct[$ratioIndex])
    $wcInvestment = $revenue * (Pct $o.WcPct[$ratioIndex])
    $netInvestment = $capex - $da + $wcInvestment
    $netBorrowing = $borrowShare * $netInvestment
    $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
    $nopat = if ($ebit -gt 0) { $ebit * ([decimal]1 - $statutoryTax) } else { $ebit }
    $reinvestmentRate = if ($nopat -ne 0) { $netInvestment / $nopat } else { $null }
    $impliedRonic = if ($reinvestmentRate -ne 0 -and $null -ne $reinvestmentRate) { $growth / $reinvestmentRate } else { $null }
    $bookRonic = if (($last.InvestedCapital - $rows[8].InvestedCapital) -ne 0) {
        ($last.NOPAT - $rows[8].NOPAT) / ($last.InvestedCapital - $rows[8].InvestedCapital)
    } else { $null }
    return [pscustomobject]@{
        Revenue=$revenue; AdjEbitda=$adjEbitda; SBC=$sbc; DA=$da; EBIT=$ebit; Interest=$interest
        Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; Capex=$capex; WCInvestment=$wcInvestment
        NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; NOPAT=$nopat
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic; BookRONIC=$bookRonic
        RatioIndex=$ratioIndex
    }
}

function Get-Value([pscustomobject]$o, [object[]]$rows, [decimal]$borrowShare, [decimal]$discountRate, [int]$terminalRatioIndex = 9) {
    $pvFlows = [decimal]0
    foreach ($row in $rows) {
        $pvFlows += $row.OwnerCash / (Discount-Factor $discountRate $row.Period)
    }
    $terminal = Get-Terminal $o $rows $borrowShare $terminalRatioIndex
    $terminalValue = $terminal.OwnerCash / ($discountRate - $o.TerminalG)
    $pvTerminal = $terminalValue / (Discount-Factor $discountRate 10)
    $unflooredEquity = $pvFlows + $pvTerminal + $excessAssets
    $unflooredPerShare = $unflooredEquity * [decimal]1000000 / $shares
    $flooredPerShare = if ($unflooredPerShare -gt 0) { $unflooredPerShare } else { [decimal]0 }
    return [pscustomobject]@{
        PVFlows=$pvFlows; Terminal=$terminal; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredPerShare; PerShare=$flooredPerShare
    }
}

$models = @{}
foreach ($o in $outcomes) {
    $baseRows = Get-Schedule $o $o.BorrowShare
    $zeroRows = Get-Schedule $o ([decimal]0)
    $baseValue = Get-Value $o $baseRows $o.BorrowShare $r
    $zeroValue = Get-Value $o $zeroRows ([decimal]0) $r
    $lowRateValue = Get-Value $o $baseRows $o.BorrowShare ($r - [decimal]0.01)
    $highRateValue = Get-Value $o $baseRows $o.BorrowShare ($r + [decimal]0.01)
    $preFadeValue = Get-Value $o $baseRows $o.BorrowShare $r 5
    $models[$o.ID] = [pscustomobject]@{
        Outcome=$o; Rows=$baseRows; Value=$baseValue; ZeroRows=$zeroRows; ZeroValue=$zeroValue
        LowRateValue=$lowRateValue; HighRateValue=$highRateValue; PreFadeValue=$preFadeValue
    }

    # Internal schedule checks: balance sheet, owner-cash bridge, zero-borrowing
    # alternative, terminal fade and no excess return without a structural moat.
    foreach ($row in $baseRows) {
        if ((Abs-Decimal ($row.InvestedCapital - $row.FixedAssets - $row.OperatingWC)) -gt [decimal]0.000001) {
            throw "$($o.ID) invested-capital roll-forward failed in period $($row.Period)"
        }
        $recomputedOwnerCash = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        if ((Abs-Decimal ($row.OwnerCash - $recomputedOwnerCash)) -gt [decimal]0.000001) {
            throw "$($o.ID) owner-cash bridge failed in period $($row.Period)"
        }
    }
    foreach ($row in $zeroRows) {
        if ($row.NetBorrowing -ne 0) { throw "$($o.ID) zero-borrowing alternative failed" }
    }
    $lastGrowth = $baseRows[9].Growth
    if ((Abs-Decimal ($lastGrowth - $o.TerminalG)) -gt [decimal]0.02) {
        throw "$($o.ID) period-10 growth is not within two percentage points of terminal growth"
    }
    if ($null -ne $baseValue.Terminal.ImpliedRONIC -and $baseValue.Terminal.ImpliedRONIC -gt $r) {
        throw "$($o.ID) terminal RONIC exceeds r without a structural moat"
    }
}

# O5 mechanism valuation: no distributions; owner injections of $1.0bn and
# $0.75bn at the first two period ends; restructuring at period 3 with zero
# common recovery. Excess assets are consumed by construction and creditor
# claims and therefore are not added again.
$o5Flows = DArray @(-1000,-750,0,0,0,0,0,0,0,0)
$o5Pv = [decimal]0
for ($i=0; $i -lt 10; $i++) { $o5Pv += $o5Flows[$i] / (Discount-Factor $r ($i+1)) }
$o5UnflooredPerShare = $o5Pv * [decimal]1000000 / $shares
$o5PerShare = [decimal]0
$o5ZeroBorrowPv = [decimal](-2500) / (Discount-Factor $r 1) + [decimal](-1500) / (Discount-Factor $r 2)
$o5ZeroBorrowPerShare = [decimal]0

$weightedValue = [decimal]0
foreach ($o in $outcomes) { $weightedValue += $o.Probability * $models[$o.ID].Value.PerShare }
$weightedValue += [decimal]0.05 * $o5PerShare

# ---------------------------------------------------------------------------
# Reproducible output
# ---------------------------------------------------------------------------
Write-Output 'DECIMAL SANITY CHECK'
Write-Output ("1.2 + 3.4 = {0}" -f (F $known 1))
Write-Output ''
Write-Output 'COMMON CONSTANTS'
Write-Output ("Treasury 10Y decimal                  {0}" -f (F $treasury10y 6))
Write-Output ("Implied ERP decimal                   {0}" -f (F $impliedErp 6))
Write-Output ("Equity hurdle r                       {0}" -f (F $r 6))
Write-Output ("Diluted shares                        {0}" -f (F $shares 0))
Write-Output ("Excess cash                           {0}" -f (F $excessCash 1))
Write-Output ("Separate investments                  {0}" -f (F $separateInvestments 1))
Write-Output ("Total excess assets                   {0}" -f (F $excessAssets 1))
Write-Output ("June operating current assets         {0}" -f (F $operatingCurrentAssets 1))
Write-Output ("June fixed and other operating assets {0}" -f (F $operatingFixedAndOtherAssets 1))
Write-Output ("June operating liabilities            {0}" -f (F $operatingLiabilities 1))
Write-Output ("June operating working capital        {0}" -f (F $juneOperatingWorkingCapital 1))
Write-Output ("June invested capital                  {0}" -f (F $juneInvestedCapital 1))
Write-Output ("June debt                              {0}" -f (F $juneDebt 1))
Write-Output ("L = debt / invested capital            {0}" -f (F $L 9))
Write-Output ("Stub capex                             {0}" -f (F $stubCapex 1))
Write-Output ("Stub D&A                               {0}" -f (F $stubDa 1))
Write-Output ("Stub WC investment                     {0}" -f (F $stubWcInvestment 1))
Write-Output ("Valuation-date opening invested capital {0}" -f (F $openingInvestedCapital 1))
Write-Output ("Valuation-date opening debt            {0}" -f (F $openingDebt 1))

foreach ($o in $outcomes) {
    $m = $models[$o.ID]
    Write-Output ''
    Write-Output ("{0} {1}" -f $o.ID, $o.Name)
    Write-Output ("Borrowing share={0}% Terminal g={1}%" -f (F ([decimal]100*$o.BorrowShare) 3), (F ([decimal]100*$o.TerminalG) 2))
    Write-Output 'SEGMENT AND DRIVER SCHEDULE (USDm except MW and $m/MW)'
    Write-Output ('{0,-11} {1,7} {2,8} {3,11} {4,10} {5,9} {6,10} {7,10} {8,11} {9,8}' -f 'End','Avg MW','ACV/MW','Infra rev','Platform','Avride','TripleTen','Elims','Revenue','Growth')
    foreach ($row in $m.Rows) {
        $growthText = if ($null -eq $row.Growth) { 'n/a' } else { (F ([decimal]100*$row.Growth) 1) + '%' }
        Write-Output ('{0,-11} {1,7:N0} {2,8:N2} {3,11:N1} {4,10:N1} {5,9:N1} {6,10:N1} {7,10:N1} {8,11:N1} {9,8}' -f $row.EndDate,$row.AvgMW,$row.AcvPerMW,$row.InfraRevenue,$row.PlatformRevenue,$row.AvrideRevenue,$row.TripleTenRevenue,$row.Eliminations,$row.Revenue,$growthText)
    }
    Write-Output 'INCOME AND OWNER-CASH SCHEDULE (USDm)'
    Write-Output ('{0,-11} {1,10} {2,9} {3,8} {4,9} {5,9} {6,9} {7,9} {8,9} {9,9} {10,9} {11,9} {12,9} {13,10}' -f 'End','Revenue','AdjEBITDA','SBC','D&A','EBIT','Interest','Pretax','Tax','Net inc','Capex','WC inv','Net debt','Owner cash')
    foreach ($row in $m.Rows) {
        Write-Output ('{0,-11} {1,10:N1} {2,9:N1} {3,8:N1} {4,9:N1} {5,9:N1} {6,9:N1} {7,9:N1} {8,9:N1} {9,9:N1} {10,9:N1} {11,9:N1} {12,9:N1} {13,10:N1}' -f $row.EndDate,$row.Revenue,$row.AdjEbitda,$row.SBC,$row.DA,$row.EBIT,$row.Interest,$row.Pretax,$row.Tax,$row.NetIncome,$row.Capex,$row.WCInvestment,$row.NetBorrowing,$row.OwnerCash)
    }
    Write-Output 'OPERATING BALANCE-SHEET ROLL-FORWARD (USDm)'
    Write-Output ('{0,-11} {1,13} {2,13} {3,13} {4,12} {5,13}' -f 'End','Fixed assets','Operating WC','Invested cap','Debt','Operating eq')
    foreach ($row in $m.Rows) {
        Write-Output ('{0,-11} {1,13:N1} {2,13:N1} {3,13:N1} {4,12:N1} {5,13:N1}' -f $row.EndDate,$row.FixedAssets,$row.OperatingWC,$row.InvestedCapital,$row.DebtClose,$row.OperatingEquity)
    }
    $v = $m.Value
    Write-Output 'TERMINAL AND VALUE'
    Write-Output ("Terminal revenue={0}; adj EBITDA={1}; SBC={2}; D&A={3}; capex={4}; WC investment={5}; net investment={6}; net borrowing={7}; owner cash={8}" -f (F $v.Terminal.Revenue 1),(F $v.Terminal.AdjEbitda 1),(F $v.Terminal.SBC 1),(F $v.Terminal.DA 1),(F $v.Terminal.Capex 1),(F $v.Terminal.WCInvestment 1),(F $v.Terminal.NetInvestment 1),(F $v.Terminal.NetBorrowing 1),(F $v.Terminal.OwnerCash 1))
    Write-Output ("Terminal reinvestment rate={0}%; implied RONIC={1}%; book incremental RONIC={2}%" -f (F ([decimal]100*$v.Terminal.ReinvestmentRate) 2),(F ([decimal]100*$v.Terminal.ImpliedRONIC) 2),(F ([decimal]100*$v.Terminal.BookRONIC) 2))
    Write-Output ("PV explicit={0}; PV terminal={1}; excess assets={2}; unfloored equity={3}; unfloored per share={4}; floored per share={5}" -f (F $v.PVFlows 1),(F $v.PVTerminal 1),(F $excessAssets 1),(F $v.UnflooredEquity 1),(F $v.UnflooredPerShare 2),(F $v.PerShare 2))
    Write-Output ("Zero-net-borrowing per share={0} (unfloored {1}); r-100bp={2} (unfloored {3}); r+100bp={4} (unfloored {5}); terminal ratios held at period 6={6} (unfloored {7})" -f (F $m.ZeroValue.PerShare 2),(F $m.ZeroValue.UnflooredPerShare 2),(F $m.LowRateValue.PerShare 2),(F $m.LowRateValue.UnflooredPerShare 2),(F $m.HighRateValue.PerShare 2),(F $m.HighRateValue.UnflooredPerShare 2),(F $m.PreFadeValue.PerShare 2),(F $m.PreFadeValue.UnflooredPerShare 2))
}

Write-Output ''
Write-Output 'O5 CAPITAL RESTRUCTURING'
Write-Output ("Owner injections: period 1={0}; period 2={1}; period 3 common recovery=0" -f (F $o5Flows[0] 1),(F $o5Flows[1] 1))
Write-Output ("PV/unfloored equity={0}; unfloored per share={1}; floored per share={2}" -f (F $o5Pv 1),(F $o5UnflooredPerShare 2),(F $o5PerShare 2))
Write-Output ("Zero-net-borrowing PV={0}; floored per share={1}" -f (F $o5ZeroBorrowPv 1),(F $o5ZeroBorrowPerShare 2))

Write-Output ''
Write-Output 'OUTCOME VALUES'
Write-Output ('{0,-4} {1,-22} {2,12} {3,14} {4,14}' -f 'ID','Name','Probability','Per share','Zero debt flow')
foreach ($o in $outcomes) {
    Write-Output ('{0,-4} {1,-22} {2,11:N2}% {3,14:N2} {4,14:N2}' -f $o.ID,$o.Name,([decimal]100*$o.Probability),$models[$o.ID].Value.PerShare,$models[$o.ID].ZeroValue.PerShare)
}
Write-Output ('{0,-4} {1,-22} {2,11:N2}% {3,14:N2} {4,14:N2}' -f 'O5','Capital Restructuring',([decimal]5),$o5PerShare,$o5ZeroBorrowPerShare)
Write-Output ("Probability-weighted scenario value per share = {0}" -f (F $weightedValue 2))
