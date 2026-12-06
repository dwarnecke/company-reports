param([switch]$ExportSchedules)
$ErrorActionPreference='Stop'

# USD and shares in billions, source inputs from PayPal Q3 2026 Form 10-Q,
# its October 27 release, and research/model forecast assumptions.
$asOf=[datetime]'2026-12-04'
$treasury=0.0508d
$erp=0.0462d
$g=0.035d
$moatR=0.14d
$taxRate=0.205d
$nearTax=0.195d
$basic=0.830658298d
$shares=$basic+0.009d
$nineMonthSales=25.619d
$septCash=7.160d+6.177d
$septDebt=2.533d+10.939d+0.011d
$septEquity=19.483d
$octRedemption=1.250d
$required=3d
$trapped=1.5d
$strategic=1.700d
$note8Portfolio=1.728d
$recoveryFraction=0.8d
$q4Cash=1.45d
$q4Buybacks=6d-4.553d
$q4StockDelta=@{Fixed=0.151d; Wc=-0.060d; Credit=-0.550d}
$septFixed=1.705d+0.154d
$septWc=0.716d+1.824d-0.152d-4.281d
$septCredit=5.618d+3.687d-2.500d
$refiBase=0.049d
$highRiskSpread=0.007d
$pspMatureCost=5d
$capitalizedSbcPerCashCapex=0.123d/0.794d
$oldRoll=0d,0.09d,0.24d,0.37d,0.45d,0.52d,0.64d,0.75d,0.87d,1d
$weights=[ordered]@{A=0.50d; B=0.20d; C=0.25d; D=0.04d; E=0.01d}
$names=@{A='Durable coexistence';B='Checkout regains placement';C='Default shifts away';D='Wallet rules reset';E='Franchise distress'}
$sizes=@{A=@(42d,51d);B=@(51d,74d);C=@(32d,32d);D=@(38d,45d)}
$published=@{A=117.27d; B=185.08d; C=50.77d; D=83.72d; E=0d}
$distressGross=6.5d+3.4d+1.5d+0.6d
$distressCost=3d
$defaultYear=4
# Note 12, USD principal equivalents and coupon proxies. CP, other debt
# proxy rollover dates and exact date within February for Paidy are judgments.
$legacy=@'
Maturity|Amount|Coupon
2027-02-28|0.572|0.0173
2027-06-01|0.500|0.0390
2027-06-04|0.200|0.0417
2027-06-04|0.046|0.0400
2028-03-06|0.450|0.0468
2028-03-06|0.450|0.0445
2028-06-01|0.650|0.0455
2028-06-09|0.235|0.0124
2029-10-01|1.500|0.0285
2030-06-01|1.000|0.0230
2031-06-01|0.850|0.0495
2032-06-01|1.000|0.0440
2034-06-01|0.850|0.0515
2035-04-01|0.600|0.0510
2036-06-01|0.500|0.0555
2050-06-01|1.000|0.0325
2052-06-01|1.000|0.0505
2054-06-01|0.400|0.0550
2062-06-01|0.500|0.0525
2062-06-01|0.011|0.0400
'@ | ConvertFrom-Csv -Delimiter '|'
$bookDebtCosts=0.081d

