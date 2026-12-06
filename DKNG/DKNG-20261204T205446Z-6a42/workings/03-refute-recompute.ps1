param([switch]$AllYears)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# Inputs extracted as literal driver arrays only. The 02 calculation is never invoked.
. (Join-Path $PSScriptRoot '03-refute-drivers.ps1')

$valuationDate = [datetime]'2026-12-04'
$yearEnd = [datetime]'2026-12-31'
$quarterStart = [datetime]'2026-09-30'
$stub = [decimal]($yearEnd-$valuationDate).Days / ($yearEnd-$quarterStart).Days
$elapsed = [decimal]1-$stub
$rate = [decimal]0.0508 + [decimal]0.0462
$growth = [decimal]0.035
$bookShares = [decimal]498.29109
$awards = [decimal]47.087
$shares = $bookShares + $awards
$loans = [decimal]591 + 700 + 945
$carryingDebt = [decimal]942.139 + 1251.341
$leverageShare = $carryingDebt / ($carryingDebt + [decimal]179.636)
$termInterest = [decimal]591 * [decimal]0.0554 + 700 * [decimal]0.0567
$quarterCash = [decimal]225 - [decimal]-34.449 - (16+18+3+60+10+45)
$investments = [decimal]46.572 + [decimal]9.127 + [decimal]7.059
$excess = [decimal]1100.921 + $elapsed*$quarterCash - 250 + $investments
$quarter2026 = @([decimal]1264.938,[decimal]595.847,[decimal]15,[decimal]155.841)
$quarter2026Costs = @([decimal]670,[decimal]381.177,[decimal]493,[decimal]107,[decimal]121,[decimal]80,[decimal]90)
$baseSales = [decimal]6450
$ordinaryTax = [decimal]0.265
$claim = [decimal]2.903 + [decimal]26.090
$tradable = [decimal]12.908
$netOperatingAssets = [decimal]90.734 + [decimal]809.503
$tradeAssetOpen = [decimal]100.449 + [decimal]121.519 - $tradable
$tradePayableOpen = [decimal]858.953 + [decimal]17.997 - [decimal]2.903
$otherOpAssets = [decimal]1597.647 + ([decimal]98.839 - [decimal]16.186) + [decimal]76.790 + [decimal]557.020 + [decimal]11.402
$otherOpLiabilities = [decimal]100.079 + ([decimal]141.700 - [decimal]26.090) + [decimal]1029.824 + [decimal]8.762 + [decimal]80.965
$openingAssets = $tradeAssetOpen + $tradable + $netOperatingAssets + $otherOpAssets + 250
$openingOperatingLiabilities = $tradePayableOpen + $otherOpLiabilities + $claim
$openingEquity = $openingAssets - $openingOperatingLiabilities - $loans

