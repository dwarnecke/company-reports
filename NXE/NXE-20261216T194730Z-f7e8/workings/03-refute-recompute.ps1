[CmdletBinding()]
param([switch]$WriteFiles)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Published filing inputs, Canadian dollars in millions and common shares in millions.
$eurCad = 1.5461d
$eurUsd = 1.0704d
$cad = $eurCad / $eurUsd
$oldCash = (567.172d + 254.398d) / $cad
$openingCash = $oldCash - 95d - 9d - 14d - (250d * .06d / 2d) + 6.4d + 4d
$oldProject = (979.026d + 161.796d + 31.041d - 5.250d - 8.469d - .684d) / $cad
$openingProject = $oldProject + 104d
$openingReceivablesNet = (5.926d + 9.856d - 67.308d) / $cad
$cashMinimum = 40d
$openingDebt = 320d - 70d
$openingEquity = $openingProject + $openingReceivablesNet + $cashMinimum - $openingDebt
$L = 320d / ($oldProject + $openingReceivablesNet + $cashMinimum)
$stockpileMark = 2.702411d * 89.78d
$isoMark = 229.721d / $cad
$solventAssets = $openingCash - $cashMinimum + .92d * $stockpileMark + .80d * $isoMark
$shareCount = 128.789658d + 560.411770d + .509151d + 44.793433d
$rate = .0484d + .0462d
$annualEscalation = 1.02d
$g = 0d
$maxCashSecurity = 61.848d / $cad * .25d
$royaltyCapPerPound = 13.44d / $cad
$credit = .296d
$taxRate = .27d
$cyclePath = [decimal[]]@(1,1,1,1.05,1,.82,.55,.65,.80,.90,.95,1,1.03,1.07,1.02,.98,.86,.80,.90,1)

# Real construction allocation, ore schedule and capital spending by operating year.
$arrowOre = [decimal[]]@(3,22,29,29,29.7,29.6,16.5,16.4,18.1,15.4,15.75,9.147)
$arrowMill = [decimal[]]@(80,345,455,455,455,455,455,455,455,455,417,263)
$redesignOre = [decimal[]]@(6,14,18,20,20,20,20,20,19,18,17,16,12)
$redesignMill = [decimal[]]@(130,310,420,455,455,455,455,455,455,455,455,415,300)
$lateOre = [decimal[]]@(12,24,29,29.7,29.6,23,22,21,19,16.297)
$lateMill = [decimal[]]@(190,355,455,455,455,455,455,455,455,418)
$districtOre = [decimal[]]@(8.5,7,6,8,7,8,10)
$districtInvestment = [decimal[]]@(45,75,90,60,30)
$standardBuild = [decimal[]]@(420,405,390,365,100)
$redesignBuild = [decimal[]]@(260,370,465,500,420,285)
$lateBuild = [decimal[]]@(115,22,18,16,20,225,360,465,475,205)
$sustainingSchedule = [decimal[]]@(7,25,46,49,47,50,49,51,49,49,54,49)

$cases = [ordered]@{
 A=@{Name='Greenfield Incentive'; P=.30d; First=4; Close=16; Fade=9; Price=85d; Mine=1.12d; Build=$standardBuild; Budget=1680d; Ore=$arrowOre; Mill=$arrowMill; OpeningLb=233.597d; Rate=.085d; Loss=450d; Expire=15d; Sustain=1d; Closure=55d}
 B=@{Name='Abundant Feed'; P=.15d; First=4; Close=16; Fade=9; Price=60d; Mine=1.12d; Build=$standardBuild; Budget=1680d; Ore=$arrowOre; Mill=$arrowMill; OpeningLb=233.597d; Rate=.0925d; Loss=450d; Expire=15d; Sustain=1d; Closure=55d}
 C=@{Name='Segmented Scarcity'; P=.15d; First=4; Close=16; Fade=9; Price=110d; Mine=1.176d; Build=$standardBuild; Budget=1680d; Ore=$arrowOre; Mill=$arrowMill; OpeningLb=233.597d; Rate=.085d; Loss=450d; Expire=15d; Sustain=1d; Closure=55d}
 D=@{Name='Difficult Ground'; P=.15d; First=6; Close=19; Fade=10; Price=85d; Mine=1.848d; Build=$redesignBuild; Budget=2452.8d; Ore=$redesignOre; Mill=$redesignMill; OpeningLb=220d; Rate=.105d; Loss=369d; Expire=25d; Sustain=1.26d; Closure=75.9d}
 E=@{Name='District Feed'; P=.10d; First=4; Close=17; Fade=9; Price=85d; Mine=1.12d; Build=$standardBuild; Budget=1680d; Ore=$arrowOre; Mill=$arrowMill; OpeningLb=288.097d; Rate=.085d; Loss=450d; Expire=15d; Sustain=1d; Closure=55d}
 F=@{Name='Creditor Recapitalization'; P=.06d}
 G=@{Name='Operating Veto'; P=.04d; First=99; Close=6; Fade=0; Price=85d; Mine=0d; Build=@(); Budget=0d; Ore=@(); Mill=@(); OpeningLb=0d; Rate=.11d; Loss=450d; Expire=15d; Sustain=0d; Closure=33d}
 H=@{Name='Financing Standstill'; P=.05d; First=10; Close=20; Fade=12; Price=85d; Mine=1.12d; Build=$lateBuild; Budget=2016d; Ore=$lateOre; Mill=$lateMill; OpeningLb=233.597d; Rate=.115d; Loss=279d; Expire=25d; Sustain=1d; Closure=55d}
}

