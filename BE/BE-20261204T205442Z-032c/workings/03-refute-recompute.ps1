param([switch]$Export)
$ErrorActionPreference = 'Stop'
# Recover driver inputs only, never the prior forecast output or functions.
$source = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$block = [regex]::Match($source, "(?s)\x24drivers = @'\r?\n(?<rows>.*?)\r?\n'@")
if (-not $block.Success) { throw 'Driver inputs missing' }
$inputs = $block.Groups['rows'].Value | ConvertFrom-Csv
$baseRate = [decimal]0.0508 + [decimal]0.0462
$growth = [decimal]0.035
$valuation = [datetime]'2026-12-04'
$shares = ([decimal]295656689 + 9319315 + 1610198 + 3369387) / 1000000
$prob = @{ A = [decimal]0.20; B = [decimal]0.50; C = [decimal]0.25; D = [decimal]0.05 }
$parameters = @{
    A = @{ Retention=[decimal]0.971; Capture=[decimal]0.80; ServiceCost=[decimal]0.78; Refi=[decimal]0.068; Fade=5; Credit=510; Paydown=0 }
    B = @{ Retention=[decimal]0.951; Capture=[decimal]0.74; ServiceCost=[decimal]0.82; Refi=[decimal]0.073; Fade=4; Credit=510; Paydown=0 }
    C = @{ Retention=[decimal]0.930; Capture=[decimal]0.68; ServiceCost=[decimal]0.85; Fade=4; Refi=[decimal]0.085; Credit=260; Paydown=1250 }
}
# Opening re-derived from Sept Form 10-Q (USD millions).
$wealth = [decimal]1963.110
$cashOnHand = [decimal]2486.702
$opCash = [decimal]180
$restrictedAndJV = [decimal]18.662 + [decimal]21.444
$bookNotes = [decimal]2476.449
$cashLeaseBook = [decimal]35.694 + [decimal]4.619
$netPlant = [decimal]539.726 - ([decimal]184.995 - [decimal]35.694)
$grossCurrent = [decimal]634.743 + [decimal]858.646 + [decimal]927.670 + [decimal]117.610 + [decimal]178.244 + [decimal]372.115
$tradeLiab = [decimal]493.033 + [decimal]70.267 + [decimal]479.782 + [decimal]754.380 + [decimal]20.062 + [decimal]8.974 - [decimal]4.619
$rouNet = [decimal]99.947 - [decimal]120.531
$prepaidStock = [decimal]90.967 + [decimal]215.533
$fundJv = [decimal]28.236
$note30 = [decimal]2500
$note29 = [decimal]22.771
$octoberNote = [decimal]2.950
$surplusSept = $cashOnHand - [decimal]18.662 - $opCash
$investedSept = $bookNotes + $cashLeaseBook + $wealth - $surplusSept
$capitalFromAssets = $opCash + $restrictedAndJV + $grossCurrent - $tradeLiab + $netPlant + $rouNet + $prepaidStock + $fundJv
$fundingL = ($bookNotes + $cashLeaseBook) / $investedSept
if ($capitalFromAssets -ne $investedSept) { throw 'Reported opening balance does not reconcile' }
# Forecast stub independently from guidance less latest filed interim sales.
$q4sales = ([decimal]4400 + [decimal]4600)/2 - [decimal]3052.256
$q4netProduct = $q4sales - [decimal](80+84+11)
$q4ebit = $q4sales - [decimal](813+85+68+8+60+102+60)
$q4ni = $q4ebit + [decimal]22 - [decimal]7.5 - [decimal]1 - [decimal]1.2
$afterQ4 = [decimal]([datetime]'2026-12-31' - $valuation).Days / 92
$beforeQ4 = 1-$afterQ4
$q4Before = $beforeQ4 * ($q4ni + [decimal](19+60-165-140+24-6-7)) - $octoberNote
$q4AfterCalendar = [decimal]([datetime]'2027-12-04' - [datetime]'2026-12-31').Days / 365
$stubYearFraction = [decimal]($valuation - [datetime]'2026-09-30').Days / 365
# Note 9 undiscounted lease payments combined; split undisclosed years 2032+
# equally over three years for discounting only. All residual payments get paid.
$leaseCalendar = @{
    2026=[decimal]5.897; 2027=[decimal]19.637; 2028=[decimal]13.702; 2029=[decimal]8.759
    2030=[decimal]6.474; 2031=[decimal]4.110; 2032=([decimal]9.946/3)
    2033=([decimal]9.946/3); 2034=([decimal]9.946/3); 2035=[decimal]0; 2036=[decimal]0
}
$leaseStubPayment = $leaseCalendar[2026] * $beforeQ4
$leasePayments = @()
for ($j=1; $j -le 10; $j++) {
    $end = $valuation.AddYears($j)
    $previous = $end.Year-1
    $priorFraction = [decimal]([datetime]::new($previous,12,31) - $end.AddYears(-1)).Days / ([datetime]::new($previous,12,31)-[datetime]::new($previous-1,12,31)).Days
    if ($j -eq 1) { $priorFraction = $afterQ4 }
    $inYear = [decimal]($end-[datetime]::new($end.Year-1,12,31)).Days / ([datetime]::new($end.Year,12,31)-[datetime]::new($end.Year-1,12,31)).Days
    $leasePayments += $priorFraction*$leaseCalendar[$previous]+$inYear*$leaseCalendar[$end.Year]
}
# Infer an effective rate from the starting cash liability and cash schedule.
# This keeps the opening booked claim and pays every filed nominal dollar.
$lo = [decimal]0
$hi = [decimal]1
for($j=0;$j -lt 75;$j++){
    $trial = ($hi+$lo)/2
    $factor = 1 + $trial*$stubYearFraction
    $pvLease = $leaseStubPayment / $factor
    foreach($payment in $leasePayments){
        $factor *= 1+$trial
        $pvLease += $payment/$factor
    }
    if($pvLease -gt $cashLeaseBook){ $lo=$trial } else { $hi=$trial }
}
$leaseCoupon = ($hi+$lo)/2
$datedGreen = [decimal]([datetime]'2029-12-04'-[datetime]'2029-06-01').Days / 365
$datedBig = [decimal]([datetime]'2030-12-04'-[datetime]'2030-11-15').Days / 365

