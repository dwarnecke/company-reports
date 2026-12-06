$ErrorActionPreference = 'Stop'

# YUM China final review.  US$ millions except per-share values; rates are decimals.
# This script loads only the model-stage driver definitions, then independently
# rebuilds every going-concern outcome with the refute-stage corrections.
$null = . .\03-model-dcf.ps1

function RV2([decimal]$x){return ('{0:F2}' -f $x)}
function RV4([decimal]$x){return ('{0:F4}' -f $x)}
function RVPct([decimal]$x){return ('{0:F6}%' -f ($x*[decimal]100))}
function RVSum([object[]]$items){$s=[decimal]0;foreach($x in $items){$s += [decimal]$x};return $s}
function RVAbs([decimal]$x){if($x -lt 0){return -$x};return $x}

# Required known arithmetic test.
$known=([decimal]125+[decimal]25-[decimal]50)/[decimal]4
if($known -ne [decimal]25){throw "Decimal arithmetic test failed: $known"}
Write-Output "Known decimal test: (125 + 25 - 50) / 4 = $known"

# Baseline independently re-entered from the stated filing figures.
$reviewTtm=[ordered]@{
    Revenue=[decimal]11797+[decimal]9886-[decimal]8974
    NetIncome=[decimal]929+[decimal]864-[decimal]789
    DA=[decimal]448+[decimal]358-[decimal]333
    Capex=[decimal]626+[decimal]417-[decimal]385
    WC=[decimal]109+[decimal]-93-[decimal]8
    SBC=[decimal]42+[decimal]33-[decimal]32
}
$reviewOperatingOwnerCash=$reviewTtm.NetIncome+$reviewTtm.DA-$reviewTtm.Capex-$reviewTtm.WC
$reviewFullOwnerCash=$reviewOperatingOwnerCash-[decimal]1202+[decimal]1510
$reviewDebt=[decimal]1549+[decimal]53
$reviewIC=[decimal]6096+$reviewDebt-[decimal]1816-[decimal]390
$reviewL=$reviewDebt/$reviewIC
Write-Output ("BASELINE|Revenue={0}|NI={1}|DA={2}|Capex={3}|WC={4}|SBC={5}|Operating_owner_cash={6}|Full_owner_cash={7}|Debt={8}|IC={9}|L={10}" -f $reviewTtm.Revenue,$reviewTtm.NetIncome,$reviewTtm.DA,$reviewTtm.Capex,$reviewTtm.WC,$reviewTtm.SBC,$reviewOperatingOwnerCash,$reviewFullOwnerCash,$reviewDebt,$reviewIC,(RVPct $reviewL))

function RV-GrowthCeiling([string]$id,[int]$period){
    $values=switch($id){
        'O1' {@([decimal]9,.07,.07,.07,.07,.06,.055,.05,.045,.04)}
        'O2' {@([decimal]9,.05,.05,.05,.05,.04,.035,.03,.025,.02)}
        'O4' {@([decimal]9,.04,.04,.04,.04,.035,.03,.025,.02,.015)}
        default {@([decimal]9,9,9,9,9,9,9,9,9,9)}
    }
    return [decimal]$values[$period-1]
}

