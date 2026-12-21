param([switch]$Publish)
$ErrorActionPreference = 'Stop'

# Independent implementation. USD millions except ratios and per-user metrics.
# Filed balance-sheet and P&L inputs, followed by the model's documented judgments.
$valuation = [datetime]'2026-12-19'
$r = .0498d + .0462d
$g = .0275d
$shares = 498.291090d + 31.640d + 15.447d
$exerciseCash = 15.447d * 10.34d
$grossDebt = 945d + 591d + 700d
$bookDebt = 942.139d + 1251.341d + 13d
$baseCash = 1100.921d
$minCash = 400d
$investments = 46.572d
$bookEquity = 179.636d
$bookNetCapital = $bookDebt+$bookEquity-($baseCash-$minCash+$investments)
$L = $grossDebt/$bookNetCapital
$sofr = .0417d
$taxRate = .252d
$federalRate = .21d
$capHeadroom = 750d*.4d-11.9d
$q4Rev = 6450d-4418.374d
$q4Run = 225d-(-34.449d)
$q4Past = 80d/92d
$q4Future = 12d/92d
$q4Lines = [decimal[]]@(1335,535,80,81.626d,667,523,380,105,($q4Rev-$q4Run-667d-523d-380d-105d),84,95,65)
$q4Weights = [decimal[]]@(.35d,.27d,.30d,.27d,.33d,.32d,.29d,.25d,.25d,.25d,.25d,.26d)
$cashMove = ($q4Run-20d-8d-65d-35d-95d)*$q4Past
$bridge = $baseCash+$cashMove-$minCash+$investments+$exerciseCash
$legacyAssets = 11.402d+557.020d+76.790d+98.839d
$legacyLiabilities = 1029.824d+8.762d+(17.997d-13d)+80.965d+100.079d+141.700d
$fixedStart = 90.734d+809.503d+(65d-84d)*$q4Past
$bookWCStart = 100.449d+121.519d-858.953d+35d*$q4Past
$goodwill = 1597.647d
$earnout = 28.993d
$fNolStart = 4300d*.9d-($q4Run-84d-95d-20d)*$q4Past
$sNolStart = 4400d*.9d*.6d
$originals = Import-PowerShellDataFile -LiteralPath (Join-Path $PSScriptRoot '03-refute-driver-inputs.psd1')

function Get-DiscountFactor([decimal]$rate,[int]$period) {
    $factor = 1d
    for($index=0;$index -lt $period;$index++) { $factor *= 1d+$rate }
    return $factor
}
if ((Get-DiscountFactor .10d 2) -ne 1.21d -or 121d/(Get-DiscountFactor .10d 2) -ne 100d) {throw 'Discount arithmetic check failed.'}
if (($originals.Values | ForEach-Object {[decimal]$_.P} | Measure-Object -Sum).Sum -ne .98d) {throw 'Operating probabilities are inconsistent.'}

function Sum-Amounts([decimal[]]$items) {
    $aggregate=0d
    foreach($item in $items){$aggregate+=$item}
    return $aggregate
}

function Project-Driver([string]$inputSeries,[int]$year) {
    $points=[decimal[]]($inputSeries -split '\s+')
    $segment=[int[]]@(0,0,0,1,1,2,2,3,3,3,3)
    $weight=[decimal[]]@(0,0,.5d,0,.5d,0,.5d,0,.42d,.76d,1)
    $position=$segment[$year]
    return $points[$position]+($points[$position+1]-$points[$position])*$weight[$year]
}