function Run-AuditCase {
    param([string]$Id,[decimal]$DiscountRate,[int]$Stage,[switch]$NoCredit,[switch]$HoldRatios)
    $c = $parameters[$Id]
    $q4Principal = [decimal]7*$beforeQ4
    $openingExcess = $surplusSept + $q4Before
    if($Stage -ge 2) {
        $q4Principal = $leaseStubPayment - $cashLeaseBook*$leaseCoupon*$stubYearFraction
        # Other components of Q4 cash remain the same. The old estimate had
        # $7m of full-quarter lease principal and 12% annual lease interest.
        $openingExcess += ([decimal]7*$beforeQ4 + $cashLeaseBook*[decimal]0.12*$stubYearFraction) - $leaseStubPayment
    }
    $leases = $cashLeaseBook-$q4Principal
    $draw = [decimal]0
    $termBalance = $note29+$note30
    $debt = $termBalance+$leases
    $cash = $opCash+$restrictedAndJV
    $netNwc = $cash+$grossCurrent+[decimal]140*$beforeQ4-$tradeLiab+$rouNet
    $plant = $netPlant+[decimal](165-19)*$beforeQ4
    $warrant = $prepaidStock-[decimal]24*$beforeQ4
    $jv = $fundJv+[decimal]6*$beforeQ4
    $capital = $netNwc+$plant+$warrant+$jv
    $equity = $capital-$debt
    $meanFleet = [decimal]3
    $fed = [decimal]1500; $state=[decimal]1100; $credits=[decimal]5; $deferredInterest=[decimal]0
    $criterion = [decimal]0.001
    $saleTax = [decimal]0.245
    $discount = [decimal]1; $pvYears = [decimal]0
    $anchors = @{}
    $records = foreach($raw in $inputs.Where({$_.ID -eq $Id})){
        $y = [int]$raw.Y
        $i = @{}
        foreach($prop in $raw.PSObject.Properties){ if($prop.Name -ne 'ID'){ $i[$prop.Name]=[decimal]$prop.Value } }
        $curr = [decimal]1; $q=[decimal]0
        if($y -eq 1){ $curr=$q4AfterCalendar; $q=$afterQ4 }
        $fleetEnd = $meanFleet + ($meanFleet*($c.Retention-1)+$i.GW*$c.Capture)*$curr + [decimal]0.54*$c.Capture*$q
        $fleetAvg = ($meanFleet+$fleetEnd)/2
        $meanFleet = $fleetEnd
        $prepaidUse = [Math]::Min($warrant, $curr*$i.Warrant+$q*[decimal]24)
        if($y -eq 5){ $prepaidUse=$warrant }
        $warrant -= $prepaidUse
        $productSales = $curr*$i.GW*$i.ASP + $q*($q4netProduct+24) - $prepaidUse
        $installSales = $curr*$i.GW*$i.Attach*$i.EPC +$q*80
        $serviceSales = $curr*$fleetAvg*$i.Fee+$q*84
        $kMWh = $i.Elec * [decimal]8.760 * [decimal]0.90
        $powerSales = $curr*$kMWh*[decimal]0.130+$q*11
        $sales = $productSales+$installSales+$serviceSales+$powerSales
        $ramp = [Math]::Max([decimal]0,[decimal]($y-5))/5
        $deprPpa = $i.Elec*[decimal]0.13
        $productCost = $curr*($i.GW*($i.Mat+$i.Labor+$i.Wr)+$i.Factory+($i.DA-$deprPpa)*[decimal]0.65)+$q*813
        $installFactor = switch($Id){ 'A'{[decimal]0.985-$ramp*[decimal]0.055} 'B'{[decimal]1.015-$ramp*[decimal]0.018} 'C'{[decimal]1.045-$ramp*[decimal]0.045} }
        $installCost = ($installSales-$q*80)*$installFactor+$q*85
        $earlyField = [Math]::Max([decimal]0,[decimal](4-$y))*[decimal]0.016
        $serviceCost = ($serviceSales-$q*84)*($c.ServiceCost+$earlyField)+$q*68
        $powerCost = $curr*($kMWh*([decimal]0.031875+[decimal]0.038+([decimal]0.31-$i.GrossPPA)/10)+$deprPpa)+$q*8
        $expense = $curr*($i.RD+$i.SG+$i.SBC+($i.DA-$deprPpa)*[decimal]0.35)+$q*[decimal](60+102+60)
        $profit = $sales-($productCost+$installCost+$serviceCost+$powerCost+$expense)
        $dep = $i.DA*$curr+19*$q
        $capex = $i.Capex*$curr+165*$q
        $currentAsset = $sales*($i.AR+$i.Unb+$i.Inv+$i.Adv+[decimal]0.04)+$restrictedAndJV
        $currentLiab = $sales*($i.AP+$i.Acc+$i.Dep)
        $operLease = -$sales*[decimal]0.0045
        if($y -eq $c.Fade){
            $anchors=@{ Margin=$profit/$sales; Dep=$dep/$sales; Capex=$capex/$sales
                TradeAsset=($currentAsset-$restrictedAndJV-[decimal]0.04*$sales)/$sales; Liab=$currentLiab/$sales; ROU=$operLease/$sales }
        }
        if($HoldRatios -and $y -gt $c.Fade){
            $profit=$sales*$anchors.Margin; $dep=$sales*$anchors.Dep; $capex=$sales*$anchors.Capex
            $currentAsset=$sales*($anchors.TradeAsset+[decimal]0.04)+$restrictedAndJV
            $currentLiab=$sales*$anchors.Liab; $operLease=$sales*$anchors.ROU
        }
        $freshNwc = $currentAsset-$currentLiab+$operLease
        $wcUse=$freshNwc-$netNwc; $netNwc=$freshNwc
        $plant += $capex-$dep
        $jvProfit=$jv*[decimal]0.06
        $jvDist=$jv*[decimal]0.03
        $other=$i.JV*$curr+6*$q+$jvProfit-$jvDist-$prepaidUse
        $jv += $other+$prepaidUse
        $investment = $capex-$dep+$wcUse+$other
        $leaseInterest = $leases*[decimal]0.12
        $leasePrincipal = [Math]::Min($leases,[decimal]8.5)
        if($Stage -ge 2){
            $leaseInterest=$leases*$leaseCoupon
            $leasePrincipal=$leasePayments[$y-1]-$leaseInterest
            if([Math]::Abs($leases-$leasePrincipal) -lt [decimal]0.000001){ $leasePrincipal=$leases }
        }
        $int = $leaseInterest + $draw*[decimal]0.065
        $int += if($y -le 3) { $note29*[decimal]0.03 } else { $note29*$c.Refi }
        if($y -gt 4){ $int += ($note30-$c.Paydown)*$c.Refi }
        if($Stage -ge 3 -and $y -eq 3){ $int += $note29*($c.Refi-[decimal]0.03)*$datedGreen }
        if($Stage -ge 3 -and $y -eq 4){ $int += ($note30-$c.Paydown)*$c.Refi*$datedBig }
        $newDraw = [decimal]0
        if($y -eq 4){ $newDraw=-$draw }
        if(-not $NoCredit -and $y -le 3){
            $coverageMax = [Math]::Max([decimal]0,(($profit+$dep)/[decimal]3-$int)/[decimal]0.065)
            $newDraw = [Math]::Max(-$draw,[Math]::Min($fundingL*$investment,[Math]::Min([decimal]$c.Credit-$draw,$coverageMax)))
        }
        $draw += $newDraw
        $leases -= $leasePrincipal
        $notePaid = [decimal]0
        if($y -eq 4){ $notePaid=[decimal]$c.Paydown; $termBalance-=$notePaid }
        $netBorrow = $newDraw-$leasePrincipal-$notePaid
        $closingDebt = $termBalance+$draw+$leases
        if([Math]::Abs($closingDebt-$debt-$netBorrow) -gt [decimal]0.000001){ throw 'Financing roll does not reconcile' }
        $debt=$closingDebt
        $allow = [Math]::Min([Math]::Max([decimal]0,($profit+$dep)*[decimal]0.30),$int+$deferredInterest)
        $deferredInterest += $int-$allow
        $taxable = [Math]::Max([decimal]0,$profit-$allow+$jvProfit)
        $fApply=[Math]::Min($fed,$taxable*[decimal]0.80); $fed-=$fApply
        $sApply=[Math]::Min($state,$taxable*[decimal]0.70); $state-=$sApply
        $fTax=($taxable-$fApply)*[decimal]0.21
        $creditUsed=[Math]::Min($credits,$fTax);$credits-=$creditUsed
        $taxBeforeFloor=$fTax-$creditUsed+($taxable-$sApply)*[decimal]0.035
        $tax = if($Stage -ge 1) { [Math]::Max($taxBeforeFloor,$sales*$criterion) } else { $taxBeforeFloor+$sales*$criterion }
        $ni=$profit-$int+$jvProfit-$tax-$sales*[decimal]0.001
        $owner=$ni+$dep-$capex-$wcUse-$other+$netBorrow
        $equity+=$ni-$owner
        $liabCapital=$debt+$equity
        $assetCapital=$freshNwc+$plant+$jv+$warrant
        if([Math]::Abs($assetCapital-$liabCapital) -gt [decimal]0.000001){ throw "Balance mismatch $Id $y" }
        $discount *= 1+$DiscountRate
        $pv = $owner/$discount
        $pvYears += $pv
        [pscustomobject]@{
          ID=$Id; P=$y; Product=$productSales; Installation=$installSales; Service=$serviceSales; Power=$powerSales
          Sales=$sales; EBIT=$profit; SBC=($curr*$i.SBC+$q*60); Interest=$int; Tax=$tax; NI=$ni
          DA=$dep; Capex=$capex; WC=$wcUse; Other=$other; NetBorrow=$netBorrow; FCFE=$owner; PV=$pv
          WorkingAssets=$currentAsset; WorkingLiabilities=$currentLiab; Plant=$plant; NetOther=($operLease+$jv+$warrant)
          IC=$assetCapital; Debt=$debt; Equity=$equity; JVProfit=$jvProfit
        }
    }
    $m = $records[-1]
    $underlyingNopat = $m.EBIT*(1+$growth)*(1-$saleTax)
    $return = $DiscountRate
    if($Stage -lt 4 -and $Id -eq 'A'){ $return=[decimal]0.16 }
    $terminalInvestment = $growth*$underlyingNopat/$return
    $terminalInterest=$debt*$c.Refi
    $terminalProfit=($m.EBIT+$m.JVProfit)*(1+$growth)
    $terminalEbitda=($m.EBIT+$m.DA)*(1+$growth)
    $termAllow=[Math]::Min($terminalInterest,[Math]::Max([decimal]0,$terminalEbitda*[decimal]0.30))
    $terminalSales=$m.Sales*(1+$growth)
    $opTax=[Math]::Max([decimal]0,$terminalProfit-$termAllow)*$saleTax
    $terminalTax = if($Stage -ge 1){ [Math]::Max($opTax,$terminalSales*$criterion) } else { $opTax+$terminalSales*$criterion }
    $terminalNI = $terminalProfit-$terminalInterest-$terminalTax-$terminalSales*$criterion
    $terminalOwner=$terminalNI-$terminalInvestment
    $tv=$terminalOwner/($DiscountRate-$growth)
    $pvTV = $tv/$discount
    $rawValue=($pvYears+$pvTV+$openingExcess)/$shares
    [pscustomobject]@{
       ID=$Id; Value=[Math]::Max([decimal]0,$rawValue); Raw=$rawValue; PVYears=$pvYears; PVTerminal=$pvTV
       Excess=$openingExcess; Nopat=$underlyingNopat; Return=$return; Reinvest=$terminalInvestment
       TerminalNI=$terminalNI; TerminalOwner=$terminalOwner; TerminalValue=$tv; OpeningDebt=$note29+$note30+$cashLeaseBook-$q4Principal; Schedule=$records
    }
}
if([decimal]1.25*[decimal]1.25 -ne [decimal]1.5625){throw 'Decimal test failed'}
if($prob.A+$prob.B+$prob.C+$prob.D -ne 1){throw 'Probability test failed'}
$liquidPool = [decimal]1100 + [decimal]634.743*[decimal]0.62 + [decimal]858.646*[decimal]0.30 + [decimal]927.670*[decimal]0.44 + $netPlant*[decimal]0.36 + [decimal]60
$liquidClaims=[decimal]160+[decimal]850+$note29+$note30+$cashLeaseBook
$liquidRaw=($liquidPool-$liquidClaims)/$shares
$stages = @{}
$stageTable = foreach($stage in 0..4){
    $summary=@{}
    $precise=[decimal]0
    $asPrinted=[decimal]0
    foreach($id in @('A','B','C')){
        $record = Run-AuditCase $id $baseRate $stage
        $summary[$id]=$record
        $precise += $prob[$id]*$record.Value
        $asPrinted += $prob[$id]*[decimal]::Round($record.Value,2)
    }
    $stages[$stage]=$summary
    [pscustomobject]@{Stage=$stage; A=$summary.A.Value; B=$summary.B.Value; C=$summary.C.Value; D=0; Weighted=$precise; Printed=[decimal]::Round($asPrinted,2)}
}
$sens = foreach($id in @('A','B','C')){
    $final = $stages[4][$id]
    [pscustomobject]@{ID=$id; Prob=$prob[$id]; Old=$stages[0][$id].Value; New=$final.Value
     Minus=(Run-AuditCase $id ($baseRate-[decimal]0.01) 4).Value; Plus=(Run-AuditCase $id ($baseRate+[decimal]0.01) 4).Value
     NoBorrow=(Run-AuditCase $id $baseRate 4 -NoCredit).Value; Freeze=(Run-AuditCase $id $baseRate 4 -HoldRatios).Value
     OriginalMinus=(Run-AuditCase $id ($baseRate-[decimal]0.01) 0).Value; OriginalPlus=(Run-AuditCase $id ($baseRate+[decimal]0.01) 0).Value
     OriginalNoBorrow=(Run-AuditCase $id $baseRate 0 -NoCredit).Value; OriginalFreeze=(Run-AuditCase $id $baseRate 0 -HoldRatios).Value
     PVExplicit=$final.PVYears; PVTV=$final.PVTerminal; NOPAT=$final.Nopat; Reinvestment=$final.Reinvest; TerminalNI=$final.TerminalNI
     TerminalFCFE=$final.TerminalOwner; TerminalValue=$final.TerminalValue; Excess=$final.Excess; OpeningDebt=$final.OpeningDebt}
}
Write-Output "r $baseRate shares $shares Sept IC $investedSept L $fundingL q4 $q4sales Original cash $($surplusSept+$q4Before) corrected cash $($stages[4].A.Excess) lease rate $leaseCoupon gross leases P1 $($leasePayments[0])"
Write-Output "Pool $liquidPool claims $liquidClaims D raw $liquidRaw"
$stageTable | Format-Table -AutoSize | Out-String | Write-Output
$sens | Select-Object ID,Old,New,Minus,Plus,NoBorrow,Freeze | Format-Table -AutoSize | Out-String | Write-Output
if($Export){
    $stageTable | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-stages.csv')
    $sens | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    foreach($id in @('A','B','C')){
        $stages[4][$id].Schedule | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
    }
}