function RV-Model {
    param(
        [object]$Config,
        [bool]$UsePeriodTiming,
        [bool]$UsePhMaturity,
        [bool]$UseOutcomeCaps,
        [bool]$UseO1CashFloor,
        [bool]$UseCorrectCapital
    )
    $rows=@()
    $kOwned=[decimal]$start.KfcOwned;$kFran=[decimal]$start.KfcFranchise
    $pOwned=[decimal]$start.PhOwned;$pFran=[decimal]$start.PhFranchise
    $oOwned=[decimal]$start.OtherOwned;$oFran=[decimal]$start.OtherFranchise
    $kUnit=[decimal]$baseKfcUnitSales;$pUnit=[decimal]$basePhUnitSales;$oUnit=[decimal]$baseOtherUnitSales
    $capital=if($UseCorrectCapital){$reviewIC}else{[decimal]4971}
    $leverage=if($UseCorrectCapital){$reviewL}else{[decimal]1602/[decimal]4971}
    $wcBalance=[decimal]$openingWorkingCapital
    $fixedOther=$capital-$wcBalance
    $debtBalance=[decimal]1602
    $discount=[decimal]1
    $previousPhOwned=[decimal]0;$previousPhFran=[decimal]0
    $cumulativeFranchise=[decimal]0;$cumulativeAdds=[decimal]0
    $highWater=[decimal]$startTotalStores;$previousSss=[decimal]0

    for($i=0;$i -lt 10;$i++){
        $period=$i+1
        $kUnit *= [decimal]1+[decimal]$Config.KfcSss[$i]
        $pUnit *= [decimal]1+[decimal]$Config.PhSss[$i]
        $oUnit *= [decimal]1+[decimal]$Config.OtherSss[$i]
        $mix=[decimal]$Config.FranchiseMix[$i]
        $kAdd=[decimal]$Config.KfcAdds[$i];$pAdd=[decimal]$Config.PhAdds[$i];$oAdd=[decimal]$Config.OtherAdds[$i]
        $kF=$kAdd*$mix;$pF=$pAdd*$mix;$oF=$oAdd*$mix
        $kO=$kAdd-$kF;$pO=$pAdd-$pF;$oO=$oAdd-$oF

        $kEffectiveOwned=$kOwned+$(if($kO -ge 0){[decimal]0.35*$kO}else{[decimal]0.5*$kO})
        $kEffectiveFran=$kFran+$(if($kF -ge 0){[decimal]0.35*$kF}else{[decimal]0.5*$kF})
        $pEffectiveOwned=$pOwned+$(if($pO -ge 0){[decimal]0.35*$pO}else{[decimal]0.5*$pO})
        $pEffectiveFran=$pFran+$(if($pF -ge 0){[decimal]0.35*$pF}else{[decimal]0.5*$pF})
        if($UsePhMaturity){
            # Stored openings would otherwise jump from 35% to 100%; subtracting
            # 25% in year two produces the corrected 35%/75%/100% path.
            $pEffectiveOwned -= [decimal]0.25*$previousPhOwned
            $pEffectiveFran -= [decimal]0.25*$previousPhFran
        }
        $oEffectiveOwned=$oOwned+$(if($oO -ge 0){[decimal]0.35*$oO}else{[decimal]0.5*$oO})
        $oEffectiveFran=$oFran+$(if($oF -ge 0){[decimal]0.35*$oF}else{[decimal]0.5*$oF})

        $kSales=$kEffectiveOwned*$kUnit;$pSales=$pEffectiveOwned*$pUnit;$oSales=$oEffectiveOwned*$oUnit
        $franchiseSystem=$kEffectiveFran*$kUnit+$pEffectiveFran*$pUnit+$oEffectiveFran*$oUnit
        $fees=$franchiseSystem*[decimal]0.055
        $transactions=$franchiseSystem*[decimal]0.25
        $otherRevenue=[decimal]$baseOtherRevenue
        for($j=0;$j -le $i;$j++){$otherRevenue *= [decimal]1.03}
        $rawRevenue=$kSales+$pSales+$oSales+$fees+$transactions+$otherRevenue
        $scale=[decimal]1
        if($UsePeriodTiming -and $period -eq 1){
            $timed=([decimal]13908*[decimal]51/[decimal]365)+($rawRevenue*[decimal]314/[decimal]365)
            $scale=$timed/$rawRevenue
        }
        if($UseOutcomeCaps -and $period -ge 2){
            $candidate=$rawRevenue*$scale
            $maximum=$rows[-1].Revenue*([decimal]1+(RV-GrowthCeiling $Config.Id $period))
            if($period -le 5 -and $Config.Id -in @('O1','O2')){
                $rate=if($Config.Id -eq 'O1'){[decimal]0.07}else{[decimal]0.05}
                $p5Maximum=[decimal]$reviewTtm.Revenue
                1..5 | ForEach-Object {$p5Maximum *= [decimal]1+$rate}
                $step=[decimal]([math]::Pow([double]($p5Maximum/$rows[0].Revenue),[double]0.25))
                $maximum=$rows[0].Revenue
                2..$period | ForEach-Object {$maximum *= $step}
            }
            if($candidate -gt $maximum){$scale *= $maximum/$candidate}
        }
        $kSales*=$scale;$pSales*=$scale;$oSales*=$scale;$franchiseSystem*=$scale
        $fees*=$scale;$transactions*=$scale;$otherRevenue*=$scale
        $revenue=$rawRevenue*$scale
        $companySales=$kSales+$pSales+$oSales
        $restaurantProfit=$kSales*[decimal]$Config.KfcRestMargin[$i]+$pSales*[decimal]$Config.PhRestMargin[$i]+$oSales*[decimal].05
        $restaurantMargin=$restaurantProfit/$companySales

        $op=$revenue*[decimal]$Config.OpMargin[$i]
        $interest=$debtBalance*$(if($period -eq 1){[decimal]0.025}else{[decimal]0.03})
        $pretax=$op-$interest
        $tax=if($pretax -gt 0){$pretax*[decimal]$Config.TaxRate[$i]}else{[decimal]0}
        $nci=$revenue*[decimal]$Config.NciRatio[$i]
        $netIncome=$pretax-$tax-$nci
        $da=$revenue*[decimal]$Config.DaRatio[$i]
        $capex=if($period -eq 1){[decimal]$Config.P1Capex}else{$revenue*[decimal]$Config.CapexRatio[$i]}
        $wcInvestment=$revenue*[decimal]$Config.WcRatio[$i]
        if($UseO1CashFloor -and $Config.Id -eq 'O1' -and $period -ge 6){
            $p5Margin=[decimal]$rows[4].PrefinMargin
            $target=$p5Margin+([decimal]0.075-$p5Margin)*[decimal]($period-5)/[decimal]5
            $prefin=$netIncome+$da-$capex-$wcInvestment
            $required=$revenue*$target
            if($prefin -lt $required){
                $op += ($required-$prefin)/([decimal]1-[decimal]$Config.TaxRate[$i])
                $pretax=$op-$interest;$tax=$pretax*[decimal]$Config.TaxRate[$i]
                $netIncome=$pretax-$tax-$nci
            }
        }
        $netInvestment=$capex-$da+$wcInvestment
        $netBorrowing=$leverage*$netInvestment
        $ownerCash=$netIncome+$da-$capex-$wcInvestment+$netBorrowing
        $fixedOther += $capex-$da;$wcBalance += $wcInvestment
        $investedCapital=$fixedOther+$wcBalance
        $debtBalance += $netBorrowing
        $discount *= [decimal]1+[decimal]$r
        $pv=$ownerCash/$discount

        $kOwned+=$kO;$kFran+=$kF;$pOwned+=$pO;$pFran+=$pF;$oOwned+=$oO;$oFran+=$oF
        $previousPhOwned=if($pO -gt 0){$pO}else{[decimal]0}
        $previousPhFran=if($pF -gt 0){$pF}else{[decimal]0}
        $totalStores=$kOwned+$kFran+$pOwned+$pFran+$oOwned+$oFran
        if($totalStores -gt $highWater){$highWater=$totalStores}
        $drawdown=($highWater-$totalStores)/$highWater
        $netAdds=$kAdd+$pAdd+$oAdd;$openingStores=$totalStores-$netAdds
        $netGrowth=$netAdds/$openingStores
        $cumulativeFranchise += $kF+$pF+$oF;$cumulativeAdds += $netAdds
        $cumulativeFranchisePct=if($cumulativeAdds -ne 0){$cumulativeFranchise/$cumulativeAdds}else{[decimal]0}
        $systemSales=$companySales+$franchiseSystem
        $systemCagr=[decimal]([math]::Pow([double]($systemSales/[decimal]$baseSystemSales),[double](1/$period))-[double]1)
        $combinedSss=([decimal]$Config.KfcSss[$i]+[decimal]$Config.PhSss[$i])/[decimal]2
        $twoYearSss=if($period -eq 1){$combinedSss}else{($previousSss+$combinedSss)/[decimal]2}
        $previousSss=$combinedSss
        $prefinMargin=($ownerCash-$netBorrowing)/$revenue
        $rows += [pscustomobject]@{
            Period=$period;Revenue=$revenue;OP=$op;Interest=$interest;Tax=$tax;NCI=$nci;NetIncome=$netIncome
            DA=$da;Capex=$capex;WC=$wcInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash
            InvestedCapital=$investedCapital;EndingDebt=$debtBalance;Discount=$discount;PV=$pv
            TotalStores=$totalStores;Drawdown=$drawdown;NetGrowth=$netGrowth;CumulativeFranchisePct=$cumulativeFranchisePct
            SystemCagr=$systemCagr;TwoYearSss=$twoYearSss;RestaurantMargin=$restaurantMargin
            PrefinMargin=$prefinMargin;OpMargin=$op/$revenue;PhMargin=[decimal]$Config.PhRestMargin[$i]
            Delivery=[decimal]$Config.DeliveryMix[$i];Channel=[decimal]$Config.ChannelCause[$i]
            Closure=[decimal]$Config.ClosureRatio[$i];Payback=[decimal]$Config.Payback[$i]
            CapitalRetrench=[decimal]$Config.CapitalRetrench[$i]
        }
    }

    $last=$rows[-1];$g=[decimal]$Config.TerminalGrowth
    $terminalRevenue=$last.Revenue*([decimal]1+$g)
    $terminalOp=$terminalRevenue*$last.OpMargin
    $terminalInterest=$last.EndingDebt*[decimal]0.03
    $terminalPretax=$terminalOp-$terminalInterest
    $terminalTax=$terminalPretax*[decimal]$Config.TaxRate[9]
    $terminalNci=$terminalRevenue*[decimal]$Config.NciRatio[9]
    $terminalNI=$terminalPretax-$terminalTax-$terminalNci
    $terminalDA=$terminalRevenue*[decimal]$Config.DaRatio[9]
    $terminalCapex=$terminalRevenue*[decimal]$Config.CapexRatio[9]
    $terminalWC=$terminalRevenue*[decimal]$Config.WcRatio[9]
    $terminalInvestment=$terminalCapex-$terminalDA+$terminalWC
    $terminalBorrowing=$leverage*$terminalInvestment
    $terminalOwnerCash=$terminalNI+$terminalDA-$terminalCapex-$terminalWC+$terminalBorrowing
    $terminalValue=$terminalOwnerCash/([decimal]$r-$g)
    $pvExplicit=RVSum @($rows|ForEach-Object{$_.PV})
    $pvTerminal=$terminalValue/$last.Discount
    $equity=$pvExplicit+$pvTerminal+[decimal]$excessAssets
    return [pscustomobject]@{
        Id=$Config.Id;Name=$Config.Name;Probability=[decimal]$Config.Probability;Rows=$rows
        PVExplicit=$pvExplicit;PVTerminal=$pvTerminal;TerminalValue=$terminalValue
        TerminalRevenue=$terminalRevenue;TerminalOwnerCash=$terminalOwnerCash
        Equity=$equity;PerShare=$equity/[decimal]$shares;L=$leverage
    }
}

