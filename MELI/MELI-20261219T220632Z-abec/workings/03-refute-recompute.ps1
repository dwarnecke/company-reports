param([switch]$Export, [switch]$LegacyOnly, [decimal]$CideRate = 0.05d)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Forecast driver sheet above only. No model functions or modeled schedules are used as inputs.
# Filed dollars in billions, SEC 2025 10-K and September 2026 10-Q.
$filed = @{ FY25=28.893d; Nine25=20.134d; Nine26=29.764d; GrossLoan=17.884d; Allowance=4.844d;
    Assets=57.254d; Equity=8.200d; CurrentDebt=6.909d; LongDebt=6.281d; Securitized=4.164d;
    Certificates=(2.109d+0.974d+0.036d); SellerFunds=1.248d; Eligible=(4.010d+2.740d+1.376d);
    NetPayments=(9.200d-5.464d-0.165d); Plant=3.009d; Restricted=14.559d;
    BasicShares=50696802; QBasic=50696994; QDiluted=50697106; Q3Revenue=10.750d; Q3EBIT=0.676d;
    FY25EBIT=3.201d; Nine25EBIT=2.312d; Nine26EBIT=1.970d; FY25NI=1.997d; Nine25NI=1.438d; Nine26NI=1.331d }
$rate = 0.0498d + 0.0462d
$shares = ([decimal]$filed.BasicShares+$filed.QDiluted-$filed.QBasic)/1000000000d
$growth = 0.035d
$interestRate = 0.064d
$brazilTaxShield = 0.34d
$cideStart = [datetime]'2027-04-01'
$stub = 12d/92d
$portions = @(0d, 0d, 0d, 0d, 0d)
$latest = [datetime]'2026-12-19'
$operatingFunding = $filed.Securitized + $filed.Certificates
$septDebt = $filed.CurrentDebt + $filed.LongDebt - $operatingFunding
$septExcess = $filed.Eligible - 3.600d
$septCapital = $filed.Equity + $septDebt - $septExcess
$leverage = $septDebt / $septCapital
$checkTolerance = 0.000000001d

function Curve([decimal]$from, [decimal]$to, [decimal]$point) {
    (1d-$point)*$from + $point*$to
}

function Assert-Equal([decimal]$left, [decimal]$right, [string]$label) {
    if ([math]::Abs($left-$right) -gt $checkTolerance) { throw "$label : $left vs $right" }
}

Assert-Equal (1.10d*1.10d) 1.21d 'Known compounding check'
Assert-Equal ((121d/(1.10d*1.10d))) 100d 'Known discounting check'

$seeds = foreach ($country in $Geography) {
    $q4 = @(); $fy = @()
    for ($i=0; $i -lt 5; $i++) {
        $q4 += (([decimal]$country.FY25[$i]-[decimal]$country.Nine25[$i])*(1d+[decimal]$country.Q4Growth[$i]))
        $fy += ([decimal]$country.Nine26[$i]+$q4[$i])
        $portions[$i] += $fy[$i]
    }
    @{ Country=$country; Q4=$q4; FY=$fy }
}
$annualRevenue = 0d
foreach ($amount in $portions) { $annualRevenue += $amount }
$q4Revenue = $annualRevenue-$filed.Nine26
$fyGMV = 63.694d + (65.037d-45.131d)*1.35d
$fyTPV = 188.351d + (188.105d-132.394d)*1.38d
$septemberNetLoans = $filed.GrossLoan-$filed.Allowance
$septemberLoanFunding = $operatingFunding-$filed.SellerFunds
$septemberPayment = $filed.NetPayments-$filed.SellerFunds
$septemberCommerceWC = 1.467d-3.667d
$otherOperating = $septCapital-$filed.Plant-3.600d-$septemberNetLoans+$septemberLoanFunding-$septemberPayment-$septemberCommerceWC
$openingGross = Curve $filed.GrossLoan 20.600d (1d-$stub)
$openingAllowance = $filed.Allowance/$filed.GrossLoan*$openingGross
$openingLoanFunding = $septemberLoanFunding + ($openingGross-$filed.GrossLoan)*0.35d
$openingNetLoan = $openingGross-$openingAllowance-$openingLoanFunding
$openingAssets = @{
    Plant=$filed.Plant+0.290d*(1d-$stub); Commerce=$septemberCommerceWC-0.200d*(1d-$stub)
    Payment=$septemberPayment+0.240d*(1d-$stub); Reserve=3.600d+0.080d*(1d-$stub)
    Other=$otherOperating-0.090d*(1d-$stub); Loans=$openingNetLoan
}
$openCapital = 0d
foreach ($value in $openingAssets.Values) { $openCapital += $value }
$stubInvestment = $openCapital-$septCapital
$stubBorrow = $leverage*$stubInvestment
$stubIncome = ($q4Revenue*0.06d-$septDebt*$interestRate/4d)*0.745d*(1d-$stub)
$excess = $septExcess+$stubIncome-$stubInvestment+$stubBorrow
$openingDebt = $septDebt+$stubBorrow

