param([switch]$WriteTables)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
# Standalone controls independently keyed from the October 10-Qs, USD billions.
$crHistory = @{
    Assets=13.120723; Liability=7.167707; Face=.750; BookDebt=.746588
    Cash=5.366651; Restricted=.162814; Investment=.068423; Shares=1030.596521
    Options=3.180; Strike=3.33; Awards=29.449; QuarterSales=1.583419
    Q4Low=1.6381; Q4High=1.6441; FY27NetNew=1.461; FY28AddsGrowth=.20
    DirectPay=1.024712; CapitalizedPay=.056859; ESPPRights=.658100; ESPPPayroll=.054981
}
$zsHistory = @{
    Cash=3.891241; Face=1.725; Shares=164.128710; Exchange=1.135
    TotalPay=.233086; CapitalizedPay=.0105; PayAmort=.0090; Options=.055; Strike=229.29
    SwapLiability=(.005098+.008898); Maturity=[datetime]'2028-07-15'; Filed=[datetime]'2026-10-31'
}
$discountRate = .0960
$perpetualGrowth = .0350
$closeDate = [datetime]'2027-12-19'
$swapAtClose = $zsHistory.SwapLiability*($zsHistory.Maturity-$closeDate).Days/($zsHistory.Maturity-$zsHistory.Filed).Days
$shares = $crHistory.Shares+$crHistory.Options+$crHistory.Awards
$legacy = $shares/$c.CombinedShares
$bookCapital = $crHistory.Assets-$crHistory.Liability+$crHistory.BookDebt-
    $crHistory.Cash+$c.MinCash-$crHistory.Restricted-$crHistory.Investment
$baseBorrow = $crHistory.Face/$bookCapital
$updatedShares = $shares+$crHistory.ESPPRights
$updatedCombinedShares = $c.CombinedShares+$crHistory.ESPPRights
$updatedBorrow = $crHistory.Face/($bookCapital+$crHistory.ESPPPayroll)
$excessAssets = $crHistory.Cash-$c.MinCash-$c.ForeignReserve-$c.DreadCash+$crHistory.Investment-$c.NCI+
    $crHistory.Options*$crHistory.Strike/1000+$c.PriorQuarterCashAfterCapex*$c.Q4CashTimingFactor*49/92
$targetCash = $zsHistory.Cash-$c.ZSReserve-$c.ZSOperatingCash
$closeTransfer = $legacy*$targetCash-(1-$legacy)*$excessAssets
$targetBasis = @{}
foreach ($key in $zsFiled.Keys) {
    $targetBasis[$key] = $zsFiled[$key]
    if ($key -notin @('Cash','Rights','Goodwill')) { $targetBasis[$key] *= $c.ZSClosingARR/$c.ZSARRLatest }
}
$coreBasis = $crFiled.Clone()
foreach ($key in $preDateOperatingMoves.Keys) { $coreBasis[$key] += $preDateOperatingMoves[$key] }

function Sum-Lines($balance,$keys) { ($keys | ForEach-Object { $balance[$_] } | Measure-Object -Sum).Sum }
function Balance($book) {
    $shortAssets = Sum-Lines $book @('Cash','AR','OtherAssets','ROU')
    $fixedAssets = Sum-Lines $book @('PPE','Rights','Commissions','Goodwill')
    $liability = Sum-Lines $book @('DefRev','OtherLiab','Lease')
    @{ Working=$shortAssets-$liability; Assets=$shortAssets+$fixedAssets; Liability=$liability;
        Capital=$shortAssets+$fixedAssets-$liability }
}

function Get-MarketRates($grid,$yr) {
    $index = [math]::Min(3,[int][math]::Floor(($yr-1)/5))
    $knots = 1,5,10,15,20
    $pct = ($yr-$knots[$index])/($knots[$index+1]-$knots[$index])
    $point = @{}
    foreach ($key in $grid.Keys) {
        $a = @($grid[$key]); $point[$key] = $a[0]
        if ($a.Count -gt 1) { $point[$key] = (1-$pct)*$a[$index]+$pct*$a[$index+1] }
    }
    $point
}

