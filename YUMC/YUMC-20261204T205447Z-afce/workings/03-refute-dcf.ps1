[CmdletBinding()]
param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Read editable assumptions and filing inputs only. The forecast and values are rebuilt.
$Cases.G6 = @{
    Name='Spin-off Indemnity'; Probability=[decimal]'.01'; Target5=19200; Target10=25600
    ReturnR=[decimal]'.14'; TaxCharge=350; PaymentYear=2
}
$newAuditProbability = [decimal]'.04'
$rate = $Rates.Treasury+$Rates.ERP
$g = $Rates.Growth
$q4Remain = [decimal]27/92
$q4Elapsed = [decimal]65/92
$q4Shares = @{Revenue=[decimal]'.235'; Profit=[decimal]'.145'; Capex=[decimal]'.32'; DA=[decimal]'.25'}
$df = [decimal]1/[decimal]'1.10'
if ([decimal]::Round(121*$df*$df,12) -ne 100 -or 100+20-30-4-2+8 -ne 92) { throw 'Decimal checks failed.' }
$liquid = [decimal]$Latest.Cash+$Latest.ShortDeposits+$Latest.LongDeposits
$debt0 = [decimal]$Latest.Debt+$Latest.FinanceLeases
$reserve = [decimal]$CashBridge.MinOperatingCash
$icSep = [decimal]$Latest.BookEquity+$debt0+$Latest.CurrentDividendPayable-$liquid+$reserve+$Latest.RestrictedDeposit-$Latest.Investments
$leverage = $debt0/$icSep
$wcSep = [decimal]$Latest.Receivables+$Latest.Inventory+$Latest.Prepaid-$Latest.InterestReceivable-
    ($Latest.PayablesAndAccruals-$Latest.CurrentRent-$Latest.CurrentFinanceLease-$Latest.CapexAccrual-$Latest.CurrentDividendPayable)
$ebitQ4 = [decimal]$Q4.KProfit+$Q4.PProfit+$Q4.OProfit+$Q4.CorpProfit
$investmentQ4 = [decimal]$Q4.Capex-$Q4.DA+$Q4.WC+$Q4.Other
$stubPayout = (($ebitQ4*(1-$Economics.Nci)-$Q4.CashInterest)*(1-$Economics.Tax)-
    $investmentQ4*(1-$Economics.Nci))*$q4Elapsed
$liquidExcess = $liquid-$reserve-$Latest.RestrictedDeposit+$stubPayout-$CashBridge.PostSeptemberBuybacks-
    $CashBridge.SeptemberDividendPaid-$CashBridge.DecemberDividend
$excess = $liquidExcess*(1-$CashBridge.RemittanceRate)+$CashBridge.InvestmentRecovery
$fixed0 = [decimal]$Latest.PpAndE+($Q4.Capex-$Q4.DA)*$q4Elapsed
$wc0 = $wcSep+$Q4.WC*$q4Elapsed
$other0 = $icSep-$reserve-$Latest.PpAndE-$wcSep+$Q4.Other*$q4Elapsed
$minority0 = [decimal]$Latest.MinorityBook+$investmentQ4*$q4Elapsed*$Economics.Nci
$ic0 = $reserve+$fixed0+$wc0+$other0
$equity0 = $ic0-$minority0-$debt0
$fy26Revenue = [decimal]$Q4.K+$Q4.P+$Q4.O+$Q4.Corp+$NineMonths.K+$NineMonths.P+$NineMonths.O+$NineMonths.Corp
$icSep25 = [decimal]6386+29+55+94-((648+1495+596)-350-(28+34)+379)
$ttmNopat = ([decimal]1290+1246-1103)*(1-$Economics.Tax)
$ttmRoc = $ttmNopat/(($icSep25+$icSep)/2)
$lines = @('K','P','O','Corp','KProfit','PProfit','OProfit','CorpProfit','Capex','DA','Other')