function Project-FiscalPeriod($inputs,[int]$year) {
    $growthWeight=($year-1d)/9d
    $sportsHandle=(Project-Driver $inputs.SportsAdults $year)*(Project-Driver $inputs.SportsPenetration $year)*(Project-Driver $inputs.SportsStake $year)
    $sportsNet=Project-Driver $inputs.NetHold $year
    $sportsPromo=Project-Driver $inputs.SportsPromos $year
    $casino=(Project-Driver $inputs.CasinoAdults $year)*(Project-Driver $inputs.CasinoPenetration $year)*(Project-Driver $inputs.CasinoWin $year)
    $sport=$sportsHandle*$sportsNet
    $event=(Project-Driver $inputs.EventVolume $year)*(Project-Driver $inputs.EventTake $year)
    $other=428.4d*(Project-Driver $inputs.OtherScale $year)
    $total=$sport+$casino+$event+$other
    $core=$total-$event
    $policy=.2d+.8d*$growthWeight
    $taxableSport=$sportsHandle*($sportsNet+.65d*$sportsPromo)
    $sportTax=$taxableSport*(.255d+.005d*$growthWeight+[decimal]$inputs.SportsTaxAdjustment*$policy)+$sportsHandle*.0025d
    if ($inputs.Name -eq 'Wagering Restrictions') { $sportTax+=($sportsHandle/40d*.09d-.030d*$taxableSport)*$policy }
    $casinoTax=$casino*1.165d*(.322d-.002d*$growthWeight+[decimal]$inputs.CasinoTaxAdjustment*$policy)
    $gamingTax=$sportTax+$casinoTax+$other*.10d
    $direct=$sport*(.184d-.012d*$growthWeight)+$casino*(.225d-.020d*$growthWeight)+$event*(.40d-.06d*$growthWeight)+.38d*$other
    $marketing=$core*((Project-Driver '.174 .155 .142 .132 .15' $year)+[decimal]$inputs.MarketingAdjustment*(.4d+.6d*$growthWeight))+(Project-Driver $inputs.EventMarketing $year)
    $tech=$core*(.057d-.012d*$growthWeight)+.045d*$event
    $ga=$core*(.052d-.013d*$growthWeight)+.027d*$event
    $da=$total*(Project-Driver '.043 .036 .030 .026 .025' $year)
    $sbc=$total*(.047d-.014d*$growthWeight)
    $capex=$total*([decimal]$inputs.FirstCapex+([decimal]$inputs.LastCapex-[decimal]$inputs.FirstCapex)*$growthWeight)
    $otherInvestment=$core*(.0025d+.0005d*$growthWeight)+.026d*$event
    return ,[decimal[]]@($sport,$casino,$event,$other,$gamingTax,$direct,$marketing,$tech,$ga,$da,$sbc,$capex,$otherInvestment)
}

function Get-InterestForInterval([datetime]$first,[datetime]$last,[datetime]$rollover,[decimal]$principal,[decimal]$priorRate,[decimal]$nextRate) {
    $pre=0d
    if($rollover -ge $last){$pre=1d}
    elseif($rollover -gt $first){$pre=[decimal]($rollover-$first).Days/[decimal]($last-$first).Days}
    return $principal*($pre*$priorRate+(1d-$pre)*$nextRate)
}