function Price-Subscription($open,$retain,$new,$capture) {
    $exit = $open*$retain+$open*$new
    @{ Exit=$exit; Sales=$capture*($open+$exit)*.5 }
}

function Rebuild($scenario,[double]$discount,[double]$borrowing,$peak,[int]$revision) {
    $merged = $scenario.Close
    $core = $coreBasis.Clone(); $target = $targetBasis.Clone()
    $entryShares = $shares; $legacyShare = $legacy; $cashAtClose = $targetCash
    if ($revision -ge 4) {
        $entryShares = $updatedShares; $legacyShare = $updatedShares/$updatedCombinedShares
        $core.OtherLiab -= $crHistory.ESPPPayroll
    }
    if ($revision -ge 5) { $cashAtClose += $zsHistory.Options*$zsHistory.Strike/1000 }
    $capital = (Balance $core).Capital
    $working = (Balance $core).Working
    if ($revision -ge 2) { $target.OtherLiab -= $zsHistory.SwapLiability*$c.ZSClosingARR/$c.ZSARRLatest }
    $targetClose = Balance $target
    $debt = $crHistory.Face; $equity = $capital-$debt
    $nol = [double]$c.CRNOL; $state = [double]$c.CRStateNOL; $credit = [double]$c.CRCredits
    $baseR = if ($scenario.R -gt 0) { $scenario.R } else { $discountRate }
    $terminalR = if ($scenario.R -gt 0) { $scenario.R } else { $discount }
    $oldArr = [double]$c.Fiscal27EndARR; $targetArr = [double]$c.ZSClosingARR
    $cross = 0.0; $agents = 0.0; $services = 0.0; $present = 0.0
    $rows = foreach ($year in 1..$scenario.Years) {
        $integration = 0.0; $saving = 0.0; $targetSales = 0.0
        if ($year -eq 1) {
            $fyFraction = 322/365; $stubFraction = 43/92
            $fy = Price-Subscription $oldArr 1 ($c.Fiscal28ARRGrowth*$fyFraction) $c.ARRConversionCR
            $oldArr = $fy.Exit
            $guidance = ($crHistory.Q4Low+$crHistory.Q4High)/2
            $sub = $fy.Sales*$fyFraction+($guidance-$c.Q4Services)*$stubFraction
            $services = $c.Fiscal28Services*$fyFraction+$c.Q4Services*$stubFraction
            if ($scenario.Id -eq 'C') { $integration = $c.FailedDealCost }
        } else {
            $at = [math]::Min(8,$year-2)
            $fade = [math]::Max(0.0,($year-10)/10.0)
            $retain = (1-$fade)*($scenario.Gross[$at]+$scenario.Attach[$at]+$scenario.Price[$at])+$fade*1.015
            $new = (1-$fade)*$scenario.New[$at]+$fade*.026
            $fy = Price-Subscription $oldArr $retain $new $c.ARRConversionCR
            $oldArr = $fy.Exit; $sub = $fy.Sales
            $serviceGrowth = [math]::Max(-.10,[math]::Min(.13,.70*($retain+$new-1)+.006))
            if ($scenario.Id -eq 'E' -and $year -eq 2) { $serviceGrowth = .10 }
            $services *= 1+$serviceGrowth
            if ($merged) {
                $zsRetain = (1-$fade)*$scenario.ZSNet[$at]+$fade*1.015
                $zsNew = (1-$fade)*$scenario.ZSNew[$at]+$fade*.026
                $targetYear = Price-Subscription $targetArr $zsRetain $zsNew $c.ARRConversionZS
                $targetArr = $targetYear.Exit; $targetSales = $targetYear.Sales
            }
            if ($year -le 10) {
                $cross = $scenario.Cross[$at]; $agents = $scenario.AI[$at]
                $integration = $scenario.FixedIntegration[$at]; $saving = $scenario.Saving[$at]
            } else {
                $cross *= 1.071-.034*$fade; $agents *= 1.107-.064*$fade
                $saving = $scenario.Saving[8]*[math]::Pow(1+$perpetualGrowth,$year-10)
            }
        }
        $claim = if ($year -eq $c.ClaimPeriod) { $c.StandardClaim } else { 0.0 }
        if ($scenario.Id -eq 'E' -and $year -in 2,3,4) { $claim += @(0,0,.36,.32,.13)[$year] }
        $ai = $agents*$c.AISpendPerUnit/1000
        $totalSales = $sub+$services+$targetSales+$cross+$ai
        $ramp = [math]::Min(1.0,($year-1)/4.0)
        $firms = @(@{ Book=$core; Grid=$crCost; Sales=$sub+$services+.6*$cross+$ai; Sub=$sub+.6*$cross; Service=$services; AI=$ai })
        if ($merged -and $year -gt 1) {
            $firms += @{ Book=$target; Grid=$zsCost; Sales=$targetSales+.4*$cross; Sub=$targetSales+.4*$cross; Service=0.0; AI=0.0 }
        }
        $i = 0
        $cashCOGS=0.0; $salesCost=0.0; $research=0.0; $admin=0.0; $sbc=0.0
        $capex=0.0; $da=0.0; $tech=0.0; $fees=0.0; $feeAmort=0.0; $capitalizedPay=0.0
        $assets=0.0; $liability=0.0; $endWorking=0.0; $endCapital=0.0
        foreach ($biz in $firms) {
            $rates = Get-MarketRates $biz.Grid $year; $b = $biz.Book
            $sales = $biz.Sales; $agentSales = $biz.AI; $standardSales = $sales-$agentSales
            $rSBC = @(.222,.157,($scenario.SBCTerm+.016),$scenario.SBCTerm,$scenario.SBCTerm)
            if ($scenario.Years -eq 10) { $rSBC = @(.222,.161,$scenario.SBCTerm,$scenario.SBCTerm,$scenario.SBCTerm) }
            if ($i -gt 0) {
                $rSBC = @(.24,.156,($scenario.SBCTerm+.02),($scenario.SBCTerm+.003),($scenario.SBCTerm+.003))
                if ($scenario.Years -eq 10) { $rSBC = @(.24,.17,($scenario.SBCTerm+.009),($scenario.SBCTerm+.009),($scenario.SBCTerm+.009)) }
            }
            $pay = $sales*(Get-MarketRates @{SBC=$rSBC} $year).SBC
            $stockCapex = 0.0
            if ($revision -ge 3) {
                if ($i -eq 0) { $stockCapex = $pay*$crHistory.CapitalizedPay/$crHistory.DirectPay }
                else {
                    $stockCapex = $pay*$zsHistory.CapitalizedPay/$zsHistory.TotalPay
                    $pay *= 1-$zsHistory.PayAmort/$zsHistory.TotalPay
                }
            }
            $sbc += $pay; $capitalizedPay += $stockCapex
            $cashCOGS += $biz.Sub*($rates.Hosting+$scenario.CostDrag*$ramp)+$biz.Service*$rates.Service+.34*$agentSales
            $salesCost += $standardSales*($rates.Sales+$scenario.SalesDrag*$ramp)+.080*$agentSales
            $research += $standardSales*$rates.Research+.110*$agentSales
            $admin += $standardSales*$rates.Admin+.027*$agentSales
            $spend = $sales*($rates.Capex+$scenario.CapDrag*$ramp)+.032*$agentSales+$stockCapex
            $purchase = $sales*$rates.Technology
            if ($scenario.Id -in 'D','E') { $purchase *= 1-.24*$ramp }
            if ($year -eq 1) { $purchase += $c.Fiddler }
            $dep = ($b.PPE+.50*$spend)*$rates.Dep
            $amort = ($b.Rights+.25*$purchase)*$rates.Amort
            $cashFees = $standardSales*$rates.Fee+.055*$agentSales
            $writeFee = ($b.Commissions+.50*$cashFees)*$rates.FeeDecay
            $b.PPE += $spend-$dep; $b.Rights += $purchase-$amort; $b.Commissions += $cashFees-$writeFee
            $b.Cash = $sales*$rates.MinCash; $b.AR = $sales*$rates.AR; $b.OtherAssets = $sales*$rates.OtherAssets
            $b.DefRev = $standardSales*($rates.Deferred-$scenario.BillDrag*$ramp)+.52*$agentSales
            $leaseRatio = $rates.Lease
            if ($revision -eq 0) { $leaseRatio *= [math]::Max(0.0, (5-$year)/4.0) }
            $b.OtherLiab = $sales*$rates.OtherLiab; $b.Lease = $sales*$leaseRatio; $b.ROU = .90*$b.Lease
            $rolled = Balance $b
            $assets += $rolled.Assets; $liability += $rolled.Liability; $endWorking += $rolled.Working; $endCapital += $rolled.Capital
            $capex += $spend; $da += $dep+$amort; $tech += $purchase; $fees += $cashFees; $feeAmort += $writeFee
            $i++
        }
        $ebit = $totalSales-($cashCOGS+$salesCost+$research+$admin+$sbc+$da+$feeAmort+$integration+$claim)+$saving
        $deltaWC = $endWorking-$working
        $other = $tech+$fees-$feeAmort
        if ($year -gt $scenario.Years-4) {
            $step = ($year-$scenario.Years+4)/4.0
            $normal = $perpetualGrowth/$baseR*[math]::Max(0.0,$ebit)*.76
            $add = $step*[math]::Max(0.0,$normal-($capex-$da+$deltaWC+$other))
            $core.Rights += $add; $other += $add; $assets += $add; $endCapital += $add
        }
        if ($null -ne $peak -and $year -gt $peak.Year) {
            $ebit = $peak.EBIT/$peak.Revenue*$totalSales
            $capex = $peak.Capex/$peak.Revenue*$totalSales; $da = $peak.DA/$peak.Revenue*$totalSales
            $endWorking = $peak.Working/$peak.Revenue*$totalSales; $deltaWC = $endWorking-$working
            $endCapital = $capital+$capex-$da+$deltaWC+$other
        }
        $investment = $capex-$da+$deltaWC+$other
        if ([math]::Abs($capital+$investment-$endCapital) -gt 1e-7) { throw "Investment roll $($scenario.Id) $year" }
        $coreNote = [math]::Min($debt,$crHistory.Face)
        $coreCoupon = switch ($year) { 1 {.03} 2 {.03} 3 {.03+.03*(307/365)} default {.06} }
        $interest = $coreNote*$coreCoupon+($debt-$coreNote)*.06
        if ($year -eq 2 -and $merged) {
            $targetNote = [math]::Min($debt-$coreNote,$zsHistory.Face)
            $interest -= $targetNote*.06*(1-157/366)
            if ($revision -ge 2) { $interest += $swapAtClose }
        }
        $profit = [math]::Max(0.0,$ebit-$interest)*$c.DomesticProfitShare
        $shield = [math]::Min($nol,$profit*$c.FederalNOLCap); $nol -= $shield
        $local = [math]::Min($state,$profit*$c.StateNOLCap); $state -= $local
        $fed = ($profit-$shield)*$c.TaxUS
        $usedCredit = [math]::Min($credit,$fed); $credit -= $usedCredit
        $positive = [math]::Max(0.0,$ebit-$interest)
        $cashTax = [math]::Max(($positive-$shield)*$c.TaxUS-$usedCredit+($positive-$local)*$c.TaxOther,
            ($totalSales-$targetSales)*$c.TaxFloorCR+$targetSales*$c.TaxFloorZS)
        $income = $ebit-$interest-$cashTax
        $borrowed = [math]::Max(-$debt,$borrowing*$investment)
        $owner = $income-$investment+$borrowed
        $equity += $income-$owner; $debt += $borrowed
        $ownership = if ($merged -and $year -gt 1) { $legacyShare } else { 1.0 }
        $incidental = 0.0; $working = $endWorking; $capital = $endCapital
        if ($merged -and $year -eq 1) {
            $assets += $targetClose.Assets; $liability += $targetClose.Liability
            $working += $targetClose.Working; $capital += $targetClose.Capital
            $debt += $zsHistory.Face; $equity += $targetClose.Capital-$zsHistory.Face
            $nol += $c.ZSNOL; $state += $c.ZSStateNOL
            $incidental = $legacyShare*$cashAtClose-(1-$legacyShare)*$excessAssets
        }
        if ([math]::Abs($capital-$debt-$equity) -gt 1e-7) { throw "Balance roll $($scenario.Id) $year" }
        $present += ($owner*$ownership+$incidental)/[math]::Pow(1+$discount,$year)
        [pscustomobject][ordered]@{
            Year=$year; Sub=$sub; Services=$services; ZS=$targetSales; Cross=$cross; AI=$ai; Revenue=$totalSales
            COGS=$cashCOGS; SalesCost=$salesCost; Research=$research; Admin=$admin; SBC=$sbc; FeeAmort=$feeAmort
            Integration=$integration; Claims=$claim; Saving=$saving; EBIT=$ebit; Margin=$ebit/$totalSales
            Interest=$interest; Tax=$cashTax; NI=$income; Capex=$capex; CapitalizedPay=$capitalizedPay; DA=$da; DWC=$deltaWC; Other=$other
            Investment=$investment; Borrow=$borrowed; Owner=$owner; Assets=$assets; Liab=$liability; Debt=$debt
            Equity=$equity; Working=$endWorking; NOA=$capital; LegacyNI=$income*$ownership
        }
    }
    $last = $rows[-1]
    $terminalOperating = $last.EBIT*(1+$perpetualGrowth)
    $terminalNOPAT = $terminalOperating*.76
    $terminalInterest = $debt*.06
    $netTerminal = $terminalNOPAT-$terminalInterest*.76
    $reinvest = $perpetualGrowth/$terminalR*$terminalNOPAT
    $extraDebt = $borrowing*$reinvest
    $terminalOwner = $netTerminal-$reinvest+$extraDebt
    $terminalValue = $terminalOwner/($discount-$perpetualGrowth)
    $terminalPresent = $terminalValue*$ownership/[math]::Pow(1+$discount,$scenario.Years)
    [pscustomobject]@{ Value=1000*($present+$terminalPresent+$excessAssets)/$entryShares; Rows=$rows
        ExplicitPV=$present; TerminalPV=$terminalPresent; TerminalNI=$netTerminal; TerminalBorrow=$extraDebt
        TerminalOwner=$terminalOwner; TerminalOperating=$terminalOperating; TerminalInterest=$terminalInterest
        TerminalInvestment=$reinvest; TerminalR=$terminalR; TerminalValue=$terminalValue }
}

