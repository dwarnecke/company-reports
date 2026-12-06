# Lennar Corporation (LEN) model-stage DCF
# Valuation date: 2026-11-10. Dollar figures are $ millions unless noted.
# All material arithmetic uses [decimal]; discount factors are repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$decimalTest = [decimal]1.2 + [decimal]3.4
if ($decimalTest -ne [decimal]4.6) { throw 'Decimal arithmetic self-test failed.' }

# Common constants
$valuationDate = [datetime]'2026-11-10'
$treasury10Y = [decimal]0.0498       # U.S. Treasury, 2026-11-10
$impliedERP = [decimal]0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10Y + $impliedERP
$g = [decimal]0.0250
$shares = [decimal]237.900
$excessAssets = [decimal]226.451     # excess unrestricted cash only

# Latest operating balance sheet, 2026-08-31
$totalAssets = [decimal]33378.225
$homebuildingDebt = [decimal]4297.251
$operatingLiabilitiesExDebt = [decimal]7384.554 # includes asset-linked FS facilities
$openingInvestedCapital = $totalAssets - $excessAssets - $operatingLiabilitiesExDebt
$L = $homebuildingDebt / $openingInvestedCapital
$openingOperatingWC = [decimal]17414.700
$openingFSCollateral = [decimal]1886.721
$openingFSWarehouse = [decimal]1448.949
$warehouseFundedShare = $openingFSWarehouse / $openingFSCollateral
$openingFSResidualAsset = $openingFSCollateral - $openingFSWarehouse
$currentFSRevenueRunRate = [decimal]226.121 * [decimal]4
$openingHomeOperatingWC = $openingOperatingWC - $openingFSResidualAsset
$openingFixedAndOther = $openingInvestedCapital - $openingHomeOperatingWC

# Operating conventions
$captureRate = [decimal]0.83
$fsRevenuePerCapturedClosing = [decimal]14.000 # $m per thousand captured closings ($14,000/closing)
$homeOtherRevenuePct = [decimal]0.005
$homeOtherProfitMargin = [decimal]0.10
$homeEquityEarningsPct = [decimal]0.0015
$embeddedInterestPct = [decimal]174.629 / [decimal]21601.549 # 9M26 interest incurred / 9M26 home sales
$corporateGAPct = [decimal]0.015
$foundationPerDelivery = [decimal]1.000 # $m per thousand deliveries = $1,000/home
$nciPct = [decimal]0.005
$taxRate = [decimal]0.25
$sbcPct = [decimal]0.0048 # memorandum only; remains expensed

function D([double]$x) { return [decimal]$x }
function DecArray([double[]]$x) { return @($x | ForEach-Object { [decimal]$_ }) }

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Get-OperatingLine {
    param(
        [decimal]$HomeSales,
        [decimal]$HomeOtherRevenue,
        [decimal]$FSRevenue,
        [decimal]$MFRevenue,
        [decimal]$OtherRevenue,
        [decimal]$GrossMargin,
        [decimal]$SGAPct,
        [decimal]$FSMargin,
        [decimal]$MFMargin,
        [decimal]$Deliveries,
        [decimal]$OpeningDebt,
        [decimal]$InterestRate,
        [decimal]$Tax
    )
    $revenue = $HomeSales + $HomeOtherRevenue + $FSRevenue + $MFRevenue + $OtherRevenue
    $homeGrossProfit = $HomeSales * $GrossMargin
    $homeSGA = $HomeSales * $SGAPct
    $homeOtherProfit = $HomeOtherRevenue * $homeOtherProfitMargin
    $homeEquityEarnings = $HomeSales * $homeEquityEarningsPct
    $fsProfit = $FSRevenue * $FSMargin
    $mfProfit = $MFRevenue * $MFMargin
    $otherProfit = [decimal]0 # volatile technology marks excluded; SBC stays in segment/corporate costs
    $corporateGA = $revenue * $corporateGAPct
    $foundation = $Deliveries * $foundationPerDelivery
    # Reported home gross margin includes capitalized financing costs. Add back the filing-based
    # embedded amount here and replace it with explicit interest on opening conventional debt.
    $embeddedInterestAddback = $HomeSales * $embeddedInterestPct
    $ebit = $homeGrossProfit - $homeSGA + $homeOtherProfit + $homeEquityEarnings + $fsProfit + $mfProfit + $otherProfit - $corporateGA - $foundation + $embeddedInterestAddback
    $interest = $OpeningDebt * $InterestRate
    $pretax = $ebit - $interest
    $taxExpense = if ($pretax -gt 0) { $pretax * $Tax } else { [decimal]0 }
    $afterTax = $pretax - $taxExpense
    $nci = if ($afterTax -gt 0) { $afterTax * $nciPct } else { [decimal]0 }
    $netIncome = $afterTax - $nci
    $nopat = $ebit * ([decimal]1 - $Tax)
    return [pscustomobject]@{
        Revenue=$revenue; HomeGrossProfit=$homeGrossProfit; HomeSGA=$homeSGA;
        EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$taxExpense;
        NetIncome=$netIncome; NOPAT=$nopat; SBC=$revenue*$sbcPct
    }
}

