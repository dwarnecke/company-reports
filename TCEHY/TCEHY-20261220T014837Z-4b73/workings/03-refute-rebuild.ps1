param([switch]$Correct)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2
# Raw facts and driver assumptions only. No model code, forecast schedules or published DCF is loaded.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$quarterCashCapexGuideRmb = 65.1
$quarterCashCapexOriginal = $q4Forecast.CapexRmb
$monthsNineFiledRmb = 608.579
$q3RevenueRmb = 207.336
$q3OperatingIncomeRmb = 59.147

function Total($items) { return [double](($items | Measure-Object -Sum).Sum) }

function At-Knot([int]$year, [int[]]$ends, [double[]]$amounts) {
    for ($right=1; $right -lt $ends.Count; $right++) {
        if ($year -le $ends[$right]) {
            if ($year -le $ends[0]) { return $amounts[0] }
            return $amounts[$right-1] + ($amounts[$right]-$amounts[$right-1])*($year-$ends[$right-1])/($ends[$right]-$ends[$right-1])
        }
    }
    return $amounts[-1]
}

function Get-RevenueRows($id) {
    $scenario=$cases[$id]
    $sales = @{}
    $previous = @{}
    $cycleHaircut = @{}
    $cycleFloor = @{Domestic=-.04;International=-.04;Social=-.02;Ads=-.07;Payments=-.02;Financial=-.03;Merchant=-.07;Other=-.04}
    foreach ($product in $driverRates.Keys) {
        $sales[$product] = ($nineMonthsRevenue[$product]+$q4Revenue[$product])/$fx
    }
    for ($p=1;$p -le $scenario.Years;$p++) {
        $services = [ordered]@{}
        $fullFiscal = [ordered]@{}
        foreach ($product in $driverRates.Keys) {
            $driver=$driverRates[$product]
            $factor=1.0
            if ($scenario.ContainsKey($product)) {
                $schedule=$caseKnots
                if ($id -eq 'G') { $schedule=@(1,3,5,8,14,20) }
                $factor=At-Knot $p $schedule $scenario[$product]
                if ($p -eq 2 -and $id -in 'D','G') { $factor=$scenario[$product][0] }
            }
            if ($p -eq 1) {
                $sales[$product] *= 1+$driver.First
                $fullFiscal[$product]=$sales[$product]*$factor
                $season=$q4Revenue[$product]/($nineMonthsRevenue[$product]+$q4Revenue[$product])
                $services[$product]=$fullFiscal[$product]*(1-$season*$daysAfterValueInQ4/$daysQ4)+($q4Revenue[$product]/$fx)*$daysAfterValueInQ4/$daysQ4
            } else {
                $soldUnits=At-Knot $p @(2,6,10,20) @($driver.Vol2,$driver.Vol6,$driver.Vol10,.025)
                $unitPrice=At-Knot $p @(2,6,10,20) @($driver.Yield2,$driver.Yield6,$driver.Yield10,.010)
                $sales[$product] *= (1+$soldUnits)*(1+$unitPrice)
                $trend = $sales[$product]*$factor
                if ($p -eq 2) {
                    if ($cycleFloor.ContainsKey($product)) {
                        $throughCycle=[Math]::Min([double]$trend,[double]($previous[$product]*(1+$cycleFloor[$product])))
                        $cycleHaircut[$product]=($trend-$throughCycle)/$trend
                    } elseif ($product -eq 'Cloud') { $cycleHaircut[$product]=.075 }
                    else { $cycleHaircut[$product]=.095 }
                }
                $lostShare=switch ($p) { 2 {1.0} 3 {.42} default {0.0} }
                $services[$product]=$trend*(1-$lostShare*$cycleHaircut[$product])
            }
            $previous[$product]=$services[$product]
        }
        [pscustomobject]@{Year=$p;Line=$services;Fiscal=$fullFiscal;Revenue=(Total $services.Values)}
    }
}