$assets = .350 + .55*$crFiled.AR + .28*$crFiled.PPE + .24*($crFiled.Rights+$crFiled.Goodwill) + .08*$crFiled.OtherAssets
$claims = .750 + .22*$crFiled.DefRev + .85*$crFiled.OtherLiab + $crFiled.Lease + 1.25+.45+.25
$estate = ($assets-$claims)*1000/$shares/[math]::Pow(1+$discountRate,3)
if ([math]::Abs((Balance $crFiled).Capital-$bookCapital) -gt 1e-7) { throw 'Source control capital does not balance.' }
'L={0:F10}, opening excess={1:F9}, ownership={2:F10}, target capital={3:F9}, transfer={4:F9}' -f $baseBorrow,$excessAssets,$legacy,(Balance $targetBasis).Capital,$closeTransfer
'After ESPP shares {0:F6}, combined {1:F8}, L {2:P8}, closing cash {3:F9}' -f $updatedShares,$updatedCombinedShares,$updatedBorrow,(($updatedShares/$updatedCombinedShares)*($targetCash+$zsHistory.Options*$zsHistory.Strike/1000) -(1-$updatedShares/$updatedCombinedShares)*$excessAssets)
'Standalone Q3 run-rate {0:F6}, guided Q4 midpoint {1:F6}, guided FY28 net-add floor {2:F6}, swap cash proxy {3:F6}' -f ($crHistory.QuarterSales*4),(($crHistory.Q4Low+$crHistory.Q4High)/2),($crHistory.FY27NetNew*(1+$crHistory.FY28AddsGrowth)),$swapAtClose
$rebuilt = foreach ($scenario in $cases) {
    $old = Rebuild $scenario $discountRate $baseBorrow $null 0
    $lease = Rebuild $scenario $discountRate $baseBorrow $null 1
    $hedge = Rebuild $scenario $discountRate $baseBorrow $null 2
    $stockPay = Rebuild $scenario $discountRate $baseBorrow $null 3
    $espp = Rebuild $scenario $discountRate $updatedBorrow $null 4
    $now = Rebuild $scenario $discountRate $updatedBorrow $null 5
    $noMoat = $scenario.Clone(); $noMoat.R = 0.0
    $peak = $now.Rows | Sort-Object @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    if ($WriteTables) { $now.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$($scenario.Id).csv") -NoTypeInformation }
    [pscustomobject][ordered]@{Id=$scenario.Id; Name=$scenario.Name; P=$scenario.Probability; Old=$old.Value
        AfterLease=$lease.Value; AfterHedge=$hedge.Value; AfterStockPay=$stockPay.Value; AfterESPP=$espp.Value; New=$now.Value
        Down=(Rebuild $scenario ($discountRate-.01) $updatedBorrow $null 5).Value
        Up=(Rebuild $scenario ($discountRate+.01) $updatedBorrow $null 5).Value
        NoDebt=(Rebuild $scenario $discountRate 0 $null 5).Value
        Peak=(Rebuild $scenario $discountRate $updatedBorrow $peak 5).Value
        P1=$now.Rows[0].Revenue; P1NI=$now.Rows[0].LegacyNI; P2=$now.Rows[1].Revenue; P2NI=$now.Rows[1].LegacyNI
        P2TotalNI=$now.Rows[1].NI; P5=$now.Rows[4].Revenue; P10=$now.Rows[9].Revenue
        Gap5=$now.Rows[4].Revenue/$scenario.Goal5-1; Gap10=$now.Rows[9].Revenue/$scenario.Goal10-1
        ExplicitPV=$now.ExplicitPV; TerminalPV=$now.TerminalPV; TerminalInterest=$now.TerminalInterest
        TerminalInvestment=$now.TerminalInvestment; TerminalBorrow=$now.TerminalBorrow; TerminalNI=$now.TerminalNI
        TerminalOwner=$now.TerminalOwner; TerminalValue=$now.TerminalValue; PeakPeriod=$peak.Year
        TerminalDebt=$now.Rows[-1].Debt; TerminalR=$now.TerminalR; Horizon=$scenario.Years; Close=$scenario.Close
        LastMargin=$now.Rows[-1].Margin; TerminalNOPAT=$now.TerminalOperating*.76; ClosingShares=$updatedShares
        LastSales=$now.Rows[-1].Revenue; LastGrowth=$now.Rows[-1].Revenue/$now.Rows[-2].Revenue-1
        ValueWithoutTerminalMoat=if ($scenario.R -gt 0) { (Rebuild $noMoat $discountRate $updatedBorrow $null 5).Value } else { $now.Value }
        EstateAssets=$null; EstateClaims=$null; Unfloored=$null }
}
$updatedClaims = $claims-.85*$crHistory.ESPPPayroll
$updatedEstate = ($assets-$updatedClaims)*1000/$updatedShares/[math]::Pow(1+$discountRate,3)
$rebuilt += [pscustomobject]@{Id='F'; Name='Creditor Restructuring'; P=.01; Old=[math]::Max(0.0,$estate); New=[math]::Max(0.0,$estate);
    Down=0; Up=0; NoDebt=0; Peak=0; EstateAssets=$assets; EstateClaims=$updatedClaims; Unfloored=$updatedEstate }
if ($WriteTables) { $rebuilt | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation }
$rebuilt | Format-List
'F recovery assets {0:F6}, claims {1:F6}, unfloored {2:F6}' -f $assets,$updatedClaims,$updatedEstate