function New-Scenario {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability,
        [decimal[]]$Deliveries, [decimal[]]$Orders, [decimal[]]$ASP,
        [decimal[]]$Gross, [decimal[]]$SGA, [decimal[]]$Incentives,
        [decimal[]]$WCRatio, [decimal[]]$CapexPct, [decimal[]]$DAPct,
        [decimal[]]$OtherReinvestPct, [decimal[]]$FSMargin, [decimal[]]$MFMargin,
        [decimal[]]$MFRevenue, [decimal[]]$OtherRevenue, [decimal[]]$InterestRate,
        [decimal[]]$Impairments, [decimal[]]$BulkPct, [decimal[]]$OwnedSitePct,
        [decimal[]]$ArchitectureFunding
    )
    $rows = @()
    $openingDebt = $homebuildingDebt
    $openingWC = $openingHomeOperatingWC
    $openingFSResidual = $openingFSResidualAsset
    $fixedOther = $openingFixedAndOther
    for ($i=0; $i -lt 10; $i++) {
        $fsPerClose = $fsRevenuePerCapturedClosing
        for ($j=0; $j -lt $i; $j++) { $fsPerClose *= ([decimal]1 + [decimal]0.02) }
        $homeSales = $Deliveries[$i] * $ASP[$i]
        $homeOther = $homeSales * $homeOtherRevenuePct
        $fsRevenue = $Deliveries[$i] * $captureRate * $fsPerClose
        $op = Get-OperatingLine -HomeSales $homeSales -HomeOtherRevenue $homeOther -FSRevenue $fsRevenue -MFRevenue $MFRevenue[$i] -OtherRevenue $OtherRevenue[$i] -GrossMargin $Gross[$i] -SGAPct $SGA[$i] -FSMargin $FSMargin[$i] -MFMargin $MFMargin[$i] -Deliveries $Deliveries[$i] -OpeningDebt $openingDebt -InterestRate $InterestRate[$i] -Tax $taxRate
        $capex = $op.Revenue * $CapexPct[$i]
        $da = $op.Revenue * $DAPct[$i]
        $endFSCollateral = $openingFSCollateral * ($fsRevenue / $currentFSRevenueRunRate)
        $endFSResidual = $endFSCollateral * ([decimal]1 - $warehouseFundedShare)
        $endWC = ($op.Revenue * $WCRatio[$i]) - $endFSResidual
        $wcInvestment = $endWC - $openingWC
        $fsResidualInvestment = $endFSResidual - $openingFSResidual
        $otherReinvestment = ($op.Revenue * $OtherReinvestPct[$i]) + $fsResidualInvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $endDebt = $openingDebt + $netBorrowing
        $fixedOther = $fixedOther + $capex - $da + $otherReinvestment
        $endIC = $endWC + $fixedOther
        $ownerCash = $op.NetIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1); Deliveries=$Deliveries[$i]; Orders=$Orders[$i]; ASP=$ASP[$i];
            HomeSales=$homeSales; HomeOtherRevenue=$homeOther; FSRevenue=$fsRevenue; MFRevenue=$MFRevenue[$i]; OtherRevenue=$OtherRevenue[$i]; Revenue=$op.Revenue;
            GrossMargin=$Gross[$i]; SGA=$SGA[$i]; Incentives=$Incentives[$i]; EBIT=$op.EBIT; InterestRate=$InterestRate[$i]; Interest=$op.Interest;
            Pretax=$op.Pretax; Tax=$op.Tax; NetIncome=$op.NetIncome; SBC=$op.SBC; DandA=$da; Capex=$capex;
            EndWC=$endWC; EndFSResidual=$endFSResidual; WCInvestment=$wcInvestment; FSResidualInvestment=$fsResidualInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing;
            OpeningDebt=$openingDebt; EndDebt=$endDebt; EndIC=$endIC; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$op.Revenue; NOPAT=$op.NOPAT;
            Impairments=$Impairments[$i]; BulkPct=$BulkPct[$i]; OwnedSitePct=$OwnedSitePct[$i]; ArchitectureFunding=$ArchitectureFunding[$i]
        }
        $openingDebt = $endDebt
        $openingWC = $endWC
        $openingFSResidual = $endFSResidual
    }
    return [pscustomobject]@{ID=$ID;Name=$Name;Probability=$Probability;Rows=$rows;Inputs=[pscustomobject]@{
        Deliveries=$Deliveries;Orders=$Orders;ASP=$ASP;Gross=$Gross;SGA=$SGA;Incentives=$Incentives;WCRatio=$WCRatio;CapexPct=$CapexPct;DAPct=$DAPct;OtherReinvestPct=$OtherReinvestPct;FSMargin=$FSMargin;MFMargin=$MFMargin;MFRevenue=$MFRevenue;OtherRevenue=$OtherRevenue;InterestRate=$InterestRate;Impairments=$Impairments;BulkPct=$BulkPct;OwnedSitePct=$OwnedSitePct;ArchitectureFunding=$ArchitectureFunding
    }}
}