function Rebuild-Opening([double]$quarterCapex) {
    $bookPortfolio=Total @($latest.Associates,$latest.JVs,$latest.StrategicFvpl,$latest.StrategicFvoci)
    $curTreasury=Total @($latest.CashEquivalents,$latest.CurTerm,$latest.CurTreasuryFvpl,$latest.CurTreasuryFvoci)
    $longTreasury=Total @($latest.LongTermDeposits,$latest.LongTreasuryFvpl,$latest.LongTreasuryFvoci)
    $sepDebt=Total @($latest.Loans,$latest.Notes,$latest.Lease)
    $claims=$separateCurrentClaimsRmb+$separateLongClaimsRmb
    $sepInvested=$latest.Equity+$sepDebt+$claims-$bookPortfolio-$curTreasury-$longTreasury+$minimumCashRmb
    $sepNetWorking=$latest.CurrentAssets-$curTreasury-($latest.CurrentLiabilities-$latest.CurrentDebt-$latest.CurrentLease-$separateCurrentClaimsRmb)
    $sepPlant=Total @($latest.PPE,$latest.CIP,$latest.Land,$latest.ROU,$latest.Property)
    $sepResidual=$sepInvested-$sepPlant-$sepNetWorking-$minimumCashRmb-$sepComputeAdvancesRmb-$sepOtherIntangibleRmb
    $stub=$daysFromSepToValue/$daysQ4
    $q4Sales=Total $q4Revenue.Values
    $quarterNet=($q4Sales*$q4Forecast.OperatingMargin-$q4Forecast.InterestRmb)*(1-$q4Forecast.Tax)*(1-$q4Forecast.NciShare)
    $quarterCash=$quarterNet + $q4Forecast.DaRmb - $quarterCapex - $q4Forecast.ContentRmb - $q4Forecast.CoreWcRmb - $q4Forecast.ComputeWcRmb
    $valueCash=$latest.ReportedCash/$fx+$octoberFaceUsd+$quarterCash*$stub/$fx-$octBuybackHkd*$cnyPerHkd/$fx
    $cashSurplus=$valueCash-($minimumCashRmb+$excludedMainlandCashRmb)/$fx
    $marks=($latest.ListedFair*$listedRealization+$latest.UnlistedBook*$unlistedRealization+($curTreasury+$longTreasury-$latest.ReportedCash)*$otherTreasuryRealization-$claims)/$fx-$ubisoftReserve
    [pscustomobject]@{
        L=$sepDebt/$sepInvested; Excess=$cashSurplus+$marks; Cash=$valueCash
        Debt=$sepDebt/$fx+$octoberFaceUsd; Minority=$latest.Minority/$fx
        Plant=($sepPlant+($quarterCapex-$q4Forecast.DaRmb+6.8)*$stub)/$fx
        Content=($sepOtherIntangibleRmb+($q4Forecast.ContentRmb-5.2)*$stub)/$fx
        Residual=($sepResidual-1.6*$stub)/$fx; Working=($sepNetWorking+$q4Forecast.CoreWcRmb*$stub)/$fx
        Advances=($sepComputeAdvancesRmb+$q4Forecast.ComputeWcRmb*$stub)/$fx; MinCash=$minimumCashRmb/$fx
    }
}

