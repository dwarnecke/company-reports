param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# Independent input sources. Schneider Sep 2026 10-Q cover, pp. 2-4 and notes 4/6/9.
# Q3 2026 earnings release, nine-month normalized earnings and annual guidance.
$input = @{
    Treasury='0.0484'; ERP='0.0462'; Growth='0.0275'; FundingCoupon='0.054'
    ClassA='83029500'; ClassB='92344393'; IncrementalShares='900000'
    Cash='326.2'; Marketable='33.8'; CashFloor='75'; OctoberDividend='18.5'; JanuaryDividendPerShare='.10'
    DebtFace='393.6'; DebtBook='393.2'; BookEquity='3097.4'; Notes='15.8'; QuotedEquity='0'
    NetPPESoftware='2791.3'; TradeReceivable='733.7'; OtherCurrentAssets='247.6'; Payable='268'; OtherCurrentNonDebt='395.8'; LeaseReceivable='246.6'
    Q4Working='-34'; Q4LeaseInvestment='6'; Q4TaxDeferral='9'; FYAdjustEPS='1.05'; NineMonthAdjustNI='123.5'; Q4Adjustment='1.35'
    FYNetCapex='337.5'; NineMonthCapex='208.7'; Tax='.25'; FedTax='.21'; FederalLimit='.8'; BrokerShare='.867'
}
# Overrides are limited to individually documented and reproducible findings.
$changes = [ordered]@{F1 = @{Notes='15.9'}; F2 = @{QuotedEquity='.1'}}
$stateCredit = [decimal[]]@('2.5','2.5','2.5','2.5','2','1','0','0','0','0')
$taxDeferral = [decimal[]]@('25','22','6','-6','10','6','3','0','0','0')
$scenarios = [ordered]@{
    A=@('Fleet Continuity','.55','12.71','7000','8500')
    B=@('Rail Conversion','.20','18.22','7800','10500')
    C=@('Fleet Insourcing','.15','9.45','6500','7100')
    D=@('Rail Squeeze','.06','9.40','6600','7500')
    E=@('Autonomous Commoditization','.03','8.50','6500','6400')
    F=@('Financial Restructuring','.01','0.00','0','0')
}
$startDate = [datetime]'2026-12-16'
$quarterStart = [datetime]'2026-09-30'
$fiscalEnd = [datetime]'2026-12-31'
$nextFiscalEnd = [datetime]'2027-12-31'
$elapsed = [decimal]($startDate-$quarterStart).Days / [decimal]($fiscalEnd-$quarterStart).Days
$stub = [decimal]1 - $elapsed
$nextPart = [decimal]($startDate.AddYears(1)-$fiscalEnd).Days / [decimal]($nextFiscalEnd-$fiscalEnd).Days
$M = [decimal]1000000
$root = $PSScriptRoot

# Load only the primitive scenario driver arrays, without calling the earlier model or reading its forecast numbers.
$oldSource = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$rawBlock = [regex]::Match($oldSource, '(?ms)^\$drivers = @\{\s*(?<raw>.*?)^\}')
if (-not $rawBlock.Success) { throw 'Missing input vector block.' }
$d = @{}
foreach ($vector in [regex]::Matches($rawBlock.Groups['raw'].Value, "(?m)^\s*(?<label>\w+)\s*=\s*\[decimal\[\]\]@\((?<data>[^\r\n]*)\)")) {
    $values = foreach ($item in $vector.Groups['data'].Value -split ',') {
        [decimal]($item.Trim().Trim("'"))
    }
    if ($values.Count -ne 11) { throw 'Invalid number of primitive annual drivers.' }
    $d[$vector.Groups['label'].Value] = [decimal[]]$values
}
if ($d.Count -ne 23) { throw "Unexpected number of driver vectors: $($d.Count)" }
if ([decimal]::Round(([decimal]121 / (([decimal]1+[decimal]'.1') * ([decimal]1+[decimal]'.1'))), 10) -ne 100) { throw 'Discount-factor control failed.' }

function Sum-Decimal([decimal[]]$Items) {
    $total = [decimal]0
    foreach ($item in $Items) { $total += $item }
    return $total
}