function Get-TerminalLine {
    param([object]$Scenario, [int]$RatioIndex, [decimal]$BorrowShare)
    $last = $Scenario.Rows[9]
    $inp = $Scenario.Inputs
    $homeSales11 = $last.HomeSales * ([decimal]1 + $g)
    $homeOther11 = $homeSales11 * $homeOtherRevenuePct
    $fs11 = $last.FSRevenue * ([decimal]1 + $g)
    $mf11 = $last.MFRevenue * ([decimal]1 + $g)
    $other11 = $last.OtherRevenue * ([decimal]1 + $g)
    $deliveries11 = $last.Deliveries * ([decimal]1 + $g)
    $openingDebt11 = if ($BorrowShare -eq 0) { $homebuildingDebt } else { $last.EndDebt }
    $op11 = Get-OperatingLine -HomeSales $homeSales11 -HomeOtherRevenue $homeOther11 -FSRevenue $fs11 -MFRevenue $mf11 -OtherRevenue $other11 -GrossMargin $inp.Gross[$RatioIndex] -SGAPct $inp.SGA[$RatioIndex] -FSMargin $inp.FSMargin[$RatioIndex] -MFMargin $inp.MFMargin[$RatioIndex] -Deliveries $deliveries11 -OpeningDebt $openingDebt11 -InterestRate $inp.InterestRate[9] -Tax $taxRate
    $capex11 = $op11.Revenue * $inp.CapexPct[$RatioIndex]
    $da11 = $op11.Revenue * $inp.DAPct[$RatioIndex]
    $fsCollateral11 = $openingFSCollateral * ($fs11 / $currentFSRevenueRunRate)
    $fsResidual11 = $fsCollateral11 * ([decimal]1 - $warehouseFundedShare)
    $wc11 = ($op11.Revenue * $inp.WCRatio[$RatioIndex]) - $fsResidual11
    $wcInvestment11 = $wc11 - $last.EndWC
    $fsResidualInvestment11 = $fsResidual11 - $last.EndFSResidual
    $otherReinvestment11 = ($op11.Revenue * $inp.OtherReinvestPct[$RatioIndex]) + $fsResidualInvestment11
    $netInvestment11 = $capex11 - $da11 + $wcInvestment11 + $otherReinvestment11
    $netBorrowing11 = $BorrowShare * $netInvestment11
    $ownerCash11 = $op11.NetIncome + $da11 - $capex11 - $wcInvestment11 - $otherReinvestment11 + $netBorrowing11
    return [pscustomobject]@{Revenue=$op11.Revenue;GrossMargin=$inp.Gross[$RatioIndex];NetIncome=$op11.NetIncome;NOPAT=$op11.NOPAT;DandA=$da11;Capex=$capex11;WC=$wc11;FSResidual=$fsResidual11;WCInvestment=$wcInvestment11;FSResidualInvestment=$fsResidualInvestment11;OtherReinvestment=$otherReinvestment11;NetInvestment=$netInvestment11;NetBorrowing=$netBorrowing11;OwnerCash=$ownerCash11}
}

