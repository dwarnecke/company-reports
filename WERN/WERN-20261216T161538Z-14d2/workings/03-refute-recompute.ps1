param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Use the disclosed forecast drivers. Forecast calculations are rebuilt below.
. "$PSScriptRoot/02-model-inputs.ps1"

$asOf = [datetime]'2026-12-16'
$sept = [datetime]'2026-09-30'
$yearEnd = [datetime]'2026-12-31'
$closing = [datetime]'2026-10-05'
$expiry = [datetime]'2031-10-05'
$cashFloor = 39.2d
$stock = 59.977156d+.328d
$netNonopex = 85d+14d-12d
$disc = .0484d+.0462d
$growth = .026d
$tax = .25d
$assetFin = 375d
$facilityRate = .047d
$septDebt = 803d+24.574d+19.779d-$assetFin
$septFleet = 1816.150d+44.443d
$septEquity = 1359.770d
$investments = 109.9d+14.658d
$hedges = 4.627d-.308d
$otherCurrent = 17.927d+14.622d+62.715d+6.843d+37.507d
$opLiabilityPool = 129.053d+114.676d+77.834d+18.908d+74.089d
$opLongLiabilities = 20.828d+138.316d+278.317d+51.703d+95.742d
$otherNet = 3206.589d-39.2d-517.080d-$otherCurrent-$septFleet-$investments-4.627d-$opLongLiabilities
$earnoutBook = 30.628d
$declaredDividend = 8.397d
$decemberSettlement = 9.5d
$creditFee = .00175d
$letters = 31.9d
$lettersFee = .015d
$lastCapex = 197.5d-(166.453d-137.799d)