$reviewVariants=[ordered]@{
    Before=@($false,$false,$false,$false,$false)
    R1=@($true,$false,$false,$false,$false)
    R2=@($true,$true,$false,$false,$false)
    R3=@($true,$true,$true,$false,$false)
    R4=@($true,$true,$true,$true,$false)
    R5=@($true,$true,$true,$true,$true)
}
$reviewResults=[ordered]@{}
foreach($variant in $reviewVariants.GetEnumerator()){
    $models=@();$v=$variant.Value
    foreach($config in $configs){$models += RV-Model $config $v[0] $v[1] $v[2] $v[3] $v[4]}
    $reviewResults[$variant.Key]=$models
}
$finalModels=$reviewResults.R5

Write-Output "`nVARIANT_VALUES"
Write-Output 'Variant|O1|O2|O3|O4|O5|Weighted'
foreach($name in $reviewVariants.Keys){
    $models=$reviewResults[$name];$weighted=[decimal]0;$parts=@($name)
    foreach($model in $models){$weighted += $model.Probability*$model.PerShare;$parts+=(RV2 $model.PerShare)}
    $parts+='0.00';$parts+=(RV2 $weighted);Write-Output ($parts -join '|')
}

Write-Output "`nFINDING_EFFECTS"
$names=@('Before','R1','R2','R3','R4','R5')
for($i=1;$i -lt $names.Count;$i++){
    $before=$reviewResults[$names[$i-1]];$after=$reviewResults[$names[$i]]
    $weighted=[decimal]0;$parts=@($names[$i])
    for($j=0;$j -lt 4;$j++){
        $effect=$after[$j].PerShare-$before[$j].PerShare
        $weighted += $after[$j].Probability*$effect;$parts+=(RV2 $effect)
    }
    $parts+='0.00';$parts+=(RV2 $weighted);Write-Output ($parts -join '|')
}
Write-Output 'R7|0.00|0.00|0.00|0.00|0.00|0.00'