function Build-Fiscal([string]$id, [bool]$bridgeOwnership) {
    $case = $Cases[$id]
    if ($id -in @('G5','G6')) { $case = $Cases.G1 }
    $sites = $Year26Stores.Clone()
    $ownedShare = @{K=1-$sites.FK; P=1-$sites.FP; A=[decimal]'.80'}
    $orders = @{}
    $price = @{}
    foreach ($brand in @('K','P','A')) {
        $orders[$brand] = [decimal]$Economics[$brand].T
        $price[$brand] = [decimal]$Economics[$brand].Ticket
    }
    $fixed = [decimal]$Latest.PpAndE+$Q4.Capex-$Q4.DA
    for ($i=0; $i -lt 10; $i++) {
        $row = @{}
        $franchiseSales = [decimal]0
        $retailSales = [decimal]0
        $openingCapex = [decimal]0
        $ownedChanges = [decimal]0
        $foodTotal = [decimal]0
        $laborTotal = [decimal]0
        $occupancyTotal = [decimal]0
        $royaltyTotal = [decimal]0
        foreach ($brand in @('K','P','A')) {
            $e = $Economics[$brand]
            $rentShare = [decimal]0
            $royaltyRate = [decimal]0
            if ($brand -eq 'A') {
                $endSites = [decimal]0
                if ($id -eq 'G4') { $endSites = [decimal]$case.A[$i] }
                $endShare = [decimal]'.8'-[decimal]'.01'*($i+1)
                $orders[$brand] *= [decimal]'1.006'
                $price[$brand] *= [decimal]'1.01'
                $costShift = [decimal]'.018'-[decimal]'.013'*([decimal]($i+1)/10)
                $closeRate = [decimal]'.025'
            } else {
                $endSites = [decimal]$case[$brand][$i]
                $endShare = 1-[decimal]$case["F$brand"][$i]
                $orders[$brand] *= 1+[decimal]$case["$($brand)Traffic"][$i]
                $price[$brand] *= 1+[decimal]$case["$($brand)Ticket"][$i]+$Economics.AuvDelta*(1-$q4Remain*$q4Shares.Revenue)
                $costShift = [decimal]$case["Cost$brand"][$i]
                $closeRate = [decimal]$Economics["$($brand)Closure"]
                $rentShare = [decimal]$Economics["RentFixed$brand"]
                if ($brand -eq 'K') { $royaltyRate = $Economics.RoyaltyK }
            }
            $startSites = [decimal]$sites[$brand]
            $average = ($startSites+$endSites)/2
            if ($bridgeOwnership) {
                $ownedStart = $startSites*$ownedShare[$brand]
                $ownedEnd = $endSites*$endShare
                $ownedAverage = ($ownedStart+$ownedEnd)/2
                $ownedChange = $ownedEnd-$ownedStart
                $builds = [math]::Max([decimal]0,$ownedChange+$closeRate*$ownedAverage)
            } else {
                $ownedAverage = $average*$endShare
                $buildShare = $endShare
                if ($brand -ne 'A') { $buildShare = [math]::Max([decimal]'.46',$endShare-[decimal]'.16') }
                $builds = [math]::Max([decimal]0,$endSites-$startSites+$average*$closeRate)*$buildShare
                $ownedChange = $builds-$average*$closeRate*$endShare
            }
            $auv = $orders[$brand]*$price[$brand]/1000
            $retail = $ownedAverage*$auv
            $franchise = ($average-$ownedAverage)*$auv*$Economics.FranchiseVolume
            $fee = $franchise*$e.FranchiseFee
            $supply = $franchise*$e.DirectSupply
            $food = $retail*($e.Food+$costShift*[decimal]'.32')
            $labor = $retail*($e.Labor+$costShift*[decimal]'.44')
            $format = [decimal]'.010'
            if ($id -eq 'G3') { $format = [decimal]'.014' }
            $fixedRent = $ownedAverage*$e.T*$e.Ticket/1000*$rentShare*(1+[decimal]'.007'*$i)*(1-$format*$i)
            $occupancy = $fixedRent+$retail*($e.Occ-$rentShare+$costShift*[decimal]'.24')
            $royalty = ($retail+$franchise)*$royaltyRate
            $row[$brand] = $retail+$fee+$supply
            $row["$($brand)Profit"] = $retail+$fee+$supply*$Economics.DirectSupplyMargin-$food-$labor-$occupancy-
                $royalty-$row[$brand]*$e.GA-$franchise*[decimal]'.006'-$retail*[decimal]'.0025'
            $openingCapex += $builds*$e.Build*(1+[decimal]'.0125'*$i)
            $ownedChanges += $ownedChange
            $franchiseSales += $franchise
            $retailSales += $retail
            $foodTotal += $food
            $laborTotal += $labor
            $occupancyTotal += $occupancy
            $royaltyTotal += $royalty
            $sites[$brand] = $endSites
            $ownedShare[$brand] = $endShare
        }
        $otherAverage = ([decimal]$sites.O+$case.O[$i])/2
        $otherRetail = $otherAverage*$Economics.OtherOwnedFraction*$Economics.OtherCompanyAuv
        $otherBase = ($otherRetail+$otherAverage*$Economics.OtherFranchiseAndRetailPerUnit)*(1+[decimal]'.012'*$i)
        $delivery = $franchiseSales*$Economics.OtherFranchiseServices
        $row.O = $otherBase+$delivery+$row.A
        $row.OProfit = $otherBase*$Economics.OtherMargin+$delivery*$Economics.DirectSupplyMargin+$row.AProfit
        $row.Corp = $franchiseSales*$Economics.CorpSupply
        $sales = $row.K+$row.P+$row.O+$row.Corp
        $exitCost = [decimal]0
        if ($id -eq 'G4') { $exitCost = [decimal]$case.Relaunch[$i] }
        $row.CorpProfit = $row.Corp*$Economics.CorpSupplyMargin-
            $Economics.CorpNetGandA*(1+$Economics.CorpGrowthElasticity*($sales/$fy26Revenue-1))-$exitCost
        $system = $franchiseSales+$retailSales+$otherBase
        $row.Capex = $openingCapex+($retailSales+$otherRetail)*$Economics.MaintainCapex+
            $system*$Economics.CorpCapexSystemRatio+$otherAverage*[decimal]'.006'
        if ($id -eq 'G2' -and $i -lt 5) { $row.Capex += ($retailSales+$otherRetail)*[decimal]'.0025' }
        if ($id -eq 'G4' -and $i -ge 1 -and $i -le 3) { $row.Capex += $exitCost*[decimal]'.3' }
        $row.DA = [math]::Min($fixed+$row.Capex,$fixed*$Economics.DABeginningCapital+$row.Capex*$Economics.DACurrentCapex)
        $row.Other = $ownedChanges*$Economics.LeaseDepositsPerOwnedSite
        $row.Food = $foodTotal
        $row.Labor = $laborTotal
        $row.Occupancy = $occupancyTotal
        $row.Royalty = $royaltyTotal
        $fixed += $row.Capex-$row.DA
        if ($id -eq 'G4' -and ($i+1) -eq $case.DisposalPeriod) { $fixed -= $case.FixedAssetsSold }
        $sites.O = $case.O[$i]
        $row
    }
}

