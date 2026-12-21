$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
# Dollar amounts in millions. Filed segments: owned, domestic fees, supply, international fees, advertising, US retail, international retail.
$priorQ4 = @(108.350,212.698,935.584,107.432,171.676,3056.1,3240.4)
$reportedYTD = @(225.359,487.817,2176.835,246.502,394.106,7052.3,7377.8)
$stubChanges = @(-.235,.025,.050,.043,.018,.022,.043)
$shareCount = 32.975279
$rate = .0498 + .0462
$priorValues = @(292.40,359.59,305.96,170.83,271.31,0.0)
$cash = 90.0
$fy26Q4Capex = 120 - 60.829
$fy26Q4DA = 30.0
$q4Before = 104/119
$q4After = 15/119
$p1FixedFraction = 350/364
$p1VariableFraction = 1 - .31*14/112
$tranches = @(940,379,826.625,648,500,972.5,500)
$coupons = @(.04118,.04328,.02662,.03668,.04930,.03151,.05217)
$rollYears = @(1,1,2,3,4,5,6)
$rollFraction = @((5/12),(5/12),(2.5/12),(2.5/12),(5/12),(8/12),(5/12))
$q4CashFromOperations = 246.0
$excessCash = [Math]::Max(0.0,229.035+($q4CashFromOperations-$fy26Q4Capex)*$q4Before-78-67.553-1.4-90-1.99*32.896056)
$filedDpc = 15.175
$dpcUnits = 3.901019
$dpcClose = 34.56
$hkdPerUsd = 8.3868/1.0704
$markedDpc = $dpcUnits*$dpcClose/$hkdPerUsd
$centerPassThrough = 193.0 / (193.0+320.070)
$openingWC = 286.489+89.535+45.775-132.253-(184.247-33)-62.241+8
$openingNote = ($tranches | Measure-Object -Sum).Sum
$openingFinance = 126.613+14.616-1.4

# Case input series describe orders, tickets, openings and eligible retail sales rather than forecast dollars.
$regularUS = @(120,120,45,130,125,115,105,95,90,85)
$regularOrders = @(.005,.003,.002,.003,.003,.003,.002,.002,.001,.001)
$regularTicket = @(.020,.019,.018,.021,.020,.020,.020,.020,.020,.020)
$regularAsia = @(620,620,450,630,630,610,590,550,535,500)
$regularOther = @(95,110,40,135,125,100,90,75,65,60)
$regularAsiaComp = @(.017,.017,.014,.018,.017,.017,.016,.015,.014,.014)
$regularOtherComp = @(.012,.013,.010,.014,.014,.014,.014,.014,.014,.014)
$unit = @(1,1,1,1,1,1,1,1,1,1)
$inputs = @(
    @{Id='A'; Name='Franchise Compounding'; Weight=.50; US=$regularUS; Orders=$regularOrders; Ticket=$regularTicket; Asia=$regularAsia; Other=$regularOther; AsiaComp=$regularAsiaComp; OtherComp=$regularOtherComp; Supply=$unit; Royal=$unit; Owned=0; Coupon=.0615; Tax=.222; G=.026; R=.185; Research5=6000; Research10=7100},
    @{Id='B'; Name='Solo Meals'; Weight=.15; US=@(128,155,85,175,165,155,135,105,100,70); Orders=@(.014,.022,.025,.030,.029,.026,.023,.019,.016,.006); Ticket=@(.018,.016,.013,.015,.016,.018,.018,.019,.019,.018); Asia=$regularAsia; Other=$regularOther; AsiaComp=$regularAsiaComp; OtherComp=$regularOtherComp; Supply=$unit; Royal=$unit; Owned=1; Coupon=.0615; Tax=.222; G=.026; R=.185; Research5=6400; Research10=8300},
    @{Id='C'; Name='Asian Buildout'; Weight=.15; US=$regularUS; Orders=$regularOrders; Ticket=$regularTicket; Asia=@(790,940,800,1150,1150,1070,950,800,675,550); Other=$regularOther; AsiaComp=@(.030,.032,.026,.036,.034,.031,.029,.025,.022,.020); OtherComp=$regularOtherComp; Supply=$unit; Royal=$unit; Owned=0; Coupon=.0615; Tax=.226; G=.026; R=.185; Research5=6000; Research10=7200},
    @{Id='D'; Name='Network Erosion'; Weight=.10; US=@(90,25,-95,-105,-65,-25,0,20,35,45); Orders=@(-.005,-.014,-.011,-.015,-.011,-.008,-.005,-.003,-.002,-.001); Ticket=@(.014,.010,.013,.013,.015,.017,.018,.019,.020,.020); Asia=$regularAsia; Other=$regularOther; AsiaComp=$regularAsiaComp; OtherComp=$regularOtherComp; Supply=@(1,.994,.981,.958,.945,.934,.924,.919,.919,.920); Royal=$unit; Owned=-4; Coupon=.068; Tax=.222; G=.018; R=$null; Research5=5000; Research10=5500},
    @{Id='E'; Name='Master Retrenchment'; Weight=.08; US=$regularUS; Orders=$regularOrders; Ticket=$regularTicket; Asia=@(600,610,430,610,610,605,580,550,535,500); Other=@(-80,-190,-180,-80,10,40,65,70,65,60); AsiaComp=$regularAsiaComp; OtherComp=@(-.010,-.022,-.024,-.015,.004,.012,.016,.016,.015,.014); Supply=$unit; Royal=@(.99,.97,.95,.94,.94,.95,.96,.97,.98,.98); Owned=0; Coupon=.064; Tax=.222; G=.026; R=.185; Research5=5900; Research10=7000}
)