function Get-Valuation {
    param([object]$Scenario, [decimal]$Rate, [decimal]$BorrowShare, [int]$TerminalRatioIndex)
    $pvExplicit = [decimal]0
    $openingDebtZero = $homebuildingDebt
    $zeroRows = @()
    foreach ($row in $Scenario.Rows) {
        if ($BorrowShare -eq 0) {
            # Recompute net income at flat opening debt; all operating assumptions remain unchanged.
            $op = Get-OperatingLine -HomeSales $row.HomeSales -HomeOtherRevenue $row.HomeOtherRevenue -FSRevenue $row.FSRevenue -MFRevenue $row.MFRevenue -OtherRevenue $row.OtherRevenue -GrossMargin $row.GrossMargin -SGAPct $row.SGA -FSMargin $Scenario.Inputs.FSMargin[$row.Period-1] -MFMargin $Scenario.Inputs.MFMargin[$row.Period-1] -Deliveries $row.Deliveries -OpeningDebt $openingDebtZero -InterestRate $row.InterestRate -Tax $taxRate
            $ocf = $op.NetIncome + $row.DandA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment
            $zeroRows += [pscustomobject]@{OwnerCash=$ocf;NetIncome=$op.NetIncome}
        } else {
            $ocf = $row.OwnerCash
        }
        $pvExplicit += $ocf / (Get-DiscountFactor -rate $Rate -period $row.Period)
    }
    $terminal = Get-TerminalLine -Scenario $Scenario -RatioIndex $TerminalRatioIndex -BorrowShare $BorrowShare
    $tv = $terminal.OwnerCash / ($Rate - $g)
    $pvTV = $tv / (Get-DiscountFactor -rate $Rate -period 10)
    $unflooredEquity = $pvExplicit + $pvTV + $excessAssets
    $equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{PVExplicit=$pvExplicit;Terminal=$terminal;TV=$tv;PVTV=$pvTV;UnflooredEquity=$unflooredEquity;Equity=$equity;PerShare=$equity/$shares;UnflooredPerShare=$unflooredEquity/$shares}
}

function A([double[]]$x) { return (DecArray $x) }

# Scenario inputs. Deliveries/orders are thousands; ASP is $000/home.
$scenarios = @()
$scenarios += New-Scenario -ID 'O1' -Name 'Scale Flywheel' -Probability (D 0.25) `
 -Deliveries (A @(81,82,83.5,85,86.5,88,89,90,90.5,91)) -Orders (A @(81.5,82.5,84,85.5,87,88.5,89.5,90.5,91,91.5)) -ASP (A @(373,372,373,376,380,385,391,398,406,416)) `
 -Gross (A @(.165,.175,.185,.192,.198,.200,.202,.203,.204,.205)) -SGA (A @(.088,.086,.083,.081,.079,.078,.077,.076,.075,.075)) -Incentives (A @(.11,.10,.09,.08,.075,.07,.065,.06,.06,.06)) `
 -WCRatio (A @(.55,.53,.51,.49,.47,.47,.46,.45,.44,.41)) -CapexPct (A @(.005,.005,.005,.005,.005,.0055,.0055,.006,.006,.006)) -DAPct (A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)) `
 -OtherReinvestPct (A @(.002,.002,.002,.002,.003,.004,.005,.006,.008,.0145)) -FSMargin (A @(.50,.50,.50,.49,.49,.49,.48,.48,.48,.48)) -MFMargin (A @(.05,.05,.05,.05,.05,.05,.05,.05,.05,.05)) `
 -MFRevenue (A @(250,260,270,280,290,300,310,320,330,340)) -OtherRevenue (A @(70,70,72,74,76,78,80,82,84,86)) -InterestRate (A @(.050,.0525,.055,.055,.055,.055,.055,.055,.055,.055)) `
 -Impairments (A @(220,180,160,140,120,110,100,100,100,100)) -BulkPct (A @(.045,.04,.035,.03,.025,.02,.02,.02,.02,.02)) -OwnedSitePct (A @(.02,.02,.02,.02,.02,.02,.02,.02,.02,.02)) -ArchitectureFunding (A @(0,0,0,0,0,0,0,0,0,0))