function Test-Scenario([string]$id, [decimal]$discount, [bool]$borrow, [bool]$held, [int]$stage) {
    $case = $Paths[$id]
    $debtWeight = 0d
    if ($borrow) { $debtWeight = $leverage }
    $df = 1d
    if ($id -eq 'E') {
        $residualAssets = $filed.Assets-$filed.Restricted-$septemberNetLoans-9.200d-$filed.Eligible-$filed.Plant
        $recoveries = $filed.Restricted + 0.90d*$filed.Eligible + 0.62d*$septemberNetLoans + 0.83d*9.200d + 0.30d*$filed.Plant + 0.37d*$residualAssets
        $claims = $filed.Assets-$filed.Equity-0.385d-1.482d+0.700d
        foreach ($period in 1..3) { $df *= 1d+$discount }
        $raw = ($recoveries-$claims)/$df/$shares
        return @{ Value=[math]::Max(0d,$raw); Raw=$raw; Recoveries=$recoveries; Claims=$claims }
    }

    $volumes = foreach ($seed in $seeds) {
        $name = $seed.Country.Name
        $baseGMV = $fyGMV*($seed.FY[0]+$seed.FY[1])/($portions[0]+$portions[1])
        $basePay = $fyTPV*$seed.FY[2]/$portions[2]
        $baseWallet = $WalletBase[$name]
        $baseLoans = 20.600d*$seed.FY[3]/$portions[3]
        $baseTPC = $baseGMV-$seed.FY[1]
        @{ Source=$seed; Name=$name; Items=$baseGMV/26.50d; Ticket=26.50d; TPV=$basePay;
           Wallet=$baseWallet; Loans=$baseLoans; LastActualLoan=$baseLoans;
           Fee=($seed.FY[0]-0.047d*$baseGMV)/$baseTPC-0.024d;
           Merch=$seed.FY[1]/$baseGMV; AcquireYield=0.73d*$seed.FY[2]/$basePay;
           WalletYield=0.27d*$seed.FY[2]/$baseWallet; DeviceYield=$seed.FY[4]/$basePay }
    }
    $prev = @{ Plant=$openingAssets.Plant; CommerceWC=$openingAssets.Commerce; Payment=$openingAssets.Payment;
        Reserve=$openingAssets.Reserve; Other=$openingAssets.Other; Loans=$openingNetLoan; Allowance=$openingAllowance;
        Fund=$openingLoanFunding; Debt=$openingDebt; Equity=$openCapital-$openingDebt; Capital=$openCapital }
    $explicit = 0d
    $history = foreach ($p in 1..10) {
        $step = ([decimal]$p-1d)/9d
        $capStep = [math]::Min(1d,([decimal]$p-1d)/6d)
        $dip = 0d; $lossShock = 0d
        if ($p -eq 5) { $dip=0.11d; $lossShock=0.027d }
        if ($id -eq 'D' -and $p -ge 2 -and $p -le 4) { $lossShock += 0.064d-([decimal]$p-2d)*0.013d }
        $sales = 0d; $commerce=0d; $gmv=0d; $tpv=0d; $wallets=0d; $gross=0d; $averages=0d
        $merch=0d; $credit=0d; $devices=0d; $fees=0d; $ads=0d; $shipping=0d; $payments=0d; $items=0d
        $brazilTaxBase=0d
        foreach ($v in $volumes) {
            $c = $v.Source.Country
            $initialItems=$v.Items; $initialTicket=$v.Ticket; $initialTPV=$v.TPV; $initialLoans=$v.LastActualLoan
            if ($p -eq 1) {
                $order=[decimal]$c.P1Order; $price=[decimal]$c.P1Price; $pay=[decimal]$c.P1Acq
                $user=[decimal]$c.P1Wallet; $loan=[decimal]$c.P1Loans
                if ($stage -ge 2) { $initialLoans *= $openingGross / 20.600d }
            } else {
                $i=$p-2
                $geoPremium=[decimal]$c.Relative*(1d-$step)
                $order=[decimal]$case.Orders[$i]+$geoPremium; $price=Curve 0.022d 0.018d $step
                $pay=[decimal]$case.Acq[$i]+$geoPremium; $user=[decimal]$case.Wallet[$i]+$geoPremium
                $loan=[decimal]$case.Loans[$i]+$geoPremium
                $capUsers=[decimal]$WalletCeilings[$id][$v.Name]
                $user *= [math]::Min(1d,[math]::Max(0d,($capUsers-$v.Wallet)/(0.35d*$capUsers)))
            }
            $v.Items *= 1d+$order; $v.Ticket *= 1d+$price; $v.TPV *= 1d+$pay
            $v.Wallet *= 1d+$user; $v.Loans *= 1d+$loan
            if ($stage -ge 2 -and $p -eq 1) {
                # Map the FY27 closing stock to its December 19 estimate using 12/365 of the annual net growth.
                $v.Loans -= ($v.Loans-20.600d*$v.Source.FY[3]/$portions[3])*12d/365d
            }
            $units=$v.Items*(1d-$dip); $goods=$units*$v.Ticket
            $cards=$v.TPV*(1d-0.64d*$dip); $users=$v.Wallet*(1d-0.35d*$dip)
            $book=$v.Loans*(1d-0.35d*$dip)
            $averageBook=($initialLoans+$book)/2d
            $v.LastActualLoan=$book
            $owned=$goods*(Curve $v.Merch 0.073d $step)
            $threeP=$goods-$owned
            $commission=$threeP*($v.Fee+[decimal]$case.FeeDelta*$step)
            $ad=$threeP*(Curve 0.024d ([decimal]$case.AdsFinal-0.002d) $step)
            $shipment=$goods*(Curve 0.047d 0.046d $step)
            $payRevenue=$cards*(Curve $v.AcquireYield 0.022d $step)+$users*(Curve $v.WalletYield 22d $step)
            $hardware=$cards*$v.DeviceYield
            $lend=$averageBook*(Curve 0.508d ([decimal]$case.CreditYield) $step)
            if ($p -eq 1) {
                $sf=$v.Source
                $service=$commission+$ad+$shipment
                $multiplier=1d + $stub*$sf.Q4[0]*(1d/$service-1d/$sf.FY[0])
                $commission *= $multiplier; $ad *= $multiplier; $shipment *= $multiplier
                $owned += $stub*$sf.Q4[1]*(1d-$owned/$sf.FY[1])
                $payRevenue += $stub*$sf.Q4[2]*(1d-$payRevenue/$sf.FY[2])
                if ($stage -lt 2) { $lend += $stub*$sf.Q4[3]*(1d-$lend/$sf.FY[3]) }
                $hardware += $stub*$sf.Q4[4]*(1d-$hardware/$sf.FY[4])
                $q4Mix=$stub*($sf.Q4[0]+$sf.Q4[1])/($sf.FY[0]+$sf.FY[1])
                $goods=Curve $goods ($initialItems*$initialTicket) $q4Mix
                $units=Curve $units $initialItems $q4Mix
                $cards=Curve $cards $initialTPV ($stub*0.29d)
            }
            $fees+=$commission; $ads+=$ad; $shipping+=$shipment; $payments+=$payRevenue; $items+=$units
            $commerce += $commission+$ad+$shipment+$owned; $merch += $owned
            $credit += $lend; $devices += $hardware; $gmv += $goods; $tpv += $cards; $wallets += $users
            $gross += $book; $averages += $averageBook
            if ($v.Name -eq 'Brazil') { $brazilTaxBase = $commission+$ad }
        }
        $sales = $commerce+$payments+$credit+$devices
        if ($stage -eq 0) { $lossShock = 0d }
        $fund = $gross*(Curve 0.35d ([decimal]$case.FundingFinal) $capStep)
        $allowed = $gross*((Curve 0.269d 0.235d $capStep)+0.55d*$lossShock)
        $loans = $gross-$fund-$allowed
        $financingCost = ($fund+$prev.Fund)/2d*((Curve 0.120d ([decimal]$case.FundingCost) $step)+0.22d*$lossShock)
        $nimal = (Curve 0.176d ([decimal]$case.CreditNimal-0.008d) $step)-$lossShock
        $provision = $credit-$financingCost-$averages*$nimal
        $writeoffs = $provision-$allowed+$prev.Allowance
        if ($writeoffs -lt 0d -or $provision -lt 0d) { throw "Negative loan roll input $id / $p" }
        $creditService = $averages*(Curve 0.071d 0.057d $step)
        if ($id -eq 'D' -and $p -in 2,3) { $creditService += 0.032d*$averages }
        $capex = $sales*(Curve 0.045d ([decimal]$case.CapexFinal) $capStep)
        $da = $prev.Plant*(Curve 0.305d 0.244d $capStep)+0.125d*$capex
        $shipCost = $gmv*(Curve 0.110d ([decimal]$case.ShipCostFinal) $step)*(1d+0.28d*$dip/(1d-$dip))
        $merchCost = $merch*(Curve 0.913d 0.906d $step)
        $commerceCost = $gmv*(Curve 0.020d 0.019d $step)
        $endTraffic=0.033d
        if ($id -eq 'C') { $endTraffic += 0.005d }
        $traffic = $gmv*(Curve 0.042d $endTraffic $step)
        $paymentCost = $tpv*(Curve 0.0177d 0.0170d $step)+8.2d*$wallets+0.86d*$devices
        $overhead = $sales*(Curve 0.086d 0.078d $step)
        if ($p -ge 4) {
            $endRelief=1d
            if ($stage -ge 3 -and $p -eq 4) { $endRelief -= 12d/365d }
            $overhead += 0.020d*$endRelief
        }
        $sbc = $sales*0.00004d
        $retention = $sales*(Curve 0.0075d 0.0065d $step)
        $levy=0d; $levyPayable=0d
        if ($stage -ge 4) {
            $fullYearLevy=$brazilTaxBase*$cideRate
            $levyPayable=$fullYearLevy/12d
            $levy=$fullYearLevy
            if ($p -eq 1) {
                $daysTaxed=($latest.AddYears(1)-$cideStart).Days+1
                $levy *= [decimal]$daysTaxed/365d
            }
        }
        $ebit = $sales-$shipCost-$merchCost-$commerceCost-$traffic-$paymentCost-$financingCost-$provision-$creditService-$overhead-$da-$levy
        $commerceWC = $merch*(Curve 0.198d 0.183d $step)+$commerce*(0.020d-(Curve 0.168d 0.150d $step))
        $commerceWC -= $levyPayable
        $payWC = $tpv*(Curve 0.0088d 0.0078d $step)
        $cash = 3.600d*(0.35d+0.65d*$sales/$annualRevenue)
        $other = $openingAssets.Other*(0.50d+0.50d*$sales/$annualRevenue)
        if ($held -and $p -ge 8) {
            $scalar=$sales/$preFade.Revenue
            $ebit=$scalar*$preFade.EBIT; $capex=$scalar*$preFade.Capex; $da=$scalar*$preFade.DA
            $commerceWC=$scalar*$preFade.CommerceWC; $payWC=$scalar*$preFade.Payment; $cash=$scalar*$preFade.Reserve
        }
        $plant = $prev.Plant+$capex-$da
        $wcDelta = ($commerceWC+$payWC+$cash)-($prev.CommerceWC+$prev.Payment+$prev.Reserve)
        $otherDelta = ($loans+$other)-($prev.Loans+$prev.Other)
        $capital = $plant+$commerceWC+$payWC+$cash+$other+$loans
        $investment = $capital-$prev.Capital
        Assert-Equal $investment ($capex-$da+$wcDelta+$otherDelta) "$id P$p investment"
        $newDebt = [math]::Max(-$prev.Debt,$debtWeight*$investment)
        $debt = $prev.Debt+$newDebt
        $interest = $prev.Debt*$interestRate
        $fx = $sales*(Curve 0.0040d 0.0025d $step)
        $taxRate = Curve 0.285d ([decimal]$case.TaxFinal) $step
        $creditTax=0d
        if ($p -le 3) { $creditTax = 0.055d+(4d-[decimal]$p)*0.022d }
        if ($stage -ge 3 -and $p -eq 4) { $creditTax = 0.055d*12d/365d }
        $pretax = $ebit-$interest-$fx
        $tax=0d
        if ($pretax -gt 0d) { $tax=$pretax*$taxRate-$creditTax-$levy*($brazilTaxShield-$taxRate) }
        $profit=$pretax-$tax
        $owner=$profit+$da-$capex-$wcDelta-$otherDelta+$newDebt
        $equity=$prev.Equity+$profit-$owner
        Assert-Equal $capital ($equity+$debt) "$id P$p balance"
        Assert-Equal $sales ($fees+$ads+$shipping+$merch+$payments+$credit+$devices) "$id P$p revenue"
        Assert-Equal $owner ($profit-$investment+$newDebt) "$id P$p owner cash flow"
        $df *= 1d+$discount
        $explicit += $owner/$df
        $row = [pscustomobject]@{ ID=$id; Period=$p; Date=$latest.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$sales; Commerce=$commerce; Fintech=$sales-$commerce;
            Fees=$fees; Ads=$ads; Shipping=$shipping; Merchandise=$merch; Payments=$payments; Credit=$credit; Devices=$devices; GMV=$gmv; Items=$items; TPV=$tpv; Wallet=$wallets;
            ShipCost=$shipCost; MerchCost=$merchCost; CommerceCost=$commerceCost; Traffic=$traffic; PaymentCost=$paymentCost;
            FundingCost=$financingCost; Provision=$provision; CreditService=$creditService; Overhead=$overhead; SBC=$sbc; Retention=$retention;
            BrazilTaxBase=$brazilTaxBase; CIDE=$levy; CIDEPayable=$levyPayable;
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; FX=$fx; Tax=$tax; TaxRate=$taxRate; TaxCredits=$creditTax; NI=$profit;
            DA=$da; Capex=$capex; WCInvestment=$wcDelta; OtherInvestment=$otherDelta; Investment=$investment; Borrow=$newDebt; Owner=$owner; PV=$owner/$df;
            Plant=$plant; CommerceWC=$commerceWC; Payment=$payWC; Reserve=$cash; Other=$other; Loans=$loans; Gross=$gross;
            Fund=$fund; Allowance=$allowed; Writeoffs=$writeoffs; Capital=$capital; Debt=$debt; Equity=$equity; Check=$capital-$debt-$equity }
        if ($p -eq 7) { $preFade=$row }
        $prev=$row
        $row
    }
    $rr=$discount
    if ($case.Moat) { $rr += 0.044d }
    $afterTax=1d-$prev.TaxRate
    $operatingIncome=$prev.EBIT*(1d+$growth)
    $localTaxAdjustment=$prev.CIDE*(1d+$growth)*($brazilTaxShield-$prev.TaxRate)
    $nopat=$operatingIncome*$afterTax+$localTaxAdjustment
    $termNI=($operatingIncome-$prev.FX*(1d+$growth)-$prev.Debt*$interestRate)*$afterTax+$localTaxAdjustment
    $required=$growth/$rr*$nopat
    $termBorrow=$debtWeight*$required
    $termOwner=$termNI-$required+$termBorrow
    $tv=$termOwner/($discount-$growth)
    $raw=($explicit+$tv/$df+$excess)/$shares
    return @{ Value=[math]::Max(0d,$raw); Raw=$raw; Years=$history; R=$rr; NOPAT=$nopat; TerminalNI=$termNI;
        TerminalInvestment=$required; TerminalBorrow=$termBorrow; TerminalOwner=$termOwner; TV=$tv; PVTV=$tv/$df; Explicit=$explicit }
}