function Value-Case([string]$id,[int]$stage,[decimal]$discountRate,[string]$sensitivity='Base') {
    $case = $Cases[$id]
    $probability = $case.Probability
    if ($id -eq 'G5' -and $stage -ge 4) { $probability = $newAuditProbability }
    $factor = [decimal]1/(1+$discountRate)
    if ($id -eq 'D1') {
        $recover = [decimal]0
        $assetNames = @{Cash='CashAndDeposits';Investment='OtherInvestments';Current='OperatingCurrent';Fixed='Fixed';Brand='Trademarks';Other='Other'}
        foreach ($key in $assetNames.Keys) { $recover += [decimal]$Recovery[$assetNames[$key]]*$Recovery["$($key)Recovery"] }
        $senior = [decimal]$Recovery.Debt+$Recovery.TradeAndOtherClaims+$Recovery.LeaseAndExitClaims+$Recovery.ProcessCosts+$Recovery.TaxAndPriority
        $raw = ($recover-$senior)*$factor/$Shares
        return [pscustomobject]@{ID=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Probability=$probability; Rows=@()}
    }
    $fiscal = @(Build-Fiscal $id ($stage -ge 1))
    $debt = $debt0
    $cash = $reserve
    $trade = $wc0
    $fixed = $fixed0
    $other = $other0
    $minority = $minority0
    $equity = $equity0
    $priorRevenue = $fy26Revenue
    $renewalAssets = [decimal]0
    $discount = [decimal]1
    $pv = [decimal]0
    $rows = @()
    for ($n=1; $n -le 10; $n++) {
        $row = @{}
        foreach ($line in $lines) {
            $q = $q4Shares.Revenue
            if ($stage -ge 3) {
                if ($line -like '*Profit') { $q = $q4Shares.Profit }
                if ($line -eq 'Capex') { $q = $q4Shares.Capex }
                if ($line -eq 'DA') { $q = $q4Shares.DA }
            }
            $prior = [decimal]$Q4[$line]*$q4Remain
            if ($n -gt 1) { $prior = [decimal]$fiscal[$n-2][$line]*$q*$q4Remain }
            $row[$line] = $prior+[decimal]$fiscal[$n-1][$line]*(1-$q*$q4Remain)
        }
        $revenue = $row.K+$row.P+$row.O+$row.Corp
        $ebit = $row.KProfit+$row.PProfit+$row.OProfit+$row.CorpProfit
        $cashNext = $reserve*(1+[decimal]'.012'*$n)
        $tradeRatio = $Economics.NetWC
        if ($n -le 3) { $tradeRatio += ($wc0/$fy26Revenue-$tradeRatio)*([decimal](3-$n)/3) }
        $capex = $row.Capex
        $da = $row.DA
        $addedCapex = [decimal]0
        $addedDA = [decimal]0
        if ($sensitivity -eq 'Freeze' -and $n -gt 6) {
            $anchor = $rows[5]
            foreach ($line in @('KProfit','PProfit','OProfit','CorpProfit')) { $row[$line] = $anchor.$line*$revenue/$anchor.Revenue }
            $ebit = $row.KProfit+$row.PProfit+$row.OProfit+$row.CorpProfit
            $capex = $anchor.GrossCapex*$revenue/$anchor.Revenue
            $da = $anchor.GrossDA*$revenue/$anchor.Revenue
            $tradeRatio = $anchor.Trade/$anchor.Revenue
        } elseif ($n -gt 6) {
            $openingDA = $renewalAssets*$Economics.DABeginningCapital
            $da += $openingDA
            $rateOfNeed = $g/[decimal]$case.ReturnR*(1-$Economics.Tax)
            $divisor = 1-$Economics.DACurrentCapex
            if ($stage -ge 2) {
                $ebit -= $openingDA
                $divisor += $rateOfNeed*$Economics.DACurrentCapex
            }
            $netSpendGap = $rateOfNeed*$ebit-($revenue*$tradeRatio+$cashNext)*$g-$row.Other-($capex-$da)
            $addedCapex = [math]::Max([decimal]0,$netSpendGap/$divisor)*([decimal]($n-6)/4)
            $currentDA = $addedCapex*$Economics.DACurrentCapex
            $addedDA = $openingDA+$currentDA
            $capex += $addedCapex
            $da += $currentDA
            $renewalAssets += $addedCapex-$addedDA
            if ($stage -ge 2) {
                $ebit -= $currentDA
                $row.CorpProfit -= $addedDA
            }
        }
        $event = [decimal]0
        $soldFixed = [decimal]0
        $soldOther = [decimal]0
        $soldMinority = [decimal]0
        $forcedPaydown = [decimal]0
        $minorityRate = $Economics.Nci
        if ($id -eq 'G4' -and $n -ge $case.DisposalPeriod) {
            $minorityRate /= 3
            if ($n -eq $case.DisposalPeriod) {
                $event = [decimal]$case.Proceeds
                $soldFixed = [decimal]$case.FixedAssetsSold
                $soldOther = [decimal]$case.OtherAssetsSold
                $soldMinority = [decimal]$case.NciBookSold
                $forcedPaydown = [decimal]$case.NetFinancingRepayment
            }
        }
        if ($id -in @('G5','G6') -and $n -eq $case.PaymentYear) { $event = -[decimal]$case.TaxCharge }
        $tradeNext = $tradeRatio*$revenue
        $wcUse = $tradeNext-$trade+$cashNext-$cash
        $interest = $debt*$Economics.BorrowRate
        $tax = [math]::Max([decimal]0,($ebit-$interest)*$Economics.Tax)
        $minorityIncome = [math]::Max([decimal]0,$ebit*(1-$Economics.Tax)*$minorityRate)
        $ni = $ebit-$interest-$tax-$minorityIncome
        $commonPart = 1-$minorityRate
        $investment = $capex-$da+$wcUse+$row.Other
        $borrow = $leverage*$investment*$commonPart
        if ($sensitivity -eq 'NoBorrow') { $borrow = [math]::Min([decimal]0,$borrow) }
        $borrow -= $forcedPaydown
        $payout = $ni+($da-$capex-$wcUse-$row.Other)*$commonPart+$borrow+$event
        $discount *= $factor
        $pv += $payout*$discount
        $debt += $borrow
        $cash = $cashNext
        $trade = $tradeNext
        $fixed += $capex-$da-$soldFixed
        $other += $row.Other-$soldOther
        $minority += $investment*$minorityRate-$soldMinority
        $equity += $ni+$event-$soldFixed-$soldOther+$soldMinority-$payout
        $ic = $cash+$trade+$fixed+$other
        if ([math]::Abs($ic-$debt-$minority-$equity) -gt [decimal]'.00000001') { throw "Balance check $id P$n" }
        $rows += [pscustomobject]@{
            Period=$n; K=$row.K; P=$row.P; O=$row.O; Corp=$row.Corp
            KProfit=$row.KProfit; PProfit=$row.PProfit; OProfit=$row.OProfit; CorpProfit=$row.CorpProfit
            Revenue=$revenue; Growth=$revenue/$priorRevenue-1; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$tax; MinorityIncome=$minorityIncome; NI=$ni
            DA=$da*$commonPart; Capex=$capex*$commonPart; WC=$wcUse*$commonPart; OtherInvestment=$row.Other*$commonPart
            Borrow=$borrow; Event=$event; FCFE=$payout; PV=$payout*$discount
            GrossCapex=$capex; GrossDA=$da; RenewalCapex=$addedCapex; RenewalDA=$addedDA
            IC=$ic; Debt=$debt; Cash=$cash; Trade=$trade; Fixed=$fixed; NetOther=$other
            Minority=$minority; Equity=$equity; Check=$ic-$debt-$minority-$equity; CommonPart=$commonPart
        }
        $priorRevenue = $revenue
    }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEBIT = $last.EBIT*(1+$g)
    $nopat = $terminalEBIT*(1-$Economics.Tax)*$last.CommonPart
    $terminalNI = $nopat-$debt*$Economics.BorrowRate*(1-$Economics.Tax)
    $terminalInvestment = $g/[decimal]$case.ReturnR*$nopat
    $terminalBorrow = $leverage*$terminalInvestment
    if ($sensitivity -eq 'NoBorrow') { $terminalBorrow = [decimal]0 }
    $terminalPayout = $terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalPayout/($discountRate-$g)
    $raw = ($pv+$terminalValue*$discount+$excess)/$Shares
    [pscustomobject]@{
        ID=$id; Raw=$raw; Value=[math]::Max([decimal]0,$raw); Probability=$probability; Rows=$rows
        ExplicitPV=$pv; TerminalPV=$terminalValue*$discount; Excess=$excess; TerminalValue=$terminalValue
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$nopat; TerminalNI=$terminalNI
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalFCFE=$terminalPayout
    }
}

