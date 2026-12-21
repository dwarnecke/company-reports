param([switch]$WriteSchedules)

$ErrorActionPreference = 'Stop'
# Archived input assignments only. This calculation does not call the prior model or read its schedules.
. (Join-Path $PSScriptRoot '03-refute-driver-inputs.ps1')

$priorPrinted = @{ A=25.81; B=32.89; C=14.82; D=18.90; E=0.00 }
$finalProbabilities = @{ A=[decimal]0.50; B=[decimal]0.20; C=[decimal]0.25; D=[decimal]0.04; E=[decimal]0.01 }
$adoptedMarketCycleYears = 10
$troughRecoveryFactors = @(.87,.96)
$converseConversion = @{
    C=@{ Royalty=100; DirectCosts=40; Exit=@(55,30,15) }
    D=@{ Royalty=110; DirectCosts=45; Exit=@(45,25,10) }
}
$conversionFractions = @(.35,.75,1.0)
$royaltyReceivableDays = 80
$licenseCapex = 2
$growthRatiosCheck = @(.035,.048,.024,.034)
$unitPriceCheck = @(.016,.023,.004,.014)

function Sum($values) { [double](($values | Measure-Object -Sum).Sum) }
function Interpolate($from,$to,$share) { (1-$share)*$from+$share*$to }
function Near($left,$right,$message) { if ([math]::Abs($left-$right) -gt .001) { throw "$message $left / $right" } }
function Round-Cents($value) { [decimal]([math]::Round([double]$value,2,[MidpointRounding]::AwayFromZero)) }
function N($value,$decimals=0) { ([double]$value).ToString("N$decimals",[cultureinfo]::InvariantCulture) }

$r = [double]($treasury+$equityPremium)
$exDividend = $basicSharesForDividend*$dividendAlreadyEx
$liquidExcess = $cashAndInvestments-$exDividend-$minimumCash-$ringFencedCash
$capital = $openingDebt+$openingCommonEquity-$liquidExcess
$loanFraction = $openingDebt/$capital
$startWC = $minimumCash+$opening.AR+$opening.Inventory+$opening.Prepaid-$opening.AP-$opening.Accrual+$exDividend
$secondHalf = for ($j=0;$j -lt 7;$j++) {
    if ($j -eq 6) { $fy27CorporateH2 } else { ($fy26[$j]-$fy26H1[$j])*(1+$fy27H2Growth[$j]) }
}
$h2Sales=Sum $secondHalf
$h2Profit=(($h2Sales+(Sum $fy27H1))*$fy27GuideMargin)-$fy27H1OperatingIncome
$h2Overhead=$fy27H2GrossMargin-$fy27H2DemandRatio-$h2Profit/$h2Sales

function New-VolumeInputs($case) {
    for($j=0;$j -lt 7;$j++) {
        $q = $fy26Q3[$j]*(1+$fy27H2Growth[$j])
        $stubOut = $q*$daysIntoDecember/$daysQuarter27
        $h1Next = $fy27H1[$j]*(1+$case.H128[$j])
        $stubIn = $q*(1+$case.H128[$j])*$daysIntoDecember/$daysQuarter28
        $sales1 = $secondHalf[$j]-$stubOut+$h1Next+$stubIn
        $entry = @{ First=$sales1; OldStub=$secondHalf[$j]-$stubOut; NewStub=$h1Next+$stubIn }
        if ($j -lt 5) {
            $w = $wholesalePrice[$j]; $d = $directPrice[$j]
            $share1 = Interpolate ($directSalesH127[$j]/$fy27H1[$j]) $baseDirectShare[$j] .60
            $volume1 = $sales1*((1-$share1)/$w+$share1/$d)
            $direct1 = ($sales1*$share1/$d)/$volume1
            $direct10 = ($case.Dtc10[$j]/$d)/($case.Dtc10[$j]/$d+(1-$case.Dtc10[$j])/$w)
            $mix5 = Interpolate $direct1 $direct10 (4/9)
            $blend5=($w+($d-$w)*$mix5)*[math]::Pow(1+$case.Asp1to5,4)
            $entry.FirstUnits=$volume1; $entry.FifthUnits=$case.P5[$j]/$blend5
            $entry.FirstMix=$direct1; $entry.LastMix=$direct10
        }
        $entry
    }
}