function Evaluate-Outcome([string]$id,[int]$stage,[decimal]$discount,[bool]$stopNewDraws,[bool]$holdRatios) {
    $inputs=$originals[$id]
    $fixCalendar=$stage -ge 1
    $fixInterest=$stage -ge 2
    $fixMoat=$stage -ge 3
    $fixSensitivity=$stage -ge 4
    $premium=0d
    if(-not $fixMoat -and $id -in 'A','B'){$premium=.019d}
    $termReturn=$discount+$premium
    $periodReturn=$termReturn
    if($fixSensitivity){$periodReturn=$r+$premium}
    $debt=$grossDebt
    $secured1=591d
    $secured2=700d
    $notes=945d
    $revolver=0d
    $termRoll=[datetime]'2028-03-15'
    $revolverRoll=[datetime]'2031-08-25'
    $firstLoanRoll=[datetime]'2032-03-04'
    $secondLoanRoll=[datetime]'2033-08-25'
    $rollRate=[decimal]$inputs.Rollover
    $previousCash=$minCash
    $previousWC=$bookWCStart
    $equipment=$fixedStart
    $opLiability=$legacyLiabilities
    $otherAssets=0d
    $equity=$previousCash+$previousWC+$equipment+$goodwill+$legacyAssets-$legacyLiabilities-$debt
    $fNol=$fNolStart
    $sNol=$sNolStart
    $pv=0d
    $fiscal = @{}
    for($j=1;$j -le 10;$j++){$fiscal[$j]=Project-FiscalPeriod $inputs $j}
    $periods=[System.Collections.Generic.List[object]]::new()
    $frozenCosts=$null
    for($year=1;$year -le 10;$year++) {
        $line=$fiscal[$year].Clone()
        if($year -eq 1 -or $fixCalendar){
            for($column=0;$column -lt 12;$column++){
                $prior4=if($year -eq 1){$q4Lines[$column]}else{$fiscal[$year-1][$column]*$q4Weights[$column]}
                $line[$column]+=$q4Future*($prior4-$fiscal[$year][$column]*$q4Weights[$column])
            }
            if($fixCalendar){
                $priorOther=if($year -eq 1){(1335d+535d+81.626d)*.0025d+80d*.026d}else{$fiscal[$year-1][12]*.28d}
                $line[12]+=$q4Future*($priorOther-$fiscal[$year][12]*.28d)
            }
        }
        $revenue=Sum-Amounts $line[0..3]
        $wcTarget=-.079d-.004d*[math]::Max(0d,(10d-$year)/3d)
        if($year -eq 1){$wcTarget=-.091d}
        if($year -eq 7){
            $frozenCosts=$line.Clone()
            $frozenRevenue=$revenue
        }
        if($holdRatios -and $year -gt 7){
            if(-not $fixCalendar){$frozenCosts=$fiscal[7];$frozenRevenue=Sum-Amounts $frozenCosts[0..3]}
            for($column=4;$column -lt 12;$column++){$line[$column]=$frozenCosts[$column]*($revenue/$frozenRevenue)}
            $wcTarget=-.083d
        }
        $ebit=$revenue-(Sum-Amounts $line[4..10])
        $closingCash=$minCash*$revenue/6450d
        $closingWC=$wcTarget*$revenue
        $workingInvestment=$closingCash-$previousCash+$closingWC-$previousWC
        $capex=$line[11]
        $otherSpend=$line[12]
        $contingent=if($year -eq 2){$earnout}else{0d}
        if($year -ge 8 -and -not $holdRatios){
            $endCapex=$line[9]+$ebit*(1d-$taxRate)*$g/$periodReturn-$workingInvestment-$otherSpend-$contingent
            $capex=[math]::Max(.85d*$line[9],$capex+($year-7d)/3d*($endCapex-$capex))
        }
        $netInvestment=$capex-$line[9]+$workingInvestment+$otherSpend+$contingent
        $openDebt=$debt
        if($fixInterest){
            $start=$valuation.AddYears($year-1)
            $end=$valuation.AddYears($year)
            $interest=(Get-InterestForInterval $start $end $firstLoanRoll $secured1 ($sofr+.0175d) $rollRate)+(Get-InterestForInterval $start $end $secondLoanRoll $secured2 ($sofr+.020d) $rollRate)+(Get-InterestForInterval $start $end $termRoll $notes 0d $rollRate)+(Get-InterestForInterval $start $end $revolverRoll $revolver ($sofr+.020d) $rollRate)
            $interest+=Get-InterestForInterval $start $end $revolverRoll ([math]::Max(0d,750d-11.9d-$revolver)) .003125d 0d
        } else {
            $loanCost=591d*($sofr+.0175d)+700d*($sofr+.020d)+2.4d
            $interest=switch($year){
                1 {$loanCost}
                2 {$loanCost+($debt-1291d)*$rollRate*(279d/366d)}
                {$_ -in 3,4,5} {1291d*($sofr+.019d)+($debt-1291d)*$rollRate+2.4d}
                default {$debt*$rollRate}
            }
        }
        $profit=$ebit-$interest
        $cashTaxFloor=[math]::Max(7d,.0015d*$revenue)
        $tax=$cashTaxFloor
        if($profit -gt 0d){
            $fUsed=[math]::Min($fNol,$profit*.8d)
            $sUsed=[math]::Min($sNol,$profit*.5d)
            $tax=[math]::Max($cashTaxFloor,.21d*($profit-$fUsed)+.042d*($profit-$sUsed))
            $fNol-=$fUsed
            $sNol-=$sUsed
        } else {
            $fNol-=$profit
            $sNol-=$profit*.6d
        }
        $netProfit=$profit-$tax
        $ceiling=$grossDebt+$capHeadroom*[decimal]$inputs.CreditFraction
        $financing=0d
        if($netInvestment -lt 0d){$financing=[math]::Max($L*$netInvestment,-($debt-$grossDebt*.85d))}
        elseif(-not $stopNewDraws){$financing=[math]::Min($L*$netInvestment,[math]::Max(0d,$ceiling-$debt))}
        if($financing -ge 0d){$revolver+=$financing}
        else {
            $sweep=[math]::Min($revolver,-$financing)
            $revolver-=$sweep
            $securedReduction=-$financing-$sweep
            $oldTerm=$secured1+$secured2
            $secured1-=$securedReduction*$secured1/$oldTerm
            $secured2-=$securedReduction*$secured2/$oldTerm
        }
        $debt+=$financing
        if([math]::Abs($debt-$notes-$secured1-$secured2-$revolver) -gt .000000001d){throw 'Debt schedule does not tie.'}
        $owners=$netProfit-$netInvestment+$financing
        $present=$owners/(Get-DiscountFactor $discount $year)
        $pv+=$present
        $equipment+=$capex-$line[9]
        $otherAssets+=$otherSpend
        $opLiability-=$contingent
        $equity+=$netProfit-$owners
        $operatingAssets=$closingCash+.035d*$revenue+$equipment+$otherAssets+$legacyAssets+$goodwill
        $operatingLiabilities=.035d*$revenue-$closingWC+$opLiability
        if([math]::Abs($operatingAssets-$operatingLiabilities-$debt-$equity) -gt .000000001d){throw 'Opening or ending operating balance sheet does not tie.'}
        $periods.Add([pscustomobject]@{Year=$year;Sports=$line[0];Casino=$line[1];Events=$line[2];Other=$line[3];Sales=$revenue;GamingTax=$line[4];Direct=$line[5];Marketing=$line[6];Tech=$line[7];GA=$line[8];DA=$line[9];SBC=$line[10];EBIT=$ebit;Interest=$interest;Tax=$tax;NI=$netProfit;Capex=$capex;WC=$workingInvestment;OtherInvestment=$otherSpend+$contingent;NetI=$netInvestment;Borrow=$financing;FCFE=$owners;PV=$present;Assets=$operatingAssets;OpLiabilities=$operatingLiabilities;OpeningDebt=$openDebt;Debt=$debt;Equity=$equity})
        $previousCash=$closingCash
        $previousWC=$closingWC
    }
    $last=$periods[9]
    $terminalEbit=$last.EBIT*(1d+$g)
    $terminalOperatingTaxed=$terminalEbit*(1d-$taxRate)
    $termInvestment=$terminalOperatingTaxed*$g/$termReturn
    if($holdRatios){$termInvestment=($last.Capex-$last.DA+$last.OtherInvestment)*(1d+$g)+($previousCash+$previousWC)*$g}
    $termNI=($terminalEbit-$debt*$rollRate)*(1d-$taxRate)
    $newTermDebt=0d
    if(-not $stopNewDraws){$newTermDebt=[math]::Min($L*$termInvestment,$debt*$g*[decimal]$inputs.CreditFraction)}
    $termOwner=$termNI-$termInvestment+$newTermDebt
    $tv=$termOwner/($discount-$g)
    $pvTv=$tv/(Get-DiscountFactor $discount 10)
    $perShare=($pv+$pvTv+$bridge)/$shares
    return [pscustomobject]@{ID=$id;Name=$inputs.Name;P=[decimal]$inputs.P;Price=[math]::Max(0d,$perShare);Raw=$perShare;R=$termReturn;PV=$pv;PVTV=$pvTv;Rows=$periods;P11Sales=$last.Sales*(1d+$g);P11EBIT=$terminalEbit;P11NOPAT=$terminalOperatingTaxed;P11NI=$termNI;P11NetI=$termInvestment;P11Borrow=$newTermDebt;P11FCFE=$termOwner;TV=$tv}
}