function New-OperatingYear([string]$id, [int]$i, [hashtable]$a) {
    $s = @{}
    foreach ($label in $d.Keys) { $s[$label] = $d[$label][$i] }
    $phase = $s.Phase
    $tech = $s.Tech
    $inflation = 1 + $s.Inflation

    $quantity = [decimal[]]@($s.DedicatedTrucks,$s.NetworkTrucks,$s.RailOrders,$s.BrokerOrders,$s.NetworkPower)
    $price = [decimal[]]@($s.DedicatedWeek,$s.NetworkRate,$s.RailPrice,$s.BrokerPrice,$s.PowerPrice)
    $railVendorDelta = [decimal]0
    $fixedDed = [decimal]0
    $fixedNetwork = [decimal]0
    $fixedRail = [decimal]0
    $laborDed = [decimal]1
    $laborNetwork = [decimal]1
    $networkPurchased = [decimal]'.210'
    $autonomousFee = [decimal]0
    $fees = $s.Managed
    $brokerCarrier = [decimal]$a.BrokerShare + $s.CycleCost
    $boxTurns = [decimal]'16.7' + [decimal]'1.1' * $phase

    if ($id -eq 'B') {
        $quantity[0] *= 1 + [decimal]'.065' * $phase
        $conversion = $phase
        if ($i -in 3,4) { $conversion *= [decimal]'.55' }
        $quantity[2] *= 1 + [decimal]'.68' * $conversion
        $price[2] *= 1 + [decimal]'.022' * $phase
        $quantity[3] *= 1 + [decimal]'.045' * $phase
        $railVendorDelta = [decimal]-63 * $phase
        $boxTurns += [decimal]'1.2' * $phase
    } elseif ($id -eq 'C') {
        $quantity[0] *= 1 - [decimal]'.30' * $phase
        $price[0] *= 1 - [decimal]'.044' * $phase
        $quantity[1] *= 1 - [decimal]'.065' * $phase
        $quantity[3] *= 1 - [decimal]'.04' * $phase
        $fixedDed = $phase * (15 - 61 * $phase)
    } elseif ($id -eq 'D') {
        $quantity[1] *= 1 + [decimal]'.035' * $phase
        $quantity[2] *= 1 - [decimal]'.30' * $phase
        $price[2] *= 1 - [decimal]'.055' * $phase
        $quantity[3] *= 1 - [decimal]'.04' * $phase
        $railVendorDelta = $phase * (140 - 60 * $phase)
        $fixedRail = -16 * $phase
        $boxTurns -= [decimal]'.8' * $phase
    } elseif ($id -eq 'E') {
        $quantity[0] *= 1 - [decimal]'.12' * $tech
        $quantity[1] *= 1 - [decimal]'.228' * $tech
        $quantity[2] *= 1 - [decimal]'.16' * $tech
        $quantity[3] *= 1 - [decimal]'.10' * $tech
        $quantity[4] *= 1 - [decimal]'.16' * $tech
        $price[0] *= 1 - [decimal]'.095' * $tech
        $price[1] *= 1 - [decimal]'.24' * $tech
        $price[2] *= 1 - [decimal]'.13' * $tech
        $price[3] *= 1 - [decimal]'.20' * $tech
        $laborDed -= [decimal]'.23' * $tech
        $laborNetwork -= [decimal]'.54' * $tech
        $autonomousFee = [decimal]'.10' * $tech
        $networkPurchased -= [decimal]'.04' * $tech
        $brokerCarrier -= [decimal]'.017' * $tech
        $railVendorDelta = -180 * $tech
        $fixedDed = -20 * $tech
        $fixedNetwork = -16 * $tech
        $fixedRail = -9 * $tech
        $fees *= 1 - [decimal]'.10' * $tech
    }

    $road = [decimal[]]@(($quantity[0] * $s.DedicatedMiles * 52 / $M), ($quantity[1] * $s.NetworkMiles * 52 / $M))
    $powerSales = $quantity[4] * $price[4] / 1000
    $brokerSales = $quantity[3] * $price[3] / 1000
    $boxes = $quantity[2] * 1000 / $boxTurns
    $owned = [decimal[]]@(($quantity[0] * [decimal]'.95'), ($quantity[1] * [decimal]'.77'))
    $leaseSales = [decimal]'.095' * $s.LeaseUnits * $inflation
    $leaseInterest = 33 * $s.LeaseUnits / [decimal]2240 * $inflation
    $sales = [decimal[]]@(
        ($quantity[0] * $price[0] * 52 / $M),
        ($road[1] * $s.Loaded * $price[1] + $powerSales),
        ($quantity[2] * $price[2] / 1000),
        ($brokerSales + $fees),
        ($leaseSales + $leaseInterest - 25 * $inflation),
        0
    )
    $sales[5] = ($sales[0]+$sales[1]+$sales[2]) * $s.Fuel + $sales[3] * $s.BrokerFuel
    $dep = [decimal[]]@(
        ($owned[0] * [decimal]'.032' * $inflation),
        ($owned[1] * [decimal]'.032' * $inflation),
        ($boxes * [decimal]'.00196' * $inflation),
        (1 * $inflation),
        (46 * $inflation)
    )
    $wagePressure = 1 + $s.CycleCost
    $purchases = [decimal[]]@(
        ($road[0] * [decimal]'.118' * $inflation),
        ($road[1] * $networkPurchased * $inflation + $powerSales * [decimal]'.86'),
        ($quantity[2] / 1000 * (1465 - 73 * $phase + $railVendorDelta) * $inflation),
        ($brokerSales * $brokerCarrier)
    )
    $claimCost = [decimal[]]@(
        ($road[0] * [decimal]'.134' * $inflation),
        ($road[1] * [decimal]'.153' * $inflation),
        ($quantity[2] / 1000 * 78 * $inflation),
        ($quantity[3] / 1000 * 24 * $inflation)
    )
    $segmentProfit = [decimal[]]@(
        ($sales[0] - $purchases[0] - $claimCost[0] - $dep[0] - $road[0]*$inflation*([decimal]'1.005' * $wagePressure * $laborDed + [decimal]'.334') - ($fixedDed + 126 + [decimal]'.024' * $sales[0]) * $inflation - $road[0]*$autonomousFee),
        ($sales[1] - $purchases[1] - $claimCost[1] - $dep[1] - $road[1]*$inflation*([decimal]'1.055' * $wagePressure * $laborNetwork + [decimal]'.360') - ($fixedNetwork + 68 - 15*$phase + [decimal]'.027' * $sales[1]) * $inflation - $road[1]*$autonomousFee),
        ($sales[2] - $purchases[2] - $claimCost[2] - $dep[2] - $quantity[2]/1000*591*$inflation - ($fixedRail + 47 + [decimal]'.008' * $sales[2]) * $inflation),
        ($sales[3] - $purchases[3] - $claimCost[3] - $dep[3] - $quantity[3]/1000*108*$inflation - 23*$inflation - [decimal]'.78' * $fees),
        ($sales[4] - $dep[4] - [decimal]'.89' * $leaseSales - [decimal]'33.5' * $inflation)
    )
    $rev = Sum-Decimal $sales
    $annualFloor = [decimal]$a.CashFloor * $rev / 6200
    $ar = $rev * 41 / 365
    $ap = (Sum-Decimal $purchases) * 31 / 365
    $otherAssets = $rev * [decimal]'.037'
    $otherLiabilities = (Sum-Decimal $claimCost) * [decimal]'.78' + $rev * [decimal]'.047'
    $fleet = Sum-Decimal $owned
    $replacementOutlays = ($fleet * ([decimal]'.091'/[decimal]'5.6' + [decimal]'3.45' * [decimal]'.027'/10) + $boxes * [decimal]'.026'/15 + 37) * $inflation
    if ($id -eq 'E') { $replacementOutlays += 22 * $tech }
    return @{
        Sales=$sales; Rev=$rev; ProfitLines=$segmentProfit; EBIT=(Sum-Decimal $segmentProfit); Dep=(Sum-Decimal $dep)
        Receivables=$ar; Payables=$ap; WC=$ar+$annualFloor+$otherAssets-$ap-$otherLiabilities
        Fleet=$fleet; Boxes=$boxes; Replacements=$replacementOutlays; PriceLevel=$inflation
        Lease=$leaseSales * [decimal]'1.16'; SBC=[decimal]'17.5' * $inflation
    }
}