$estimatedQ4 = @(for($j=0;$j -lt 7;$j++) { $priorQ4[$j] * (17/16) * (1 + $stubChanges[$j]) })
$fy26 = @(for($j=0;$j -lt 7;$j++) { $reportedYTD[$j] + $estimatedQ4[$j] })
$q4 = $estimatedQ4
$nominalFY26Revenue = ($fy26[0..4] | Measure-Object -Sum).Sum
$stubOperatingProfit = $q4[0]*(1-.304-.319-.236)+$q4[1]+$q4[2]*(1-.703-.086-.073)+$q4[3]-(51+18+15+36+14+$fy26Q4DA)
$nominalFY26EBIT = 704.169-3.881-7.780+$stubOperatingProfit

function Get-OperatingForecast($case,[int]$stage) {
    $anchor = if($stage -ge 1) { @(for($j=0;$j -lt 7;$j++) { $fy26[$j] - $q4[$j]/17 }) } else { $fy26 }
    $baseRevenue = ($anchor[0..4] | Measure-Object -Sum).Sum
    $delivery = ($anchor[5]-$anchor[0])/(7027*(.46*26+.54*19))*.46
    $pickup = $delivery*.54/.46
    $initialOrders = $delivery+$pickup
    $dPrice = 26.0
    $pPrice = 19.0
    $asiaSales = .22*$anchor[6]/4200
    $otherSales = .78*$anchor[6]/11100
    $franchises = 7130
    $canada = 665
    $ownedStores = 190
    $asiaStores = 4380
    $otherStores = 11370
    $foodPrice = 1.0
    $usRoyalty = $anchor[1]/($anchor[5]-$anchor[0])
    $adRate = $anchor[4]/($anchor[5]-$anchor[0])
    $intlRate = $anchor[3]/$anchor[6]
    $channelShift = switch($case.Id) { B {-.006} D {-.008} default {0} }
    for($i=0;$i -lt 10;$i++) {
        $p=$i+1
        $qUS = $case.US[$i]
        $qAsia = $case.Asia[$i]
        $qOther = $case.Other[$i]
        $f = $franchises+$qUS/2
        $owned = $ownedStores+$case.Owned/2
        $can = $canada+6
        $delivery *= (1+$case.Orders[$i]+$channelShift)*(1+(@{3=-.139;4=.115;5=.032}[$p]))
        $pickup *= (1+$case.Orders[$i]-.85*$channelShift)*(1+(@{3=-.008;4=.012}[$p]))
        $dPrice *= 1+$case.Ticket[$i]
        $pPrice *= 1+$case.Ticket[$i]
        $ticketSales = $delivery*$dPrice+$pickup*$pPrice
        $orders = ($delivery+$pickup)/$initialOrders
        $domesticRetail = $ticketSales*$f
        $direct = $ticketSales*$owned*1.04
        $fees = $usRoyalty*$domesticRetail
        $advertising = $adRate*$domesticRetail
        $intlCycle = 0.0+(@{3=-.027;4=.019;5=.008}[$p])
        $asiaSales *= 1+$case.AsiaComp[$i]+$intlCycle
        $otherSales *= 1+$case.OtherComp[$i]+$intlCycle
        $otherWeight = if($qOther -gt 0){ .375 } else { .5 }
        $retailInternational = $asiaSales*($asiaStores+.375*$qAsia)+$otherSales*($otherStores+$otherWeight*$qOther)
        $international = $intlRate*$retailInternational*$case.Royal[$i]
        $portion = if($case.Id -eq 'B'){1-.004*[Math]::Min($p,5)}else{1}
        $centerVolume = ($f+$can)/(7027+660)*$orders*$portion*$case.Supply[$i]
        $foodPrice *= $(switch($p){1{1.025} 3{1.040} 4{1.012} default{1.023}})
        $foodOwned = .304*$direct*$foodPrice/[Math]::Pow(1.020,$p)*$portion
        $laborOwned = $anchor[0]*.320*($owned/224)*(.58+.42*$orders)*[Math]::Pow(1.027,$p)
        $otherOwned = $anchor[0]*.235*($owned/224)*(.65+.35*$orders)*[Math]::Pow(1.027,$p)
        $usSupport = 151*(.70+.30*$f/7027)*[Math]::Pow(1.030,$p)
        $foodSupply = .702*$anchor[2]*$centerVolume*$foodPrice
        $supply = $foodSupply+.298*$anchor[2]*$centerVolume*[Math]::Pow(1.025,$p)
        $laborSupply = 280*(.37+.63*$centerVolume)*[Math]::Pow(1.023,$p)
        $otherSupply = 244*(.45+.55*$centerVolume)*[Math]::Pow(1.027,$p)
        $supplySupport = 65*(.66+.34*$centerVolume)*[Math]::Pow(1.025,$p)
        $internationalSupport = 48*(.57+.43*$retailInternational/$anchor[6])*[Math]::Pow(1.022,$p)
        $corp = 119*(.65+.35*($fees+$international)/($anchor[1]+$anchor[3]))*[Math]::Pow(1.026,$p)
        $sbc = 45*[Math]::Pow(1.029,$p)
        $centerShock = 0.0+(@{3=20;4=5}[$p])
        $addSoftware = if($p -le 5){0.0+(@{B=7;C=2;E=2}[$case.Id])}else{0}
        switch($case.Id) {
            B { $usSupport += 8*[Math]::Min($p,4)/4+4; $otherOwned += .008*$direct }
            C { $internationalSupport += 5*[Math]::Min($p,5)/5 }
            D {
                $usSupport += 14*[Math]::Min($p,6)/6
                $otherOwned += .018*$direct*[Math]::Min($p,5)/5
                $centerShock += $(if($p -le 6){5*[Math]::Min($p,4)}else{-7})
            }
            E {
                $supportFactor = 1-[Math]::Abs($p-4)/5
                $internationalSupport += 12*$(if($stage -ge 2){[Math]::Max(0.0,$supportFactor)}else{[Math]::Max(0,$supportFactor)})
            }
        }
        $otherSupply += $centerShock
        if($stage -ge 4){ $supply += $centerShock*$centerPassThrough }
        if($p -eq 3){ $otherOwned+=4; $usSupport+=9; $internationalSupport+=3 }
        if($p -eq 4){ $usSupport+=2 }
        if($p -ge 7){ $corp += .003*($direct+$fees+$advertising+$supply+$international) }
        $plantCapex = .046*$owned*[Math]::Pow(1.025,$p)+
            (42*(.70+.30*$centerVolume)+.055*[Math]::Max(0,$qUS+12))*[Math]::Pow(1.025,$p)+
            1.2*(.75+.25*$retailInternational/$anchor[6])
        $softwareCapex = 52*(1+.22*($domesticRetail/$anchor[5]-1))*[Math]::Pow(1.020,$p)+$addSoftware
        if($p -eq 3){ $plantCapex-=7; $softwareCapex-=3 }
        if($case.Id -eq 'D' -and $p -ge 4){ $plantCapex-=6 }
        if($p -eq 1){
            $direct = $direct*$p1VariableFraction+$q4[0]*$q4After
            $fees = $fees*$p1VariableFraction+$q4[1]*$q4After
            $supply = $supply*$p1VariableFraction+$q4[2]*$q4After
            $international = $international*$p1VariableFraction+$q4[3]*$q4After
            $advertising = $advertising*$p1VariableFraction+$q4[4]*$q4After
            $foodOwned = $foodOwned*$p1VariableFraction+.304*$q4[0]*$q4After
            $laborOwned = $laborOwned*$p1VariableFraction+.319*$q4[0]*$q4After
            $otherOwned = $otherOwned*$p1VariableFraction+.236*$q4[0]*$q4After
            $usSupport = $usSupport*$p1FixedFraction+51*$q4After
            $foodSupply = $foodSupply*$p1VariableFraction+.703*$q4[2]*$q4After
            $laborSupply = $laborSupply*$p1VariableFraction+.086*$q4[2]*$q4After
            $otherSupply = $otherSupply*$p1VariableFraction+.073*$q4[2]*$q4After
            $supplySupport = $supplySupport*$p1FixedFraction+18*$q4After
            $internationalSupport = $internationalSupport*$p1FixedFraction+15*$q4After
            $corp = $corp*$p1FixedFraction+36*$q4After
            $sbc = $sbc*$p1FixedFraction+14*$q4After
            $plantCapex = $plantCapex*$p1FixedFraction+.57*$fy26Q4Capex*$q4After
            $softwareCapex = $softwareCapex*$p1FixedFraction+.43*$fy26Q4Capex*$q4After
        }
        $revenue = $direct+$fees+$supply+$international+$advertising
        $currentAsset = ($revenue-$advertising-$direct)*24/365+($foodOwned+$foodSupply)*12.5/365+.009*$revenue
        $currentLiability = ($foodOwned+$foodSupply+$otherSupply)*17/365+.042*$revenue
        [pscustomobject]@{
            P=$p; Revenue=$revenue; Owned=$direct; Fees=$fees; Supply=$supply; International=$international; Advertising=$advertising;
            USCost=$foodOwned+$laborOwned+$otherOwned+$usSupport; SupplyCost=$foodSupply+$laborSupply+$otherSupply+$supplySupport;
            InternationalCost=$internationalSupport; Corporate=$corp; SBC=$sbc; PlantCapex=$plantCapex; SoftwareCapex=$softwareCapex;
            CurrentAsset=$currentAsset; CurrentLiability=$currentLiability; CapitalScale=$revenue/$baseRevenue;
            OtherInvestment=1.5*[Math]::Pow(1.026,$p)
        }
        $franchises+=$qUS; $ownedStores+=$case.Owned; $canada+=12; $asiaStores+=$qAsia; $otherStores+=$qOther
    }
}