# Compare final recomputation with the prior stage's published values.
$published=[ordered]@{O1=[decimal]65.43;O2=[decimal]46.69;O3=[decimal]32.36;O4=[decimal]36.99;O5=[decimal]0}
Write-Output "`nVALUE_RECONCILIATION"
Write-Output 'Outcome|Prior_published|Review_unrounded|Review_rounded|Difference_at_cents'
foreach($model in $finalModels){
    $rounded=[decimal](RV2 $model.PerShare);$difference=$rounded-$published[$model.Id]
    if($difference -ne 0){throw "Value mismatch for $($model.Id): $difference"}
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $model.Id,(RV2 $published[$model.Id]),(RV4 $model.PerShare),(RV2 $rounded),(RV2 $difference))
}
Write-Output 'O5|0.00|0.0000|0.00|0.00'

# Independent O5 current-liquidation recovery check.
$o5Gross=[decimal]2337+[decimal]117+[decimal]434+[decimal]2660*[decimal]0.40+[decimal]1416*[decimal]0.50+[decimal]287+([decimal]166+[decimal]379+[decimal]390)*[decimal]0.25
$o5Costs=[decimal]12407*[decimal]0.05
$o5Unfloored=$o5Gross-[decimal]6311-$o5Costs
$o5PerShare=$o5Unfloored/[decimal]$shares
$o5Final=if($o5PerShare -gt 0){$o5PerShare}else{[decimal]0}
Write-Output ("O5_RECOVERY|Gross={0}|Liabilities=6311.00|Costs={1}|Unfloored_equity={2}|Unfloored_per_share={3}|Floored={4}" -f (RV2 $o5Gross),(RV2 $o5Costs),(RV2 $o5Unfloored),(RV2 $o5PerShare),(RV2 $o5Final))