function Assert-Amount([decimal]$a,[decimal]$b,[string]$label) {
    if ([math]::Abs($a-$b) -gt .0000001d) { throw "$label mismatched $a versus $b" }
}
function Billing($d,$dp,$w,$m,$wp,$loads,$price,$other,$surcharge,$count) {
    $ded=[decimal]$d*[decimal]$dp*[decimal]$count/1000000d
    $one=[decimal]$w*[decimal]$m*[decimal]$wp*[decimal]$count/1000000d
    return ,@($ded,$one,([decimal]$loads*[decimal]$price),([decimal]$other+($ded+$one)*[decimal]$surcharge))
}
function Fee-Fraction([datetime]$start,[datetime]$end) {
    if ($start -ge $expiry) { return 0d }
    if ($end -le $expiry) { return 1d }
    return [decimal]($expiry-$start).Days/($end-$start).Days
}
function Opening([int]$stage) {
    $ecm=26.9d
    if ($stage -ge 2) { $ecm=26.899d }
    $payout=$earnoutBook
    $liability=$earnoutBook+$ecm
    $dividendClassification=0d
    $cashPaid=.14d*59.977156d
    if ($stage -ge 1) { $dividendClassification=$declaredDividend; $cashPaid=$declaredDividend }
    $wc=$cashFloor+517.080d+$otherCurrent-$opLiabilityPool+$liability+.308d+$dividendClassification-$assetFin
    $invested=$septEquity+$septDebt+$liability+$dividendClassification-$investments-$hedges
    Assert-Amount ($septFleet+$wc+$otherNet) $invested 'Filed September invested capital'
    $days=[decimal]($asOf-$sept).Days
    $elapsed=$days/($yearEnd-$sept).Days
    $preFee=0d
    if ($stage -ge 4) { $preFee=(603.1d*$creditFee+$letters*$lettersFee)*($asOf-$closing).Days/365d }
    $pretax=33d*$elapsed-($septDebt+37d)*.056d*$days/365d-$assetFin*$facilityRate*$days/365d-$preFee
    $net=$pretax-[math]::Max(0d,$pretax*$tax)
    $preCapex=$lastCapex*.67d
    $preDA=81d*$elapsed
    $preWC=10d*$elapsed
    $cash=39.2d+33.3d+$net+$preDA-$preCapex-$preWC-12d-$cashPaid
    $draw=[math]::Max(0d,$cashFloor-$cash)
    $debt=$septDebt+37d-12d+$draw
    $fleet=$septFleet+$preCapex-$preDA
    $equity=$septEquity+$net-3.7d
    if ($stage -eq 0) { $equity-=$cashPaid }
    $settlementNet=0d
    if ($stage -ge 5) {
        $settlementNet=$decemberSettlement*(1d-$tax)
        $liability+=$settlementNet
        $equity-=$settlementNet
    }
    $book=$investments+$hedges+$cash+$draw-$cashFloor
    Assert-Amount ($fleet+$wc+$preWC+$otherNet+$book) ($equity+$debt+$liability) 'December opening bridge'
    if ($stage -ge 3) { $payout*=(1d+$disc*$days/365d)*(1d+$disc) }
    [pscustomobject]@{
        Ecm=$ecm; Payout=$payout; Settlement=$settlementNet; Debt=$debt; Fleet=$fleet; WC=($wc+$preWC); Equity=$equity
        Book=$book; Claims=$liability; L=($septDebt/$invested); CurrentCapital=$invested
        Q4Fraction=(1d-$elapsed); FY27Fraction=([decimal]($asOf.AddYears(1)-$yearEnd).Days/365d)
        CapexLeft=($lastCapex-$preCapex); Q4=(Billing 7140 4908 1700 2400 2.54 .158 1370 20 .18 13)
        PreFee=$preFee; Draw=$draw; ExcessCash=($cash+$draw-$cashFloor)
    }
}
function Valuation([string]$id,[int]$stage,[string]$case) {
    $p=$paths[$id]
    $rate=$disc
    if ($case -eq 'LowRate') { $rate-=.01d }
    if ($case -eq 'HighRate') { $rate+=.01d }
    $s=Opening $stage
    if ($id -eq 'E') {
        $gross=$septFleet*.4d+517.080d*.83d+39.2d+$investments*.52d+20d
        $claims=550d+375d+225d+103d+112d+88d+$earnoutBook+$s.Ecm
        if ($stage -ge 5) { $claims+=$decemberSettlement }
        $raw=($gross-$claims)/((1d+$rate)*(1d+$rate))/$stock
        return [pscustomobject]@{ID=$id; Name=$p.Name; Prob=[decimal]$p.Prob; Raw=$raw; Value=[math]::Max(0d,$raw); Proceeds=$gross; Claims=$claims}
    }
    $debt=$s.Debt
    $fleet=$s.Fleet
    $wc=$s.WC
    $equity=$s.Equity
    $other=$otherNet
    $claimBalance=$s.Claims
    $opDebt=$assetFin
    $taxLoss=0d
    $taxCredit=5.5d
    $discount=1d
    $payFactor=1d
    $costFactor=1d
    $pv=0d
    $priorSales=3632.354d
    $schedule=New-Object 'System.Collections.Generic.List[object]'

    for ($year=1; $year -le 10; $year++) {
        $j=$year-1
        $phase=[math]::Min(1d,$j/6d)
        $billing=Billing ($p.D[$j]) ($p.DP[$j]) ($p.W[$j]) ($p.WM[$j]) ($p.WP[$j]) ($p.Loads[$j]) ($p.Yield[$j]) ($p.Other[$j]) ($surchargeRates[$j]) 52
        $sales=$billing[0]+$billing[1]+$billing[2]+$billing[3]
        $dedSeats=[decimal]$p.D[$j]*52d/1000000d
        $oneSeats=[decimal]$p.W[$j]*52d/1000000d
        $dedCost=2440d*$payFactor+(575d+465d+291d+353d*(1d+.04d*$phase))*$costFactor-[decimal]$p.DProductivity[$j]+30d*$phase
        $oneCost=2700d*$payFactor+(680d+565d+326d+480d*(1d+.04d*$phase))*$costFactor-[decimal]$p.WProductivity[$j]
        $carrier=($billing[0]+$billing[1])*(1d-[decimal]$unrecoveredFuelRate[$j])-$dedSeats*$dedCost-$oneSeats*$oneCost
        $broker=$billing[2]*(1d-[decimal]$p.Bought[$j]-.119d-.001d*$phase)
        $deal=[decimal]$p.Acquired[$j]*.127d
        $replacement=([decimal]$p.D[$j]+[decimal]$p.W[$j])*[decimal]$replacementPerTractor[$j]*(1d+([decimal]$replacementFactors[$id]-1d)*$phase)
        $capex=$replacement+[decimal]$p.GrowthEquip[$j]*.098d
        $da=$sales*([decimal]$p.DATarget+.004d*(1d-$phase))
        if ($year -eq 1) { $da=327d }
        $ebit=$carrier+$broker-.0079d*$sales-$da-.025d*$deal
        $assetFunding=[math]::Min($assetFin,$sales*(.135d+.007d*(1d-$phase))*.74d)
        if ($case -eq 'NoBorrow') { $assetFunding=[math]::Min($opDebt,$assetFunding) }
        $endWC=$cashFloor+$sales*(.053d+.026d*(1d-$phase))-$assetFunding
        if ($year -eq 1) {
            for ($k=0; $k -lt 4; $k++) { $billing[$k]=$billing[$k]*$s.FY27Fraction+$s.Q4[$k]*$s.Q4Fraction }
            $sales=$billing[0]+$billing[1]+$billing[2]+$billing[3]
            $da=$da*$s.FY27Fraction+81d*$s.Q4Fraction
            $capex=$capex*$s.FY27Fraction+$s.CapexLeft
            $ebit=$ebit*$s.FY27Fraction+33d*$s.Q4Fraction
        }
        if ($year -gt 8 -and $case -eq 'HoldRatios') {
            $anchor=$schedule[7]
            $ebit=$sales*$anchor.EBIT/$anchor.Revenue
            $da=$sales*$anchor.DA/$anchor.Revenue
            $capex=$sales*$anchor.Capex/$anchor.Revenue
            $endWC=$sales*$anchor.NWC/$anchor.Revenue
        }
        $loanRate=[decimal]$p.CreditSpread
        if ($year -eq 1) { $loanRate=.056d }
        $interest=$debt*$loanRate
        $fee=0d
        if ($stage -ge 4) {
            $unused=[math]::Min(1100d-$letters,[math]::Max(0d,1100d-$letters-($debt-32.353d)))
            $fee=($unused*$creditFee+$letters*$lettersFee)*(Fee-Fraction ($asOf.AddYears($j)) ($asOf.AddYears($year)))
        }
        $funding=$opDebt*$facilityRate
        $beforeTax=$ebit-$funding-$interest-$fee
        $cashTax=0d
        if ($beforeTax -lt 0d) { $taxLoss-=$beforeTax }
        if ($beforeTax -gt 0d) {
            $sheltered=[math]::Min($taxLoss,$beforeTax*.8d)
            $taxLoss-=$sheltered
            $grossTax=($beforeTax-$sheltered)*$tax
            $creditUsed=[math]::Min($grossTax,[math]::Min(1.25d,$taxCredit))
            $taxCredit-=$creditUsed
            $cashTax=$grossTax-$creditUsed
        }
        $ni=$beforeTax-$cashTax
        $claimCash=0d
        $claimRelease=0d
        if ($year -eq 1) { $claimCash=$s.Payout+$s.Settlement; $claimRelease=$earnoutBook+$s.Settlement }
        if ($year -eq 2) { $claimCash=$s.Ecm; $claimRelease=$s.Ecm }
        $dwc=$endWC-$wc
        $dealOut=$deal*.9d
        $netInvestment=$capex+$dwc+$dealOut-$da
        $financing=$s.L*$netInvestment
        if ($case -eq 'NoBorrow') { $financing=0d }
        $owner=$ni-$netInvestment+$financing-$claimCash
        $discount*=1d+$rate
        $pv+=$owner/$discount
        $debt+=$financing
        $fleet+=$capex-$da+$deal*.63d
        $other+=$deal*.27d
        $equity+=$ni-$owner-$claimCash+$claimRelease
        $claimBalance-=$claimRelease
        $wc=$endWC
        $opDebt=$assetFunding
        $balance=$fleet+$wc+$other+$s.Book-$equity-$debt-$claimBalance
        Assert-Amount $balance 0d "$id $case P$year balance"
        $schedule.Add([pscustomobject]@{
            ID=$id; P=$year; End=$asOf.AddYears($year).ToString('yyyy-MM-dd')
            Dedicated=$billing[0]; OneWay=$billing[1]; Logistics=$billing[2]; FuelOther=$billing[3]
            Revenue=$sales; Growth=($sales/$priorSales-1d); EBIT=$ebit; Margin=($ebit/$sales)
            OpFunding=$funding; Interest=$interest; Fee=$fee; Tax=$cashTax; NI=$ni
            DA=$da; Capex=$capex; DeltaWC=$dwc; Deal=$dealOut; Borrow=$financing
            Paid=$claimCash; Owner=$owner; PV=($owner/$discount)
            Fleet=$fleet; NWC=$wc; Other=$other; Debt=$debt; Claims=$claimBalance; Equity=$equity; Balance=$balance
        })
        $priorSales=$sales
        $payFactor*=1d+.026d+[decimal]$nearTermWagePremium[$j]
        $costFactor*=1.024d
    }
    $terminalEBIT=($schedule[9].EBIT-$opDebt*$facilityRate)*(1d+$growth)
    $nopat=$terminalEBIT*(1d-$tax)
    $tnet=($terminalEBIT-$debt*[decimal]$p.CreditSpread)*(1d-$tax)
    $tinvest=$nopat*$growth/$rate
    $tborrow=$tinvest*$s.L
    if ($case -eq 'NoBorrow') { $tborrow=0d }
    $tflow=$tnet-$tinvest+$tborrow
    $tv=$tflow/($rate-$growth)
    $pvTV=$tv/$discount
    $raw=($pv+$pvTV+$netNonopex+$s.ExcessCash)/$stock
    [pscustomobject]@{
        ID=$id; Name=$p.Name; Prob=[decimal]$p.Prob; Raw=$raw; Value=[math]::Max(0d,$raw)
        PVPeriods=$pv; PVTerminal=$pvTV; Schedule=$schedule; L=$s.L
        OpeningDebt=$s.Debt; OpeningWC=$s.WC; OpeningEquity=$s.Equity
        Terminal=[pscustomobject]@{
            ID=$id; Sales=($priorSales*(1d+$growth)); AdjustedEBIT=$terminalEBIT; NOPAT=$nopat
            NI=$tnet; R=$rate; Reinvestment=$tinvest; Borrow=$tborrow; Owner=$tflow; TV=$tv; PV=$pvTV
        }
    }
}