function Get-ChannelRevenue($case,$source,$j,$year) {
    $n=$year-1
    if ($j -ge 5) {
        $v = if ($year -le 5) { Interpolate $source.First $case.P5[$j] ($n/4) } else { Interpolate $case.P5[$j] $case.P10[$j] (($year-5)/5) }
        return @{ Revenue=$v; Wholesale=0.0 }
    }
    $m = Interpolate $source.FirstMix $source.LastMix ($n/9)
    $asp=[math]::Pow(1+$case.Asp1to5,[math]::Min($n,4))*[math]::Pow(1+$case.Asp5to10,[math]::Max(0,$n-4))
    $wPerUnit=$wholesalePrice[$j]*(1-$m)
    $totalPerUnit=$wPerUnit+$directPrice[$j]*$m
    if ($year -lt 6) {
        $elapsed = switch ($year) { 1 { 0.0 } 5 { 1.0 } default { $case.EarlyTiming[$year-2] } }
        $units=$source.FirstUnits*[math]::Pow($source.FifthUnits/$source.FirstUnits,$elapsed)
        return @{ Revenue=$units*$totalPerUnit*$asp; Wholesale=$units*$wPerUnit*$asp }
    }
    $preShock=$case.P5[$j]*[math]::Pow($case.P10[$j]/$case.P5[$j],$case.P6Fraction)
    $low=$preShock*(1-.13)
    $p9=$case.P10[$j]/(1+$case.P10Growth[$j])
    $sales = switch ($year) { 6 { $preShock } 7 { $low } 8 { $low*[math]::Pow($p9/$low,.48) } 9 { $p9 } 10 { $case.P10[$j] } }
    @{ Revenue=$sales; Wholesale=$sales*$wPerUnit/$totalPerUnit }
}

