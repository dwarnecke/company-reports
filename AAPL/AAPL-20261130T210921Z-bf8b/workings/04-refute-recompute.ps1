param([switch]$Ledger)
$ErrorActionPreference = 'Stop'

# Independently transcribed from Apple's FY2026 10-K, FY2026 Q1â€“Q4 and November note terms.
# USD millions. Only literal forward assumptions are imported from Model.
[decimal]$r = [decimal]0.0493 + [decimal]0.0441
[datetime]$valuation = '2026-11-30'
[decimal[]]$probabilities = .50,.15,.15,.10,.09,.01
$actual = @(
    ,([decimal[]](478834,158063,132175,13423,9041,13789,45765,2389,27062,159237,145097,568))
    ,([decimal[]](416161,133050,112010,11698,12715,12863,34550,1480,20719,132729,111482,-89))
    ,([decimal[]](391035,123216,93736,11445,9447,11688,31370,1308,29749,123485,118254,-2266))
)
$cashChanges = @(
    ,([decimal[]](-3994,-6716,-8905,12171,-21117,13703))
    ,([decimal[]](-6682,-347,1400,902,-9197,-11076))
    ,([decimal[]](-3788,-1356,-1046,6020,-11731,15552))
)
$salesByQuarter = @(
    ,([decimal[]](85269,8386,8595,11493,30013))
    ,([decimal[]](56994,8399,6914,7901,30976))
    ,([decimal[]](54252,10352,6191,7883,30739))
    ,([decimal[]](57583,10792,6229,8300,31573))
)
$regionsByQuarter = @(
    ,([decimal[]](58529,38146,25526,9413,12142))
    ,([decimal[]](45093,28055,20497,8401,9138))
    ,([decimal[]](45781,29395,18816,6554,8871))
    ,([decimal[]](48680,32008,17539,6540,9710))
)
$qGrowth = @(
    ,([decimal[]](0,.02,.02,.02,.085))
    ,([decimal[]](.04,.02,.01,.02,.08))
    ,([decimal[]](.04,.03,.01,.02,.08))
    ,([decimal[]](.035,.03,.02,.02,.08))
    ,([decimal[]](.045,.038,.02,.025,.08))
)
[decimal]$referenceSales = 478834
[decimal]$liquid = 36305 + 20417 + 80213
[decimal]$reserve = 30000
[decimal]$basic = 14532.182
[decimal]$shares = $basic + ([decimal]14630.318 - [decimal]14570.195)
[decimal]$reportedDebt = 9906 + 68208 + 1997 + 700 + 756
[decimal]$proceeds = 7470
[decimal]$openingDebt = $reportedDebt + $proceeds
[decimal]$excess = $liquid - $reserve + $proceeds - [decimal]0.27 * $basic
[decimal]$receivables = 43817 + 39896
[decimal]$inventory = 14541
[decimal]$otherCa = 18881 - 5422
[decimal]$ap = 82252
[decimal]$otherCl = 66124 - 700
[decimal]$deferred = 9636
[decimal]$longAssets = 78116
[decimal]$longLiab = 54332 - 756
[decimal]$ppe0 = 52084
[decimal]$rights0 = 20278 + 5422
[decimal]$oldWc = $reserve + $receivables + $inventory + $otherCa - $ap - $otherCl - $deferred
[decimal]$latestCapital = $oldWc + $ppe0 + $rights0 + $longAssets - $longLiab
[decimal]$L = $reportedDebt / $latestCapital
[decimal[]]$legacy = 6617,6044,5517,3815,756,700,500,212,0,0,0