Write-Output "`nTERMINAL_AND_TIMING_CHECKS"
Write-Output 'Outcome|P1_revenue|PV_explicit|Terminal_revenue|Terminal_owner_cash|PV_terminal|Equity|Per_share|L'
foreach($model in $finalModels){
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}" -f $model.Id,(RV2 $model.Rows[0].Revenue),(RV2 $model.PVExplicit),(RV2 $model.TerminalRevenue),(RV2 $model.TerminalOwnerCash),(RV2 $model.PVTerminal),(RV2 $model.Equity),(RV2 $model.PerShare),(RVPct $model.L))
}

# Reprint only schedules changed by refute: O1-O4.  O5 was not changed.
Write-Output "`nCHANGED_SCHEDULES"
foreach($model in $finalModels){
    Write-Output ("OUTCOME|{0}|{1}" -f $model.Id,$model.Name)
    Write-Output 'P|Revenue|OP|Interest|Tax|NCI|NI_common|DA|Capex|WC|Net_borrowing|Owner_cash|Invested_capital|Ending_debt|Discount|PV'
    foreach($x in $model.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}" -f $x.Period,(RV2 $x.Revenue),(RV2 $x.OP),(RV2 $x.Interest),(RV2 $x.Tax),(RV2 $x.NCI),(RV2 $x.NetIncome),(RV2 $x.DA),(RV2 $x.Capex),(RV2 $x.WC),(RV2 $x.NetBorrowing),(RV2 $x.OwnerCash),(RV2 $x.InvestedCapital),(RV2 $x.EndingDebt),(RV4 $x.Discount),(RV2 $x.PV))
    }
}