function New-CostAndCapital($id,[bool]$cycleNormal,[bool]$license) {
    $case=$cases[$id]
    $volume=@(New-VolumeInputs $case)
    $firstGroup=Sum ($volume | ForEach-Object { $_.First })
    $netPPE=$opening.PPE
    $run=[System.Collections.Generic.List[object]]::new()
    $saleCostWeights=Sum $initialDAWeights
    $cvCapexWeight=.45*$initialDAWeights[4]/$saleCostWeights+.55*$otherCapitalWeights[4]
    for($p=1;$p -le 10;$p++) {
        $i=$p-1
        $t=[math]::Min(1.0,$i/6)
        $f=[math]::Pow(1+$fixedCostInflation,$i)
        $channel=@(for($j=0;$j -lt 7;$j++) { Get-ChannelRevenue $case $volume[$j] $j $p })
        $sales=Sum ($channel | ForEach-Object { $_.Revenue })
        $scale=$sales/$firstGroup
        $savings=$case.Pace*$paceFraction[$i]
        $cogs=$launchBrandCogs*(.64*$f+.36*$scale)+$launchCorporateCogs*$scale
        $demand=$launchCentralDemand[0]*(.42*$f+.58*$scale)+$launchCentralDemand[1]*$f+.40*$case.GrowthSpend*$t*$scale
        $overhead=$launchOverhead[5]*(.54*$f+.46*$scale)*(Interpolate 1 $case.Overhead10[5] $t)+$launchOverhead[6]*(.68*$f+.32*$scale)*(Interpolate 1 $case.Overhead10[6] $t)-.32*$savings+.60*$case.GrowthSpend*$t*$scale
        $fixedOverhead=$launchOverhead[5]*.54*$f*(Interpolate 1 $case.Overhead10[5] $t)+$launchOverhead[6]*.68*$f*(Interpolate 1 $case.Overhead10[6] $t)-.32*$savings
        $ar=0.0; $stock=0.0; $ap=0.0; $regionalCogs=0.0
        $cv=@{}
        for($j=0;$j -lt 5;$j++) {
            $s=$channel[$j].Revenue; $share=$s/$sales
            $regionProduct=$s*(1-(Interpolate $launchGrossBeforePace[$j] $case.Gross10[$j] $t)+$cycleGrossCharge[$i])-.50*$savings*$share
            $regionDemand=$s*(Interpolate $launchLocalDemand[$j] $case.Demand10[$j] $t)
            $fix=$launchOverhead[$j]*.40*$f*(Interpolate 1 $case.Overhead10[$j] $t)
            $regionOverhead=$fix+$launchOverhead[$j]*.60*$s/$volume[$j].First*(Interpolate 1 $case.Overhead10[$j] $t)-.18*$savings*$share
            $receivables=$channel[$j].Wholesale*$tradeDays[$j]*(Interpolate 1 $case.WC[0] $t)/365
            $inventory=$regionProduct*($inventoryDays[$j]*(Interpolate 1 $case.WC[1] $t)+$cycleInventoryExtraDays[$i])/365
            $payables=$regionProduct*$payableDays[$j]*(Interpolate 1 $case.WC[2] $t)/365
            $cogs+=$regionProduct; $demand+=$regionDemand; $overhead+=$regionOverhead; $regionalCogs+=$regionProduct
            $ar+=$receivables; $stock+=$inventory; $ap+=$payables; $fixedOverhead+=$fix-.18*$savings*$share
            if($j -eq 4) { $cv=@{ Sales=$s; Cogs=$regionProduct; Demand=$regionDemand; Overhead=$regionOverhead; AR=$receivables; Stock=$inventory; AP=$payables; Fixed=$fix-.18*$savings*$share } }
        }
        if($p -eq 1) {
            $retained=Sum ($volume | ForEach-Object { $_.OldStub })
            $extended=Sum ($volume | ForEach-Object { $_.NewStub })
            $target=$retained*(1-$fy27H2GrossMargin)+$extended*(1-$case.FY28StubMargins[0])
            $stock*=$target/$cogs; $ap*=$target/$cogs; $cogs=$target
            $demand=$retained*$fy27H2DemandRatio+$extended*$case.FY28StubMargins[1]
            $overhead=$retained*$h2Overhead+$extended*$case.FY28StubMargins[2]
        }
        $capex=$sales*$case.Capex[$i]
        $exit=0.0
        $prepaid=.052*$sales; $accrued=.105*$sales; $other=$sales*$case.OtherRate*$t
        if($license -and $converseConversion.ContainsKey($id) -and $p -ge 8) {
            $mix=$conversionFractions[$p-8]; $deal=$converseConversion[$id]
            $royalties=$deal.Royalty/[math]::Pow(1+$terminalGrowth,10-$p)
            $sales-=($cv.Sales-$royalties)*$mix
            $cogs-=$cv.Cogs*$mix; $demand-=$cv.Demand*$mix
            $overhead-=($cv.Overhead-$deal.DirectCosts)*$mix
            $fixedOverhead-=($cv.Fixed-$deal.DirectCosts)*$mix
            $ar-=($cv.AR-$royalties*$royaltyReceivableDays/365)*$mix
            $stock-=$cv.Stock*$mix; $ap-=$cv.AP*$mix; $regionalCogs-=$cv.Cogs*$mix
            $capex-=($capex*$cvCapexWeight-$licenseCapex)*$mix
            $smallReinvestmentFactor=$sales/($scale*$firstGroup)
            $prepaid*=$smallReinvestmentFactor; $accrued*=$smallReinvestmentFactor; $other*=$smallReinvestmentFactor
            $exit=$deal.Exit[$p-8]
        }
        $cash=[math]::Max($minimumCash,$cashToRevenue*$sales)
        $da=$netPPE*$depreciationRate
        if($cycleNormal -and $p -eq 10) {
            $activity=$adoptedMarketCycleYears-2+(Sum $troughRecoveryFactors)
            $fixedCostLoad=($adoptedMarketCycleYears-$activity)/$activity
            $cycleProductLoad=($troughRecoveryFactors[0]*$cycleGrossCharge[6]+$troughRecoveryFactors[1]*$cycleGrossCharge[7])/$activity
            $cycleDays=($troughRecoveryFactors[0]*$cycleInventoryExtraDays[6]+$troughRecoveryFactors[1]*$cycleInventoryExtraDays[7])/$activity
            $regionalSales=Sum ($channel[0..4] | ForEach-Object { $_.Revenue })
            if($license -and $converseConversion.ContainsKey($id)) { $regionalSales-=$cv.Sales }
            $cogs+=$regionalSales*$cycleProductLoad
            $overhead+=$fixedOverhead*$fixedCostLoad
            $stock+=$regionalCogs*$cycleDays/365
            $capex*=($adoptedMarketCycleYears-2 + $troughRecoveryFactors[0]*$case.Capex[6]/$case.Capex[5] + $troughRecoveryFactors[1]*$case.Capex[7]/$case.Capex[5])/$activity
            # D&A is the booked charge on opening PP&E. Its ratio moves with the explicit cash-capex roll.
        }
        $wc=$cash+$ar+$stock+$prepaid-$ap-$accrued
        $netPPE+=$capex-$da
        $baseExit=0.0
        if($p -le 3 -and $id -eq 'C') { $baseExit=@(30,145,100)[$i] }
        if($p -le 3 -and $id -eq 'D') { $baseExit=@(60,260,145)[$i] }
        $run.Add([pscustomobject]@{
            Period=$p; Revenue=$sales; COGS=$cogs; Marketing=$demand; Overhead=$overhead; Capex=$capex; DA=$da; Other=$other
            Margin=($sales-$cogs-$demand-$overhead)/$sales; WC=$wc; AR=$ar; Inventory=$stock; AP=$ap; Accrual=$accrued; Prepaid=$prepaid; Cash=$cash
            Transition=$paceCash[$i]+$baseExit+$exit; Legal=$legalCash[$i]; LeaseScale=.55+.45*$scale
        })
    }
    $run
}