$scenarios += New-Scenario -ID 'O2' -Name 'Land-Light Continuity' -Probability (D 0.47) `
 -Deliveries (A @(79,78,77,77.5,78,79,80,81,82,83)) -Orders (A @(78.5,77.5,77,77.5,78.5,79.5,80.5,81.5,82.5,83.5)) -ASP (A @(370,365,363,365,368,371,375,380,386,393)) `
 -Gross (A @(.158,.156,.157,.160,.162,.164,.165,.166,.167,.168)) -SGA (A @(.090,.091,.091,.090,.089,.088,.087,.086,.085,.085)) -Incentives (A @(.12,.12,.115,.11,.105,.10,.10,.095,.095,.09)) `
 -WCRatio (A @(.56,.56,.555,.55,.55,.55,.55,.55,.55,.55)) -CapexPct (A @(.005,.005,.005,.005,.0055,.0055,.006,.006,.006,.006)) -DAPct (A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)) `
 -OtherReinvestPct (A @(.002,.002,.002,.0025,.003,.003,.0035,.004,.0045,.005)) -FSMargin (A @(.48,.47,.47,.47,.47,.47,.46,.46,.46,.46)) -MFMargin (A @(.04,.04,.04,.04,.04,.04,.04,.04,.04,.04)) `
 -MFRevenue (A @(225,225,230,235,240,245,250,255,260,267)) -OtherRevenue (A @(70,68,68,70,72,74,76,78,80,82)) -InterestRate (A @(.050,.0525,.055,.055,.055,.055,.055,.055,.055,.055)) `
 -Impairments (A @(250,260,250,230,220,210,200,200,200,200)) -BulkPct (A @(.06,.06,.055,.05,.05,.05,.05,.05,.05,.05)) -OwnedSitePct (A @(.02,.02,.02,.02,.02,.02,.02,.02,.02,.02)) -ArchitectureFunding (A @(0,0,0,0,0,0,0,0,0,0))

$scenarios += New-Scenario -ID 'O3' -Name 'Demand Reset' -Probability (D 0.20) `
 -Deliveries (A @(70,60,58,62,66,70,73,75,77,79)) -Orders (A @(68,58,57,62,67,71,74,76,78,80)) -ASP (A @(365,350,345,348,352,357,363,370,378,383)) `
 -Gross (A @(.145,.138,.135,.145,.153,.158,.162,.165,.167,.168)) -SGA (A @(.105,.120,.120,.110,.103,.098,.095,.092,.090,.089)) -Incentives (A @(.14,.16,.17,.15,.13,.12,.11,.10,.095,.09)) `
 -WCRatio (A @(.58,.55,.53,.54,.55,.55,.55,.55,.55,.55)) -CapexPct (A @(.004,.0035,.0035,.004,.0045,.005,.005,.0055,.0055,.006)) -DAPct (A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)) `
 -OtherReinvestPct (A @(.001,.0005,.0005,.001,.002,.0025,.003,.0035,.004,.005)) -FSMargin (A @(.42,.38,.38,.40,.42,.44,.45,.45,.45,.45)) -MFMargin (A @(0,-.02,-.02,0,.02,.03,.04,.04,.04,.04)) `
 -MFRevenue (A @(180,150,140,160,180,200,220,235,250,265)) -OtherRevenue (A @(50,45,40,45,50,55,60,65,70,75)) -InterestRate (A @(.0525,.0575,.060,.060,.060,.0575,.0575,.0575,.0575,.0575)) `
 -Impairments (A @(400,550,600,450,350,280,240,220,210,200)) -BulkPct (A @(.04,.03,.03,.03,.03,.03,.03,.03,.03,.03)) -OwnedSitePct (A @(.03,.04,.05,.05,.05,.04,.04,.04,.04,.04)) -ArchitectureFunding (A @(0,0,0,0,0,0,0,0,0,0))