function Total($list) {
    $sum = 0d
    foreach ($number in $list) { $sum += [decimal]$number }
    $sum
}
function Year($series,[int]$yearIndex) {
    if ($yearIndex -lt 0 -or $yearIndex -ge $series.Count) { return 0d }
    [decimal]$series[$yearIndex]
}
function Compound([decimal]$step,[int]$count) {
    $result = 1d
    for ($n=0; $n -lt $count; $n++) { $result *= $step }
    $result
}
function EqualTo([decimal]$actual,[decimal]$expected,[string]$where,[decimal]$tol=.00000001d) {
    if ([math]::Abs($actual-$expected) -gt $tol) { throw "$where expected $expected, found $actual" }
}

EqualTo (121d * (Compound (1d/1.1d) 2)) 100d 'Known discount check'
EqualTo (Total ($cases.Values | ForEach-Object { $_.P })) 1d 'Probability sum' .000000001d
EqualTo (Total $arrowOre) 233.597d 'Arrow ore profile'
EqualTo (Total $districtOre) 54.5d 'District ore profile'

function Rebuild([string]$Id,[decimal]$DiscountRate,[bool]$AbsorbInventory,[bool]$LimitMill,[string]$Sensitivity='Base') {
    $case = $cases[$Id]
    if ($Id -eq 'F') {
        $gross = ($openingCash-365d) + .65d*$stockpileMark + .45d*$isoMark + 60d
        $claims = Total @($openingDebt,42d,45d,53d)
        $grossPV = ($gross-$claims) * (Compound (1d/(1d+$DiscountRate)) 3)
        $grossPerShare = $grossPV/$shareCount
        return [pscustomobject]@{Id=$Id; Fair=[math]::Max(0d,$grossPerShare); Raw=$grossPerShare; PV=$grossPV; Terminal=0d; Rows=@()}
    }

    $horizon = 20
    if ($Id -eq 'G') { $horizon=10 }
    $currencyFactor=1d
    $df=1d
    $buildWeights = Total $case.Build
    $property=$openingProject
    $cash=$cashMinimum
    $working=$openingReceivablesNet
    $debt=$openingDebt
    $owners=$openingEquity
    $remainingOre=$case.OpeningLb
    $deferredOreTonnes=0d
    $deferredOrePounds=0d
    $stock=0d
    $bookStock=0d
    $taxStock=0d
    $unclaimedTaxCredit=$credit
    $royaltyBank=600d
    $ccaBalance=525d
    $historicLoss=$case.Loss
    $lossCarry=$case.Loss
    $ratios=$null
    $rows=[System.Collections.Generic.List[object]]::new()

    for ($p=1; $p -le $horizon; $p++) {
        $currencyFactor *= $annualEscalation
        $df *= 1d/(1d+$DiscountRate)
        $i = $p-$case.First
        $isHolding = $p -lt $case.Close
        $isClosing = $p -eq $case.Close
        $produced = Year $case.Ore $i
        $oreTonnes = Year $case.Mill $i
        if ($Id -eq 'E') {
            $supplement = Year $districtOre ($i-6)
            if ($LimitMill -and $isHolding) {
                $districtTonnes=8d*$supplement
                $loadTonnes=$oreTonnes+$districtTonnes
                if ($loadTonnes -gt 455d) {
                    $replaceTonnes=$loadTonnes-455d
                    $replacePounds=$produced*$replaceTonnes/$oreTonnes
                    $deferredOreTonnes+=$replaceTonnes
                    $deferredOrePounds+=$replacePounds
                    $oreTonnes-=$replaceTonnes
                    $produced-=$replacePounds
                }
                if ($loadTonnes -lt 455d -and $deferredOreTonnes -gt 0d) {
                    $restoreTonnes=[math]::Min(455d-$loadTonnes,$deferredOreTonnes)
                    $restorePounds=$deferredOrePounds*$restoreTonnes/$deferredOreTonnes
                    $oreTonnes+=$restoreTonnes
                    $produced+=$restorePounds
                    $deferredOreTonnes-=$restoreTonnes
                    $deferredOrePounds-=$restorePounds
                }
            }
            $produced += $supplement
            $oreTonnes += 8d*$supplement
        }
        if ($LimitMill -and $Id -eq 'E') {
            $blendGrade=0d
            if ($oreTonnes -gt 0d) { $blendGrade=$produced/($oreTonnes*.975d*.0220462262d) }
            if ($oreTonnes -gt 455d -or $produced -gt 30d -or $blendGrade -gt 5d) { throw "E P$p exceeds plant design" }
        }
        $defer=0d
        $release=0d
        if ($p -eq 7) { $defer=.10d*$produced }
        if ($p -eq 8) { $release=$stock/2d }
        if ($p -eq 9 -or $p -eq 18 -or $p -eq ($case.Close-1)) { $release=$stock }
        if ($p -eq 17 -and $p -ne ($case.Close-1)) { $defer=.05d*$produced }
        $sold = $produced-$defer+$release
        $soldPrice = $case.Price * $cyclePath[$p-1] * $currencyFactor
        $sales = $sold * $soldPrice
        $construction=0d
        if ($buildWeights -gt 0d) { $construction=$case.Budget*(Year $case.Build ($p-1))/$buildWeights }
        $sustaining=0d
        if ($produced -gt 0d) { $sustaining=$case.Sustain*(Year $sustainingSchedule ([math]::Min(11,$i))) }
        $districtSpend=0d
        if ($Id -eq 'E') { $districtSpend=Year $districtInvestment ($p-7) }
        $capital = ($construction+$sustaining+$districtSpend)*$currencyFactor

        $admin=0d
        $sbc=0d
        $exploration=0d
        $disposal=0d
        if ($isHolding) {
            if ($Id -eq 'G') {
                $admin=8d; $sbc=3d; $exploration=2d
                if ($p -lt 3) { $admin=18d; $sbc=7d; $exploration=3d }
            } elseif ($Id -eq 'H' -and $p -ge 2 -and $p -le 5) {
                $admin=20d; $sbc=12d; $exploration=8d
            } elseif ($p -lt $case.First) {
                $admin=44d; $sbc=31d; $exploration=33d
            } else {
                $admin=29d; $sbc=19d; $exploration=12d
                if ($Id -eq 'E') { $exploration=19d }
            }
        }
        if ($isClosing) {
            $admin=12d; $sbc=3d; $exploration=$case.Closure
            if ($Id -eq 'G') { $disposal=100d*$currencyFactor }
        }
        $admin *= $currencyFactor
        $sbc *= $currencyFactor
        $exploration *= $currencyFactor
        $outbound=$sold*1.30d*$currencyFactor
        $mineCost=0d
        if ($produced -gt 0d) {
            $load=[math]::Min(1d,[math]::Max(.45d,$oreTonnes/300d))
            $mineCost=$case.Mine*$currencyFactor*(64d*$load + .155d*$oreTonnes + 4.35d*$produced + [math]::Max(0d,32d-15d*$i))
        }
        $basicRoyalty=.0725d*[math]::Max(0d,$sales-.8d*$sold*$currencyFactor)
        $profitRoyalty=0d
        if ($Id -ne 'G' -and ($isHolding -or $isClosing)) {
            $royaltyBank += .9d*$capital
            $royaltyIncome=[math]::Max(0d,$sales-$mineCost-$outbound)
            $relief=[math]::Min($royaltyIncome,$royaltyBank)
            $royaltyBank-=$relief
            $royaltyProfit=$royaltyIncome-$relief
            $profitRoyalty=.1d*$royaltyProfit + .05d*[math]::Max(0d,$royaltyProfit-$royaltyCapPerPound*$sold*$currencyFactor)
        }
        $depletion=0d
        if ($produced -gt 0d -and $remainingOre -gt 0d) {
            $depletion=[math]::Min($property+$capital+$exploration,($property+$capital)*$produced/$remainingOre)
        }
        if ($isClosing) { $depletion=$property+$capital+$exploration }

        # Accounting for finished goods. Track historical cost until shipment.
        $stockBookChange=0d
        $stockTaxChange=0d
        if ($AbsorbInventory) {
            if ($release -gt 0d) {
                $stockBookChange=-$bookStock*$release/$stock
                $stockTaxChange=-$taxStock*$release/$stock
            }
            if ($defer -gt 0d) {
                $stockBookChange+=($mineCost+$depletion)*$defer/$produced
                $stockTaxChange+=$mineCost*$defer/$produced
            }
            $bookStock+=$stockBookChange
            $taxStock+=$stockTaxChange
        }
        $stock += $defer-$release
        if (!$AbsorbInventory) { $bookStock = 10d*$stock*$currencyFactor }
        $ebit=$sales-$mineCost+$stockBookChange-$outbound-$admin-$sbc-$basicRoyalty-$profitRoyalty-$depletion
        $newWorking=0d
        if ($isHolding) {
            if ($Id -eq 'G') { $newWorking=-3d*$currencyFactor }
            else {
                $security=$maxCashSecurity*[math]::Min(1d,$p/4d)
                if ($produced -eq 0d) { $newWorking=$security-[math]::Min(45d,.11d*$capital) }
                else { $newWorking=$security+.1d*$sales+$bookStock }
            }
        }

        if ($p -eq $case.Fade -and $sales -gt 0d) {
            $ratios=@{EBIT=$ebit/$sales; Dep=$depletion/$sales; Capital=$capital/$sales; Working=$newWorking/$sales}
        }
        if ($Sensitivity -eq 'Held' -and $null -ne $ratios -and $p -gt $case.Fade -and $sales -gt 0d) {
            $ebit=$ratios.EBIT*$sales
            $capital=$ratios.Capital*$sales
            $depletion=[math]::Min($property+$capital+$exploration,$ratios.Dep*$sales)
            $newWorking=$ratios.Working*$sales
        }

        $legacyPortion=[math]::Min($openingDebt,$debt)
        $legacyCoupon=$case.Rate
        if ($p -le 2) { $legacyCoupon=.09d }
        if ($p -eq 3) { $legacyCoupon=.45d*.09d+.55d*$case.Rate }
        $interest=$legacyCoupon*$legacyPortion+$case.Rate*($debt-$legacyPortion)
        $pretaxIncome=$ebit+$disposal-$interest
        $cashTax=0d
        if ($isHolding -or $isClosing) {
            $taxAdd=.85d*$capital
            $taxable=$pretaxIncome+$depletion+$sbc-$exploration-$stockBookChange+$stockTaxChange
            $taxDep=0d
            if ($produced -gt 0d -or $disposal -gt 0d) {
                $taxDep=[math]::Min(($ccaBalance+$taxAdd/2d)/4d,[math]::Max(0d,$taxable))
            }
            $ccaBalance+=$taxAdd-$taxDep
            $taxable-=$taxDep
            if ($p -ge 5 -and $p -le 11) {
                $vintageExpired=[math]::Min($historicLoss,$case.Expire)
                $historicLoss-=$vintageExpired
                $lossCarry-=$vintageExpired
            }
            if ($taxable -lt 0d) { $lossCarry-=$taxable }
            else {
                $deductibleLoss=[math]::Min($lossCarry,$taxable)
                $historicLoss=[math]::Max(0d,$historicLoss-$deductibleLoss)
                $lossCarry-=$deductibleLoss
                $cashTax=$taxRate*($taxable-$deductibleLoss)
                if ($p -le 6) {
                    $claim=[math]::Min($cashTax,$unclaimedTaxCredit)
                    $cashTax-=$claim
                    $unclaimedTaxCredit-=$claim
                }
            }
        }
        $netIncome=$pretaxIncome-$cashTax
        $cashAtEnd=0d
        if ($isHolding) { $cashAtEnd=$cashMinimum }
        $workingInvestment=$newWorking-$working+$cashAtEnd-$cash
        $netInvestment=$capital-$depletion+$workingInvestment+$exploration
        $debtShare=$L
        if ($Id -eq 'B') { $debtShare*=.85d }
        if ($Id -eq 'D' -and $p -le 4) { $debtShare*=.65d }
        if ($Id -eq 'G' -or ($Id -eq 'H' -and $p -le 5) -or $Sensitivity -eq 'NoBorrow') { $debtShare=0d }
        $debtFlow=0d
        if ($isHolding) { $debtFlow=[math]::Max(-$debt,$debtShare*$netInvestment) }
        if ($isClosing) { $debtFlow=-$debt }
        $ownerCash=$netIncome+$depletion-$capital-$workingInvestment-$exploration+$debtFlow

        # Check the independent property/capital and share of net assets roll forwards.
        $property+=$capital+$exploration-$depletion
        $working=$newWorking
        $cash=$cashAtEnd
        $debt+=$debtFlow
        $owners+=$netIncome-$ownerCash
        $remainingOre=[math]::Max(0d,$remainingOre-$produced)
        EqualTo ($property+$working+$cash) ($owners+$debt) "$Id P$p balance sheet"
        EqualTo ($ownerCash+$netInvestment-$debtFlow) $netIncome "$Id P$p cash flow"

        $margin=$null
        if ($sales -gt 0d) { $margin=$ebit/$sales }
        $rows.Add([pscustomobject]@{
            ID=$Id; Period=$p; Tonnes=$oreTonnes; DeferredOreTonnes=$deferredOreTonnes; DeferredOrePounds=$deferredOrePounds; Produced=$produced; Sold=$sold; Price=$soldPrice
            Sales=$sales; RealSales=$sales/$currencyFactor; SiteCash=$mineCost; InventoryLb=$stock
            InventoryCost=$bookStock; AbsorbedCost=$stockBookChange; AbsorbedTaxCost=$stockTaxChange
            Logistics=$outbound; Admin=$admin; SBC=$sbc; DandA=$depletion; Royalty=$basicRoyalty+$profitRoyalty
            EBIT=$ebit; Margin=$margin; Interest=$interest; OtherIncome=$disposal; Tax=$cashTax; NI=$netIncome
            Capex=$capital; WorkingCapitalChange=$workingInvestment; OtherInvestment=$exploration; NetInvestment=$netInvestment
            NetDebt=$debtFlow; OwnerCash=$ownerCash; Discount=$df; PV=$ownerCash*$df
            Fixed=$property; WC=$working; Cash=$cash; Debt=$debt; Equity=$owners; OreLeft=$remainingOre
        })
    }

    EqualTo $stock 0d "$Id ending finished goods"
    EqualTo $deferredOrePounds 0d "$Id displaced ore rescheduled"
    EqualTo ($property+$working+$cash+$debt+$owners) 0d "$Id closed balance sheet"
    $terminalNopat=0d
    $terminalInvestment=$g/$DiscountRate*$terminalNopat
    $terminalFlow=0d - (1d-$L)*$terminalInvestment
    $terminalValue=$terminalFlow/($DiscountRate-$g)*$df
    $pv=Total ($rows | ForEach-Object PV)
    $perShare=($pv+$terminalValue+$solventAssets)/$shareCount
    [pscustomobject]@{Id=$Id; Fair=[math]::Max(0d,$perShare); Raw=$perShare; PV=$pv; Terminal=$terminalValue; Rows=$rows}
}