function Price-Streams($id,$operating,$discount,$leverage,[bool]$freeze) {
    $case=$cases[$id]; $borrow=$openingDebt; $wc=$startWC
    $ppe=$opening.PPE; $otherAssets=$opening.OtherAssets
    $eq=$openingCommonEquity-$liquidExcess-$preferredPrincipal
    $pv=0.0
    $rows=[System.Collections.Generic.List[object]]::new()
    $peak=$operating | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    foreach($line in $operating) {
        $p=$line.Period; $i=$p-1; $rev=$line.Revenue
        $ratio=$line
        if($freeze -and $p -ge $peak.Period) { $ratio=$peak }
        $factor=$rev/$ratio.Revenue
        $ebit=$rev*$ratio.Margin; $capex=$ratio.Capex*$factor; $da=$ratio.DA*$factor
        $closingWC=$ratio.WC*$factor; $dWC=$closingWC-$wc
        $investment=$capex-$da+$dWC+$line.Other
        $deltaDebt=$leverage*$investment; $interest=$borrow*$case.DebtRate[$i]
        $pretax=$ebit-$line.Transition-$interest
        $tax=[math]::Max(0.0,$pretax*$case.Tax[$i]-$case.TaxUse[$i])
        $net=$pretax-$tax-$preferredDividend-$line.Legal
        $cashFlow=$net-$investment+$deltaDebt
        $presentCash=$cashFlow/[math]::Pow(1+$discount,$p)
        $pv+=$presentCash; $borrow+=$deltaDebt; $wc=$closingWC
        $ppe+=$capex-$da; $otherAssets+=$line.Other; $eq+=$net-$cashFlow
        $rou=$opening.ROU*$line.LeaseScale; $lease=$opening.Lease+$rou-$opening.ROU
        $liab=($ratio.AP+$ratio.Accrual)*$factor+$lease+$opening.TaxPayable+$opening.OtherLiabilities
        $assets=($ratio.Cash+$ratio.AR+$ratio.Inventory+$ratio.Prepaid)*$factor+$ppe+$rou+$otherAssets
        Near ($assets-$liab-$borrow-$eq-$preferredPrincipal) 0 "Operating balance $id P$p"
        $rows.Add([pscustomobject]@{
            P=$p; Sales=$rev; COGS=$ratio.COGS*$factor; Demand=$ratio.Marketing*$factor; Overhead=$ratio.Overhead*$factor
            EBIT=$ebit; Margin=$ratio.Margin; Exit=$line.Transition; Interest=$interest; Tax=$tax; NI=$net; Capex=$capex; DA=$da
            dWC=$dWC; Other=$line.Other; DebtFlow=$deltaDebt; OCF=$cashFlow; PV=$presentCash; OperatingAssets=$assets; OperatingLiabilities=$liab; Debt=$borrow; Equity=$eq
        })
    }
    $last=$rows[9]; $sales11=$last.Sales*(1+$terminalGrowth)
    $ebit11=$sales11*$last.Margin
    $nopat=$ebit11*(1-$case.Tax[9])
    $reinvestment=$terminalGrowth/$discount*$nopat
    $interest11=$borrow*$case.DebtRate[9]
    $ni11=($ebit11-$interest11)*(1-$case.Tax[9])-$preferredDividend
    $owner11=$ni11-(1-$leverage)*$reinvestment
    $tv=$owner11/($discount-$terminalGrowth)
    $tvPV=$tv/[math]::Pow(1+$discount,10)
    @{ Value=($pv+$tvPV+$liquidExcess)/$shares; Explicit=$pv; TerminalPV=$tvPV; TV=$tv; OCF11=$owner11; NI11=$ni11; Interest11=$interest11; NOPAT=$nopat; Reinvest=$reinvestment; Rows=$rows; Peak=$peak.Period; Sales11=$sales11 }
}