function Floor-Equity([decimal]$Raw) { return [math]::Max([decimal]0,$Raw) }
if ((Floor-Equity 1) -ne 1 -or (Floor-Equity -1) -ne 0) { throw 'Equity floor control failed.' }

function Build-Case([string]$id, [hashtable]$a, [decimal]$rate, [string]$variant='Base') {
    $share = ([decimal]$a.ClassA + [decimal]$a.ClassB + [decimal]$a.IncrementalShares)/$M
    if ($id -eq 'F') {
        $recovery = Sum-Decimal @('35','580','1000','160','60')
        $claims = Sum-Decimal @('393.6','450','650','470','160')
        $factor = [decimal]1
        for ($i=1; $i -le 4; $i++) { $factor /= 1 + $rate }
        return @{Id=$id; Value=(Floor-Equity (($recovery-$claims)*$factor/$share)); Unfloored=($recovery-$claims)*$factor/$share; Assets=$recovery; Claims=$claims}
    }

    $q4 = New-OperatingYear A 0 $a
    $q4Dep = $q4.Dep/4
    $q4Capex = [decimal]$a.FYNetCapex - [decimal]$a.NineMonthCapex
    $q4AccrualNI = [decimal]$a.FYAdjustEPS*$share - [decimal]$a.NineMonthAdjustNI - [decimal]$a.Q4Adjustment
    $q4EBIT = $q4AccrualNI/(1-[decimal]$a.Tax) + [decimal]$a.FundingCoupon*[decimal]$a.DebtFace/4
    $q4Investment = $q4Capex - $q4Dep + [decimal]$a.Q4Working + [decimal]$a.Q4LeaseInvestment - [decimal]$a.Q4TaxDeferral
    $saleable = [decimal]$a.Marketable + [decimal]$a.Notes + [decimal]$a.QuotedEquity
    $cashOutside = [decimal]$a.Cash - [decimal]$a.CashFloor + $saleable
    $sepIC = [decimal]$a.BookEquity + [decimal]$a.DebtBook + [decimal]$a.OctoberDividend - $cashOutside
    $financingShare = [decimal]$a.DebtFace / $sepIC
    if ($variant -eq 'NoBorrow') { $financingShare = [decimal]0 }
    $septWC = [decimal]$a.CashFloor + [decimal]$a.TradeReceivable + [decimal]$a.OtherCurrentAssets - [decimal]$a.Payable - [decimal]$a.OtherCurrentNonDebt
    $opening = [decimal[]]@(
        ([decimal]$a.NetPPESoftware + ($q4Capex-$q4Dep)*$elapsed),
        ($septWC + [decimal]$a.Q4Working*$elapsed),
        ([decimal]$a.LeaseReceivable + [decimal]$a.Q4LeaseInvestment*$elapsed),
        ($sepIC - $septWC - [decimal]$a.NetPPESoftware - [decimal]$a.LeaseReceivable - [decimal]$a.Q4TaxDeferral*$elapsed)
    )
    $capital = Sum-Decimal $opening
    $basic = ([decimal]$a.ClassA + [decimal]$a.ClassB)/$M
    $excess = $cashOutside + ($q4AccrualNI-$q4Investment)*$elapsed - [decimal]$a.OctoberDividend - [decimal]$a.JanuaryDividendPerShare*$basic
    $debt = [decimal]$a.DebtFace
    $equity = $capital-$debt
    $pv = [decimal]0
    $discountFactor = [decimal]1
    $loss = [decimal]0
    $physicalPrevious = $q4
    $reportedPrevious = $q4.Rev
    $yearRows = @()
    $tax = [decimal]$a.Tax
    $federal = [decimal]$a.FedTax
    $growth = [decimal]$a.Growth
    for ($p=1; $p -le 10; $p++) {
        $physical = New-OperatingYear $id $p $a
        $fade = $d.Fade[$p]
        $working = $physical.WC
        $leaseReceivable = $physical.Lease
        $sales = $physical.Rev
        $profit = $physical.EBIT
        $da = $physical.Dep
        $sbc = $physical.SBC
        $marginalFleet = $physical.Fleet-$physicalPrevious.Fleet
        $marginalBoxes = $physical.Boxes-$physicalPrevious.Boxes
        $truckCash = [decimal]'.130'
        $boxCash = [decimal]'.028'
        if ($marginalFleet -lt 0) { $truckCash = [decimal]'.044' }
        if ($marginalBoxes -lt 0) { $boxCash = [decimal]'.007' }
        $capex = $physical.Replacements + $physical.PriceLevel*($truckCash*$marginalFleet + $boxCash*$marginalBoxes)

        if ($p -eq 1) {
            $sales = $sales*$nextPart + $q4.Rev/4*$stub
            $profit = $profit*$nextPart + $q4EBIT*$stub
            $da = $da*$nextPart + $q4Dep*$stub
            $sbc = $sbc*$nextPart + $q4.SBC/4*$stub
            $capex = $capex*$nextPart + $q4Capex*$stub
        } elseif ($p -gt 7) {
            $scale = $reportedPrevious * ((1-$fade)*$physical.Rev/$physicalPrevious.Rev + $fade*(1+$growth)) / $physical.Rev
            $sales *= $scale
            $profit *= $scale
            $da *= $scale
            $sbc *= $scale
            $capex *= $scale
            $working *= $scale
            $leaseReceivable *= $scale
            if ($variant -eq 'Freeze') {
                $profit = $beforeFade.Profit*$sales/$beforeFade.Sales
                $da = $beforeFade.DA*$sales/$beforeFade.Sales
                $capex = $beforeFade.Capex*$sales/$beforeFade.Sales
                $working = $beforeFade.WC*$sales/$beforeFade.Sales
            } else {
                $baselineDiscount = [decimal]$a.Treasury + [decimal]$a.ERP
                $terminalIntensity = $growth * $profit*(1-$tax)/$baselineDiscount
                $consistentCapex = $da + $terminalIntensity - ($working-$opening[1]) - ($leaseReceivable-$opening[2])
                $capex = (1-$fade)*$capex + $fade*$consistentCapex
            }
        }
        if ($p -eq 7) { $beforeFade = @{Profit=$profit; Sales=$sales; DA=$da; Capex=$capex; WC=$working} }

        $interest = [decimal]$a.FundingCoupon*$debt
        $preTax = $profit-$interest
        $accrualTax = $preTax*$federal
        if ($preTax -gt 0) { $accrualTax = $preTax*$tax-[math]::Min($preTax*[decimal]'.019',$stateCredit[$p-1]) }
        $deferred = $taxDeferral[$p-1]
        if ($p -eq 1) { $deferred = $deferred*$nextPart + [decimal]$a.Q4TaxDeferral*$stub }
        $federalBase = $preTax-$deferred/$federal
        $claimedLoss = [decimal]0
        if ($federalBase -lt 0) { $loss -= $federalBase } else {
            $claimedLoss = [math]::Min($loss,$federalBase*[decimal]$a.FederalLimit)
            $loss -= $claimedLoss
        }
        $paidTax = [math]::Max([decimal]0,$accrualTax-$deferred-$federal*$claimedLoss)
        $netIncome = $preTax-$accrualTax
        $cashDeferral = $accrualTax-$paidTax
        $nonWC = $leaseReceivable-$opening[2]-$cashDeferral
        $plant = $opening[0]+$capex-$da
        $other = $opening[3]-$cashDeferral
        $deltaWC = $working-$opening[1]
        $invest = $plant-$opening[0]+$deltaWC+$nonWC
        $nextCapital = Sum-Decimal @($plant,$working,$leaseReceivable,$other)
        $financing = $invest*$financingShare
        $ownerCF = $netIncome-$invest+$financing
        $equity += $netIncome-$ownerCF
        $debt += $financing
        if ([math]::Abs($nextCapital-$capital-$invest) -gt [decimal]'.0000001') { throw "$id / $p invested capital roll failed." }
        if ([math]::Abs($nextCapital-$equity-$debt) -gt [decimal]'.0000001') { throw "$id / $p balance sheet failed." }
        $discountFactor /= 1 + $rate
        $discountedFlow = $ownerCF*$discountFactor
        $pv += $discountedFlow
        $yearRows += [pscustomobject]@{
            ID=$id; Period=$p; Revenue=$sales; EBIT=$profit; Margin=$profit/$sales; Interest=$interest; AccrualTax=$accrualTax; CashTax=$paidTax
            NI=$netIncome; SBC=$sbc; DA=$da; Capex=$capex; WCInvestment=$deltaWC; OtherInvestment=$nonWC; Invest=$invest
            NewDebt=$financing; OwnerCF=$ownerCF; PPESoftware=$plant; WC=$working; Lease=$leaseReceivable; Other=$other
            IC=$nextCapital; Debt=$debt; Equity=$equity; DF=$discountFactor; PV=$discountedFlow
            CashDebt=$financingShare; FederalNOL=$loss
        }
        $opening = [decimal[]]@($plant,$working,$leaseReceivable,$other)
        $capital = $nextCapital
        $reportedPrevious = $sales
        $physicalPrevious = $physical
    }
    $terminalEBIT = $yearRows[-1].EBIT*(1+$growth)
    $terminalNOPAT = $terminalEBIT*(1-$tax)
    $terminalReinvestment = ($growth/$rate)*$terminalNOPAT
    $terminalNI = ($terminalEBIT - $debt*[decimal]$a.FundingCoupon)*(1-$tax)
    $terminalCF = $terminalNI - $terminalReinvestment*(1-$financingShare)
    $terminal = $terminalCF/($rate-$growth)
    $raw = ($pv+$terminal*$discountFactor+$excess)/$share
    return @{Id=$id; Value=(Floor-Equity $raw); Unfloored=$raw; Rows=$yearRows; PV=$pv; TerminalPV=$terminal*$discountFactor
        ; TerminalCF=$terminalCF; TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT; TerminalInvestment=$terminalReinvestment
        ; Excess=$excess; Share=$share; FinancingShare=$financingShare; Q4Rev=$q4.Rev/4; Q4EBIT=$q4EBIT; Q4Dep=$q4Dep; Q4Capex=$q4Capex
        ; SeptemberIC=$sepIC; EvaluationIC=$sepIC+$q4Investment*$elapsed; Cash=$excess-$saleable+[decimal]$a.CashFloor+[decimal]$a.JanuaryDividendPerShare*$basic}
}