$priorOutcomes=Import-Csv (Join-Path $PSScriptRoot '02-model-final-values.csv')
$priorSchedules=Import-Csv (Join-Path $PSScriptRoot '02-model-final-schedules.csv')
$allValues=[System.Collections.Generic.List[object]]::new()
$revisedRows=[System.Collections.Generic.List[object]]::new()
$fields=[ordered]@{Sales='Revenue'; SiteCash='Site'; SBC='SBC'; EBIT='EBIT'; NI='NI'; DandA='DA'; Capex='Capex'
    WorkingCapitalChange='WCInvestment'; OtherInvestment='Other'; NetDebt='Borrow'; OwnerCash='Owner'; PV='PV'; Fixed='Fixed'; WC='WC'; Debt='Debt'; Equity='Common'}
foreach ($id in $cases.Keys) {
    $legacy=Rebuild $id $rate $false $false
    $inventoryFix=Rebuild $id $rate $true $false
    $correct=Rebuild $id $rate $true $true
    $prior=$priorOutcomes | Where-Object Id -eq $id
    $priorRows=@($priorSchedules | Where-Object ID -eq $id)
    EqualTo $legacy.Fair ([decimal]$prior.Value) "$id independent reproduction"
    foreach ($row in $legacy.Rows) {
        $old=$priorRows[$row.Period-1]
        foreach ($field in $fields.Keys) {
            EqualTo ([decimal]$row.$field) ([decimal]$old.($fields[$field])) "$id P$($row.Period) $field"
        }
    }
    $held=Rebuild $id $rate $true $true Held
    $heldLegacy=Rebuild $id $rate $false $false Held
    EqualTo $heldLegacy.Fair ([decimal]$prior.Held) "$id held-ratios reproduction"
    $low=Rebuild $id ($rate-.01d) $true $true
    $high=Rebuild $id ($rate+.01d) $true $true
    $noDebt=Rebuild $id $rate $true $true NoBorrow
    $allValues.Add([pscustomobject]@{
        ID=$id; Name=$cases[$id].Name; Probability=$cases[$id].P; Modeled=[decimal]$prior.Value; Recomputed=$legacy.Fair
        InventoryFixed=$inventoryFix.Fair; InventoryEffect=$inventoryFix.Fair-$legacy.Fair
        CapacityEffect=$correct.Fair-$inventoryFix.Fair
        Final=$correct.Fair; Change=$correct.Fair-$legacy.Fair; FinalRaw=$correct.Raw; PV=$correct.PV
        P1NI=(($correct.Rows | Where-Object Period -eq 1) | ForEach-Object NI)
        P2NI=(($correct.Rows | Where-Object Period -eq 2) | ForEach-Object NI)
        P5Revenue=(($correct.Rows | Where-Object Period -eq 5) | ForEach-Object RealSales)
        P10Revenue=(($correct.Rows | Where-Object Period -eq 10) | ForEach-Object RealSales)
        Minus=$low.Fair; Plus=$high.Fair; NoBorrow=$noDebt.Fair; Held=$held.Fair
    })
    foreach ($row in $correct.Rows) {
        if ($correct.Fair -ne $legacy.Fair -and $row.Period -lt $cases[$id].Close+1) { $revisedRows.Add($row) }
    }
}
$weightedPrior=Total ($allValues | ForEach-Object { $_.Probability*$_.Modeled })
$weightedInventory=Total ($allValues | ForEach-Object { $_.Probability*$_.InventoryFixed })
$weightedExact=Total ($allValues | ForEach-Object { $_.Probability*$_.Final })
$weightedPrinted=Total ($allValues | ForEach-Object { $_.Probability*[decimal]::Round($_.Final,2,[MidpointRounding]::AwayFromZero) })
EqualTo ([decimal]::Round($weightedExact,2)) ([decimal]::Round($weightedPrinted,2)) 'Weighted source and printed table to the cent'
$weightedP1=Total ($allValues | ForEach-Object { $_.Probability*[decimal]$_.P1NI })
$weightedP2=Total ($allValues | ForEach-Object { $_.Probability*[decimal]$_.P2NI })
$constants=[pscustomobject]@{
    Rate=$rate; FX=$cad; Shares=$shareCount; LatestDebtShare=$L; OpeningCash=$openingCash; ExcessAssets=$solventAssets
    OpeningOperatingEquity=$openingEquity; PriorWeighted=$weightedPrior; InventoryWeighted=$weightedInventory
    CorrectedWeighted=$weightedExact; PrintedWeighted=$weightedPrinted
    P1WeightedNI=$weightedP1; P2WeightedNI=$weightedP2; P1WeightedEPS=$weightedP1/$shareCount; P2WeightedEPS=$weightedP2/$shareCount
}
$constants | Format-List
$allValues | Select-Object ID,Modeled,Recomputed,Final,Change,P1NI,P2NI | Format-Table -AutoSize
if ($WriteFiles) {
    $constants | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-constants.csv')
    $allValues | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $revisedRows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-corrected-schedules.csv')
}
