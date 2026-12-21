param([string[]]$Apply = @('F1','F2','F3','F4','F5'))
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# Load only stated driver assumptions. No model routines or computed schedules enter the rebuild.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Positive([decimal]$Number) { [math]::Max(0d,$Number) }
function Discount([decimal]$Yield,[int]$Periods) {
    [decimal]$divisor = 1
    for ($j=0; $j -lt $Periods; $j++) { $divisor *= 1d + $Yield }
    return 1d / $divisor
}
if ([decimal]::Round(121d*(Discount 0.10d 2),12) -ne 100d) { throw 'PV check' }

function Fee([decimal]$Price) {
    [decimal]$fee = 0
    [decimal]$lower = 0
    $bounds = @(4d,5d,6d,7d,10d,100000d)
    $rates = @(0.068d,0.08d,0.10d,0.17d,0.25d,0.40d)
    for ($band=0; $band -lt $rates.Count; $band++) {
        $fee += (Positive ([math]::Min($Price,$bounds[$band])-$lower)) * $rates[$band]
        $lower=$bounds[$band]
    }
    return $fee
}
if ((Fee 20d) -ne 5.372d) { throw 'ALB commission example failed' }

function Weighted($Outcomes,[switch]$Printed) {
    [decimal]$total=0
    foreach($line in $Outcomes) {
        [decimal]$price=$line.Value
        if ($Printed) { $price=[math]::Round($price,2) }
        $total += $line.Weight*$price
    }
    return $total
}