$drivers = @{}
foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1')) {
    if ($line -match '^function ') { break }
    if ($line -match '^\[decimal(?:\[\])?\]\$(?<key>[A-Za-z]\w*)\s*=\s*(?<literal>[-+]?(?:\d+(?:\.\d+)?|\.\d+)(?:\s*,\s*[-+]?(?:\d+(?:\.\d+)?|\.\d+))*)\s*(?:#.*)?$') {
        $drivers[$Matches.key] = [decimal[]]($Matches.literal.Trim() -split ',')
    }
}
function D([string]$Name,[int]$i=0) {
    if (!$drivers.ContainsKey($Name) -or $i -ge $drivers[$Name].Count) { throw "Missing driver $Name $i" }
    return $drivers[$Name][$i]
}
function Sum([decimal[]]$Values) {
    [decimal]$s = 0
    foreach ($z in $Values) { $s += $z }
    return $s
}
function Discount([decimal]$Rate,[int]$Years) {
    [decimal]$factor = 1
    for ($t=0; $t -lt $Years; $t++) { $factor *= 1+$Rate }
    return $factor
}
function Check([decimal]$A,[decimal]$B,[string]$Name,[decimal]$Tolerance=.000001) {
    if ([Math]::Abs([decimal]($A-$B)) -gt $Tolerance) { throw "$Name : $A versus $B" }
}
Check ([decimal]121/(Discount .10 2)) 100 'known decimal calculation' 0
Check (Sum $probabilities) 1 'odds' 0
Check $latestCapital (112093+$reportedDebt-$liquid+$reserve) 'filed capital' 0
for ($i=0; $i -lt 3; $i++) {
    $x = $actual[$i]
    $core = -(Sum $cashChanges[$i][0..3])
    $broad = -(Sum $cashChanges[$i])
    Check ($x[2]+$x[3]+$x[5]+$x[11]-$broad) $x[10] "CFO year $i" 0
    "FY$(2026-$i) revenue/EBIT/NI/DA/capex/SBC/RD/Other=$($x[0..7] -join '/') | WC core/broad=$core/$broad | CFO=$($x[10])"
}
for($i=0;$i -lt 4;$i++){ Check (Sum $salesByQuarter[$i]) (Sum $regionsByQuarter[$i]) "filed quarterly revenue $i" 0 }
Check (Sum @($salesByQuarter | ForEach-Object { Sum $_ })) $referenceSales 'filed annual revenue' 0
[decimal]$refund = [decimal]0.02*109417 + [decimal]0.01*114477
[decimal]$capitalPrior = 73733+12350+78328+7979+538+692-(35934+18763+77723-$reserve)
[decimal]$appleRoc = (158063-$refund)*(1-[decimal]27062/159237)/(($capitalPrior+$latestCapital)/2)
[decimal]$msftCapital = [decimal]((442387+40294+66594-76843)+(343479+43151+46172-94565))/2
[decimal]$msftRoc = [decimal]155237*(1-[decimal]0.19)/$msftCapital
"r=$r odds=$(Sum $probabilities) shares=$shares excess=$excess L=$L latestIC=$latestCapital debt0=$openingDebt AppleROIC=$appleRoc MSFT=$msftRoc"

function Fiscal-End([int]$Y) {
    $date = [datetime]::new($Y,9,30)
    return $date.AddDays(-(([int]$date.DayOfWeek+1)%7))
}
function Legacy-Da([datetime]$Start,[datetime]$End) {
    [decimal]$sum = 0
    for($fy=2027;$fy -le 2037;$fy++){
        $from = Fiscal-End ($fy-1)
        $through = Fiscal-End $fy
        $left = $from; if($Start -gt $left){$left=$Start}
        $right = $through; if($End -lt $right){$right=$End}
        if($right -gt $left){$sum += $legacy[$fy-2027]*($right-$left).Days/($through-$from).Days}
    }
    return $sum
}
$fy26 = Fiscal-End 2026
$fy27 = Fiscal-End 2027
$fy28 = Fiscal-End 2028
$q1fy28Days = 91 + (($fy28-$fy27).Days-364)
[decimal]$elapsedDa = Legacy-Da $fy26 $valuation
[decimal[]]$datedLegacy = for($p=0;$p -lt 10;$p++){Legacy-Da $valuation.AddYears($p) $valuation.AddYears($p+1)}
Check ($elapsedDa+(Sum $datedLegacy)) (Sum $legacy) 'legacy rights life reconciliation'
"FY28 Q1 ends $($fy27.AddDays($q1fy28Days).ToString('yyyy-MM-dd')) days=$q1fy28Days | pre-valuation DA=$elapsedDa | dated P1-P10=$($datedLegacy -join '/')"