# Read only driver data from Model. No Model functions or schedules are used.
$inputText=Get-Content (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$driver=@{}
foreach ($name in 'revenueRows','costRows') {
    $pattern='(?ms)^\$'+$name+"=@'\r?\n(.*?)\r?\n'@"
    $match=[regex]::Match($inputText,$pattern)
    if (!$match.Success) { throw "Driver table missing: $name" }
    $driver[$name]=@($match.Groups[1].Value | ConvertFrom-Csv -Delimiter '|')
}

if (121d/(1.10d*1.10d) -ne 100d) { throw 'Known two-period calculation failed' }
if ($weights.A+$weights.B+$weights.C+$weights.D+$weights.E -ne 1d) { throw 'Probability sum fails' }
$r=$treasury+$erp
$elapsed=[decimal]($asOf-[datetime]'2026-10-01').Days/92d
$opCash=$required+$trapped
$openingDebt=$septDebt-$octRedemption
$decCash=$septCash-$octRedemption+$elapsed*($q4Cash-$q4Buybacks)
$dividend=0.14d*$basic
$excess=$decCash-$opCash-$dividend+$strategic*$recoveryFraction
$invested=$septEquity+$septDebt-$septCash+$opCash-$strategic
$L=$septDebt/$invested
$startFixed=$septFixed+$elapsed*$q4StockDelta.Fixed
$startWc=$septWc+$elapsed*$q4StockDelta.Wc
$startCredit=$septCredit+$elapsed*$q4StockDelta.Credit
$otherCapital=$invested-$opCash-$septFixed-$septWc-$septCredit
$gross=0d
foreach ($item in $legacy) { $gross+=[decimal]$item.Amount }
if ($gross-$bookDebtCosts -ne $openingDebt) { throw 'Debt par does not reconcile' }
$bookScale=$openingDebt/$gross

function Interpolate($inputRows,[string]$id,[int]$year) {
    $path=@($inputRows | Where-Object ID -eq $id)
    $lo=@($path | Where-Object { [int]$_.P -le $year })[-1]
    $hi=@($path | Where-Object { [int]$_.P -ge $year })[0]
    $part=0d
    if ($lo.P -ne $hi.P) { $part=[decimal]($year-[int]$lo.P)/([int]$hi.P-[int]$lo.P) }
    $result=@{}
    foreach ($col in $lo.PSObject.Properties.Name | Where-Object { $_ -notin 'ID','P' }) {
        $result[$col]=[decimal]$lo.$col*(1d-$part)+[decimal]$hi.$col*$part
    }
    $result
}

function Annual-Operations([string]$id,[int]$year) {
    $v=Interpolate $driver.revenueRows $id $year
    $c=Interpolate $driver.costRows $id $year
    $bp=0.0001d
    $extra=[decimal][Math]::Max(0,$year-1)*$pspMatureCost/9d
    $brand=$bp*$v.BV*$v.BY
    $psp=$bp*$v.PV*$v.PY
    $pos=$bp*$v.SV*$v.SY
    $consumer=$v.MA*$v.EV*$v.EF/1000d
    $attach=$v.PV*($v.AT*$bp)*($v.AY*$bp)
    $creditSales=$bp*($v.RT*$v.CY+$v.PL*$v.LY)+$v.PR
    $floatSales=$bp*$v.FL*$v.FY
    $other=$pos+$consumer+$attach+$creditSales+$floatSales
    $sales=$brand+$psp+$other
    $processingFees=$bp*($c.BC*$v.BV+($c.PC+$extra)*$v.PV+$c.OC*$other)
    $txLoss=$bp*(($c.BL*$v.BV+$c.PL*$v.PV)/10d+$c.OL*$other)
    $creditLoss=$bp*$c.CL*$creditSales
    $tmd=$sales-$processingFees-$txLoss-$creditLoss
    $support=$sales*$c.SU*$bp
    $salesExpense=$sales*$c.SA*$bp
    $tech=$sales*$c.TE*$bp
    $admin=$sales*$c.AD*$bp
    $reset=$sales*$c.RE*$bp
    @{
        Sales=$sales; Brand=$brand; PSP=$psp; OtherSales=$other
        Fees=$processingFees; TxLoss=$txLoss; CreditLoss=$creditLoss; Tmd=$tmd
        Support=$support; Marketing=$salesExpense; Tech=$tech; Admin=$admin; Reset=$reset
        EBIT=$tmd-$support-$salesExpense-$tech-$admin-$reset
        Capex=$sales*$c.CA*$bp; DA=$sales*$c.DA*$bp; SBC=$sales*$c.SBC*$bp
        WcRate=$c.WC*$bp; Loans=$v.RT+$v.PL-$v.CF
    }
}

function Coupon-Interest([decimal]$debt,[decimal]$refi,[datetime]$start,[datetime]$end) {
    # Keep opening principal outstanding, switch the rate as a note matures.
    $days=[decimal]($end-$start).Days
    $adjust=0d
    $principalLive=0d
    foreach ($item in $legacy) {
        $maturity=[datetime]$item.Maturity
        if ($maturity -le $start) { continue }
        $liveDays=[Math]::Min([decimal]($maturity-$start).Days,$days)
        $principal=[decimal]$item.Amount*$bookScale
        $principalLive+=$principal
        $adjust+=$principal*$liveDays/$days*([decimal]$item.Coupon-$refi)
    }
    if ($principalLive -gt $debt) { $adjust*=$debt/$principalLive }
    $debt*$refi+$adjust
}

$q4=Annual-Operations 'Q' 0
$fy26Sales=$nineMonthSales+$q4.Sales/4d

function Independently-Value([string]$id,[decimal]$rate,[bool]$dated,[bool]$coupons,[bool]$noBorrow=$false,[bool]$preFade=$false,[bool]$capitalizeSbc=$false,[bool]$exactPortfolio=$false) {
    if ($id -eq 'E') {
        $factor=1d
        for ($i=1;$i -le $defaultYear;$i++) { $factor*=1d+$rate }
        $raw=($distressGross-$distressCost-$openingDebt)/($shares*$factor)
        return @{Value=[Math]::Max(0d,$raw); Raw=$raw}
    }

    $fiscal=1..10 | ForEach-Object { Annual-Operations $id $_ }
    $refi=$refiBase
    if ($id -in 'C','D') { $refi+=$highRiskSpread }
    $leverage=$L
    if ($exactPortfolio) {
        $increment=$note8Portfolio-$strategic
        $leverage=$septDebt/($invested-$increment)
        $excess=$excess+$increment*$recoveryFraction
        $otherCapital=$otherCapital-$increment
    }
    if ($noBorrow) { $leverage=0d }
    $cash=$opCash
    $fixedAsset=$startFixed
    if ($capitalizeSbc) { $fixedAsset+=$elapsed*0.400d*$capitalizedSbcPerCashCapex }
    $wc=$startWc
    $credit=$startCredit
    $debt=$openingDebt
    $equity=$cash+$fixedAsset+$wc+$credit+$otherCapital-$debt
    $discount=1d
    $explicit=0d
    $lastRevenue=$fy26Sales
    $rows=[System.Collections.Generic.List[object]]::new()

    for ($i=0;$i -lt 10;$i++) {
        $start=$asOf.AddYears($i)
        $end=$asOf.AddYears($i+1)
        $jan=[datetime]::new($end.Year,1,1)
        $fraction=[decimal]($end-$jan).Days/($jan.AddYears(1)-$jan).Days
        $now=$fiscal[$i]
        $flow=$now.Clone()
        $flowKeys=$now.Keys | Where-Object { $_ -notin 'WcRate','Loans' }
        if ($i -eq 0) {
            foreach ($key in $flowKeys) { $flow[$key]=$now[$key]*$fraction+$q4[$key]*(1d-$elapsed)/4d }
            $prevWc=$septWc+$q4StockDelta.Wc
            $prevCredit=$septCredit+$q4StockDelta.Credit
            $prevSales=$fy26Sales
        } elseif ($dated) {
            $prior=$fiscal[$i-1]
            $tail=[decimal]($jan-$start).Days/($jan-$jan.AddYears(-1)).Days
            foreach ($key in $flowKeys) { $flow[$key]=$now[$key]*$fraction+$prior[$key]*$tail }
            $prevWc=$prior.WcRate*$prior.Sales
            $prevCredit=$prior.Loans
            $prevSales=$prior.Sales
        }
        $nextWc=$flow.Sales*$now.WcRate
        $nextCredit=$now.Loans
        $nextCash=$trapped+$required*$flow.Sales/$fy26Sales
        if ($dated) {
            $nextWc=$prevWc*(1d-$fraction)+$now.WcRate*$now.Sales*$fraction
            $nextCredit=$prevCredit*(1d-$fraction)+$now.Loans*$fraction
            $nextCash=$trapped+$required*($prevSales*(1d-$fraction)+$now.Sales*$fraction)/$fy26Sales
        }
        if ($preFade -and $i -gt 4) {
            $p5=$rows[4]
            $flow.EBIT=$p5.Margin*$flow.Sales
            $flow.CAPEX=$p5.CashCapex/$p5.Sales*$flow.Sales
            $flow.DA=$p5.DA/$p5.Sales*$flow.Sales
            $nextWc=$p5.Wc/$p5.Sales*$flow.Sales
        }

        $cashCapex=$flow.Capex
        $capSbc=0d
        if ($capitalizeSbc) { $capSbc=$cashCapex*$capitalizedSbcPerCashCapex }
        $flow.Capex=$cashCapex+$capSbc

        if ($coupons) {
            $interest=Coupon-Interest $debt $refi $start $end
        } else {
            $old=[Math]::Min($debt,$openingDebt*(1d-$oldRoll[$i]))
            $interest=$old*0.04d+($debt-$old)*$refi
        }
        $rateTax=$taxRate
        if ($i -eq 0) { $rateTax=$nearTax }
        $tax=($flow.EBIT-$interest)*$rateTax
        $income=$flow.EBIT-$interest-$tax
        $fixedInv=$flow.Capex-$flow.DA
        $wcInv=$nextWc-$wc
        $otherInv=$nextCredit-$credit+$nextCash-$cash
        $inv=$fixedInv+$wcInv+$otherInv
        $borrow=$leverage*$inv
        $owner=$income+$flow.DA-$flow.Capex-$wcInv-$otherInv+$borrow
        $discount*=1d+$rate
        $pv=$owner/$discount
        $explicit+=$pv

        $fixedAsset+=$fixedInv
        $debt+=$borrow
        $equity+=$income-$owner
        $cash=$nextCash
        $wc=$nextWc
        $credit=$nextCredit
        $assets=$cash+$fixedAsset+$wc+$credit+$otherCapital
        $imbalance=$assets-$debt-$equity
        if ([Math]::Abs($imbalance) -gt 0.000000001d) { throw "Unbalanced $id period $($i+1)" }
        if ([Math]::Abs($flow.Brand+$flow.PSP+$flow.OtherSales-$flow.Sales) -gt 0.000000001d) { throw 'Revenue subtotal error' }
        $rows.Add([pscustomobject][ordered]@{
            P=$i+1; End=$end.ToString('yyyy-MM-dd'); Sales=$flow.Sales; Growth=$flow.Sales/$lastRevenue-1d
            Branded=$flow.Brand; PSP=$flow.PSP; OtherSales=$flow.OtherSales; Fees=$flow.Fees
            TxLoss=$flow.TxLoss; CreditLoss=$flow.CreditLoss; Tmd=$flow.Tmd; Support=$flow.Support
            Marketing=$flow.Marketing; Tech=$flow.Tech; Admin=$flow.Admin; Reset=$flow.Reset; SBC=$flow.SBC
            EBIT=$flow.EBIT; Margin=$flow.EBIT/$flow.Sales; Interest=$interest; Tax=$tax; NI=$income
            DA=$flow.DA; CashCapex=$cashCapex; CapSbc=$capSbc; Capex=$flow.Capex; DeltaWC=$wcInv; OtherInv=$otherInv; Invest=$inv; Borrow=$borrow
            Owner=$owner; PV=$pv; Cash=$cash; Fixed=$fixedAsset; WC=$wc; Credit=$credit
            OtherCapital=$otherCapital; Assets=$assets; Debt=$debt; Equity=$equity; Difference=$imbalance
        })
        $lastRevenue=$flow.Sales
    }

    $last=$rows[9]
    $Rnew=$rate
    if ($id -in 'A','B') { $Rnew=$moatR }
    $tSales=$last.Sales*(1d+$g)
    $tEbit=$last.EBIT*(1d+$g)
    $nopat=$tEbit*(1d-$taxRate)
    $tInterest=$debt*$refi
    if ($coupons) { $tInterest=Coupon-Interest $debt $refi ($asOf.AddYears(10)) ($asOf.AddYears(11)) }
    $tIncome=$nopat-$tInterest*(1d-$taxRate)
    $tInv=$g/$Rnew*$nopat
    $tBorrow=$leverage*$tInv
    $tOwner=$tIncome-$tInv+$tBorrow
    $terminalValue=$tOwner/($rate-$g)
    $pvTerminal=$terminalValue/$discount
    $raw=($explicit+$pvTerminal+$excess)/$shares
    @{
        Value=[Math]::Max(0d,$raw); Raw=$raw; Rows=$rows; Explicit=$explicit; TerminalPV=$pvTerminal
        TermSales=$tSales; TermEBIT=$tEbit; NOPAT=$nopat; TermInterest=$tInterest; TermNI=$tIncome
        TermInvestment=$tInv; TermBorrow=$tBorrow; TermOwner=$tOwner; TV=$terminalValue; R=$Rnew; Discount=$discount
    }
}

function Cent([decimal]$number) { [Math]::Round($number,2,[MidpointRounding]::AwayFromZero) }
$oldWeighted=0d
$datedWeighted=0d
$couponWeighted=0d
$sbcWeighted=0d
$finalWeighted=0d
$printedWeighted=0d
$diagnostic=@{}
$jsonRows=[System.Collections.Generic.List[string]]::new()
'r {0:P2} g {1:P2} L {2:P4} shares {3:F9} excess {4:F6} valuation cash {5:F6} opening debt {6:F3}' -f $r,$g,$L,$shares,$excess,$decCash,$openingDebt
'Updated L {0:P6} and excess {1:F6}' -f ($septDebt/($invested-($note8Portfolio-$strategic))),($excess+($note8Portfolio-$strategic)*$recoveryFraction)
'Q4 revenue {0:F6} TMD {1:F6} EBIT {2:F6} FY26 revenue {3:F6}' -f ($q4.Sales/4d),($q4.Tmd/4d),($q4.EBIT/4d),$fy26Sales
foreach ($id in $weights.Keys) {
    $original=Independently-Value $id $r $false $false
    $dated=Independently-Value $id $r $true $false
    $couponCase=Independently-Value $id $r $true $true
    $withSbc=Independently-Value $id $r $true $true $false $false $true
    $final=Independently-Value $id $r $true $true $false $false $true $true
    if ((Cent $original.Value) -ne $published[$id]) { throw "Original $id fails replication: $($original.Value)" }
    $oldWeighted+=$weights[$id]*$original.Value
    $datedWeighted+=$weights[$id]*$dated.Value
    $couponWeighted+=$weights[$id]*$couponCase.Value
    $sbcWeighted+=$weights[$id]*$withSbc.Value
    $finalWeighted+=$weights[$id]*$final.Value
    $printedWeighted+=$weights[$id]*(Cent $final.Value)
    '{0} original {1:F8} dated {2:F8} coupons {3:F8} SBC {4:F8} final {5:F8} raw {6:F8}' -f $id,$original.Value,$dated.Value,$couponCase.Value,$withSbc.Value,$final.Value,$final.Raw
    $encoded=ConvertTo-Json -InputObject $names[$id] -Compress
    $invariant=[Globalization.CultureInfo]::InvariantCulture
    $p=$weights[$id].ToString('0.00',$invariant)
    $v=(Cent $final.Value).ToString('F2',$invariant)
    $jsonRows.Add(('  {"name": '+$encoded+', "probability": '+$p+', "fair_value": '+$v+'}'))
    if ($id -eq 'E') { continue }
    $minus=Independently-Value $id ($r-0.01d) $true $true $false $false $true $true
    $plus=Independently-Value $id ($r+0.01d) $true $true $false $false $true $true
    $noNew=Independently-Value $id $r $true $true $true $false $true $true
    $hold=Independently-Value $id $r $true $true $false $true $true $true
    'Sensitivities {0} {1:F2} {2:F2} {3:F2} {4:F2}' -f $id,$minus.Value,$plus.Value,$noNew.Value,$hold.Value
    'Bridge {0} explicitPV {1:F4} termPV {2:F4} termSales {3:F4} termEBIT {4:F4} NOPAT {5:F4} termInterest {6:F4} termNI {7:F4} termInvestment {8:F4} termBorrow {9:F4} termOwner {10:F4} TV {11:F4} R {12:P2} factor {13:F8}' -f $id,$final.Explicit,$final.TerminalPV,$final.TermSales,$final.TermEBIT,$final.NOPAT,$final.TermInterest,$final.TermNI,$final.TermInvestment,$final.TermBorrow,$final.TermOwner,$final.TV,$final.R,$final.Discount
    $p5=$final.Rows[4]
    $p10=$final.Rows[9]
    'Sizes {0} P5 {1:F4} vs {2:P2} P10 {3:F4} vs {4:P2} growth {5:P2} margins P5 {6:P2} P10 {7:P2} interest P1 {8:F4} P10 {9:F4} prior {10:F4}/{11:F4}' -f $id,$p5.Sales,($p5.Sales/$sizes[$id][0]-1d),$p10.Sales,($p10.Sales/$sizes[$id][1]-1d),$p10.Growth,$p5.Margin,$p10.Margin,$final.Rows[0].Interest,$p10.Interest,$original.Rows[0].Interest,$original.Rows[9].Interest
    foreach ($i in 0,1) {
        $row=$final.Rows[$i]
        if (!$diagnostic.ContainsKey($i)) { $diagnostic[$i]=@{Sales=0d; NI=0d} }
        $diagnostic[$i].Sales+=$weights[$id]*$row.Sales
        $diagnostic[$i].NI+=$weights[$id]*$row.NI
        '{0} P{1} revenue {2:F8} net income {3:F8} EPS {4:F6}' -f $id,($i+1),$row.Sales,$row.NI,($row.NI/$shares)
    }
    if ($ExportSchedules) { $final.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv") -NoTypeInformation -Encoding UTF8 }
}
foreach ($i in 0,1) {
    'Weighted P{0} revenue {1:F8} net income {2:F8} EPS {3:F6}' -f ($i+1),$diagnostic[$i].Sales,$diagnostic[$i].NI,($diagnostic[$i].NI/$shares)
}
'Weighted original {0:F8} dated {1:F8} coupons {2:F8} SBC {3:F8} final {4:F8} printed {5:F8}' -f $oldWeighted,$datedWeighted,$couponWeighted,$sbcWeighted,$finalWeighted,$printedWeighted
'Effects timing {0:F8} coupons {1:F8} capitalizedSbc {2:F8} strategic {3:F8}' -f ($datedWeighted-$oldWeighted),($couponWeighted-$datedWeighted),($sbcWeighted-$couponWeighted),($finalWeighted-$sbcWeighted)
$jsonText='['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$roundTrip=ConvertFrom-Json -InputObject $jsonText
$testWeight=0d
$testValue=0d
$index=0
if ($roundTrip.Count -ne $weights.Count) { throw 'JSON row count' }
foreach ($row in $roundTrip) {
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON keys' }
    $id=@($weights.Keys)[$index]
    $prob=[decimal]$row.probability
    if ($row.name -cne $names[$id] -or $prob -ne $weights[$id]) { throw 'JSON outcome mismatch' }
    $step=0.05d
    if ($prob -lt 0.10d) { $step=0.01d }
    if ($prob % $step -ne 0d) { throw 'Probability step fails' }
    $index++
    $testWeight+=$prob
    $testValue+=[decimal]$row.probability*[decimal]$row.fair_value
}
if ($testWeight -ne 1d -or $testValue -ne $printedWeighted) { throw 'JSON verification failed' }
$jsonText