function Rebuild([string[]]$Corrections,[decimal]$Rate,[string]$Case) {
    $c=$Constants
    $a=$Assumptions
    [decimal]$payoutPreferred=2.299769d*18.125d
    [decimal]$shares=118.009849d+(118.544d-118.008d)+2.299769d*(7.618d+9.140d)/2d
    [decimal]$quarterSales = 56d*14.35d+380d+46d
    [decimal]$quarterDep = 670d-482.010d
    [decimal]$quarterCapex = 325d-250.781d
    [decimal]$quarterConEbit=$quarterSales-552d-289d-40d-24d-$quarterDep
    [decimal]$quarterOpAssets = $quarterCapex+26d-$quarterDep-23d-90d+54d
    [decimal]$quarterCash=$quarterConEbit+155d-38d-55d-14d-$quarterOpAssets+9d
    [decimal]$priorFraction=77d/92d
    [decimal]$q4Fraction=15d/92d
    [decimal]$firstYear=350d/365d
    [decimal]$openingCash=1845.999d+$quarterCash*$priorFraction-118.009849d*0.41d-$payoutPreferred
    [decimal]$excess=$openingCash-1200d+26.773d+53d
    [decimal]$groupDebt=74.602d+1806.750d
    [decimal]$mineDebt=776.111d
    [decimal]$startDebt=$groupDebt+$mineDebt
    [decimal]$capital=10820.029d+$startDebt-(1845.999d-1200d)-79.773d
    [decimal]$debtShare=$startDebt/$capital
    if ($Case -eq 'NoBorrow') { $debtShare=0d }
    [decimal]$openingCapital=$capital-2200d+$priorFraction*$quarterOpAssets
    [decimal]$plant0=8383.981d+1200d-2200d+($quarterCapex+26d-$quarterDep-23d)*$priorFraction
    [decimal]$reserve=1200d+126.925d
    [decimal]$deferredSep=196.875d
    if ($Corrections -contains 'F1') { $deferredSep=350d-87.5d*3d/4d }
    [decimal]$working0=4232.763d-1845.999d-684.046d-330.110d-530.903d-124.260d+87.5d-$deferredSep-90d*$priorFraction
    if ($Corrections -contains 'F3') { $working0 += 24.257d+18.7d }
    [decimal]$netOther0=$openingCapital-$plant0-$working0-$reserve
    $allYears=[System.Collections.Generic.List[object]]::new()
    $results=[System.Collections.Generic.List[object]]::new()
    foreach($s in $Scenarios) {
        if ($s.ID -eq 'A7') {
            [decimal]$shortfall=1350d+950d+500d-$groupDebt-550d-300d-300d-450d
            $results.Add([pscustomobject]@{ID=$s.ID; Name=$s.Name; Weight=$s.Probability; Raw=$shortfall*(Discount $Rate 3)/$shares; Value=0d})
            continue
        }
        [decimal]$equity=$openingCapital-$startDebt
        [decimal]$debt=$startDebt
        [decimal]$plant=$plant0
        [decimal]$otherBalance=$netOther0
        [decimal]$seasonalWorking=$working0
        [decimal]$prepaid=$deferredSep-21.875d*$priorFraction
        [decimal]$priorMarkup=37.2d
        [decimal]$inflator=1
        [decimal]$lifeReturn=0.12d
        if ($s.ID -eq 'A6' -or $Corrections -contains 'F4') { $lifeReturn=$Rate }
        [decimal]$presentOwners=0
        [decimal]$cycleChem=0
        [decimal]$cycleMine=0
        [decimal]$maturePrice=$a[$s.Index]
        [decimal]$price2027=12.5d+(0.39d*($maturePrice-10.5d))
        [decimal]$priorSales=4725.141d+$quarterSales
        [decimal]$normalRoyalty = 0
        $freeze=$null
        $line=$null
        [decimal]$otherEbit=0
        for ($n=1; $n -le 10; $n++) {
            $i=$n-1
            [decimal]$stage=$i/9d
            $inflator*=1.02d
            [decimal]$index=@($price2027,(($maturePrice+$price2027)/2d),$maturePrice,$maturePrice,$maturePrice,$s.Peak,$s.Bottom,($maturePrice*0.83d),$maturePrice,$maturePrice)[$i]
            [decimal]$feedReference=@(($index-1d),$index,$index,$index,$index,($index*0.76d),($index*1.55d),($index*0.93d),$index,$index)[$i]
            [decimal]$normRealization=0.94d+(15d-$maturePrice)*0.004d
            [decimal]$realization=@(($normRealization+0.025d),$normRealization,$normRealization,$normRealization,$normRealization,($normRealization*0.78d),($normRealization*1.16d),$normRealization,$normRealization,$normRealization)[$i]
            [decimal]$volume=$s.Tonnes[$i]
            [decimal]$brine=$s.Chile[$i]
            [decimal]$salt=0.83d+$stage*0.05d
            [decimal]$carbonateFraction=0.60d+$stage*0.05d
            [decimal]$carbonateNominal=($realization-0.0804d)*$index*$inflator/(0.88d*(0.65d+0.35d*0.98d))
            [decimal]$chemicalSale=$volume*($salt*$carbonateNominal*($carbonateFraction+(1d-$carbonateFraction)*0.98d)+(1d-$salt)*$index*$inflator*0.67d)
            [decimal]$otherSales=1490d*$Paths.SpecialUnits[$i]*$inflator/100d
            [decimal]$catalystSales=180d*$Paths.PCSUnits[$i]*$inflator/100d
            [decimal]$chemicalRoyalty=$brine*(0.35d+$index*(0.12d+0.006d*($index-10d)))*$inflator
            if ($Corrections -contains 'F2') {
                $chemicalRoyalty= (Positive ($brine-24d))*(Fee $carbonateNominal)+$brine*$carbonateNominal*0.035d
            }
            [decimal]$rightsCost=$Paths.ChileTransition[$i]*$brine*0.55d
            [decimal]$directSaving=0d
            [decimal]$directCapex=0d
            [decimal]$organicRated=$s.Tonnes[9]-235d
            if ($s.ID -eq 'A5') {
                $directSaving=0.55d*(Positive ($brine-89d))
                $directCapex=$Paths.DLEPhasing[$i]*23d*$inflator
                $organicRated-=80d
            }
            [decimal]$chemicalCash=$chemicalRoyalty+$inflator*(($volume*(5.20d+$s.Exception*$stage-0.12d*$stage+0.19d*$feedReference))+$rightsCost-$directSaving+177d+54d*$stage)
            [decimal]$otherCost=$otherSales*0.745d
            [decimal]$catalystCost=$catalystSales*0.84d
            [decimal]$hq=(94d+13d*$stage)*$inflator
            [decimal]$comp=(35d+7d*$stage)*$inflator
            [decimal]$daCon=$Paths.ConsolidatedDA[$i]*$inflator+($volume-244d)*0.22d
            [decimal]$availability=1d-$s.MineShock*$stage
            [decimal]$mineVolume=$Paths.MineOutput[$i]*$availability
            [decimal]$minePrice=$index*100d*$inflator
            if ($n -eq 6) { $minePrice*=0.79d }
            if ($n -eq 7) { $minePrice*=1.2d }
            [decimal]$unitMineCost=(360d+(28d+$s.MineShock*105d)*$stage)*$inflator+0.055d*$minePrice
            [decimal]$mineDandA=$Paths.MineDA[$i]*$inflator*$availability
            [decimal]$miningEbit=0.49d*$mineVolume*($minePrice-$unitMineCost)/1000d-$mineDandA
            [decimal]$maint=$Paths.MinimumCapex[$i]*$inflator
            [decimal]$mineCapex=$Paths.MineCapital[$i]*$inflator*(0.35d+0.65d*$availability)
            [decimal]$organicCapex=$inflator*22d*(Positive ($organicRated/9d-7d))*$Paths.CapacitySpend[$i]
            if ($Corrections -contains 'F5') {
                # The price per annual kt applies once to the stated brownfield addition;
                # 63 kt uses the existing/restarted footprint. Normalize the draw schedule.
                [decimal]$drawWeight=0
                for($p=0;$p -lt $Paths.CapacitySpend.Count;$p++) {
                    [decimal]$weight=$Paths.CapacitySpend[$p]
                    if ($p -eq 0) { $weight *= $firstYear }
                    $drawWeight += $weight
                }
                $organicCapex=$inflator*22d*(Positive ($organicRated-63d))*$Paths.CapacitySpend[$i]/$drawWeight
            }
            [decimal]$cleanUp=$Paths.Closure[$i]
            if ($Corrections -contains 'F3') {
                if ($n -eq 1) { $cleanUp += 18.7d }
                if ($n -eq 2) { $cleanUp += 4d }
            }
            [decimal]$ongoing=(9d+8d*$stage)*$inflator
            [decimal]$release=0
            if ($n -le 3) { $release=87.5d }
            if ($n -eq 4) { $release=$prepaid }
            if ($n -eq 1) {
                $volume=$volume*$firstYear+56d*$q4Fraction
                $chemicalSale=$chemicalSale*$firstYear+56d*14.35d*$q4Fraction
                $otherSales=$otherSales*$firstYear+380d*$q4Fraction
                $catalystSales=$catalystSales*$firstYear+46d*$q4Fraction
                $chemicalCash=$chemicalCash*$firstYear+552d*$q4Fraction
                $otherCost=$otherCost*$firstYear+289d*$q4Fraction
                $catalystCost=$catalystCost*$firstYear+40d*$q4Fraction
                $hq=$hq*$firstYear+15d*$q4Fraction
                $comp=$comp*$firstYear+9d*$q4Fraction
                $daCon=$daCon*$firstYear+$quarterDep*$q4Fraction
                $miningEbit=$miningEbit*$firstYear+155d*$q4Fraction
                $mineDandA=$mineDandA*$firstYear+23d*$q4Fraction
                $mineCapex=$mineCapex*$firstYear+26d*$q4Fraction
                $maint=$maint*$firstYear+$quarterCapex*$q4Fraction
                $organicCapex*=$firstYear
                $release=87.5d*$firstYear+21.875d*$q4Fraction
            }
            $prepaid=Positive ($prepaid-$release)
            [decimal]$topline=$chemicalSale+$otherSales+$catalystSales
            [decimal]$opex=$chemicalCash+$otherCost+$catalystCost
            [decimal]$otherEbit=$otherSales-$otherCost+$catalystSales-$catalystCost-(129d+12d*$stage)*$inflator-$hq-$comp
            [decimal]$downstream=$chemicalSale-$chemicalCash-($daCon-(129d+12d*$stage)*$inflator)
            [decimal]$mineContribution=0.94d*$miningEbit+$priorMarkup
            $priorMarkup=$miningEbit*0.06d
            if (6 -le $n -and $n -le 8) {
                $cycleChem+=$downstream/$topline
                $cycleMine+=$mineContribution/$topline
            }
            if ($n -ge 9 -and $Case -ne 'PreFade') {
                [decimal]$blend=0.05d*($n-8)
                $downstream=$downstream*(1d-3d*$blend)+$blend*$cycleChem*$topline
                $mineContribution=$mineContribution*(1d-3d*$blend)+$blend*$cycleMine*$topline
            }
            [decimal]$consEbit=$downstream+$otherEbit
            [decimal]$allDa=$daCon+$mineDandA
            [decimal]$spending=$maint+$mineCapex+$organicCapex+$directCapex
            [decimal]$working=0.13d*$topline+0.16d*$opex-$prepaid
            if ($n -eq 5) { $freeze=@(($consEbit/$topline),($mineContribution/$topline),($allDa/$topline),($spending/$topline),($working/$topline)) }
            if ($n -ge 9 -and $Case -eq 'PreFade') {
                $consEbit=$freeze[0]*$topline
                $mineContribution=$freeze[1]*$topline
                $allDa=$freeze[2]*$topline
                $spending=$freeze[3]*$topline
                $working=$freeze[4]*$topline
            }
            [decimal]$workingInvestment=$working-$seasonalWorking
            [decimal]$effective=0.24d*$Paths.TaxPhase[$i]
            [decimal]$taxable=(Positive ($consEbit-$otherEbit))+(Positive $otherEbit)
            [decimal]$minority=$otherSales*0.039d
            [decimal]$ebit=$consEbit+$mineContribution
            [decimal]$operatingProfit=$ebit-$taxable*$effective-(Positive $mineContribution)*0.30d-$minority
            if ($n -ge 9 -and $Case -ne 'PreFade') {
                [decimal]$fadeWeight=0.18d
                if ($n -eq 10) { $fadeWeight=0.85d }
                [decimal]$terminalCapex=[math]::Max($maint,($allDa+(Positive (0.02d/$lifeReturn*$operatingProfit))-$workingInvestment-$ongoing))
                $spending+=( $terminalCapex-$spending )*$fadeWeight
            }
            [decimal]$interest=$debt*0.0575d
            [decimal]$interestMine=$interest*$mineDebt/$startDebt
            [decimal]$tax=$effective*(Positive ($taxable-$interest+$interestMine))+0.30d*(Positive ($mineContribution-$interestMine))
            [decimal]$commonIncome=$ebit-$tax-$minority-$interest
            if ($n -eq 1) { $commonIncome-=$payoutPreferred }
            [decimal]$otherSpend=$cleanUp+$ongoing
            [decimal]$netReinvest=$spending-$allDa+$workingInvestment+$otherSpend
            [decimal]$changeDebt=$netReinvest*$debtShare
            [decimal]$ownerCash=$commonIncome+$allDa-$spending-$workingInvestment-$otherSpend+$changeDebt
            $presentOwners+=$ownerCash*(Discount $Rate $n)
            $debt+=$changeDebt
            $equity+=$commonIncome-$ownerCash
            $plant+=$spending-$allDa
            $otherBalance+=$otherSpend
            $seasonalWorking=$working
            [decimal]$balance=$reserve+$working+$plant+$otherBalance-$debt-$equity
            if ([math]::Abs($balance) -gt 0.000000001d) { throw "$($s.ID), period $n balance $balance" }
            [decimal]$researchSize=0
            if ($n -in 5,10) { $researchSize=$s["Real$n"] }
            $line=[pscustomobject]@{
                ID=$s.ID; P=$n; Year=(2026+$n); Tonnes=$volume; Index=$index; Realized=$chemicalSale/$volume
                ES=$chemicalSale; Special=$otherSales; PCS=$catalystSales; Sales=$topline; RealSales=$topline/$inflator; Size=$researchSize; Growth=$topline/$priorSales-1d
                ConsEBIT=$consEbit; Mine=$mineContribution; Margin=$ebit/$topline; Tax=$tax; Interest=$interest; Minority=$minority
                Common=$commonIncome; NOPAT=$operatingProfit; DA=$allDa; Capex=$spending; WCChange=$workingInvestment; Other=$otherSpend
                Borrow=$changeDebt; Owner=$ownerCash; OWC=$working; Plant=$plant; OtherAsset=$otherBalance; Debt=$debt; Equity=$equity; Residual=$balance
                OrganicGrowthCapex=$organicCapex; Royalty=$chemicalRoyalty; Deferral=$prepaid
            }
            $priorSales=$topline
            $allYears.Add($line)
        }
        [decimal]$matureCon=$line.ConsEBIT*1.02d
        [decimal]$matureMine=$line.Mine*1.02d
        [decimal]$endInterest=$debt*0.0575d
        [decimal]$endMineInterest=$endInterest*$mineDebt/$startDebt
        [decimal]$endTax=0.24d*(Positive ((Positive ($matureCon-$otherEbit*1.02d))+(Positive ($otherEbit*1.02d))-$endInterest+$endMineInterest)) +
            0.30d*(Positive ($matureMine-$endMineInterest))
        [decimal]$endCommon=$matureCon+$matureMine-$endInterest-$endTax-$line.Minority*1.02d
        [decimal]$endNopat=$line.NOPAT*1.02d
        [decimal]$endInvestment=$endNopat*0.02d/$lifeReturn
        [decimal]$endDebt=$endInvestment*$debtShare
        [decimal]$endCash=$endCommon-$endInvestment+$endDebt
        [decimal]$presentTail=$endCash*(Discount $Rate 10)/($Rate-0.02d)
        [decimal]$unfloored=($presentTail+$presentOwners+$excess)/$shares
        $results.Add([pscustomobject]@{
            ID=$s.ID; Name=$s.Name; Weight=$s.Probability; Raw=$unfloored; Value=(Positive $unfloored)
            PVForecast=$presentOwners; PVTerminal=$presentTail; TerminalInvestment=$endInvestment; TerminalNOPAT=$endNopat
            TerminalCommon=$endCommon; TerminalBorrow=$endDebt; TerminalOwner=$endCash; Return=$lifeReturn; Excess=$excess
        })
    }
    return @{Values=$results; Annual=$allYears; Shares=$shares; DebtShare=$debtShare; Cash=$openingCash; Excess=$excess
        OpeningWC=$working0; OpeningPlant=$plant0; OpeningOther=$netOther0; OpeningCapital=$openingCapital; Rate=$Rate}
}