function Price-Creditor($discount,$draw) {
    $annu=(1-[math]::Pow(1+$discount,-$default.RoyaltyYears))/$discount
    $royalty=$default.LicensedNetSales*$default.NetRoyalty*(1-$default.RoyaltyTax)*$annu
    $recover=$default.Cash+$default.Receivables*$default.ARRecovery+$default.Inventory*$default.InventoryRecovery+$default.PPE*$default.PPERecovery+$default.RecoverableOther+$royalty
    $owed=$default.FaceDebt+$draw+$default.TradeEmployeeTaxClaims+$default.LeaseDamageClaims+$default.FeesAndWindDown+$preferredPrincipal
    ($recover-$owed)/[math]::Pow(1+$discount,$default.Period)/$shares
}

$comparison=[System.Collections.Generic.List[object]]::new()
$output=[System.Collections.Generic.List[string]]::new()
$output.Add('# Refute rerun, corrected schedules'); $output.Add('')
foreach($id in $cases.Keys) {
    $a=Price-Streams $id @(New-CostAndCapital $id $false $false) $r $loanFraction $false
    $b=Price-Streams $id @(New-CostAndCapital $id $true $false) $r $loanFraction $false
    $operating=@(New-CostAndCapital $id $true $true)
    $f=Price-Streams $id $operating $r $loanFraction $false
    if ((Round-Cents $a.Value) -ne $priorPrinted[$id]) { throw "Unreconciled original $id $($a.Value)" }
    Near $f.Rows[4].Sales (Sum $cases[$id].P5) "P5 sales $id"
    $lower=Price-Streams $id $operating ($r-.01) $loanFraction $false
    $higher=Price-Streams $id $operating ($r+.01) $loanFraction $false
    $debtless=Price-Streams $id $operating $r 0 $false
    $peak=Price-Streams $id $operating $r $loanFraction $true
    $p1=$f.Rows[0]; $p2=$f.Rows[1]; $last=$f.Rows[9]
    $k=@('A','B','C','D').IndexOf($id)
    $check5=$p1.Sales*[math]::Pow(1+$growthRatiosCheck[$k],4)
    $check10=$p1.Sales*[math]::Pow((1+$growthRatiosCheck[$k])*(1+$unitPriceCheck[$k]),9)
    $comparison.Add([pscustomobject]@{
        ID=$id; Name=$cases[$id].Name; Probability=$finalProbabilities[$id]; PriorProbability=$cases[$id].Probability; Original=$a.Value; F1=$b.Value; Final=$f.Value
        Lower=$lower.Value; Higher=$higher.Value; NoNew=$debtless.Value; Peak=$peak.Value; PeakPeriod=$f.Peak
        Rev1=$p1.Sales; NI1=$p1.NI; Rev2=$p2.Sales; NI2=$p2.NI; Margin1=$p1.Margin
        Check5=$check5; Check10=$check10; Rev5=$f.Rows[4].Sales; Rev10=$last.Sales; Margin10=$last.Margin
        Explicit=$f.Explicit; TerminalPV=$f.TerminalPV; OCF11=$f.OCF11; Invest11=$f.Reinvest; NI11=$f.NI11; NOPAT11=$f.NOPAT; Sales11=$f.Sales11
    })
    $output.Add("## $id. $($cases[$id].Name)"); $output.Add('')
    $output.Add('| P | Revenue | COGS | Demand | Overhead | EBIT | Transition | Interest | Tax | NI | Capex | D&A | WC investment | Other | Net borrowing | Owner cash | PV | Op assets | Op liabilities | Debt | Equity |')
    $output.Add('|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|')
    foreach($x in $f.Rows) {
        $fields=@($x.P,$x.Sales,$x.COGS,$x.Demand,$x.Overhead,$x.EBIT,$x.Exit,$x.Interest,$x.Tax,$x.NI,$x.Capex,$x.DA,$x.dWC,$x.Other,$x.DebtFlow,$x.OCF,$x.PV,$x.OperatingAssets,$x.OperatingLiabilities,$x.Debt,$x.Equity)
        $output.Add('| '+(($fields | ForEach-Object { N $_ }) -join ' | ')+' |')
    }
    $output.Add('')
    if($WriteSchedules) { $f.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-rerun.csv") }
}
$e=Price-Creditor $r $default.DebtDraw
$eLower=Price-Creditor ($r-.01) $default.DebtDraw
$eHigher=Price-Creditor ($r+.01) $default.DebtDraw
$eNoNew=Price-Creditor $r 0
$proxy=$comparison | Where-Object ID -eq 'C'
$comparison.Add([pscustomobject]@{
    ID='E'; Name=$default.Name; Probability=$finalProbabilities.E; PriorProbability=$default.Probability
    Original=0; F1=0; Final=[math]::Max(0.0,$e); Lower=[math]::Max(0.0,$eLower); Higher=[math]::Max(0.0,$eHigher)
    NoNew=[math]::Max(0.0,$eNoNew); Peak=[math]::Max(0.0,$e)
    Rev1=$proxy.Rev1; NI1=$proxy.NI1; Rev2=$proxy.Rev2; NI2=$proxy.NI2
})
$originalWeighted=[decimal]0; $f1Weighted=[decimal]0; $f2Weighted=[decimal]0; $finalWeighted=[decimal]0; $weights=[decimal]0
$jsonLines=[System.Collections.Generic.List[string]]::new()
foreach($item in $comparison) {
    $weights+=$item.Probability
    $originalWeighted+=$item.PriorProbability*[decimal]$priorPrinted[$item.ID]
    $f1Weighted+=$item.PriorProbability*(Round-Cents $item.F1)
    $f2Weighted+=$item.PriorProbability*(Round-Cents $item.Final)
    $finalWeighted+=$item.Probability*(Round-Cents $item.Final)
    $jsonLines.Add('  {"name": "'+$item.Name+'", "probability": '+(N $item.Probability 2)+', "fair_value": '+((Round-Cents $item.Final).ToString('F2',[cultureinfo]::InvariantCulture))+'}')
}
if($weights -ne 1){ throw 'Weights do not sum exactly to 1.' }
$json='['+[Environment]::NewLine+($jsonLines -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$weightedCheck=[decimal]0
foreach($item in ($json | ConvertFrom-Json)){ $weightedCheck+=[decimal]$item.probability*[decimal]$item.fair_value }
if($weightedCheck -ne $finalWeighted){throw 'JSON recomputation failed.'}
$p1Rev=Sum ($comparison | ForEach-Object { $_.Rev1*$_.Probability })
$p2Rev=Sum ($comparison | ForEach-Object { $_.Rev2*$_.Probability })
$p1NI=Sum ($comparison | ForEach-Object { $_.NI1*$_.Probability })
$p2NI=Sum ($comparison | ForEach-Object { $_.NI2*$_.Probability })
if($WriteSchedules){
    Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedules.md') -Value $output
    Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Value $json
    $comparison | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv')
}
[pscustomobject]@{
    Old=$originalWeighted; AfterCycle=$f1Weighted; AfterLicense=$f2Weighted; Final=$finalWeighted
    F1=(Round-Cents $f1Weighted)-(Round-Cents $originalWeighted); F2=(Round-Cents $f2Weighted)-(Round-Cents $f1Weighted)
    F3=(Round-Cents $finalWeighted)-(Round-Cents $f2Weighted); EUnfloored=$e; EPS1=$p1NI/$shares; EPS2=$p2NI/$shares
    WeightedRev1=$p1Rev; WeightedRev2=$p2Rev; WeightedNI1=$p1NI; WeightedNI2=$p2NI
} | Format-List
$comparison | Select-Object ID,Original,F1,Final,Lower,Higher,NoNew,Peak,PeakPeriod | Format-Table -AutoSize
$comparison | Select-Object ID,Rev1,NI1,Rev2,NI2,Margin1,Rev5,Check5,Rev10,Check10,Margin10 | Format-Table -AutoSize
$comparison | Select-Object ID,Explicit,TerminalPV,Sales11,NI11,OCF11,Invest11 | Format-Table -AutoSize
$json