function Allocate([decimal[]]$Current,[decimal[]]$Changes,[string[]]$Names) {
    [decimal[]]$result = $Current.Clone()
    for($c=0;$c -lt $Changes.Count;$c++){
        [decimal[]]$weights = for($m=0;$m -lt 5;$m++){ $Current[$m]*(D $Names[$c] $m) }
        [decimal]$size = Sum $weights
        for($m=0;$m -lt 5;$m++){ $result[$m] += $Changes[$c]*$weights[$m]/$size }
    }
    return ,$result
}
$regionalCore = 'phoneRegionFactors','balancedRegionFactors','balancedRegionFactors','balancedRegionFactors','servicesRegionFactors'
function First-Year([bool]$CorrectCalendar) {
    [decimal[]]$products=0,0,0,0,0
    [decimal[]]$regional=0,0,0,0,0
    [decimal]$productGp=0;[decimal]$serviceGp=0;[decimal]$rd=0;[decimal]$sga=0
    for($q=0;$q -lt 5;$q++){
        $base = $firstProducts; $geo = $firstRegions
        if($q -lt 4){$base=$salesByQuarter[$q];$geo=$regionsByQuarter[$q]}
        [decimal[]]$sales = for($c=0;$c -lt 5;$c++){ $base[$c]*(1+$qGrowth[$q][$c]) }
        if($q -eq 0){$sales[0]=(Sum $base)*[decimal]1.085-(Sum $sales[1..4])}
        [decimal[]]$increment = for($c=0;$c -lt 5;$c++){ $sales[$c]-$base[$c] }
        $allocated = Allocate $geo $increment $regionalCore
        [decimal]$quarterSales = Sum $sales
        [decimal]$gpS = $sales[4]*(D 'quarterServiceMargin' $q)
        [decimal]$gpP = (Sum $sales[0..3])*(D 'quarterProductMargin' $q)
        [decimal]$quarterRd = $quarterSales*(D 'quarterRdRatio' $q)
        [decimal]$quarterSga = $quarterSales*(D 'quarterSgaRatio' $q)
        [decimal]$weight = 1
        if($q -eq 0){
            $firstProducts=$sales;$firstRegions=$allocated
            $gpP=$quarterSales*[decimal]0.455-$gpS;$quarterRd=12550;$quarterSga=8050
            $guidedSales=$quarterSales;$guidedGross=$gpP+$gpS
            $weight=[decimal]($fy26.AddDays(91)-$valuation).Days/91
        }
        if($q -eq 4){
            [decimal]$days=91; if($CorrectCalendar){$days=$q1fy28Days}
            [decimal]$fraction=[decimal]($valuation.AddYears(1)-$fy27).Days/$days
            $fullQ5=$quarterSales*$days/91
            $weight=$fraction*$days/91
        }
        for($c=0;$c -lt 5;$c++){$products[$c]+=$sales[$c]*$weight;$regional[$c]+=$allocated[$c]*$weight}
        $productGp+=$gpP*$weight;$serviceGp+=$gpS*$weight;$rd+=$quarterRd*$weight;$sga+=$quarterSga*$weight
    }
    return [pscustomobject]@{ Products=$products; Regions=$regional; GPp=$productGp; GPs=$serviceGp; Rd=$rd; Sga=$sga
        GuidedSales=$guidedSales; GuidedGross=$guidedGross; FullQ5=$fullQ5; Fraction=$fraction }
}
$oldCalendar=First-Year $false
$newCalendar=First-Year $true
Check (Sum $oldCalendar.Products) (Sum $newCalendar.Products) 'calendar correction cancels at like daily rate'
"December guidance sales=$($newCalendar.GuidedSales) gross=$($newCalendar.GuidedGross) EBIT=$($newCalendar.GuidedGross-20600)"
"FY28 Q1 full/fraction old=$($oldCalendar.FullQ5)/$($oldCalendar.Fraction) actual=$($newCalendar.FullQ5)/$($newCalendar.Fraction)"
"September Q4 reported revenue/EBIT=$((Sum $salesByQuarter[3]))/35631 | annualized=$((Sum $salesByQuarter[3])*4)/142524"