'Rate={0:P2}; shares={1:N6}; L={2:P6}; opening IC={3:N4}; stub CF={4:N4}; excess={5:N4}' -f
    $rate,$Shares,$leverage,$ic0,$stubPayout,$excess
'Historical exact Sep25 capital={0:N2}; Sep-to-Sep TTM ROIC={1:P4}' -f $icSep25,$ttmRoc
$log = foreach ($stage in 0..4) {
    foreach ($id in $Cases.Keys) {
        if ($id -eq 'G6' -and $stage -lt 4) { continue }
        $case = Value-Case $id $stage $rate
        [pscustomobject]@{Stage=$stage; ID=$id; Prob=$case.Probability; Value=$case.Value; Raw=$case.Raw}
    }
}
$log | Format-Table Stage,ID,Prob,@{N='Value';E={'{0:N6}' -f $_.Value}},@{N='Raw';E={'{0:N6}' -f $_.Raw}} -AutoSize
$final = foreach ($id in $Cases.Keys) { Value-Case $id 4 $rate }
$sens = foreach ($id in $Cases.Keys) {
    [pscustomobject]@{
        ID=$id; Lower=(Value-Case $id 4 ($rate-[decimal]'.01')).Value; Higher=(Value-Case $id 4 ($rate+[decimal]'.01')).Value
        NoBorrow=(Value-Case $id 4 $rate 'NoBorrow').Value; Freeze=(Value-Case $id 4 $rate 'Freeze').Value
    }
}
foreach ($stage in 0..4) {
    $weight = [decimal]0
    $total = [decimal]0
    $rounded = [decimal]0
    foreach ($item in ($log | Where-Object Stage -eq $stage)) {
        $weight += $item.Prob
        $total += $item.Prob*$item.Value
        $rounded += $item.Prob*[decimal]::Round($item.Value,2,[MidpointRounding]::AwayFromZero)
    }
    if ([math]::Abs($weight-1) -gt [decimal]'.000000001') { throw 'Probability check.' }
    'Stage {0} weighted {1:N8}; from printed values {2:N8}' -f $stage,$total,$rounded
}
if ($WriteTables) {
    $log | Export-Csv (Join-Path $PSScriptRoot '03-refute-waterfall.csv') -NoTypeInformation -Encoding UTF8
    $sens | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation -Encoding UTF8
    $final | Select-Object -Property * -ExcludeProperty Rows |
        Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    foreach ($case in $final) {
        if ($case.ID -eq 'D1') { continue }
        $case.Rows | Export-Csv (Join-Path $PSScriptRoot ('03-refute-'+$case.ID+'.csv')) -NoTypeInformation -Encoding UTF8
    }
}