$scenarios += New-Scenario -ID 'O4' -Name 'Architecture Reset' -Probability (D 0.06) `
 -Deliveries (A @(72,66,65,68,72,76,79,82,84,85)) -Orders (A @(70,64,65,69,73,77,80,83,85,86)) -ASP (A @(365,355,350,352,356,361,367,374,382,389)) `
 -Gross (A @(.140,.130,.140,.150,.158,.164,.168,.171,.173,.175)) -SGA (A @(.110,.120,.120,.110,.103,.098,.094,.091,.089,.087)) -Incentives (A @(.14,.16,.15,.13,.12,.11,.10,.095,.09,.085)) `
 -WCRatio (A @(.68,.75,.78,.78,.76,.74,.72,.70,.69,.68)) -CapexPct (A @(.006,.006,.006,.006,.006,.006,.006,.006,.006,.006)) -DAPct (A @(.004,.004,.004,.004,.004,.004,.004,.004,.004,.004)) `
 -OtherReinvestPct (A @(.005,.010,.010,.008,.006,.005,.005,.005,.005,.005)) -FSMargin (A @(.40,.36,.38,.40,.42,.43,.44,.44,.44,.44)) -MFMargin (A @(0,-.02,0,.02,.03,.04,.04,.04,.04,.04)) `
 -MFRevenue (A @(180,150,150,170,190,210,225,240,255,270)) -OtherRevenue (A @(50,45,45,50,55,60,65,70,75,80)) -InterestRate (A @(.060,.070,.075,.075,.070,.065,.065,.065,.065,.065)) `
 -Impairments (A @(450,650,500,400,320,280,250,230,220,210)) -BulkPct (A @(.10,.02,.01,.01,.01,.01,.01,.01,.01,.01)) -OwnedSitePct (A @(.12,.18,.22,.23,.22,.21,.20,.19,.18,.18)) -ArchitectureFunding (A @(1800,3500,4200,4400,4400,4400,4400,4400,4400,4400))

# Valuation calculations for operating outcomes
$results = @()
foreach ($s in $scenarios) {
    $base = Get-Valuation -Scenario $s -Rate $r -BorrowShare $L -TerminalRatioIndex 9
    $zero = Get-Valuation -Scenario $s -Rate $r -BorrowShare ([decimal]0) -TerminalRatioIndex 9
    $lowRate = Get-Valuation -Scenario $s -Rate ($r-[decimal]0.01) -BorrowShare $L -TerminalRatioIndex 9
    $highRate = Get-Valuation -Scenario $s -Rate ($r+[decimal]0.01) -BorrowShare $L -TerminalRatioIndex 9
    $prefade = Get-Valuation -Scenario $s -Rate $r -BorrowShare $L -TerminalRatioIndex 4
    $reinvestmentRate = $base.Terminal.NetInvestment / $base.Terminal.NOPAT
    $impliedRONIC = $g / $reinvestmentRate
    $deltaNOPAT = $base.Terminal.NOPAT - $s.Rows[9].NOPAT
    $balanceSheetRONIC = $deltaNOPAT / $base.Terminal.NetInvestment
    $results += [pscustomobject]@{ID=$s.ID;Name=$s.Name;Probability=$s.Probability;Scenario=$s;Base=$base;Zero=$zero;LowRate=$lowRate;HighRate=$highRate;Prefade=$prefade;ReinvestmentRate=$reinvestmentRate;ImpliedRONIC=$impliedRONIC;BalanceSheetRONIC=$balanceSheetRONIC}
}

# O5 restructuring/default mechanism: P1 owners fund a $2.0bn shortfall; default in P2;
# no pre-event common distribution and zero common recovery. Excess cash is consumed.
$o5Shortfall = [decimal]-2000
$o5PV = $o5Shortfall / (Get-DiscountFactor -rate $r -period 1)
$o5UnflooredPerShare = $o5PV / $shares
$o5PerShare = [decimal]0