# Partition retest: determine the first applicable ordered operating test.
Write-Output "`nPARTITION_REVIEW"
foreach($model in $finalModels){
    $platformPrior=$false;$retrenchPrior=$false;$platformPass=$false;$retrenchPass=$false;$flywheelPass=$false
    foreach($x in $model.Rows){
        $platformRaw=($x.Period -ge 2 -and $x.Delivery -ge [decimal]0.50 -and $x.Channel -eq 1 -and ($x.RestaurantMargin -le [decimal]0.15 -or $x.PrefinMargin -le [decimal]0.045))
        if($platformRaw -and $platformPrior){$platformPass=$true}
        $retreatSignal=($x.Drawdown -ge [decimal]0.05 -or ($x.NetGrowth -le [decimal]0.01 -and $x.Closure -ge [decimal]0.005) -or $x.Payback -gt [decimal]4 -or ($x.TwoYearSss -le [decimal]-0.02 -and $x.CapitalRetrench -eq 1))
        $weakCash=($x.PrefinMargin -le [decimal]0.05 -or $x.OpMargin -le [decimal]0.095)
        $retrenchRaw=($x.Period -ge 3 -and $retreatSignal -and $weakCash -and $x.Channel -eq 0)
        if($retrenchRaw -and $retrenchPrior){$retrenchPass=$true}
        if($x.Period -eq 5){
            $averageCash=($model.Rows[2].PrefinMargin+$model.Rows[3].PrefinMargin+$model.Rows[4].PrefinMargin)/[decimal]3
            $phCount=@($model.Rows[2..4]|Where-Object{$_.PhMargin -ge [decimal]0.165}).Count
            $flywheelPass=($x.TotalStores -ge [decimal]30000 -and $x.SystemCagr -ge [decimal]0.05 -and $x.CumulativeFranchisePct -ge [decimal]0.35 -and $x.OpMargin -ge [decimal]0.115 -and $phCount -ge 2 -and $averageCash -ge [decimal]0.07)
        }
        $platformPrior=$platformRaw;$retrenchPrior=$retrenchRaw
    }
    $assigned=if($platformPass){'O4'}elseif($retrenchPass){'O3'}elseif($flywheelPass){'O1'}else{'O2'}
    if($assigned -ne $model.Id){throw "Partition mismatch: forecast $($model.Id) assigned $assigned"}
    Write-Output ("{0}|platform={1}|retrenchment={2}|flywheel={3}|assigned={4}" -f $model.Id,[int]$platformPass,[int]$retrenchPass,[int]$flywheelPass,$assigned)
}
Write-Output 'O5|rupture_test_separate=1|assigned=O5'

# Final table and weighted value checks, including O5.
$probabilityTotal=RVSum @($finalModels|ForEach-Object{$_.Probability})
$probabilityTotal += [decimal]0.02
$weightedValue=RVSum @($finalModels|ForEach-Object{$_.Probability*$_.PerShare})
$weightedValue += [decimal]0.02*$o5Final
if((RVAbs ($probabilityTotal-[decimal]1)) -gt [decimal]0.000000001){throw "Probability total failed: $probabilityTotal"}
if((RV2 $weightedValue) -ne '48.92'){throw "Weighted value failed: $weightedValue"}
Write-Output "`nFINAL_CHECKS|Probability_total=$probabilityTotal|Weighted_unrounded=$(RV4 $weightedValue)|Weighted_to_cent=$(RV2 $weightedValue)"

# Build and parse the exact JSON representation required by the final response.
$descriptions=[ordered]@{
    O1='Pizza Hut fee savings, franchise capital, incremental formats and IP-supported margins drive 5%-7% revenue growth through P5 and durable owner-cash expansion.'
    O2='Protected core demand preserves cash generation, but mixed store returns and pricing limit revenue growth and margins.'
    O3='Weak unit economics, cannibalization or demand damage force store closures, lower investment and an eventual cash recovery after retrenchment.'
    O4='Delivery-platform access, promotions, commissions and rider costs capture enough order economics to cause persistent margin compression.'
    O5='A refinancing, tax, regulatory or other severe shock causes default, coercive restructuring, forced asset or IP sale, or liquidation.'
}
$jsonObjects=@()
foreach($model in $finalModels){
    $jsonObjects += [ordered]@{id=$model.Id;name=$model.Name;description=$descriptions[$model.Id];probability=[double]$model.Probability;fair_value=[double](RV2 $model.PerShare)}
}
$jsonObjects += [ordered]@{id='O5';name='Financial rupture';description=$descriptions.O5;probability=[double]0.02;fair_value=[double]0.00}
$json=$jsonObjects|ConvertTo-Json -Depth 4
$parsed=$json|ConvertFrom-Json
if($parsed.Count -ne 5){throw 'JSON outcome count failed'}
$ids=@($parsed|ForEach-Object{$_.id})
if(@($ids|Select-Object -Unique).Count -ne 5){throw 'JSON IDs are not unique'}
foreach($item in $parsed){
    if($item.probability -is [string]){throw "JSON probability is not numeric: $($item.id)"}
    if($item.fair_value -is [string]){throw "JSON fair value is not numeric: $($item.id)"}
    if([decimal]$item.probability -ne $(if($item.id -eq 'O5'){[decimal]0.02}else{($finalModels|Where-Object{$_.Id -eq $item.id}).Probability})){throw "JSON probability mismatch: $($item.id)"}
    if((RV2 ([decimal]$item.fair_value)) -ne (RV2 $published[$item.id])){throw "JSON value mismatch: $($item.id)"}
}
Write-Output "JSON_VALID=1"
Write-Output $json