function Get-QuarterCost($c, $products, $perCost, [decimal]$bookTake, [decimal]$slotWin, [decimal]$promo,
    [decimal]$stateSports, [decimal]$stateCasino, [decimal]$totalSales) {
    $qBook = [decimal]$products[0] * [decimal]$c.Q4[0]
    $qCasino = [decimal]$products[1] * [decimal]$c.Q4[1]
    $qExchange = [decimal]$products[2] * [decimal]$c.Q4[2]
    $qOther = [decimal]$products[3] * [decimal]$c.Q4[3]
    $commonRatio = ($qBook+$qCasino+$qExchange+$qOther)/$totalSales
    @(
        ($qBook/$bookTake * ([decimal]0.0025+($bookTake+$promo)*$stateSports) + $qCasino/$slotWin*($slotWin+[decimal]0.004)*$stateCasino),
        ($qBook/$bookTake*[decimal]$c.SportVar + $qCasino*[decimal]$c.CasinoVar + $qExchange*[decimal]$c.ExchangeVar + $qOther/2),
        (($qBook+$qCasino+$qOther)*[decimal]$c.Marketing[0] + [decimal]$c.ExchangeAcq[0]*[decimal]$c.Q4[2]),
        ($perCost[3]*$commonRatio), ($perCost[4]*$commonRatio), ($perCost[5]*$commonRatio), ($perCost[6]*$commonRatio)
    )
}
function Measure-Operations($c,[int]$p,[bool]$fixStub) {
    $i=$p-1
    $phase = [decimal][math]::Min(4,$i)/4
    $sportTake = [decimal]$c.BookNet[$i]
    $sportGrossPromo = [decimal]0.024-[decimal]0.00055*[math]::Min($i,8)
    $casinoWin = [decimal]0.036-[decimal]0.00007*$i
    $sportTax = [decimal]$c.SportStateTax + [decimal]0.0075*$phase
    $casinoTax = [decimal]$c.CasinoTax + [decimal]0.0075*$phase
    $exchangeTake = @([decimal]0.05,[decimal]0.039,[decimal]0.033,[decimal]0.028,[decimal]0.0275)
    $exTake = $exchangeTake[[math]::Min(4,$i)] + [decimal]$c.ExchangeExtra
    if ($p -le 4) { $exTake -= $phase * [decimal]$c.ExchangeExtra }
    $exTake = [math]::Max([decimal]0.003,$exTake)
    $bookStake = 12*[decimal]$c.BookPayers[$i]*[decimal]$c.BookStake[$i]
    $legalCasinoStake = 12*[decimal]$c.CasinoPayers[$i]*(4500+15*$i)
    $exchangeStake = 1000*[decimal]$c.ExchangeStake[$i]
    $products = @(($bookStake*$sportTake),($legalCasinoStake*$casinoWin),($exchangeStake*$exTake),(442*[decimal]$c.OtherIndex[$i]))
    $reportedProducts = $products
    if ($p -eq 1) {
        $reportedProducts = for ($j=0; $j -lt 4; $j++) {
            [decimal]$c.FY27[$j]*(1-$stub*[decimal]$c.Q4[$j])+$stub*$quarter2026[$j]
        }
        $products = $reportedProducts
        if ($fixStub) { $products = @($c.FY27 | ForEach-Object { [decimal]$_ }) }
    }
    $b,$q,$x,$o=$products
    $sales=$b+$q+$x+$o
    $bookStake = $b/$sportTake
    $legalCasinoStake = $q/$casinoWin
    $tech = 250*(1+[decimal]0.036*$i)+[decimal]0.021*$sales
    $admin = 230*(1+[decimal]0.034*$i)+[decimal]0.020*$sales
    switch ($c.Name) {
        'State Gates' { $admin -= 20*$phase }
        'Broker Displacement' { $tech -= 36*$phase; $admin -= 25*$phase }
        'Wagering Retrenchment' { $tech -= 8*$i; $admin += 5*$i-50*$phase }
    }
    $directCosts = @(
        ($bookStake*([decimal]0.0025+($sportTake+$sportGrossPromo)*$sportTax)+$legalCasinoStake*($casinoWin+[decimal]0.004)*$casinoTax),
        ($bookStake*[decimal]$c.SportVar+$q*[decimal]$c.CasinoVar+$x*[decimal]$c.ExchangeVar+$o/2),
        (($b+$q+$o)*([decimal]$c.Marketing[$i]+[decimal]0.010*$phase)+[decimal]$c.ExchangeAcq[$i]),
        $tech,$admin,($sales*[decimal]$c.Da[$i]),($sales*[decimal]$c.Sbc[$i])
    )
    if ($p -eq 1) {
        if ($fixStub) {
            $q4Costs = Get-QuarterCost $c $products $directCosts $sportTake $casinoWin $sportGrossPromo $sportTax $casinoTax $sales
        } else {
            $q4sales = [decimal]0
            $yearSales = [decimal]0
            for ($j=0; $j -lt 4; $j++) {
                $q4sales += [decimal]$c.FY27[$j]*[decimal]$c.Q4[$j]
                $yearSales += [decimal]$c.FY27[$j]
            }
            $q4Costs = @($directCosts | ForEach-Object { $_*$q4sales/$yearSales })
        }
        for ($j=0; $j -lt 7; $j++) { $directCosts[$j] += $stub*($quarter2026Costs[$j]-$q4Costs[$j]) }
    }
    $b,$q,$x,$o=$reportedProducts
    $sales = $b+$q+$x+$o
    $costSum = [decimal]0
    foreach ($cost in $directCosts) { $costSum += $cost }
    [pscustomobject]@{ Rev=$sales; Book=$b; Casino=$q; Exchange=$x; Other=$o; Handle=$b/$sportTake
        ExHandle=$x/$exTake; GamingTax=$directCosts[0]; Delivery=$directCosts[1]; Marketing=$directCosts[2]
        Tech=$directCosts[3]; Admin=$directCosts[4]; DA=$directCosts[5]; SBC=$directCosts[6]; EBIT=$sales-$costSum
        CapRatio=[decimal]$c.Capex[$i]; PayRatio=[decimal]$c.Payable[$i] }
}
function Measure-CashTax([decimal]$income,$carry) {
    $positive = [math]::Max([decimal]0,$income)
    $fedLoss = [math]::Min($carry.Fed,[decimal]0.80*$positive)
    $stateLoss = [math]::Min($carry.State,[decimal]0.5*$positive)
    $fedTax = [decimal]0.21*($positive-$fedLoss)
    $stateTax = [decimal]0.055*($positive-$stateLoss)
    $fedCredit = [math]::Min($carry.FedCredit,$fedTax/2)
    $stateCredit = [math]::Min($carry.StateCredit,$stateTax/2)
    $loss = [math]::Max([decimal]0,-$income)
    $carry.Fed += $loss - $fedLoss
    $carry.State = [decimal]0.94*($carry.State-$stateLoss)+$loss
    $carry.FedCredit -= $fedCredit
    $carry.StateCredit -= $stateCredit
    [math]::Max([decimal]7,$fedTax+$stateTax-$fedCredit-$stateCredit)
}
function Measure-DebtCharge([decimal]$debt,[decimal]$coupon,[int]$year,[bool]$exactDates) {
    if ($year -eq 1) { return $termInterest }
    $noteRefinanced = [decimal]0.72
    $termOneOriginal = [decimal]0.25
    $termTwoOriginal = [decimal]0.70
    if ($exactDates) {
        $begin=$valuationDate.AddYears($year-1)
        $end=$valuationDate.AddYears($year)
        $days=($end-$begin).Days
        if ($year -eq 2) { $noteRefinanced=[decimal]($end-[datetime]'2028-03-15').Days/$days }
        if ($year -eq 6) { $termOneOriginal=[decimal]([datetime]'2032-03-04'-$begin).Days/$days }
        if ($year -eq 7) { $termTwoOriginal=[decimal]([datetime]'2033-08-25'-$begin).Days/$days }
    }
    if ($year -eq 2) { return $termInterest + ($debt-$loans + $noteRefinanced*945)*$coupon }
    if ($year -le 5) { return $termInterest + ($debt-1291)*$coupon }
    if ($year -eq 6) { return $debt*$coupon + 700*([decimal]0.0567-$coupon)+591*([decimal]0.0554-$coupon)*$termOneOriginal }
    if ($year -eq 7) { return $debt*$coupon + 700*([decimal]0.0567-$coupon)*$termTwoOriginal }
    $debt*$coupon
}
function Measure-Case($c,[decimal]$discount,[decimal]$funding,[bool]$freeze,[bool]$fixStub,[bool]$fixTerminal) {
    $debt = $loans
    $equity = $openingEquity
    $productive = $netOperatingAssets
    $claimsLeft = $claim
    $priorWC = $tradeAssetOpen+$tradable+250-$tradePayableOpen
    $federal = @{ Fed=[decimal]4300; State=[decimal]4400; FedCredit=[decimal]45; StateCredit=[decimal]13.9 }
    $compound = [decimal]1
    $pvExplicit = [decimal]0
    $coupon = [decimal]$c.Loan
    $frozen = Measure-Operations $c 5 $fixStub
    $rows = for ($year=1;$year -le 10;$year++) {
        $natural = Measure-Operations $c $year $fixStub
        $ratios = $natural
        if ($freeze -and $year -gt 5) { $ratios = $frozen }
        $sales=$natural.Rev
        $ratioScale = $sales/$ratios.Rev
        $ebit = $ratios.EBIT*$ratioScale
        $da = $ratios.DA*$ratioScale
        $capex = $ratios.CapRatio*$sales
        $collateralRate = [decimal]0.0015+[decimal]0.0001*$year
        if ($freeze -and $year -gt 5) { $collateralRate = [decimal]0.002 }
        $cashFloor=$sales*250/$baseSales
        $trade=$sales*[decimal]0.035
        $collateral=$ratios.ExHandle*$ratioScale*$collateralRate
        $payables=$ratios.PayRatio*$sales
        $wc=$cashFloor+$trade+$collateral-$payables
        $workingInvestment=$wc-$priorWC
        $access=$sales*[decimal]0.005
        $claimPaid=if ($year -lt 3) { [decimal]10 } elseif ($year -eq 3) { $claimsLeft } else { [decimal]0 }
        $otherInvestment=$access+$claimPaid
        $investment=$capex-$da+$workingInvestment+$otherInvestment
        $borrowing=$investment*$funding
        $interest=Measure-DebtCharge $debt $coupon $year $fixStub
        $tax=Measure-CashTax ($ebit-$interest) $federal
        $netIncome=$ebit-$interest-$tax
        $owner=$netIncome+$da-$capex-$workingInvestment-$otherInvestment+$borrowing
        $compound *= 1+$discount
        $partial=$owner/$compound
        $pvExplicit+=$partial
        $productive+=$capex+$access-$da
        $claimsLeft-=$claimPaid
        $debt+=$borrowing
        $equity+=$netIncome-$owner
        $paired=$sales/$baseSales-1
        $pairs=$paired*([decimal]557.020+[decimal]76.790)
        $assets=$otherOpAssets+$pairs+$productive+$cashFloor+$trade+$collateral
        $opLiab=$otherOpLiabilities+$pairs+$payables+$claimsLeft
        if ([math]::Abs($assets-$opLiab-$debt-$equity) -gt [decimal]0.00000001) { throw "Unbalanced $($c.Name) in period $year." }
        $priorWC=$wc
        [pscustomobject]@{ P=$year; Sales=$sales; Book=$natural.Book; Casino=$natural.Casino; Exchange=$natural.Exchange
            Other=$natural.Other; GamingTax=$ratios.GamingTax*$ratioScale; Delivery=$ratios.Delivery*$ratioScale
            Marketing=$ratios.Marketing*$ratioScale; Tech=$ratios.Tech*$ratioScale; Admin=$ratios.Admin*$ratioScale
            SBC=$ratios.SBC*$ratioScale; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NI=$netIncome; DA=$da
            Capex=$capex; WC=$workingInvestment; OtherInv=$otherInvestment; Borrow=$borrowing; Owner=$owner; PV=$partial
            Assets=$assets; Liabilities=$opLiab; Debt=$debt; Equity=$equity }
    }
    $last=$rows[9]
    $nextEbit=$last.EBIT*(1+$growth)
    $newR=if($c.Moat){[decimal]0.16}else{$discount}
    $nopat=$nextEbit*(1-$ordinaryTax)
    $tInvestment=$nopat*$growth/$newR
    $tBorrow=$funding*$tInvestment
    $tNet=($nextEbit-$coupon*$debt)*(1-$ordinaryTax)
    $tOwner=$tNet-$tInvestment+$tBorrow
    $gordon=$tOwner/($discount-$growth)
    $correctedDelta=[decimal]0
    if ($fixTerminal) {
        # P11 cash flow is unchanged. For P12 onward, interest uses the stock of debt actually issued.
        $correctedDelta = -$coupon*(1-$ordinaryTax)*($tBorrow-$growth*$debt)/($discount*($discount-$growth))
        $steadyDebt=$tBorrow/$growth
        $cashFlowAtSteadyLeverage=($nextEbit-$coupon*$steadyDebt)*(1-$ordinaryTax)-$tInvestment+$tBorrow
        $transition=$coupon*(1-$ordinaryTax)*($steadyDebt-$debt)/$discount
        if ([math]::Abs($cashFlowAtSteadyLeverage/($discount-$growth)+$transition-$gordon-$correctedDelta) -gt [decimal]0.000001) {
            throw 'Terminal independent closed forms disagree.'
        }
    }
    $tailPv=[decimal]0
    $tailCompound=$compound
    $futureEbit=$nextEbit
    $futureDebt=$debt
    $futureDebtIssued=$tBorrow
    $futureIncome=$nextEbit-$debt*$coupon
    for($n=11;$n -le 45 -and $futureIncome -gt 0;$n++){
        if ($federal.Fed+$federal.State+$federal.FedCredit+$federal.StateCredit -eq 0) { break }
        if ($n -gt 18) { $federal.StateCredit=[decimal]0 }
        $tailCompound*=1+$discount
        $forecastTax=Measure-CashTax $futureIncome $federal
        $taxBenefit=[math]::Max([decimal]0,$futureIncome*$ordinaryTax-$forecastTax)
        $tailPv += $taxBenefit/$tailCompound
        if ($fixTerminal) {
            $futureEbit*=1+$growth
            $futureDebt+=$futureDebtIssued
            $futureDebtIssued*=1+$growth
            $futureIncome=$futureEbit-$futureDebt*$coupon
        } else { $futureIncome*=1+$growth }
    }
    $pvTerm=($gordon+$correctedDelta)/$compound
    $raw=($pvExplicit+$pvTerm+$tailPv+$excess)/$shares
    [pscustomobject]@{ Name=$c.Name; Prob=[decimal]$c.Prob; Raw=$raw; Value=[math]::Max([decimal]0,$raw)
        PvExplicit=$pvExplicit; P11Ebit=$nextEbit; P11Nopat=$nopat; P11Investment=$tInvestment; P11Borrow=$tBorrow
        P11NI=$tNet; P11Owner=$tOwner; OpeningTermDebt=$debt; TerminalGordon=$gordon; TermInterestDelta=$correctedDelta
        PVTerminal=$pvTerm; PVTaxTail=$tailPv; Rows=$rows }
}