function Evaluate-Portfolio([int]$stage,[decimal]$rate,[bool]$noDraw,[bool]$freeze) {
    $rows=@(foreach($id in 'A','B','C','D','E'){ Evaluate-Outcome $id $stage $rate $noDraw $freeze })
    $residual=1200d+200d-150d-$grossDebt
    $rows+= [pscustomobject]@{ID='F';Name='Debt Restructuring';P=.02d;Price=[math]::Max(0d,$residual/(Get-DiscountFactor $rate 2)/$shares);Raw=$residual/(Get-DiscountFactor $rate 2)/$shares}
    $sum=0d
    $printedSum=0d
    $probabilitySum=0d
    foreach($row in $rows){
        $probabilitySum+=$row.P
        $sum+=$row.P*$row.Price
        $printedSum+=$row.P*[math]::Round([decimal]$row.Price,2)
    }
    if($probabilitySum -ne 1d){throw 'Probabilities must total 1.'}
    return [pscustomobject]@{Stage=$stage;Rows=$rows;Weighted=$sum;PrintedWeighted=[math]::Round($printedSum,2)}
}

$stages=@(0..4 | ForEach-Object { Evaluate-Portfolio $_ $r $false $false })
$final=$stages[4]
$low=Evaluate-Portfolio 4 ($r-.01d) $false $false
$high=Evaluate-Portfolio 4 ($r+.01d) $false $false
$unborrowed=Evaluate-Portfolio 4 $r $true $false
$frozen=Evaluate-Portfolio 4 $r $false $true
$original=Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-final.json') -Raw | ConvertFrom-Json
$comparison = for($i=0;$i -lt 6;$i++){
    $old=$original.Cases[$i]
    $rebuilt=$stages[0].Rows[$i]
    if([math]::Abs([decimal]$old.Price-$rebuilt.Price) -gt .000001d){throw "Independent reproduction differs in $($old.Id): $($old.Price), $($rebuilt.Price)"}
    if($i -lt 5){
        foreach($j in 0..9){
            foreach($field in @('Sales','EBIT','Interest','Tax','NI','Capex','WC','Borrow','FCFE','PV','Debt')){
                if([math]::Abs([decimal]$old.Rows[$j].$field-[decimal]$rebuilt.Rows[$j].$field) -gt .000001d){throw "Independent $field reproduction differs in $($old.Id) year $($j+1)."}
            }
        }
    }
    [pscustomobject]@{ID=$old.Id;Reported=$old.Price;Recomputed=$rebuilt.Price;Final=$final.Rows[$i].Price;Raw=$final.Rows[$i].Raw;Minus=$low.Rows[$i].Price;Plus=$high.Rows[$i].Price;NoDebt=$unborrowed.Rows[$i].Price;Frozen=$frozen.Rows[$i].Price}
}
$stageEffects=for($stage=1;$stage -lt $stages.Count;$stage++){
    [pscustomobject]@{Stage=$stage;Before=$stages[$stage-1].Weighted;After=$stages[$stage].Weighted;Effect=$stages[$stage].Weighted-$stages[$stage-1].Weighted}
}
$comparison | Format-Table -AutoSize
$stageEffects | Format-Table -AutoSize
[pscustomobject]@{ReportedWeighted=[math]::Round([decimal]$stages[0].Weighted,2);FinalWeighted=$final.PrintedWeighted;FullPrecision=$final.Weighted;Capital=$bookNetCapital;L=$L;Shares=$shares;EquityBridge=$bridge} | Format-List

if($Publish){
    @{Staged=$stages;Final=$final;Comparison=@($comparison);Effects=@($stageEffects);Sensitivities=@($low.Weighted,$high.Weighted,$unborrowed.Weighted,$frozen.Weighted);Shares=$shares;Rate=$r} | ConvertTo-Json -Depth 9 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-results.json') -Encoding UTF8
}