$r=0.0484d+0.0462d
$base=Rebuild @() $r 'Base'
$published=Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($v in $base.Values) {
    $quoted=$published | Where-Object ID -eq $v.ID
    if ([math]::Abs([decimal]$quoted.Raw-$v.Raw) -gt 0.00000001d) { throw "Independent base mismatch $($v.ID): $($v.Raw) vs $($quoted.Raw)" }
}

$log=foreach($number in 0..($Apply.Count-1)) {
    if ($Apply.Count -eq 0) { break }
    $before=$base
    if ($number -gt 0) { $before=Rebuild $Apply[0..($number-1)] $r 'Base' }
    $after=Rebuild $Apply[0..$number] $r 'Base'
    for($j=0;$j -lt $before.Values.Count;$j++) {
        $initial=$before.Values[$j]
        $adjusted=$after.Values[$j]
        if ($initial.Value -eq $adjusted.Value -and $initial.Weight -eq $adjusted.Weight) { continue }
        [pscustomobject]@{Finding=$Apply[$number];ID=$initial.ID;PriorProbability=$initial.Weight;Probability=$adjusted.Weight
            Prior=[math]::Round($initial.Value,2);After=[math]::Round($adjusted.Value,2)
            Effect=(Weighted $after.Values)-(Weighted $before.Values)
            WeightedBefore=(Weighted $before.Values -Printed);WeightedAfter=(Weighted $after.Values -Printed)}
    }
}
$final=Rebuild $Apply $r 'Base'
$minus=Rebuild $Apply ($r-0.01d) 'Base'
$plus=Rebuild $Apply ($r+0.01d) 'Base'
$debtless=Rebuild $Apply $r 'NoBorrow'
$prefade=Rebuild $Apply $r 'PreFade'
$originalFade=Rebuild @() $r 'PreFade'
$originalSens=Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
for($j=0;$j -lt $originalSens.Count;$j++) {
    if ([math]::Abs([decimal]$originalSens[$j].PreFade-$originalFade.Values[$j].Value) -gt 0.00000001d) { throw 'Pre-fade replica mismatch' }
}
[decimal]$probability=0
$objects=foreach ($item in $final.Values) {
    $probability+=$item.Weight
    [pscustomobject]@{name=$item.Name;probability=$item.Weight;fair_value=[math]::Round($item.Value,2)}
}
if ([math]::Abs($probability-1d) -gt 0.000000001d) { throw 'Probability sum' }
$json="[" + [environment]::NewLine + (($objects | ForEach-Object {
    '  {"name": "'+$_.name+'", "probability": '+$_.probability.ToString('F2')+', "fair_value": '+$_.fair_value.ToString('F2')+'}'
}) -join (','+[environment]::NewLine)) + [environment]::NewLine + "]"
$verify=ConvertFrom-Json -InputObject $json
if ($verify.Count -ne $final.Values.Count) { throw 'JSON count' }
for($j=0;$j -lt $verify.Count;$j++) {
    if (($verify[$j].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $verify[$j].name -ne $objects[$j].name -or
        [decimal]$verify[$j].probability -ne $objects[$j].probability -or [decimal]$verify[$j].fair_value -ne $objects[$j].fair_value) { throw 'JSON mismatch' }
}
$cols='ID','Weight','Name','Raw','Value','Return','PVForecast','PVTerminal','TerminalNOPAT','TerminalInvestment','TerminalBorrow','TerminalCommon','TerminalOwner','Excess'
$base.Values | Select-Object $cols | Export-Csv (Join-Path $PSScriptRoot '03-refute-original.csv') -NoTypeInformation
$final.Values | Select-Object $cols | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
$final.Annual | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
$log | Export-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation
$json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-json-check.txt') -Encoding UTF8
$sens=for($j=0;$j -lt $final.Values.Count;$j++) {
    [pscustomobject]@{ID=$final.Values[$j].ID; Minus=[math]::Round($minus.Values[$j].Value,2);Plus=[math]::Round($plus.Values[$j].Value,2)
        NoBorrow=[math]::Round($debtless.Values[$j].Value,2);PreFade=[math]::Round($prefade.Values[$j].Value,2)}
}
$sens | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
[pscustomobject]$final | Select-Object Rate,Shares,DebtShare,Cash,Excess,OpeningWC,OpeningPlant,OpeningOther,OpeningCapital | Format-List
$final.Values | Select-Object ID,Weight,@{n='PerShare';e={[math]::Round($_.Value,2)}} | Format-Table -AutoSize
"Original independently recomputed weighted value: $(Weighted $base.Values)"
"Corrected weighted from printed rows: $(Weighted $final.Values -Printed)"