$baseRate = [decimal]$input.Treasury + [decimal]$input.ERP
$adjustedInputs = $input.Clone()
foreach ($finding in $changes.Keys) { foreach ($key in $changes[$finding].Keys) { $adjustedInputs[$key] = $changes[$finding][$key] } }
$finalRate = [decimal]$adjustedInputs.Treasury + [decimal]$adjustedInputs.ERP
$baseline = @{}
$final = @{}
$weighted = [decimal]0
$printedWeighted = [decimal]0
$probabilitySum = [decimal]0
$summary = @()
$log = @()
$precision = [decimal]'.0000001'
# Prior schedules are used only here, after the independent driver build, as a comparison target.
$prior = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-periods.csv')
$priorTerminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')
foreach ($id in $scenarios.Keys) {
    $baseline[$id] = Build-Case $id $input $baseRate
    $final[$id] = Build-Case $id $adjustedInputs $finalRate
    $prob = [decimal]$scenarios[$id][1]
    $probabilitySum += $prob
    $weighted += $prob*$final[$id].Value
    $printedWeighted += $prob*[decimal]::Round($final[$id].Value,2,[MidpointRounding]::AwayFromZero)
    $low = (Build-Case $id $adjustedInputs ($finalRate-[decimal]'.01')).Value
    $high = (Build-Case $id $adjustedInputs ($finalRate+[decimal]'.01')).Value
    $noDebt = (Build-Case $id $adjustedInputs $finalRate NoBorrow).Value
    $freeze = (Build-Case $id $adjustedInputs $finalRate Freeze).Value
    $summary += [pscustomobject]@{
        ID=$id; Name=$scenarios[$id][0]; Probability=$prob; PriorValue=$baseline[$id].Value; FinalValue=$final[$id].Value
        Unfloored=$final[$id].Unfloored; Less100bp=$low; More100bp=$high; NoNewBorrowing=$noDebt; FrozenRatios=$freeze
        ExplicitPV=$final[$id].PV; TerminalPV=$final[$id].TerminalPV; TerminalInvestment=$final[$id].TerminalInvestment
    }
    $oldTerminal = $priorTerminal | Where-Object Id -eq $id
    if ([math]::Abs($baseline[$id].Unfloored-[decimal]$oldTerminal.Raw) -gt $precision) {
        throw "$id existing unfloored value does not reproduce."
    }
    '{0} | printed prior {1} | rebuilt {2:F7} | final {3:F7} | raw {4:F7} | r-100 {5:F5} | r+100 {6:F5} | no new debt {7:F5} | P7 ratios {8:F5}' -f $id,$scenarios[$id][2],$baseline[$id].Value,$final[$id].Value,$final[$id].Unfloored,$low,$high,$noDebt,$freeze
    if ($id -eq 'F') { continue }
    $actual = $final[$id]
    $old = @($prior | Where-Object ID -eq $id)
    $propertyMap = @{
        Revenue='Revenue'; EBIT='Ebit'; NI='NetIncome'; DA='DA'; Capex='Capex'; WCInvestment='WCInvest'; OtherInvestment='OtherInvestment'
        NewDebt='NetBorrowing'; OwnerCF='OwnerCF'; Debt='EndingDebt'; Equity='OperatingEquity'; IC='InvestedCapital'; DF='DiscountFactor'; PV='PV'
    }
    foreach ($row in $baseline[$id].Rows) {
        foreach ($property in $propertyMap.Keys) {
            $initial = [decimal]$old[$row.Period-1].($propertyMap[$property])
            if ([math]::Abs($row.$property - $initial) -gt $precision) {
                throw "Independent rebuild mismatch $id / $($row.Period) / $property"
            }
        }
    }
    'period 1/2 revenue {0:F3}/{1:F3}, NI {2:F3}/{3:F3}; P5/P10 {4:F3}/{5:F3}, gaps {6:P3}/{7:P3}; explicit PV {8:F3}, terminal PV {9:F3}, term NOPAT {10:F3} investment {11:F3} cash {12:F3}' -f $actual.Rows[0].Revenue,$actual.Rows[1].Revenue,$actual.Rows[0].NI,$actual.Rows[1].NI,$actual.Rows[4].Revenue,$actual.Rows[9].Revenue,($actual.Rows[4].Revenue/[decimal]$scenarios[$id][3]-1),($actual.Rows[9].Revenue/[decimal]$scenarios[$id][4]-1),$actual.PV,$actual.TerminalPV,$actual.TerminalNOPAT,$actual.TerminalInvestment,$actual.TerminalCF
}
if ([math]::Abs($probabilitySum-1) -gt [decimal]'.000000001') { throw 'Probability sum is invalid.' }
$ref = $final.A
"Q4 reconstruction: $($ref.Q4Rev) sales, $($ref.Q4EBIT) EBIT, $($ref.Q4Dep) DA, $($ref.Q4Capex) capex."
"Opening: September IC $($ref.SeptemberIC), valuation IC $($ref.EvaluationIC), debt share $($ref.FinancingShare), cash $($ref.Cash), excess $($ref.Excess), shares $($ref.Share)."
"K: Rate $finalRate, r ratio $([decimal]$adjustedInputs.Growth/$finalRate). Unrounded weighted $weighted, displayed outcome weighted $printedWeighted."
foreach ($period in 1,2) {
    $wRevenue=[decimal]0; $wNI=[decimal]0
    foreach ($id in 'A','B','C','D','E') {
        $wRevenue += $final[$id].Rows[$period-1].Revenue*[decimal]$scenarios[$id][1]
        $wNI += $final[$id].Rows[$period-1].NI*[decimal]$scenarios[$id][1]
    }
    # Distress first occurs in period 4. Use the continuity path only as a diagnostic proxy for F before distress.
    $wRevenue += $final.A.Rows[$period-1].Revenue*[decimal]$scenarios.F[1]
    $wNI += $final.A.Rows[$period-1].NI*[decimal]$scenarios.F[1]
    "P$period weighted revenue $wRevenue, NI $wNI, EPS $($wNI/$ref.Share)."
}
$inputAtStep = $input.Clone()
foreach ($finding in $changes.Keys) {
    $previous = $inputAtStep.Clone()
    foreach ($key in $changes[$finding].Keys) { $inputAtStep[$key] = $changes[$finding][$key] }
    $weightedEffect = [decimal]0
    foreach ($id in $scenarios.Keys) {
        $before = (Build-Case $id $previous ([decimal]$previous.Treasury+[decimal]$previous.ERP)).Value
        $after = (Build-Case $id $inputAtStep ([decimal]$inputAtStep.Treasury+[decimal]$inputAtStep.ERP)).Value
        $weightedEffect += ($after-$before)*[decimal]$scenarios[$id][1]
        if ($after -ne $before) {
            '{0} {1} {2:F7} -> {3:F7}' -f $finding,$id,$before,$after
            $log += [pscustomobject]@{Finding=$finding; ID=$id; ProbabilityBefore=$scenarios[$id][1]; ProbabilityAfter=$scenarios[$id][1]; Before=$before; After=$after}
        }
    }
    '{0} weighted effect {1:F9}' -f $finding,$weightedEffect
}
if ($WriteSchedules) {
    $summary | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $root '03-refute-rebuilt-summary.csv')
    $log | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $root '03-refute-changes.csv')
    $schedules = foreach ($id in 'A','B','C','D','E') { $final[$id].Rows }
    $schedules | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $root '03-refute-rebuilt-periods.csv')
}