function Get-Equity($case,$flows,[int]$stage,[double]$discount,[bool]$fundGrowth,$peak) {
    $excess=$excessCash+$(if($stage -ge 5){$markedDpc}else{$filedDpc})
    $ret = if($null -eq $case.R){$discount}else{$case.R}
    $q4Software = if($stage -ge 3){.43*$fy26Q4Capex}else{.43*49}
    $plant = 375.415+($fy26Q4Capex-$q4Software-.60*$fy26Q4DA)*$q4Before
    $software = 163.513+($q4Software-.40*$fy26Q4DA)*$q4Before
    $working = $openingWC
    $other = 7.870+52.471-56.715
    $use = 225.213
    $lease = 235.919
    $financing = $openingFinance
    $notes = $openingNote
    $equity = $cash+$plant+$software+$working+$other+$use-$lease-$financing-$notes
    $valueOfFlows=0.0
    $rows = foreach($flow in $flows) {
        $p=$flow.P
        $sales=$flow.Revenue
        $plantDA=.130*$plant
        $softwareDA=.209*$software
        if($p -eq 1){
            $plantDA=$plantDA*$p1FixedFraction+.60*$fy26Q4DA*$q4After
            $softwareDA=$softwareDA*$p1FixedFraction+.40*$fy26Q4DA*$q4After
        }
        $da=$plantDA+$softwareDA
        $plantDisbursement=$flow.PlantCapex
        $softwareDisbursement=$flow.SoftwareCapex
        $ca=$flow.CurrentAsset
        $cl=$flow.CurrentLiability
        $operatingProfit=$sales-($flow.Advertising+$flow.USCost+$flow.SupplyCost+$flow.InternationalCost+$flow.Corporate+$flow.SBC+$da)
        $fixed = $peak -and ($p -ge $peak.P)
        if($fixed){
            $ratio=$sales/$peak.Revenue
            $operatingProfit=$ratio*$peak.EBIT
            $plantDA=$ratio*$peak.PlantDA
            $softwareDA=$ratio*$peak.SoftwareDA
            $da=$plantDA+$softwareDA
            $plantDisbursement=$ratio*$peak.PlantCapex
            $softwareDisbursement=$ratio*$peak.SoftwareCapex
            $ca=$ratio*$peak.CurrentAsset
            $cl=$ratio*$peak.CurrentLiability
        }
        $targetWorking=$ca-$cl
        $deltaWorking=$targetWorking-$working
        $nextUse=225.213*$flow.CapitalScale
        $nextLease=235.919*$flow.CapitalScale
        $otherInvestment=$flow.OtherInvestment+($nextUse-$nextLease)-($use-$lease)
        if($p -ge 8 -and !$fixed){
            $difference=$case.G/$ret*$operatingProfit*(1-$case.Tax)-($plantDisbursement+$softwareDisbursement-$da+$deltaWorking+$otherInvestment)
            $extra = $(if($stage -ge 2){[Math]::Max(0.0,$difference)}else{[Math]::Max(0,$difference)})*($p-7)/3
            $plantDisbursement+=.65*$extra
            $softwareDisbursement+=.35*$extra
        }
        $capital=$plantDisbursement+$softwareDisbursement
        $reinvestment=$capital-$da+$deltaWorking+$otherInvestment
        $scheduledCoupon=0.0
        for($j=0;$j -lt $tranches.Count;$j++){
            $newWeight = if($p -gt $rollYears[$j]){1}elseif($p -eq $rollYears[$j]){$rollFraction[$j]}else{0}
            $scheduledCoupon += $tranches[$j]*($coupons[$j]+$newWeight*($case.Coupon-$coupons[$j]))
        }
        $interest = $scheduledCoupon*$notes/$openingNote+.062*$financing+6.5
        $tax = [Math]::Max(0.0,$operatingProfit-$interest)*$case.Tax
        $income = $operatingProfit-$interest-$tax
        $leaseDebtChange = $(if($fundGrowth){.09*$plantDisbursement}else{0})-[Math]::Min($financing,10.0)
        $paydown = if(($notes+$financing)/($operatingProfit+$da+$flow.SBC) -gt 5){if($p -le 3){35.0}else{25.0}}else{0}
        $borrow = $leaseDebtChange-$paydown
        $owner = $income-$reinvestment+$borrow
        $pv = $owner/[Math]::Pow(1+$discount,$p)
        $valueOfFlows += $pv
        $financing+=$leaseDebtChange; $notes-=$paydown; $working=$targetWorking
        $use=$nextUse; $lease=$nextLease; $other+=$flow.OtherInvestment
        $plant+=$plantDisbursement-$plantDA; $software+=$softwareDisbursement-$softwareDA
        $equity+=$income-$owner
        $assets=$cash+$plant+$software+$ca+$use+$other
        $sources=$cl+$lease+$financing+$notes+$equity
        if([Math]::Abs($assets-$sources) -gt .000001){ throw "Unbalanced $($case.Id)/P$p" }
        [pscustomobject]@{
            ID=$case.Id; P=$p; Revenue=$sales; Owned=$flow.Owned; Fees=$flow.Fees; Ad=$flow.Advertising; Supply=$flow.Supply; International=$flow.International;
            USCost=$flow.USCost; SupplyCost=$flow.SupplyCost; InternationalCost=$flow.InternationalCost; Corporate=$flow.Corporate; SBC=$flow.SBC;
            DA=$da; PlantDA=$plantDA; SoftwareDA=$softwareDA; EBIT=$operatingProfit; Margin=$operatingProfit/$sales;
            Interest=$interest; Tax=$tax; NI=$income; Capex=$capital; PlantCapex=$plantDisbursement; SoftwareCapex=$softwareDisbursement;
            DeltaWC=$deltaWorking; OtherInvestment=$otherInvestment; NetInvestment=$reinvestment; NetDebt=$borrow; FCFE=$owner; PV=$pv;
            Assets=$assets; LiabEquity=$sources; Debt=$notes+$financing; Equity=$equity; CurrentAsset=$ca; CurrentLiability=$cl;
            WC=$working; Plant=$plant; Software=$software; OperatingLease=$lease; OperatingROU=$use; OtherCapital=$other
        }
    }
    $last=$rows[-1]
    $p11EBIT=$last.EBIT*(1+$case.G)
    $p11Interest=$notes*$case.Coupon+.062*$financing+6.5
    $p11NOPAT=$p11EBIT*(1-$case.Tax)
    $p11Income=$p11NOPAT-$p11Interest*(1-$case.Tax)
    $p11Investment=$case.G/$ret*$p11NOPAT
    $p11FCFE=$p11Income-$p11Investment
    $terminalPV=$p11FCFE/($discount-$case.G)/[Math]::Pow(1+$discount,10)
    [pscustomobject]@{
        Rows=$rows; ExplicitPV=$valueOfFlows; TerminalPV=$terminalPV; P11Revenue=$last.Revenue*(1+$case.G); P11EBIT=$p11EBIT;
        P11Interest=$p11Interest; P11NI=$p11Income; P11Investment=$p11Investment; P11FCFE=$p11FCFE; P11NOPAT=$p11NOPAT;
        Value=($excess+$valueOfFlows+$terminalPV)/$shareCount
    }
}