# Output
'CONSTANTS'
'r={0:P4}; Treasury={1:P4}; ERP={2:P4}; g={3:P4}; shares={4:N3}m; excess assets=${5:N3}m; opening IC=${6:N3}m; debt=${7:N3}m; L={8:P6}' -f $r,$treasury10Y,$impliedERP,$g,$shares,$excessAssets,$openingInvestedCapital,$homebuildingDebt,$L
''
foreach ($res in $results) {
    '===== {0} {1} =====' -f $res.ID,$res.Name
    'P | End date | Deliv(k) | ASP($k) | Home rev | FS rev | MF rev | Other rev | Total rev | Gross | SGA | EBIT | Interest | Pretax | Tax | NI attr | D&A | Capex | WC invest | Other reinv | Net borrow | Owner cash | Debt end | IC end'
    foreach ($x in $res.Scenario.Rows) {
        '{0} | {1:yyyy-MM-dd} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:P2} | {10:P2} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N1} | {17:N1} | {18:N1} | {19:N1} | {20:N1} | {21:N1} | {22:N1} | {23:N1}' -f $x.Period,$x.EndDate,$x.Deliveries,$x.ASP,$x.HomeSales,$x.FSRevenue,$x.MFRevenue,$x.OtherRevenue,$x.Revenue,$x.GrossMargin,$x.SGA,$x.EBIT,$x.Interest,$x.Pretax,$x.Tax,$x.NetIncome,$x.DandA,$x.Capex,$x.WCInvestment,$x.OtherReinvestment,$x.NetBorrowing,$x.OwnerCash,$x.EndDebt,$x.EndIC
    }
    $t=$res.Base.Terminal
    'Terminal P11: revenue={0:N1}; gross={1:P2}; NI={2:N1}; D&A={3:N1}; capex={4:N1}; WC invest={5:N1}; other reinv={6:N1}; net invest={7:N1}; net borrowing={8:N1}; owner cash={9:N1}' -f $t.Revenue,$t.GrossMargin,$t.NetIncome,$t.DandA,$t.Capex,$t.WCInvestment,$t.OtherReinvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash
    'PV explicit={0:N1}; PV terminal={1:N1}; equity={2:N1}; per share=${3:N2}; zero-borrow per share=${4:N2}; r-100bp=${5:N2}; r+100bp=${6:N2}; P5-ratios terminal=${7:N2}' -f $res.Base.PVExplicit,$res.Base.PVTV,$res.Base.Equity,$res.Base.PerShare,$res.Zero.PerShare,$res.LowRate.PerShare,$res.HighRate.PerShare,$res.Prefade.PerShare
    'Terminal reinvestment rate={0:P2}; implied RONIC={1:P2}; balance-sheet incremental return={2:P2}' -f $res.ReinvestmentRate,$res.ImpliedRONIC,$res.BalanceSheetRONIC
    'PARTITION TESTS (1=endpoint condition passes; alternative O5/O4/formal-cut triggers are forecast at zero unless shown)'
    'P | Default | Arch funding | Owned sites | O4 pass | Deliveries | Orders | Gross | Impairments | O3 pass | Incentives | WC inv/rev | OCF margin | Net borrow | Bulk | O1 point pass'
    for ($i=0; $i -lt 10; $i++) {
        $x=$res.Scenario.Rows[$i]
        $ownedTwo = $false
        if ($i -gt 0) { $ownedTwo = ($res.Scenario.Rows[$i-1].OwnedSitePct -gt [decimal]0.15 -and $x.OwnedSitePct -gt [decimal]0.15) }
        $o4Pass = ($x.ArchitectureFunding -ge [decimal]3000 -or $ownedTwo)
        $o3Pass = ($x.Deliveries -lt [decimal]65 -and $x.Orders -lt [decimal]65 -and ($x.GrossMargin -lt [decimal]0.14 -or $x.Impairments -gt [decimal]500))
        $o1Pass = ($x.Deliveries -ge [decimal]80 -and $x.GrossMargin -ge [decimal]0.19 -and $x.Incentives -le [decimal]0.08 -and ($x.WCInvestment/$x.Revenue) -le [decimal]0.02 -and $x.OwnerCashMargin -ge [decimal]0.05 -and $x.NetBorrowing -le [decimal]0 -and $x.BulkPct -le [decimal]0.05)
        '{0} | 0 | {1:N0} | {2:P1} | {3} | {4:N1} | {5:N1} | {6:P1} | {7:N0} | {8} | {9:P1} | {10:P1} | {11:P1} | {12:N1} | {13:P1} | {14}' -f $x.Period,$x.ArchitectureFunding,$x.OwnedSitePct,[int]$o4Pass,$x.Deliveries,$x.Orders,$x.GrossMargin,$x.Impairments,[int]$o3Pass,$x.Incentives,($x.WCInvestment/$x.Revenue),$x.OwnerCashMargin,$x.NetBorrowing,$x.BulkPct,[int]$o1Pass
    }
    ''
}
'===== O5 Financial Failure ====='
'P1 owner funding shortfall={0:N1}; PV={1:N1}; unfloored per share=${2:N2}; reported per share=${3:N2}' -f $o5Shortfall,$o5PV,$o5UnflooredPerShare,$o5PerShare
''
'OUTCOME VALUES'
$weighted = [decimal]0
foreach ($res in $results) {
    $weighted += $res.Probability * $res.Base.PerShare
    '{0} | {1} | {2:P2} | ${3:N2}' -f $res.ID,$res.Name,$res.Probability,$res.Base.PerShare
}
'O5 | Financial Failure | 2.00% | $0.00'
'Weighted per share=${0:N2}' -f $weighted