function Audit-Outcome {
    param([string]$Id,[decimal]$Rate,[int]$Revision,[switch]$NoNew,[switch]$HoldRatios)
    $anchor = $oldCalendar
    if($Revision -ge 1){$anchor=$newCalendar}
    [decimal[]]$cat = $anchor.Products.Clone()
    [decimal[]]$prev = $cat.Clone()
    [decimal[]]$geo = $anchor.Regions.Clone()
    [decimal]$lastAdj = 0
    [decimal]$lastWc = $oldWc
    [decimal]$lastSales = $referenceSales
    [decimal]$ppe = $ppe0
    [decimal]$rights = $rights0
    if($Revision -ge 2){$rights-=$elapsedDa}
    [decimal]$debt = $openingDebt
    [decimal]$equity = $oldWc+$ppe+$rights+$longAssets-$longLiab-$debt
    [decimal]$pv = 0
    [decimal]$df = 1
    [decimal]$feeBase = (D 'addressableAppPurchases')*(D 'appCommission')
    [decimal]$searchBase = D 'searchBaseline'
    $additions = [Collections.Generic.List[decimal]]::new()
    $rows = [Collections.Generic.List[object]]::new()
    for($p=1;$p -le 10;$p++){
        $k=$p-1;$j=$p-2
        $feeBase *= 1+(D 'appTransactionGrowth')
        $searchBase *= 1+(D 'searchPoolGrowth')
        [decimal]$adj=0;[decimal]$adjMargin=0
        $adjGeo='balancedRegionFactors'
        switch($Id){
            B {$adj=(D 'siriUsersMillions' $k)*(D 'siriNetFee' $k);$adjMargin=D 'siriGm' $k;$adjGeo='siriRegionFactors'}
            C {$adj=-$feeBase*(D 'appLeakage' $k);$adjMargin=D 'appLostContribution';$adjGeo='appFeeRegionFactors'}
            D {$adj=-$searchBase*(D 'searchLoss' $k);$adjMargin=D 'searchLostContribution';$adjGeo='searchRegionFactors'}
        }
        [decimal]$gpP=$anchor.GPp;[decimal]$gpS=$anchor.GPs
        [decimal]$rd=$anchor.Rd;[decimal]$sg=$anchor.Sga
        if($p -eq 1 -and $Id -eq 'E'){
            for($q=0;$q -lt 4;$q++){
                $change=D 'firstSwitchHardwareChange' $q
                $cat[$q]+=$change
                $gpP+=$change*[decimal]0.366
            }
            $cat[4]+=D 'firstSwitchServicesChange'
            $gpS+=(D 'firstSwitchServicesChange')*[decimal]0.745
        }
        if($p -gt 1){
            [decimal]$pm=D 'productGm' $j;[decimal]$sm=D 'servicesGm' $j
            [decimal]$rdRate=D 'rdRatio' $j;[decimal]$sgRate=D 'sgaRatio' $j
            $phone='corePhone'
            [decimal[]]$other = @((D 'macGrowth' $j),(D 'ipadGrowth' $j),(D 'wearableGrowth' $j))
            [decimal]$serviceFactor=(1+(D 'serviceUserGrowth' $j))*(1+(D 'serviceYieldGrowth' $j))
            switch($Id){
                B {
                    $phone='siriPhone'
                    for($q=0;$q -lt 3;$q++){$other[$q]+=D 'siriOtherHardwareUplift' $j}
                    $pm+=D 'siriProductGmUplift' $j
                    $rdRate+=D 'siriRdUplift' $j
                }
                C {$sgRate+=D 'appSgaUplift'}
                D {$rdRate+=D 'searchRdUplift'}
                E {
                    $phone='switchPhone'
                    $other=@((D 'switchMacGrowth' $j),(D 'switchIpadGrowth' $j),(D 'switchWearableGrowth' $j))
                    $serviceFactor=1+(D 'switchServiceGrowth' $j)
                    $pm=D 'switchProductGm' $j;$sm=D 'switchServicesGm' $j
                    $rdRate=D 'switchRdRatio' $j;$sgRate=D 'switchSgaRatio' $j
                }
            }
            $cat[0]*=(1+(D ($phone+'Units') $j))*(1+(D ($phone+'Mix') $j))
            for($q=1;$q -lt 4;$q++){$cat[$q]*=1+$other[$q-1]}
            $cat[4]*=$serviceFactor
            $gpP=(Sum $cat[0..3])*$pm;$gpS=$cat[4]*$sm
            $rd=(Sum $cat)*$rdRate;$sg=(Sum $cat)*$sgRate
        }
        [decimal[]]$deltas=for($q=0;$q -lt 5;$q++){$cat[$q]-$prev[$q]}
        $deltas+=$adj-$lastAdj
        [string[]]$names=$regionalCore
        if($Id -eq 'E'){$names=@('switchingRegionFactors')*5}
        $names+=$adjGeo
        $geo=Allocate $geo $deltas $names
        [decimal]$sales=(Sum $cat)+$adj
        [decimal]$services=$cat[4]+$adj
        Check (Sum $geo) $sales "$Id P$p geographic sales"
        [decimal]$ebit=$gpP+$gpS+$adj*$adjMargin-$rd-$sg

        [decimal]$capexRate=D 'capexCore' $k
        [decimal]$ppeDaRate=D 'depreciationCore' $k
        [decimal]$rightsRate=D 'rightsCore' $k
        [decimal]$inventoryRatio=D 'inventoryRatio' $k
        [decimal]$payablesRatio=$ap/$referenceSales
        [decimal]$intRate=D 'interestRate' $k
        [decimal]$tax=D 'taxRate' $k
        if($Id -eq 'B'){
            $capexRate+=D 'siriCapexUplift' $k
            $ppeDaRate+=D 'siriDepreciationUplift' $k
            $rightsRate+=D 'rightsSiriUplift' $k
        }
        if($Id -eq 'E'){
            $capexRate=D 'switchCapex' $k
            $ppeDaRate=D 'switchDepreciation' $k
            $rightsRate=D 'rightsSwitch' $k
            $inventoryRatio=D 'switchInventoryRatio' $k
            $payablesRatio=D 'switchApRatio' $k
            $intRate+=D 'switchSpread' $k
        }
        [decimal]$ca=$sales*(($reserve+$receivables+$otherCa)/$referenceSales+$inventoryRatio)
        [decimal]$cl=$sales*($otherCl/$referenceSales+$payablesRatio)+$services*$deferred/123301
        [decimal]$capex=$sales*$capexRate
        [decimal]$dep=$sales*$ppeDaRate
        [decimal]$amort=$legacy[$k]
        if($Revision -ge 2){
            # Hold the modeled economics before expensing the disclosed rights.
            $ebit += $amort - $datedLegacy[$k]
            $amort = $datedLegacy[$k]
        }
        for($a=1;$a -le 5 -and $a -lt $p;$a++){$amort+=$additions[$p-1-$a]/5}
        [decimal]$newRights=$services*$rightsRate
        if($HoldRatios -and $p -gt 5){
            $preFade = $rows[4]
            [decimal]$scale = $sales/$preFade.Sales
            $ebit=$preFade.Ebit*$scale;$capex=$preFade.Capex*$scale
            $dep=$preFade.Dep*$scale;$amort=$preFade.Amort*$scale
            $ca=$preFade.Ca*$scale;$cl=$preFade.Cl*$scale
        }
        [decimal]$wc=$ca-$cl
        [decimal]$deltaWc=$wc-$lastWc
        [decimal]$invest=$capex+$deltaWc+$newRights-$dep-$amort
        [decimal]$newDebt=$invest*$L
        if($NoNew -and $newDebt -gt 0){$newDebt=0}
        if($newDebt -lt -$debt){$newDebt=-$debt}
        [decimal]$intExpense=$debt*$intRate
        [decimal]$ni=($ebit-$intExpense)*(1-$tax)
        [decimal]$owner=$ni+$dep+$amort-$capex-$deltaWc-$newRights+$newDebt
        $df*=1+$Rate
        $pv+=$owner/$df
        $ppe+=$capex-$dep;$rights+=$newRights-$amort
        $debt+=$newDebt;$equity+=$ni-$owner
        [decimal]$assets=$ca+$ppe+$rights+$longAssets
        [decimal]$le=$cl+$longLiab+$debt+$equity
        Check $assets $le "$Id P$p gross operating balance sheet"
        $rows.Add([pscustomobject]@{
            P=$p;Sales=$sales;Ebit=$ebit;Growth=$sales/$lastSales-1;Services=$services
            Ca=$ca;Cl=$cl;Assets=$assets;LiabilitiesAndEquity=$le;Equity=$equity;Debt=$debt
            Dep=$dep;Amort=$amort;Capex=$capex;Dwc=$deltaWc;Other=$newRights;Invest=$invest
            Borrow=$newDebt;Interest=$intExpense;Ni=$ni;Owner=$owner;Pv=$owner/$df
        })
        $additions.Add($newRights)
        $prev=$cat.Clone();$lastAdj=$adj;$lastWc=$wc;$lastSales=$sales
    }
    $end=$rows[9]
    $idx='ABCDE'.IndexOf($Id)
    [decimal]$g=D 'terminalGrowth' $idx
    [decimal]$roc=D 'terminalRoc' $idx
    if($roc -eq 0){$roc=$Rate}
    if([Math]::Abs([decimal]($end.Growth-$g)) -gt .02){throw "$Id growth fade out of bound"}
    [decimal]$afterTaxCoupon=$intRate*(1-$tax)
    [decimal]$nopat=$end.Ebit*(1+$g)*(1-$tax)
    [decimal]$netInvestment=$nopat*$g/$roc
    [decimal]$terminalBorrow=$netInvestment*$L
    if($NoNew){$terminalBorrow=0}
    [decimal]$beforeInterest=$nopat-$netInvestment+$terminalBorrow
    [decimal]$cash11=$beforeInterest-$end.Debt*$afterTaxCoupon
    [decimal]$tv=$cash11/($Rate-$g)
    if($Revision -ge 3){
        # Capitalize each cash-flow stream at its actual growth rate.
        [decimal]$growingDebt=$terminalBorrow/$g
        [decimal]$levelDebt=$end.Debt-$growingDebt
        $tv=($beforeInterest-$afterTaxCoupon*$growingDebt)/($Rate-$g)-($afterTaxCoupon*$levelDebt)/$Rate
        [decimal]$sum=0;[decimal]$nextDebt=$end.Debt;[decimal]$flow=$beforeInterest
        [decimal]$nextBorrow=$terminalBorrow;[decimal]$terminalDf=1
        for($t=1;$t -le 650;$t++){
            $terminalDf/=1+$Rate
            $sum+=($flow-$afterTaxCoupon*$nextDebt)*$terminalDf
            $flow*=1+$g;$nextDebt+=$nextBorrow;$nextBorrow*=1+$g
        }
        Check $tv $sum "$Id closed-form against recursively rolled terminal balance" .00005
    }
    [decimal]$unfloored=($pv+$tv/$df+$excess)/$shares
    return [pscustomobject]@{
        Id=$Id;Value=[Math]::Max([decimal]0,$unfloored);Unfloored=$unfloored;Rows=$rows
        Nopat=$nopat;NetInvestment=$netInvestment;Borrow11=$terminalBorrow;Owner11=$cash11
        Tv=$tv;PvTerminal=$tv/$df;PvOperations=$pv;G=$g;Roc=$roc;Coupon=$intRate
    }
}