$factor=[decimal]1
1..2 | ForEach-Object {$factor *= 1+[decimal]0.10}
if (121/$factor -ne 100) { throw 'Known two-year check failed.' }
$published = @{ A=[decimal]34.097039245054798960663329363; B=[decimal]41.124600042716287001348049028
    C=[decimal]11.53201202735540499322503626; D=[decimal]4.1684534688396024106660265142 }
$eRaw = ([decimal]1350+200-$loans-150)/((1+$rate)*(1+$rate)*$shares)
$e = [pscustomobject]@{ name='Debt Restructuring'; probability=[decimal]0.02; fair_value=[decimal]0 }
$baseline = [ordered]@{}
$stubOnly = [ordered]@{}
$final = [ordered]@{}
$sum = [decimal]0.02
foreach ($id in $cases.Keys) {
    $c=$cases[$id]
    $baseline[$id]=Measure-Case $c $rate $leverageShare $false $false $false
    $stubOnly[$id]=Measure-Case $c $rate $leverageShare $false $true $false
    $final[$id]=Measure-Case $c $rate $leverageShare $false $true $true
    if ([math]::Abs($baseline[$id].Value-$published[$id]) -gt [decimal]0.000001) { throw "Baseline failed for $id expected $($published[$id]) got $($baseline[$id].Value)." }
    $sum+=[decimal]$c.Prob
}
if ([math]::Abs($sum-1) -gt [decimal]0.000000001) { throw 'Probability check failed.' }
$probWeighted = [decimal]0
$weightedStart = [decimal]0
$weightedStub = [decimal]0
$weightedPrinted = [decimal]0
$export = foreach($id in $cases.Keys) {
    $prob=[decimal]$cases[$id].Prob
    $probWeighted += $prob*$final[$id].Value
    $weightedStart += $prob*$baseline[$id].Value
    $weightedStub += $prob*$stubOnly[$id].Value
    $cents=[math]::Round($final[$id].Value,2,[MidpointRounding]::AwayFromZero)
    $weightedPrinted += $prob*$cents
    [pscustomobject]@{ name=$cases[$id].Name; probability=$prob; fair_value=$cents }
}
$export=@($export)+@($e)
$json=$export | ConvertTo-Json -Depth 3
$reparsed=ConvertFrom-Json -InputObject $json
if ($reparsed.Count -ne 5) { throw 'Incorrect JSON row count.' }
$jsonWeight=[decimal]0
$jsonProb=[decimal]0
foreach ($record in $reparsed) {
    if (Compare-Object @('name','probability','fair_value') @($record.PSObject.Properties.Name)) { throw 'Incorrect JSON fields.' }
    $jsonWeight += [decimal]$record.probability*[decimal]$record.fair_value
    $jsonProb += [decimal]$record.probability
}
if ($jsonProb -ne 1 -or $jsonWeight -ne $weightedPrinted -or [math]::Round($weightedPrinted,2) -ne [math]::Round($probWeighted,2)) { throw 'Published table check failed.' }
"r=$rate L=$leverageShare shares=$shares excess=$excess E unfloored=$eRaw"
"$openingAssets/$openingOperatingLiabilities/$loans/$openingEquity opening balance sheet"
"Weighted model=$weightedStart stub-only=$weightedStub final=$probWeighted from printed cents=$weightedPrinted"
foreach($id in $cases.Keys) {
    $a=$baseline[$id];$b=$stubOnly[$id];$z=$final[$id];$c=$cases[$id]
    '{0} | {1:F8} | {2:F8} | {3:F8} | P1 old EBIT {4:F3}, new {5:F3} | P5 {6:F3} P10 {7:F3}' -f $id,$a.Value,$b.Value,$z.Value,$a.Rows[0].EBIT,$z.Rows[0].EBIT,$z.Rows[4].Sales,$z.Rows[9].Sales
    '{0} | PV years {1:F3} | NOPAT {2:F3} | investment {3:F3} | debt10 {4:F3} | P11 NI {5:F3} | borrow {6:F3} | owner {7:F3} | Gordon {8:F3} | terminal adjustment {9:F3} | PV TV {10:F3} | PV tax tail {11:F3}' -f $id,$z.PvExplicit,$z.P11Nopat,$z.P11Investment,$z.OpeningTermDebt,$z.P11NI,$z.P11Borrow,$z.P11Owner,$z.TerminalGordon,$z.TermInterestDelta,$z.PVTerminal,$z.PVTaxTail
    $low=Measure-Case $c ($rate-[decimal]0.01) $leverageShare $false $true $true
    $high=Measure-Case $c ($rate+[decimal]0.01) $leverageShare $false $true $true
    $noBorrow=Measure-Case $c $rate 0 $false $true $true
    $held=Measure-Case $c $rate $leverageShare $true $true $true
    '{0} sensitivities {1:F2} {2:F2} {3:F2} {4:F2}' -f $id,$low.Value,$high.Value,$noBorrow.Value,$held.Value
    $visible=@($z.Rows[0],$z.Rows[1])
    if($AllYears){$visible=$z.Rows}
    foreach ($x in $visible) {
        '| {0} | {1:F1} | {2:F1}/{3:F1}/{4:F1}/{5:F1}/{6:F1}/{7:F1}/{8:F1} | {9:F1} | {10:F1}/{11:F1} | {12:F1} | {13:F1}/{14:F1}/{15:F1} | {16:F1} | {17:F1} | {18:F1} | {19:F1}/{20:F1}/{21:F1}/{22:F1} |' -f $x.P,$x.Sales,$x.GamingTax,$x.Delivery,$x.Marketing,$x.Tech,$x.Admin,$x.DA,$x.SBC,$x.EBIT,$x.Interest,$x.Tax,$x.NI,$x.Capex,$x.WC,$x.OtherInv,$x.Borrow,$x.Owner,$x.PV,$x.Assets,$x.Liabilities,$x.Debt,$x.Equity
    }
}
foreach($period in 1..2){
    $rev=[decimal]0;$ni=[decimal]0
    foreach($id in $cases.Keys){
        $rev+=$final[$id].Rows[$period-1].Sales*$final[$id].Prob
        $ni+=$final[$id].Rows[$period-1].NI*$final[$id].Prob
    }
    "Weighted P$period revenue=$rev net income=$ni EPS=$($ni/$shares)"
}
$json