Assert-Amount (100d/(1.1d*1.1d)) (100d/1.21d) 'Known discount'
$previous=Import-Csv "$PSScriptRoot/02-model-values.csv"
$previousSchedule=Import-Csv "$PSScriptRoot/02-model-schedules.csv"
$previousTerminal=Import-Csv "$PSScriptRoot/02-model-terminal.csv"
$previousSensitivity=Import-Csv "$PSScriptRoot/02-model-sensitivities.csv"
$stages=@{}
foreach ($stage in 0..5) { $stages[$stage]=@(foreach ($id in $paths.Keys) { Valuation $id $stage Base }) }
$sensitivity=@(foreach ($mode in 'LowRate','HighRate','NoBorrow','HoldRatios') {
    foreach ($id in $paths.Keys) {
        $before=Valuation $id 0 $mode
        $old=$previousSensitivity | Where-Object { $_.ID -eq $id -and $_.Mode -eq $mode }
        Assert-Amount $before.Raw ([decimal]$old.Raw) "$id $mode raw"
        $after=Valuation $id 5 $mode
        [pscustomobject]@{ID=$id; Mode=$mode; Before=$before.Value; After=$after.Value}
    }
})
$workings=@(foreach ($old in $previous) {
    $first=$stages[0] | Where-Object ID -eq $old.ID
    Assert-Amount $first.Raw ([decimal]$old.Raw) "$($old.ID) valuation"
    foreach ($entry in $first.Schedule) {
        $row=$previousSchedule | Where-Object { $_.ID -eq $entry.ID -and $_.P -eq $entry.P }
        foreach ($k in 'Revenue','EBIT','DA','Capex','NWC','NI','Owner','PV','Equity') {
            Assert-Amount $entry.$k ([decimal]$row.$k) "$($entry.ID) P$($entry.P) $k"
        }
    }
    if ($first.Terminal) {
        $terminal=$previousTerminal | Where-Object ID -eq $old.ID
        Assert-Amount $first.Terminal.Reinvestment ([decimal]$terminal.NetInvestment) "$($old.ID) terminal investment"
        Assert-Amount $first.Terminal.TV ([decimal]$terminal.TerminalValue) "$($old.ID) terminal value"
    }
    [pscustomobject]@{ID=$old.ID; Model=[decimal]$old.Value; Recomputed=$first.Value
        Raw=$first.Raw; Corrected=($stages[5] | Where-Object ID -eq $old.ID).Value}
})
$steps=@(foreach ($stage in 0..5) {
    $weight=0d
    $printed=0d
    $probability=0d
    foreach ($item in $stages[$stage]) {
        $weight+=$item.Prob*$item.Value
        $printed+=$item.Prob*[math]::Round($item.Value,2)
        $probability+=$item.Prob
    }
    if ([math]::Abs($probability-1d) -gt .000000001d) { throw 'Probability sum' }
    [pscustomobject]@{Stage=$stage; Weighted=$weight; Printed=$printed
        A=$stages[$stage][0].Value; B=$stages[$stage][1].Value; C=$stages[$stage][2].Value
        D=$stages[$stage][3].Value; E=$stages[$stage][4].Value}
})
$steps | Format-Table -AutoSize
$workings | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
if ($Export) {
    $steps | Export-Csv "$PSScriptRoot/03-refute-step-values.csv" -NoTypeInformation
    $stages[5] | Select-Object ID,Name,Prob,Raw,Value,PVPeriods,PVTerminal,OpeningDebt,OpeningWC,OpeningEquity,L |
        Export-Csv "$PSScriptRoot/03-refute-values.csv" -NoTypeInformation
    $stages[5] | Where-Object Schedule | ForEach-Object { $_.Schedule } |
        Export-Csv "$PSScriptRoot/03-refute-schedules.csv" -NoTypeInformation
    $stages[5] | Where-Object Terminal | ForEach-Object { $_.Terminal } |
        Export-Csv "$PSScriptRoot/03-refute-terminal.csv" -NoTypeInformation
    $sensitivity | Export-Csv "$PSScriptRoot/03-refute-sensitivities.csv" -NoTypeInformation
    $workings | Export-Csv "$PSScriptRoot/03-refute-workings.csv" -NoTypeInformation
    Opening 5 | Select-Object L,CurrentCapital,PreFee,Draw,Payout,Settlement,Debt,WC,Equity |
        Export-Csv "$PSScriptRoot/03-refute-opening.csv" -NoTypeInformation
}