function Build-Ledger($id,$path,$opening,[double]$q4CashCapex,[double]$p1PhysicalAdjustment,[double]$rate,[double]$lending,$peak) {
    $config=$cases[$id]
    $opex=$central[$id]
    $interestRates=$finance[$id]
    $wc=$wcTargets[$id]
    $project=$capitalNeedByScenario[$id]
    $plant=$opening.Plant; $rights=$opening.Content; $otherNet=$opening.Residual
    $coreWorking=$opening.Working; $deposit=$opening.Advances; $minCash=$opening.MinCash
    $debt=$opening.Debt; $minority=$opening.Minority
    $priorSales=((Total $nineMonthsRevenue.Values)+(Total $q4Revenue.Values))/$fx
    $equity=$plant+$rights+$otherNet+$coreWorking+$deposit+$minCash-$debt-$minority
    $assetCredit=$opening.Excess
    $deal=$null
    if ($deals.ContainsKey($id)) { $deal=$deals[$id]; $assetCredit-=$deal.AssetHaircut+$deal.DebtPaydown }
    $explicitHurdle=if ($config.Moat) { $moatReturn } else { $baseRate }
    $retainedHurdle=if ($config.Moat) { $moatReturn } else { $rate }
    $rmbQ4Sales=Total $q4Revenue.Values
    $q4Sales=$rmbQ4Sales/$fx
    $q4Share=$rmbQ4Sales/($monthsNineFiledRmb+$rmbQ4Sales)
    $stub=$daysAfterValueInQ4/$daysQ4
    $flows = [Collections.Generic.List[object]]::new()
    foreach ($row in $path) {
        $p=[int]$row.Year
        $sales=$row.Revenue
        $sellingRights=0.0
        $debtPaydown=0.0
        if ($null -ne $deal -and $p -eq $deal.Year) {
            $plant*=$deal.FixedRetain; $rights*=$deal.ContentRetain; $otherNet*=$deal.OtherRetain
            $coreWorking*=$deal.WorkingRetain; $deposit*=$deal.WorkingRetain; $minCash*=$deal.WorkingRetain
            $minority*=$deal.NciRetain
            $debtPaydown=$deal.DebtPaydown; $debt-=$debtPaydown; $sellingRights=$deal.Proceeds
            $equity=$plant+$rights+$otherNet+$coreWorking+$deposit+$minCash-$debt-$minority
        }
        $openingOpAssets=$plant+$rights+$otherNet+$coreWorking+$deposit+$minCash
        $beginWorking=$coreWorking+$deposit+$minCash
        $priorDebt=$debt
        $growth=$sales/$priorSales-1
        $operations=At-Knot $p @(1,4,10,20) @(0,.47,1,1)
        $damage=At-Knot $p @(1,2,3,5,10,20) @(0,.08,.58,.90,1,1)
        $assetEfficiency=At-Knot $p @(1,4,7,10,20) @(1,.97,.93,.86,.79)
        $productRevenue=$row.Line
        $expenseBase=$sales
        if ($p -eq 1) { $productRevenue=$row.Fiscal; $expenseBase=Total $row.Fiscal.Values }
        $direct=0.0; $directNextQ4=0.0; $dedicatedPlant=0.0
        foreach ($product in $driverRates.Keys) {
            $expenseRatio=$directStart[$product]+$operations*($directMature[$product]-$directStart[$product])
            if ($costPressure[$id].ContainsKey($product)) { $expenseRatio+=$costPressure[$id][$product]*$damage }
            $direct += $productRevenue[$product]*$expenseRatio
            $directNextQ4 += $productRevenue[$product]*$expenseRatio*$q4Revenue[$product]/($nineMonthsRevenue[$product]+$q4Revenue[$product])
            $dedicatedPlant += $productRevenue[$product]*$capitalRate[$product]*$assetEfficiency*$project[0]
        }
        $people=@()
        foreach ($line in 0..3) {
            $begin=$opex[$line*2]; $finish=$opex[$line*2+1]
            $people+=($begin+($finish-$begin)*$operations)*$expenseBase
        }
        $spendRights=$expenseBase*$cashContentRate
        if ($id -in 'F','I') {$spendRights*=1-.08*$damage}
        $plantDa=$plant*$fixedDaRate
        $rightsDa=.70*$spendRights+.30*$rights
        $residualDa=[Math]::Max(0.0,[double]($otherNet*$otherIntangibleDaRate))
        $leases=$expenseBase*$newLeaseCapexRate
        $sharedPlant=At-Knot $p @(1,3,6,10,20) @($project[1],($project[1]*.72),($expenseBase*.026),($expenseBase*$project[2]),($expenseBase*$project[2]))
        if ($id -eq 'G' -and $p -ge 3) { $sharedPlant=$expenseBase*.032 }
        $plantPurchases=$dedicatedPlant+$sharedPlant+$leases
        if ($p -eq 1) {
            $q4OperatingExpenses=@(.100,.050,.045,.034)
            $q4Direct=$q4Sales*(1-$q4Forecast.OperatingMargin-(Total $q4OperatingExpenses))-$q4Forecast.DaRmb/$fx
            $direct += $stub*($q4Direct-$directNextQ4)
            foreach ($line in 0..3) { $people[$line]+=$stub*($q4OperatingExpenses[$line]*$q4Sales-$people[$line]*$q4Share) }
            $plantDa += $stub*(($q4Forecast.DaRmb-6.8)/$fx-$plantDa*$q4Share)
            $rightsDa += $stub*(5.2/$fx-$rightsDa*$q4Share)
            $residualDa += $stub*(1.6/$fx-$residualDa*$q4Share)
            $plantPurchases += $stub*($q4CashCapex/$fx-$plantPurchases*$q4Share) + $p1PhysicalAdjustment
            $leases*=1-$stub*$q4Share
            $spendRights += $stub*($q4Forecast.ContentRmb/$fx-$spendRights*$q4Share)
        }
        $da=$plantDa+$rightsDa+$residualDa
        $cashFixedDuringShock=$sales*(At-Knot $p @(1,2,3,4,20) @(0,.032,.012,0,0))
        if ($p -eq 3 -and $id -eq 'D') { $cashFixedDuringShock+=1.3 }
        if ($p -eq 3 -and $id -eq 'G') { $cashFixedDuringShock+=1.8 }
        $ebit=$sales-$direct-(Total $people)-$cashFixedDuringShock-$da
        $minCash=$sales*(At-Knot $p @(1,5,10,20) @(.180,.133,.120,.113))
        $depositRatio=At-Knot $p @(1,3,6,10,20) @(.119,.092,$advanceRate[$id],$advanceRate[$id],$advanceRate[$id])
        if ($id -eq 'B') { $depositRatio=At-Knot $p @(1,4,10,20) @(.141,.153,.115,$advanceRate[$id]) }
        $coreWorking=$sales*(At-Knot $p @(1,3,10,20) @(-.269,-.243,$wc[3],$wc[3]))
        if ($id -eq 'G' -and $p -ge 3) { $minCash=$sales*.098; $depositRatio=$advanceRate[$id]; $coreWorking=$sales*$wc[3] }
        $deposit=$sales*$depositRatio
        $taxPercent=$interestRates[2]+$operations*($interestRates[3]-$interestRates[2])
        $deltaWorking=$coreWorking+$deposit+$minCash-$beginWorking
        $pace=[Math]::Max(.033,[double]$growth)
        if ($p -eq 1) { $pace=.08 }
        $steadyPlant=[Math]::Max(.95*$plantDa,$da+$pace/$explicitHurdle*$ebit*(1-$taxPercent)-$deltaWorking-$spendRights)
        $steadyBlend=At-Knot $p @(1,5,8,$config.Years,21) @(0,0,.45,.92,.92)
        $plantPurchases=(1-$steadyBlend)*$plantPurchases+$steadyBlend*$steadyPlant
        if ($null -ne $peak -and $p -ge $peak.Period) {
            $ebit=$sales*$peak.Ebit/$peak.Revenue
            $plantPurchases=$sales*$peak.Capex/$peak.Revenue
            $scaleDa=$sales*$peak.Da/$peak.Revenue/$da
            $da*=$scaleDa; $plantDa*=$scaleDa; $rightsDa*=$scaleDa; $residualDa*=$scaleDa
            $coreWorking=$sales*$peak.WorkingBalance/$peak.Revenue-$deposit-$minCash
            $deltaWorking=$coreWorking+$deposit+$minCash-$beginWorking
        }
        $coupon=At-Knot $p @(1,4,10,20) @($interestRates[0],(($interestRates[0]+$interestRates[1])/2),$interestRates[1],$interestRates[1])
        if ($id -eq 'G' -and $p -ge 3) { $coupon=At-Knot $p @(3,10,20) @(.051,$interestRates[1],$interestRates[1]) }
        $interest=$priorDebt*$coupon
        $credit=0.0
        if ($p -le $taxCreditYears -and ($id -ne 'G' -or $p -lt 3)) { $credit=$taxCreditPerYear }
        $tax=[Math]::Max(0.0,[double](($ebit-$interest)*$taxPercent-$credit))
        $postTax=$ebit-$interest-$tax
        $nciIncome=[Math]::Max(0.0,[double]($postTax*$interestRates[4]))
        $ni=$postTax-$nciIncome
        $plant+=$plantPurchases-$plantDa
        $rights+=$spendRights-$rightsDa
        $otherNet-=$residualDa
        $newOpAssets=$plant+$rights+$otherNet+$coreWorking+$deposit+$minCash
        $cashInvestment=$newOpAssets-$openingOpAssets
        if ([Math]::Abs($cashInvestment-($plantPurchases-$da+$deltaWorking+$spendRights)) -gt 1e-8) { throw "Capital mismatch $id/$p" }
        $newLoans=[Math]::Max(-$priorDebt,$lending*$cashInvestment)
        $debt+=$newLoans
        $distributable=$ni-$cashInvestment+$newLoans
        $equity+=$ni-$distributable
        if ([Math]::Abs($newOpAssets-$debt-$minority-$equity) -gt 1e-8) { throw "Operating balance mismatch $id/$p" }
        $flows.Add([pscustomobject]@{
            ID=$id;Period=$p;Revenue=$sales;Growth=$growth;Ebit=$ebit;Margin=$ebit/$sales;NetCommon=$ni
            VAS=(Total @($row.Line.Domestic,$row.Line.International,$row.Line.Social)); Marketing=$row.Line.Ads
            FBS=(Total @($row.Line.Payments,$row.Line.Financial,$row.Line.Cloud,$row.Line.AI,$row.Line.Merchant)); Other=$row.Line.Other
            DirectCash=$direct;Rd=$people[0];Selling=$people[1];Admin=$people[2];SBC=$people[3];UnderuseAndExit=$cashFixedDuringShock
            Capex=$plantPurchases;LeaseAdditions=$leases;Da=$da;WorkingInvestment=$deltaWorking;Content=$spendRights;Invest=$cashInvestment
            Interest=$interest;Tax=$tax;InterestRate=$coupon;TaxRate=$taxPercent;NciIncome=$nciIncome
            NetBorrowing=$newLoans;OwnerCash=$distributable;Proceeds=$sellingRights;EventRepayment=$debtPaydown
            Invested=$newOpAssets;Debt=$debt;Nci=$minority;Common=$equity;WorkingBalance=$coreWorking+$deposit+$minCash;ComputeAdvances=$deposit
        })
        $priorSales=$sales
    }
    $last=$flows[$flows.Count-1]
    $terminalEbit=$last.Ebit*(1+$terminalGrowth)
    $terminalNopat=$terminalEbit*(1-$last.TaxRate)
    $terminalPretax=$terminalEbit-$last.Debt*$last.InterestRate
    $terminalPostTax=$terminalPretax-[Math]::Max(0.0,$terminalPretax*$last.TaxRate)
    $terminalIncome=$terminalPostTax-[Math]::Max(0.0,$terminalPostTax*$interestRates[4])
    $terminalInvest=$terminalNopat*$terminalGrowth/$retainedHurdle
    $terminalBorrow=$lending*$terminalInvest
    $terminalCash=$terminalIncome-$terminalInvest+$terminalBorrow
    $terminalPv=$terminalCash/($rate-$terminalGrowth)/[Math]::Pow(1+$rate,$config.Years)
    $presentCash=Total ($flows | ForEach-Object { ($_.OwnerCash+$_.Proceeds)/[Math]::Pow(1+$rate,$_.Period) })
    $unfloored=$presentCash+$terminalPv+$assetCredit
    [pscustomobject]@{
        Rows=$flows;PVAnnual=$presentCash;PVTerminal=$terminalPv;Excess=$assetCredit;Unfloored=$unfloored
        PerADS=[Math]::Max(0.0,$unfloored)/$adsBillions
        Peak=($flows | Sort-Object -Property @{Expression='Margin';Descending=$true},Period | Select-Object -First 1)
        TerminalIncome=$terminalIncome;TerminalInvest=$terminalInvest;TerminalBorrow=$terminalBorrow;TerminalCash=$terminalCash
    }
}