[decimal]$recoveries=15000+$receivables*[decimal]0.70+$inventory*[decimal]0.35+$otherCa*[decimal]0.25+
    $ppe0*[decimal]0.35+$rights0*[decimal]0.10+$longAssets*[decimal]0.20+55000
[decimal]$claims=$openingDebt+$ap+12912+($otherCl+$deferred+$longLiab-12912)*[decimal]0.45+8000
[decimal]$contractualDebt=78678+1997+1456+7500
[decimal]$claimsAtPrincipal=$claims-$openingDebt+$contractualDebt
[decimal]$fBefore=($recoveries-$claims)/(Discount $r 3)/$shares
[decimal]$fAfter=($recoveries-$claimsAtPrincipal)/(Discount $r 3)/$shares
[decimal]$fValue=[Math]::Max([decimal]0,$fAfter)
[decimal[]]$weighted=0,0,0,0
foreach($id in 'A','B','C','D','E'){
    $results=@(for($v=0;$v -le 3;$v++){Audit-Outcome -Id $id -Rate $r -Revision $v})
    $original=$results[0]
    $current=$results[3]
    for($v=0;$v -le 3;$v++){$weighted[$v]+=$results[$v].Value*$probabilities['ABCDE'.IndexOf($id)]}
    $oldLow=Audit-Outcome -Id $id -Rate ($r-.01) -Revision 0
    $oldHigh=Audit-Outcome -Id $id -Rate ($r+.01) -Revision 0
    $oldNoNew=Audit-Outcome -Id $id -Rate $r -Revision 0 -NoNew
    $oldHeld=Audit-Outcome -Id $id -Rate $r -Revision 0 -HoldRatios
    $low=Audit-Outcome -Id $id -Rate ($r-.01) -Revision 3
    $high=Audit-Outcome -Id $id -Rate ($r+.01) -Revision 3
    $noNew=Audit-Outcome -Id $id -Rate $r -Revision 3 -NoNew
    $held=Audit-Outcome -Id $id -Rate $r -Revision 3 -HoldRatios
    '{0} original/calendar/amort/debt correction={1:F8}/{2:F8}/{3:F8}/{4:F8}' -f
        $id,$original.Value,$results[1].Value,$results[2].Value,$current.Value
    '{0} original sensitivity low/high/no-new/hold={1:F4}/{2:F4}/{3:F4}/{4:F4}; corrected={5:F4}/{6:F4}/{7:F4}/{8:F4}' -f
        $id,$oldLow.Value,$oldHigh.Value,$oldNoNew.Value,$oldHeld.Value,$low.Value,$high.Value,$noNew.Value,$held.Value
    '{0} original P1 sales/EBIT/owner={1:F3}/{2:F3}/{3:F3} P10 invest/debt={4:F3}/{5:F3} P11 investment/borrowing/TV={6:F3}/{7:F3}/{8:F3}' -f
        $id,$original.Rows[0].Sales,$original.Rows[0].Ebit,$original.Rows[0].Owner,$original.Rows[9].Invest,
        $original.Rows[9].Debt,$original.NetInvestment,$original.Borrow11,$original.Tv
    $one=$current.Rows[0];$ten=$current.Rows[9]
    '{0} corrected P1 NI/DA/capex/WC/other/borrow/owner={1:F3}/{2:F3}/{3:F3}/{4:F3}/{5:F3}/{6:F3}/{7:F3} P10 sales/EBIT/owner/debt={8:F3}/{9:F3}/{10:F3}/{11:F3}' -f
        $id,$one.Ni,($one.Dep+$one.Amort),$one.Capex,$one.Dwc,$one.Other,$one.Borrow,$one.Owner,$ten.Sales,$ten.Ebit,$ten.Owner,$ten.Debt
    '{0} corrected P11 NOPAT/invest/borrow/owner={1:F3}/{2:F3}/{3:F3}/{4:F3} PV operations/terminal={5:F3}/{6:F3}' -f
        $id,$current.Nopat,$current.NetInvestment,$current.Borrow11,$current.Owner11,$current.PvOperations,$current.PvTerminal
    $nine=$current.Rows[8]
    [decimal]$incrementalEbitMargin=($ten.Ebit-$nine.Ebit)/($ten.Sales-$nine.Sales)
    [decimal]$impliedDebtRunRate=$current.Borrow11/$current.G
    [decimal]$impliedCoverage=$ten.Ebit*(1+$current.G)/($current.Coupon*$impliedDebtRunRate)
    '{0} P10 incremental EBIT margin={1:P4} gross assets/liabilities+equity={2:F3}/{3:F3} | terminal debt base={4:F3} EBIT coverage={5:F3}x' -f
        $id,$incrementalEbitMargin,$ten.Assets,$ten.LiabilitiesAndEquity,$impliedDebtRunRate,$impliedCoverage
    if($Ledger){$current.Rows | Format-Table P,Sales,Ebit,Ni,Capex,Invest,Borrow,Owner,Pv,Assets,LiabilitiesAndEquity,Debt -AutoSize}
}
for($v=0;$v -le 3;$v++){$weighted[$v]+=$fValue*$probabilities[5]}
'F gross estate={0:F3} modeled/new claims={1:F3}/{2:F3} before/new unfloored={3:F6}/{4:F6} floored={5:F2}' -f
    $recoveries,$claims,$claimsAtPrincipal,$fBefore,$fAfter,$fValue
'Weighted original/calendar/amort/debt={0:F8}/{1:F8}/{2:F8}/{3:F8}' -f $weighted[0],$weighted[1],$weighted[2],$weighted[3]
'Signed weighted changes calendar/amort/debt={0:F8}/{1:F8}/{2:F8}' -f
    ($weighted[1]-$weighted[0]),($weighted[2]-$weighted[1]),($weighted[3]-$weighted[2])