$stages = @(0,1,2,3,4)
if ($LegacyOnly) { $stages=@(0) }
$runs = @{}
foreach ($stage in $stages) {
    $runs[$stage]=@{}
    foreach ($id in 'A','B','C','D','E') { $runs[$stage][$id]=Test-Scenario $id $rate $true $false $stage }
}
$finalStage=$stages[-1]
$results = foreach ($id in 'A','B','C','D','E') {
    $result=$runs[$finalStage][$id]
    $prob=$Paths[$id].Probability
    if ($finalStage -ge 4) {
        if ($id -eq 'A') { $prob -= 0.05d }
        if ($id -eq 'C') { $prob += 0.05d }
    }
    [pscustomobject]@{ ID=$id; Name=$Paths[$id].Name; Probability=$prob; OriginalProbability=$Paths[$id].Probability; Legacy=$runs[0][$id].Value;
        AfterF1=$runs[[int][math]::Min(1,$finalStage)][$id].Value; AfterF2=$runs[[int][math]::Min(2,$finalStage)][$id].Value;
        AfterF3=$runs[[int][math]::Min(3,$finalStage)][$id].Value; Final=$result.Value; Raw=$result.Raw;
        RMinus=(Test-Scenario $id ($rate-0.01d) $true $false $finalStage).Value;
        RPlus=(Test-Scenario $id ($rate+0.01d) $true $false $finalStage).Value;
        NoBorrow=(Test-Scenario $id $rate $false $false $finalStage).Value;
        Held=(Test-Scenario $id $rate $true $true $finalStage).Value }
}
$original=Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
foreach ($row in $results) {
    $modelled=$original | Where-Object ID -EQ $row.ID
    Assert-Equal $row.Legacy ([decimal]$modelled.Base) "$($row.ID) original value bridge"
}
$originalCash=Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
foreach ($line in $originalCash) {
    $prior=$runs[0][$line.ID].Years[[int]$line.Period-1]
    foreach ($column in 'Revenue','EBIT','NI','DA','Capex','WCInvestment','Borrow','Owner','PV','Capital','Debt','Equity') {
        Assert-Equal $prior.$column ([decimal]$line.$column) "$($line.ID) P$($line.Period) original $column"
    }
}
$probability=0d; $printed=0d; $beforePrinted=0d; $firstPrinted=0d; $secondPrinted=0d; $thirdPrinted=0d; $fourthPrinted=0d
foreach ($row in $results) {
    if ($row.Probability -ge 0.10d -and ($row.Probability % 0.05d) -ne 0d) { throw 'Invalid probability step' }
    if (($row.Probability % 0.01d) -ne 0d) { throw 'Invalid probability precision' }
    $probability += $row.Probability
    $printed += $row.Probability*[decimal]::Round($row.Final,2)
    $beforePrinted += $row.OriginalProbability*[decimal]::Round($row.Legacy,2)
    $firstPrinted += $row.OriginalProbability*[decimal]::Round($row.AfterF1,2)
    $secondPrinted += $row.OriginalProbability*[decimal]::Round($row.AfterF2,2)
    $thirdPrinted += $row.OriginalProbability*[decimal]::Round($row.AfterF3,2)
    $fourthPrinted += $row.OriginalProbability*[decimal]::Round($row.Final,2)
}
Assert-Equal $probability 1d 'Probability sum'
'TTM revenue {0:F3}, EBIT {1:F3}, NI {2:F3}; rate {3:P2}; shares {4:F0}' -f ($filed.FY25+$filed.Nine26-$filed.Nine25),($filed.FY25EBIT+$filed.Nine26EBIT-$filed.Nine25EBIT),($filed.FY25NI+$filed.Nine26NI-$filed.Nine25NI),$rate,($shares*1000000000d)
'Q4 {0:F6}, FY26 {1:F6}, L {2:P6}, opening debt {3:F6}, operating capital {4:F6}, stub NI {5:F6}, investment {6:F6}, borrowing {7:F6}, excess {8:F6}' -f $q4Revenue,$annualRevenue,$leverage,$openingDebt,$openCapital,$stubIncome,$stubInvestment,$stubBorrow,$excess
'Printed weighted values original {0:F5}, F1 {1:F5}, F2 {2:F5}, F3 {3:F5}, F4 {4:F5}, F5 {5:F5}' -f $beforePrinted,$firstPrinted,$secondPrinted,$thirdPrinted,$fourthPrinted,$printed
$results | Format-Table ID,Probability,Legacy,AfterF1,Final,Raw,RMinus,RPlus,NoBorrow,Held -AutoSize
if ($Export) {
    $operating = foreach ($id in 'A','B','C','D') { $runs[$finalStage][$id].Years }
    $terminal = foreach ($id in 'A','B','C','D') {
        $entry=$runs[$finalStage][$id]
        [pscustomobject]@{ ID=$id; R=$entry.R; NOPAT=$entry.NOPAT; NI=$entry.TerminalNI; Investment=$entry.TerminalInvestment;
            Borrow=$entry.TerminalBorrow; Owner=$entry.TerminalOwner; TV=$entry.TV; PVTV=$entry.PVTV; PVExplicit=$entry.Explicit;
            Excess=$excess; Raw=$entry.Raw }
    }
    $operating | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $terminal | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $results | Export-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv') -NoTypeInformation
    $jsonLines=foreach ($record in $results) {
        '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $record.Name,$record.Probability,$record.Final
    }
    $json="[`n"+($jsonLines -join ",`n")+"`n]"
    $decoded=ConvertFrom-Json -InputObject $json
    if ($decoded.Count -ne $results.Count) { throw 'Wrong outcome count' }
    for ($i=0; $i -lt $decoded.Count; $i++) {
        if (($decoded[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Wrong JSON fields' }
        $row=$results[$i]
        if ($decoded[$i].name -ne $row.Name -or [decimal]$decoded[$i].probability -ne $row.Probability -or [decimal]$decoded[$i].fair_value -ne [decimal]::Round($row.Final,2)) { throw 'JSON mismatch' }
    }
    $json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcome-check.json') -Encoding UTF8
}