if ([Math]::Abs((Total $nineMonthsRevenue.Values)-$monthsNineFiledRmb) -gt 1e-8) { throw 'Revenue does not tie to the filing' }
$rawOpening=Rebuild-Opening $quarterCashCapexOriginal
$quarterCapex=$quarterCashCapexOriginal
$adjustPhysical=0.0
if ($Correct) {
    $quarterCapex=$quarterCashCapexGuideRmb
    $correctedOpening=Rebuild-Opening $quarterCapex
    $pathA=@(Get-RevenueRows 'A')
    $preChange=Build-Ledger 'A' $pathA $correctedOpening $quarterCapex 0.0 $baseRate $correctedOpening.L $null
    # Anchor cash purchases around the issuer's quarterly run rate. Preserve each
    # scenario's incremental equipment spend. Leases and operating advances stay separate.
    $adjustPhysical=4*$quarterCashCapexGuideRmb/$fx - ($preChange.Rows[0].Capex-$preChange.Rows[0].LeaseAdditions)
}
$opening=Rebuild-Opening $quarterCapex
$state=if ($Correct) {'corrected'}else{'independent'}
$values=[Collections.Generic.List[object]]::new()
$annual=[Collections.Generic.List[object]]::new()
foreach ($id in $cases.Keys) {
    $preset=$cases[$id]
    if ($id -eq 'H') {
        $securedElsewhere=$latest.Lease/$fx
        $claim=$opening.Debt-$securedElsewhere
        $recovery=$liquidation.CashPool+$liquidation.ListedProceeds+$liquidation.UnlistedProceeds+$liquidation.CoreProceeds
        $shortfall=$recovery-$claim-$liquidation.LocalAndPriority-$liquidation.ProcessCost-$liquidation.ExtraClaims
        $pv=$shortfall/[Math]::Pow(1+$baseRate,$liquidation.Period)
        $value=[Math]::Max(0.0,$pv)/$adsBillions
        $values.Add([pscustomobject]@{ID=$id;Name=$preset.Name;Probability=$preset.P;PerADS=$value;Minus=$value;Plus=$value;NoBorrow=$value;Peak=$value;PVAnnual=0;PVTerminal=0;Excess=0;Unfloored=$pv;P5=$null;P10=$null;TerminalNI=0;TerminalInvestment=0;TerminalBorrow=0;TerminalOwnerCash=0})
        continue
    }
    $path=@(Get-RevenueRows $id)
    $base=Build-Ledger $id $path $opening $quarterCapex $adjustPhysical $baseRate $opening.L $null
    foreach ($row in $base.Rows) { $annual.Add($row) }
    $minus=Build-Ledger $id $path $opening $quarterCapex $adjustPhysical ($baseRate-.01) $opening.L $null
    $plus=Build-Ledger $id $path $opening $quarterCapex $adjustPhysical ($baseRate+.01) $opening.L $null
    $cash=Build-Ledger $id $path $opening $quarterCapex $adjustPhysical $baseRate 0.0 $null
    $peakCase=Build-Ledger $id $path $opening $quarterCapex $adjustPhysical $baseRate $opening.L $base.Peak
    $values.Add([pscustomobject]@{
        ID=$id;Name=$preset.Name;Probability=$preset.P;PerADS=$base.PerADS;Minus=$minus.PerADS;Plus=$plus.PerADS;NoBorrow=$cash.PerADS;Peak=$peakCase.PerADS
        PVAnnual=$base.PVAnnual;PVTerminal=$base.PVTerminal;Excess=$base.Excess;Unfloored=$base.Unfloored;P5=$base.Rows[4].Revenue;P10=$base.Rows[9].Revenue
        TerminalNI=$base.TerminalIncome;TerminalInvestment=$base.TerminalInvest;TerminalBorrow=$base.TerminalBorrow;TerminalOwnerCash=$base.TerminalCash
    })
}
$values | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$state-values.csv")
$annual | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$state-annual.csv")
Write-Output ('{0} | Revenue/Q3 {1:F3} | EBIT Margin/Q3 {2:P2} | Cash guide RMB {3:F2} | P1 physical capex adjustment {4:F4} | Net excess {5:F4} | annual rows {6}' -f $state,$q3RevenueRmb,($q3OperatingIncomeRmb/$q3RevenueRmb),$quarterCapex,$adjustPhysical,$opening.Excess,$annual.Count)
$values | Format-Table ID,PerADS,Minus,Plus,NoBorrow,Peak,P5,P10 -AutoSize