$list = @()
$detail = @()
for($stage=0;$stage -le 5;$stage++){
    $excess=$excessCash+$(if($stage -ge 5){$markedDpc}else{$filedDpc})
    $recovery=750*6.25+$excess+49.8-$openingNote-$openingFinance-210
    foreach($case in $inputs){
        $flows=@(Get-OperatingForecast $case $stage)
        $base=Get-Equity $case $flows $stage $rate $true $null
        $peak=$base.Rows | Sort-Object @{Expression='Margin'; Descending=$true},P | Select-Object -First 1
        $detail += $base.Rows | Select-Object @{n='Stage';e={$stage}},*
        $list += [pscustomobject]@{
            Stage=$stage; ID=$case.Id; Name=$case.Name; Probability=$case.Weight; Value=$base.Value;
            P5Revenue=$base.Rows[4].Revenue; P10Revenue=$base.Rows[9].Revenue;
            P5Gap=$base.Rows[4].Revenue/$case.Research5-1; P10Gap=$base.Rows[9].Revenue/$case.Research10-1;
            Minus100=$(if($stage -eq 5){(Get-Equity $case $flows $stage ($rate-.01) $true $null).Value});
            Plus100=$(if($stage -eq 5){(Get-Equity $case $flows $stage ($rate+.01) $true $null).Value});
            NoBorrow=$(if($stage -eq 5){(Get-Equity $case $flows $stage $rate $false $null).Value});
            PeakValue=$(if($stage -eq 5){(Get-Equity $case $flows $stage $rate $true $peak).Value});
            Peak=$peak.P; PV=$base.ExplicitPV; TerminalPV=$base.TerminalPV;
            P11Revenue=$base.P11Revenue; P11EBIT=$base.P11EBIT; P11Interest=$base.P11Interest; P11NI=$base.P11NI;
            P11NOPAT=$base.P11NOPAT; P11Investment=$base.P11Investment; P11FCFE=$base.P11FCFE;
            P1Rev=$base.Rows[0].Revenue; P1NI=$base.Rows[0].NI; P2Rev=$base.Rows[1].Revenue; P2NI=$base.Rows[1].NI
        }
    }
    $list += [pscustomobject]@{Stage=$stage; ID='F'; Name='Creditor Restructuring'; Probability=.02; Value=[Math]::Max(0.0,$recovery)/[Math]::Pow(1+$rate,2)/$shareCount; Minus100=0; Plus100=0; NoBorrow=0; PeakValue=0; Unfloored=$recovery}
}
$stageZero=@($list | Where-Object Stage -eq 0)
for($i=0;$i -lt $priorValues.Count;$i++){
    if([Math]::Round($stageZero[$i].Value,2) -ne $priorValues[$i]){ throw "Baseline discrepancy $($stageZero[$i].ID): $($stageZero[$i].Value) vs $($priorValues[$i])" }
}
$list | Select-Object *,@{n='UnflooredDistress';e={$_.Unfloored}} | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuild-values.csv') -NoTypeInformation -Encoding utf8
$detail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-rebuild-yearly.csv') -NoTypeInformation -Encoding utf8
function Get-CentsWeighted($set){
    [decimal]$sum=0
    foreach($row in $set){ $sum+=[decimal]$row.Probability*[Math]::Round([decimal]$row.Value,2) }
    [Math]::Round($sum,2,[MidpointRounding]::AwayFromZero)
}
foreach($stage in 0..5){
    $set=@($list | Where-Object Stage -eq $stage)
    if(($set.Probability | Measure-Object -Sum).Sum -ne 1){throw 'Probability sum error'}
    [pscustomobject]@{Stage=$stage; Weighted=(Get-CentsWeighted $set); A=$set[0].Value; B=$set[1].Value; C=$set[2].Value; D=$set[3].Value; E=$set[4].Value; F=$set[5].Value}
}
'FY26 nominal revenue {0:F3}, normalized EBIT {1:F3}, Q4 revenue {2:F3}, unrestricted excess assets {3:F3}, F gross residual {4:F3}' -f $nominalFY26Revenue,$nominalFY26EBIT,(($q4[0..4] | Measure-Object -Sum).Sum),$excess,$recovery
'Official HKD/USD {0:F8}. DPC mark ${1:F5}M. F unfloored per share ${2:F4}.' -f $hkdPerUsd,$markedDpc,($recovery/[Math]::Pow(1+$rate,2)/$shareCount)
