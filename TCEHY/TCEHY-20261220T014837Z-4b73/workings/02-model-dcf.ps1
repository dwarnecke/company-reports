param([string]$OutputFolder = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Sum-Values($values) {
    [double]$sum = 0
    foreach ($value in $values) { $sum += $value }
    return $sum
}

function Interpolate($period, $knots, $values) {
    if ($period -le $knots[0]) { return $values[0] }
    for ($i = 1; $i -lt $knots.Count; $i++) {
        if ($period -le $knots[$i]) {
            $fraction = ($period - $knots[$i-1]) / ($knots[$i] - $knots[$i-1])
            return $values[$i-1] + $fraction * ($values[$i] - $values[$i-1])
        }
    }
    return $values[-1]
}

function Get-OperatingCapital($state) {
    return $state.Fixed + $state.Content + $state.Other + $state.CoreWc + $state.Advances + $state.MinCash
}

function Get-OpeningCapital {
    $strategicBook = $latest.Associates + $latest.JVs + $latest.StrategicFvpl + $latest.StrategicFvoci
    $debtRmb = $latest.Loans + $latest.Notes + $latest.Lease
    $currentTreasury = $latest.CashEquivalents + $latest.CurTerm + $latest.CurTreasuryFvpl + $latest.CurTreasuryFvoci
    $longTreasury = $latest.LongTermDeposits+$latest.LongTreasuryFvpl+$latest.LongTreasuryFvoci
    $allTreasury = $currentTreasury+$longTreasury
    $residualTreasury = ($allTreasury-$latest.ReportedCash)/$fx*$otherTreasuryRealization
    $separateClaimsRmb = $separateCurrentClaimsRmb+$separateLongClaimsRmb
    $capitalRmb = $latest.Equity + $debtRmb - $strategicBook - $allTreasury + $minimumCashRmb + $separateClaimsRmb
    $opCurrentAssets = $latest.CurrentAssets - $currentTreasury
    $opCurrentLiabs = $latest.CurrentLiabilities - $latest.CurrentDebt - $latest.CurrentLease - $separateCurrentClaimsRmb
    $fixed = $latest.PPE + $latest.CIP + $latest.Land + $latest.ROU + $latest.Property
    $otherLongAssets = $latest.Assets - $latest.CurrentAssets - $fixed - $latest.Intangibles - $strategicBook - $longTreasury
    $otherLongLiabs = $latest.TotalLiabilities - $latest.CurrentLiabilities - ($debtRmb - $latest.CurrentDebt - $latest.CurrentLease) - $separateLongClaimsRmb
    $other = $latest.Intangibles - $sepOtherIntangibleRmb + $otherLongAssets - $otherLongLiabs - $sepComputeAdvancesRmb
    $sep = @{
        Fixed=$fixed/$fx; Content=$sepOtherIntangibleRmb/$fx; Other=$other/$fx
        CoreWc=($opCurrentAssets-$opCurrentLiabs)/$fx; Advances=$sepComputeAdvancesRmb/$fx
        MinCash=$minimumCashRmb/$fx; Debt=$debtRmb/$fx; Nci=$latest.Minority/$fx
    }
    if ([Math]::Abs((Get-OperatingCapital $sep) - $capitalRmb/$fx) -gt 1e-8) {
        throw 'Filed September operating and financing capital reconciliation failed.'
    }
    $ratio = $daysFromSepToValue / $daysQ4
    $ebitRmb = (Sum-Values $q4Revenue.Values) * $q4Forecast.OperatingMargin
    $profitRmb = ($ebitRmb - $q4Forecast.InterestRmb) * (1-$q4Forecast.Tax) * (1-$q4Forecast.NciShare)
    $stubFcf = ($profitRmb + $q4Forecast.DaRmb - $q4Forecast.CapexRmb - $q4Forecast.ContentRmb - $q4Forecast.CoreWcRmb - $q4Forecast.ComputeWcRmb) * $ratio / $fx
    $stubFixedDa = $q4Forecast.DaRmb - 6.8
    $state = $sep.Clone()
    $state.Fixed += ($q4Forecast.CapexRmb-$stubFixedDa) * $ratio / $fx
    $state.Content += ($q4Forecast.ContentRmb-5.2) * $ratio / $fx
    $state.Other -= 1.6 * $ratio / $fx
    $state.CoreWc += $q4Forecast.CoreWcRmb * $ratio / $fx
    $state.Advances += $q4Forecast.ComputeWcRmb * $ratio / $fx
    $state.Debt += $octoberFaceUsd
    $state.Equity = (Get-OperatingCapital $state) - $state.Debt - $state.Nci
    $valueDateCash = $latest.ReportedCash/$fx + $octoberFaceUsd + $stubFcf - $octBuybackHkd*$cnyPerHkd/$fx
    $cashAboveMin = $valueDateCash - ($minimumCashRmb+$excludedMainlandCashRmb)/$fx
    $listed = $latest.ListedFair / $fx * $listedRealization
    $unlisted = $latest.UnlistedBook / $fx * $unlistedRealization
    return @{
        Sep=$sep; SepBookCapital=$capitalRmb/$fx; StrategicBook=$strategicBook/$fx
        L=$debtRmb/$capitalRmb; State=$state; SepCoreWc=$sep.CoreWc; StubFcf=$stubFcf
        ExcessCash=$cashAboveMin; Listed=$listed; Unlisted=$unlisted; OtherTreasury=$residualTreasury
        SeparateClaims=$separateClaimsRmb/$fx
        Excess=$cashAboveMin+$listed+$unlisted+$residualTreasury-$ubisoftReserve-$separateClaimsRmb/$fx; ValueDateCash=$valueDateCash
    }
}

function Get-StructuralMultiplier($case, $line, $period, $id) {
    if (-not $case.ContainsKey($line)) { return 1.0 }
    if (($id -eq 'G' -or $id -eq 'D') -and $period -eq 2) { return $case[$line][0] }
    if ($id -eq 'G') { return Interpolate $period @(1,3,5,8,14,20) $case[$line] }
    return Interpolate $period $caseKnots $case[$line]
}

function Build-Revenues($id, $case) {
    $current = [ordered]@{}
    foreach ($line in $driverRates.Keys) {
        $current[$line] = ($nineMonthsRevenue[$line]+$q4Revenue[$line])/$fx
    }
    $actualPrior = $current
    $temporaryLoss = @{}
    for ($period = 1; $period -le $case.Years; $period++) {
        $lines = [ordered]@{}
        $volume = [ordered]@{}
        $yield = [ordered]@{}
        $fy27 = [ordered]@{}
        foreach ($line in $driverRates.Keys) {
            $driver = $driverRates[$line]
            $structural = Get-StructuralMultiplier $case $line $period $id
            if ($period -eq 1) {
                $current[$line] *= (1+$driver.First)
                $fy27[$line] = $current[$line] * $structural
                $q4Share = $q4Revenue[$line]/($nineMonthsRevenue[$line]+$q4Revenue[$line])
                $q4Next = $fy27[$line]*$q4Share
                $lines[$line] = $fy27[$line]+($daysAfterValueInQ4/$daysQ4)*($q4Revenue[$line]/$fx-$q4Next)
                $volume[$line] = $null
                $yield[$line] = $null
                continue
            }
            $volume[$line] = Interpolate $period @(2,6,10,20) @($driver.Vol2,$driver.Vol6,$driver.Vol10,0.025)
            $yield[$line] = Interpolate $period @(2,6,10,20) @($driver.Yield2,$driver.Yield6,$driver.Yield10,0.010)
            $current[$line] *= (1+$volume[$line])*(1+$yield[$line])
            $underlying = $current[$line]*$structural
            if ($period -eq 2) {
                $troughGrowth = switch ($line) {
                    Domestic { -.04 }; Ads { -.07 }; International { -.04 }; Social { -.02 }
                    Payments { -.02 }; Merchant { -.07 }; Financial { -.03 }; Other { -.04 }
                    default { $null }
                }
                if ($null -ne $troughGrowth) {
                    $temporaryLoss[$line] = [Math]::Max(0.0,1-$actualPrior[$line]*(1+$troughGrowth)/$underlying)
                } else {
                    if ($line -eq 'Cloud') { $temporaryLoss[$line] = .075 } else { $temporaryLoss[$line] = .095 }
                }
            }
            $cycle = Interpolate $period @(2,3,4) @(1,.42,0)
            $lines[$line] = $underlying * (1-$temporaryLoss[$line]*$cycle)
        }
        $actualPrior = $lines
        [pscustomobject]@{Period=$period; Lines=$lines; Fy27=$fy27; Volume=$volume; Yield=$yield; Total=(Sum-Values $lines.Values)}
    }
}

function Get-Costs($id, $path, $state, $priorRevenue, $opening, $peak, $rateForReturn) {
    $p = $path.Period
    $revenue = $path.Total
    $cc = $central[$id]
    $progress = Interpolate $p @(1,4,10,20) @(0,.47,1,1)
    $shockProgress = Interpolate $p @(1,2,3,5,10,20) @(0,.08,.58,.90,1,1)
    $expenseBase = $revenue
    $salesBase = $path.Lines
    if ($p -eq 1) {
        $expenseBase = Sum-Values $path.Fy27.Values
        $salesBase = $path.Fy27
    }
    $direct = [ordered]@{}
    $capexParts = [ordered]@{}
    foreach ($line in $driverRates.Keys) {
        $rate = $directStart[$line] + $progress*($directMature[$line]-$directStart[$line])
        if ($costPressure[$id].ContainsKey($line)) { $rate += $costPressure[$id][$line]*$shockProgress }
        $direct[$line] = $salesBase[$line]*$rate
        $capitalSlope = Interpolate $p @(1,4,7,10,20) @(1,.97,.93,.86,.79)
        $capexParts[$line] = $salesBase[$line]*$capitalRate[$line]*$capitalSlope*$capitalNeedByScenario[$id][0]
    }
    $rd = $expenseBase * ($cc[0]+$progress*($cc[1]-$cc[0]))
    $selling = $expenseBase * ($cc[2]+$progress*($cc[3]-$cc[2]))
    $admin = $expenseBase * ($cc[4]+$progress*($cc[5]-$cc[4]))
    $sbc = $expenseBase * ($cc[6]+$progress*($cc[7]-$cc[6]))
    $fixedDa = $state.Fixed*$fixedDaRate
    $content = $expenseBase*$cashContentRate
    if ($id -eq 'F' -or $id -eq 'I') { $content *= 1-.08*$shockProgress }
    $contentDa = .70*$content + .30*$state.Content
    $otherDa = [Math]::Max(0.0,$state.Other*$otherIntangibleDaRate)
    $leaseCapex = $expenseBase * $newLeaseCapexRate
    $aiCapex = Interpolate $p @(1,3,6,10,20) @(
        $capitalNeedByScenario[$id][1],($capitalNeedByScenario[$id][1]*.72),($expenseBase*.026),
        ($expenseBase*$capitalNeedByScenario[$id][2]),($expenseBase*$capitalNeedByScenario[$id][2])
    )
    if ($id -eq 'G' -and $p -ge 3) { $aiCapex = $expenseBase*.032 }
    $capex = (Sum-Values $capexParts.Values)+$leaseCapex+$aiCapex
    if ($p -eq 1) {
        $q4Sales = (Sum-Values $q4Revenue.Values)/$fx
        $q4Weight = $daysAfterValueInQ4/$daysQ4
        $q4Season = $q4Sales/((Sum-Values $nineMonthsRevenue.Values)/$fx+$q4Sales)
        $q4Rd = .100*$q4Sales
        $q4Selling = .050*$q4Sales
        $q4Admin = .045*$q4Sales
        $q4Sbc = .034*$q4Sales
        $q4FixedDa = ($q4Forecast.DaRmb-6.8)/$fx
        $q4ContentDa = 5.2/$fx
        $q4OtherDa = 1.6/$fx
        $q4Direct = $q4Sales*(1-$q4Forecast.OperatingMargin)-$q4Rd-$q4Selling-$q4Admin-$q4Sbc-$q4Forecast.DaRmb/$fx
        $directTotal = Sum-Values $direct.Values
        $q4DirectRaw = [ordered]@{}
        foreach ($line in $driverRates.Keys) {
            $q4DirectRaw[$line] = ($q4Revenue[$line]/$fx)*($direct[$line]/$salesBase[$line])
        }
        $q4DirectScale = $q4Direct / (Sum-Values $q4DirectRaw.Values)
        foreach ($line in $driverRates.Keys) {
            $season = $q4Revenue[$line]/($nineMonthsRevenue[$line]+$q4Revenue[$line])
            $direct[$line] += $q4Weight*($q4DirectRaw[$line]*$q4DirectScale-$direct[$line]*$season)
        }
        $rd += $q4Weight*($q4Rd-$rd*$q4Season)
        $selling += $q4Weight*($q4Selling-$selling*$q4Season)
        $admin += $q4Weight*($q4Admin-$admin*$q4Season)
        $sbc += $q4Weight*($q4Sbc-$sbc*$q4Season)
        $fixedDa += $q4Weight*($q4FixedDa-$fixedDa*$q4Season)
        $contentDa += $q4Weight*($q4ContentDa-$contentDa*$q4Season)
        $otherDa += $q4Weight*($q4OtherDa-$otherDa*$q4Season)
        $capex += $q4Weight*($q4Forecast.CapexRmb/$fx-$capex*$q4Season)
        $content += $q4Weight*($q4Forecast.ContentRmb/$fx-$content*$q4Season)
    }

    $cycleOperating = $revenue*(Interpolate $p @(1,2,3,4,20) @(0,.032,.012,0,0))
    $restructure = 0.0
    if (($id -eq 'D' -or $id -eq 'G') -and $p -eq 3) {
        if ($id -eq 'D') { $restructure=1.3 } else { $restructure=1.8 }
    }
    $da = $fixedDa+$contentDa+$otherDa
    $ebit = $revenue-(Sum-Values $direct.Values)-$rd-$selling-$admin-$sbc-$da-$cycleOperating-$restructure

    $limits = $wcTargets[$id]
    $minCash = $revenue*(Interpolate $p @(1,5,10,20) @(.180,.133,.120,.113))
    if ($id -eq 'G' -and $p -ge 3) { $minCash = .098*$revenue }
    $advances = $revenue*(Interpolate $p @(1,3,6,10,20) @(.119,.092,$advanceRate[$id],$advanceRate[$id],$advanceRate[$id]))
    if ($id -eq 'B') { $advances = $revenue*(Interpolate $p @(1,4,10,20) @(.141,.153,.115,$advanceRate[$id])) }
    if ($id -eq 'G' -and $p -ge 3) { $advances = $revenue*$advanceRate[$id] }
    $ar = $revenue*($limits[0]-.005*(1-$progress))
    $inventory = .001*$revenue
    $trade = $revenue*(Interpolate $p @(1,3,10,20) @(.213,.177,$limits[1],$limits[1]))
    $deferral = $revenue*$limits[2]
    $otherLiabs = .139*$revenue
    $workingLevel = $revenue*(Interpolate $p @(1,3,10,20) @(-.269,-.243,$limits[3],$limits[3]))
    if ($id -eq 'G' -and $p -ge 3) { $workingLevel=$revenue*$limits[3] }
    $otherCurrent = $workingLevel-$ar-$inventory+$trade+$deferral+$otherLiabs
    $changeWc = $workingLevel + $minCash + $advances - ($state.CoreWc+$state.MinCash+$state.Advances)

    # Blend expansion capex toward replacement plus a sustainable net investment.
    # The explicit-end marginal return and the TV hurdle derive from the same policy.
    $pace = if ($p -le 1) { 0.08 } else { [Math]::Max(.033,$revenue/$priorRevenue-1) }
    $tax = $finance[$id][2] + $progress*($finance[$id][3]-$finance[$id][2])
    $steadyCapex = $da + $pace/$rateForReturn*$ebit*(1-$tax) - $changeWc - $content
    $steadyCapex = [Math]::Max($fixedDa*.95,$steadyCapex)
    $retireFade = Interpolate $p @(1,5,8,$cases[$id].Years,21) @(0,0,.45,.92,.92)
    $capex = $capex+$retireFade*($steadyCapex-$capex)

    if ($null -ne $peak -and $p -ge $peak.Period) {
        $ebit = $peak.Margin*$revenue
        $capex = $peak.Capex/$peak.Revenue*$revenue
        $daTarget = $peak.Da/$peak.Revenue*$revenue
        $fixedDa *= $daTarget/$da
        $contentDa *= $daTarget/$da
        $otherDa *= $daTarget/$da
        $da = $daTarget
        $workingLevel = $peak.WcBalance/$peak.Revenue*$revenue-$minCash-$advances
        $otherCurrent = $workingLevel-$ar-$inventory+$trade+$deferral+$otherLiabs
        $changeWc = $workingLevel+$minCash+$advances-($state.CoreWc+$state.MinCash+$state.Advances)
    }
    $scaledCapex = (Sum-Values $capexParts.Values)+$leaseCapex+$aiCapex
    $capexScale = $capex/$scaledCapex
    foreach ($line in @($capexParts.Keys)) { $capexParts[$line] *= $capexScale }
    return @{
        Ebit=$ebit; Rd=$rd; Selling=$selling; Admin=$admin; Sbc=$sbc; Direct=$direct
        Da=$da; FixedDa=$fixedDa; ContentDa=$contentDa; OtherDa=$otherDa
        Capex=$capex; LeaseCapex=$leaseCapex*$capexScale; SharedCapex=$aiCapex*$capexScale; CapexParts=$capexParts
        Content=$content; CoreWc=$workingLevel; MinCash=$minCash; Advances=$advances; ChangeWc=$changeWc
        Ar=$ar; Inventory=$inventory; OtherCurrent=$otherCurrent; Trade=$trade; Deferral=$deferral; OtherLiabs=$otherLiabs
        TaxRate=$tax; CycleCost=$cycleOperating; Restructure=$restructure
    }
}

function Get-CaseValue($id, $rate, $loanShare, $opening, $path, $peak = $null) {
    $scenario = $cases[$id]
    $state = $opening.State.Clone()
    $excess = $opening.Excess
    $event = $null
    if ($deals.ContainsKey($id)) {
        $event = $deals[$id]
        $excess -= $event.AssetHaircut+$event.DebtPaydown
    }
    $incrementalReturn = if ($scenario.Moat) { $moatReturn } else { $rate }
    $explicitReturn = if ($scenario.Moat) { $moatReturn } else { $baseRate }
    $rows = @()
    $pv = 0.0
    $priorRevenue = ((Sum-Values $nineMonthsRevenue.Values)+(Sum-Values $q4Revenue.Values))/$fx
    foreach ($year in $path) {
        $p = $year.Period
        $revenue = $year.Total
        $proceeds = 0.0
        $noncashExit = 0.0
        $eventDebtReduction = 0.0
        if ($null -ne $event -and $p -eq $event.Year) {
            $beforeRemoval = Get-OperatingCapital $state
            $state.Fixed *= $event.FixedRetain
            $state.Content *= $event.ContentRetain
            $state.Other *= $event.OtherRetain
            $state.CoreWc *= $event.WorkingRetain
            $state.Advances *= $event.WorkingRetain
            $state.MinCash *= $event.WorkingRetain
            $state.Nci *= $event.NciRetain
            $eventDebtReduction = $event.DebtPaydown
            $state.Debt -= $eventDebtReduction
            $bookAfterRemoval = Get-OperatingCapital $state
            $state.Equity = $bookAfterRemoval-$state.Debt-$state.Nci
            $noncashExit = $beforeRemoval-$bookAfterRemoval
            $proceeds = $event.Proceeds
        }
        $openingDebt = $state.Debt
        $openingEquity = $state.Equity
        $cost = Get-Costs $id $year $state $priorRevenue $opening $peak $explicitReturn
        $financeRates = $finance[$id]
        $debtYield = Interpolate $p @(1,4,10,20) @($financeRates[0],(($financeRates[0]+$financeRates[1])*.5),$financeRates[1],$financeRates[1])
        if ($id -eq 'G' -and $p -ge 3) { $debtYield = Interpolate $p @(3,10,20) @(.051,$financeRates[1],$financeRates[1]) }
        $interest = $openingDebt*$debtYield
        $pretax = $cost.Ebit-$interest
        $taxCredit = if ($p -le $taxCreditYears -and ($id -ne 'G' -or $p -lt 3)) { $taxCreditPerYear } else { 0.0 }
        $taxExpense = [Math]::Max(0.0,$pretax*$cost.TaxRate-$taxCredit)
        $netGroup = $pretax-$taxExpense
        $minorityIncome = [Math]::Max(0.0,$netGroup*$financeRates[4])
        $netCommon = $netGroup-$minorityIncome
        $investment = $cost.Capex-$cost.Da+$cost.ChangeWc+$cost.Content
        $netDebt = [Math]::Max(-$openingDebt,$loanShare*$investment)
        $ownerCf = $netCommon-$investment+$netDebt
        $distribution = $ownerCf+$proceeds
        $pv += $distribution/[Math]::Pow(1+$rate,$p)

        $state.Fixed += $cost.Capex-$cost.FixedDa
        $state.Content += $cost.Content-$cost.ContentDa
        $state.Other -= $cost.OtherDa
        $state.CoreWc = $cost.CoreWc
        $state.MinCash = $cost.MinCash
        $state.Advances = $cost.Advances
        $state.Debt += $netDebt
        $state.Equity = $openingEquity+$netCommon+$proceeds-$distribution
        $capital = Get-OperatingCapital $state
        $wcBalance = $state.CoreWc+$state.MinCash+$state.Advances
        $opAssets = $state.Fixed+$state.Content+$state.Other+$state.MinCash+$state.Advances+$cost.Ar+$cost.Inventory+$cost.OtherCurrent
        $opLiabs = $cost.Trade+$cost.Deferral+$cost.OtherLiabs
        $balanceDifference = $opAssets-$opLiabs-$state.Debt-$state.Nci-$state.Equity
        if ([Math]::Abs($balanceDifference) -gt 1e-8) { throw ('Operating balance sheet failed for {0}, period {1}' -f $id,$p) }
        if ($state.Fixed -lt 0 -or $state.Content -lt 0 -or $state.Advances -lt 0 -or $state.Debt -lt -1e-8) {
            throw ('Impossible asset or debt balance in {0}, period {1}' -f $id,$p)
        }
        $row = [ordered]@{
            ID=$id; Period=$p; End=$valueDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$revenue
            Growth=($revenue/$priorRevenue-1); VAS=($year.Lines.Domestic+$year.Lines.International+$year.Lines.Social)
            Marketing=$year.Lines.Ads; FintechBusiness=($year.Lines.Payments+$year.Lines.Financial+$year.Lines.Cloud+$year.Lines.AI+$year.Lines.Merchant)
            Others=$year.Lines.Other; DirectCashCost=(Sum-Values $cost.Direct.Values)
            ResearchCash=$cost.Rd; Selling=$cost.Selling; Administration=$cost.Admin; SBC=$cost.Sbc
            Opex=($cost.Rd+$cost.Selling+$cost.Admin+$cost.Sbc+$cost.CycleCost+$cost.Restructure)
            CycleCashCosts=$cost.CycleCost; RestructuringCash=$cost.Restructure
            Da=$cost.Da; EBIT=$cost.Ebit; Margin=($cost.Ebit/$revenue)
            OpeningDebt=$openingDebt; DebtRate=$debtYield; Interest=$interest; PreTax=$pretax
            Tax=$taxExpense; TaxCredit=$taxCredit; TaxRate=$cost.TaxRate
            NCIIncome=$minorityIncome; NetCommon=$netCommon; Capex=$cost.Capex; LeaseCapex=$cost.LeaseCapex; SharedCapex=$cost.SharedCapex
            WorkingInvestment=$cost.ChangeWc; OtherInvestment=$cost.Content; NetInvestment=$investment
            NetBorrowing=$netDebt; OwnerCashFlow=$ownerCf; Disposal=$proceeds; Distributed=$distribution
            PvOfDistribution=($distribution/[Math]::Pow(1+$rate,$p)); NoncashExit=$noncashExit; EventDebtPaydown=$eventDebtReduction
            FixedAssets=$state.Fixed; ContentAssets=$state.Content; OtherOperatingNet=$state.Other
            CoreWc=$state.CoreWc; Advances=$state.Advances; MinCash=$state.MinCash; WcBalance=$wcBalance
            AccountsReceivable=$cost.Ar; Inventory=$cost.Inventory; OtherCurrentAssets=$cost.OtherCurrent
            TradePayables=$cost.Trade; DeferredRevenue=$cost.Deferral; OtherOperatingLiabilities=$cost.OtherLiabs
            OperatingAssets=$opAssets; OperatingLiabilities=$opLiabs; InvestedCapital=$capital
            Debt=$state.Debt; MinorityCapital=$state.Nci; CommonCapital=$state.Equity
            BalanceDifference=$balanceDifference
        }
        foreach ($line in $driverRates.Keys) {
            $row['Revenue'+$line] = $year.Lines[$line]
            $row['CashCost'+$line] = $cost.Direct[$line]
            $row['Capex'+$line] = $cost.CapexParts[$line]
            $row['VolumeGrowth'+$line] = $year.Volume[$line]
            $row['YieldGrowth'+$line] = $year.Yield[$line]
        }
        $rows += [pscustomobject]$row
        $priorRevenue = $revenue
    }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue*(1+$terminalGrowth)
    $terminalEbit = $terminalRevenue*$last.Margin
    $terminalNopat = $terminalEbit*(1-$last.TaxRate)
    $terminalInterest = $last.Debt*$last.DebtRate
    $terminalPretax = $terminalEbit-$terminalInterest
    $terminalTax = [Math]::Max(0.0,$terminalPretax*$last.TaxRate)
    $terminalGroupProfit = $terminalPretax-$terminalTax
    $terminalNci = [Math]::Max(0.0,$terminalGroupProfit*$finance[$id][4])
    $terminalCommon = $terminalGroupProfit-$terminalNci
    $terminalInvestment = $terminalGrowth/$incrementalReturn*$terminalNopat
    $terminalDa = $last.Da*(1+$terminalGrowth)
    $terminalWc = $last.WcBalance*$terminalGrowth
    $terminalContent = $last.OtherInvestment*(1+$terminalGrowth)
    $terminalCapex = $terminalInvestment+$terminalDa-$terminalWc-$terminalContent
    $terminalNetDebt = $loanShare*$terminalInvestment
    $terminalCf = $terminalCommon-$terminalInvestment+$terminalNetDebt
    $terminalValue = $terminalCf/($rate-$terminalGrowth)
    $terminalPv = $terminalValue/[Math]::Pow(1+$rate,$scenario.Years)
    $equity = $pv+$terminalPv+$excess
    $terminal = [pscustomobject]@{
        ID=$id; Year=$scenario.Years+1; Revenue=$terminalRevenue; EBIT=$terminalEbit; Nopat=$terminalNopat
        Interest=$terminalInterest; Tax=$terminalTax; NCI=$terminalNci; CommonProfit=$terminalCommon
        Capex=$terminalCapex; Da=$terminalDa; WorkingInvestment=$terminalWc; OtherInvestment=$terminalContent; Investment=$terminalInvestment
        NetBorrowing=$terminalNetDebt; CashFlow=$terminalCf; TV=$terminalValue; PV=$terminalPv
        Rate=$rate; Growth=$terminalGrowth; Return=$incrementalReturn; Reinvestment=($terminalGrowth/$incrementalReturn)
    }
    return [pscustomobject]@{
        ID=$id; Rows=$rows; CashPv=$pv; Terminal=$terminal; Excess=$excess; Unfloored=$equity
        ShareValue=([Math]::Max(0.0,$equity)/$adsBillions)
        Peak=($rows | Sort-Object -Property @{Expression='Margin';Descending=$true}, Period | Select-Object -First 1)
    }
}

function Get-DefaultValue($opening, $rate) {
    $debtClaim = $opening.State.Debt-$latest.Lease/$fx
    $assetRecovery = $liquidation.CashPool+$liquidation.ListedProceeds+$liquidation.UnlistedProceeds+$liquidation.CoreProceeds
    $unfloored = $assetRecovery-$debtClaim-$liquidation.LocalAndPriority-$liquidation.ProcessCost-$liquidation.ExtraClaims
    $pvUnfloored = $unfloored/[Math]::Pow(1+$rate,$liquidation.Period)
    return [pscustomobject]@{
        ID='H'; AssetRecovery=$assetRecovery; DebtClaim=$debtClaim; Unfloored=$unfloored; PvUnfloored=$pvUnfloored
        ShareValue=([Math]::Max(0.0,$pvUnfloored)/$adsBillions)
    }
}

function Export-Model($outputs, $sensitivities, $default, $comparisons, $stats) {
    $allRows = @($outputs | ForEach-Object { $_.Rows })
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $OutputFolder '02-model-annual.csv')
    $outputs.Terminal | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $OutputFolder '02-model-terminal.csv')
    $sensitivities | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $OutputFolder '02-model-values.csv')
    $comparisons | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $OutputFolder '02-model-size-check.csv')
    $default | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $OutputFolder '02-model-default.csv')
    $stats | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $OutputFolder '02-model-opening.csv')
    $allRows | Select-Object ID,Period,End,VAS,Marketing,FintechBusiness,Others,Revenue,DirectCashCost,Opex,SBC,Da,EBIT,Interest,Tax,NCIIncome,NetCommon,Capex,WorkingInvestment,OtherInvestment,NetBorrowing,OwnerCashFlow,Disposal,OperatingAssets,OperatingLiabilities,Debt,MinorityCapital,CommonCapital,BalanceDifference |
        Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $OutputFolder '02-model-statements.csv')
    $markdown = @()
    foreach ($output in $outputs) {
        $markdown += ('### {0} - {1}, USD {2:F2} per ADS' -f $output.ID,$cases[$output.ID].Name,$output.ShareValue)
        $markdown += ''
        $markdown += '| P | VAS | Ads | FBS | Other | Sales | EBIT | NI common | Capex | D&A | dWC | Other reinv. | Net debt raised | Owner CF | Proceeds | Op. assets | Op. liabilities | Debt | NCI capital | Common capital |'
        $markdown += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $output.Rows) {
            $markdown += ('| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} | {12:F1} | {13:F1} | {14:F1} | {15:F1} | {16:F1} | {17:F1} | {18:F1} | {19:F1} |' -f
                $row.Period,$row.VAS,$row.Marketing,$row.FintechBusiness,$row.Others,$row.Revenue,$row.EBIT,$row.NetCommon,$row.Capex,$row.Da,$row.WorkingInvestment,$row.OtherInvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.Disposal,$row.OperatingAssets,$row.OperatingLiabilities,$row.Debt,$row.MinorityCapital,$row.CommonCapital)
        }
        $markdown += ''
        $markdown += ('PV of annual flows {0:F2}, PV of terminal {1:F2}, excess {2:F2}, unfloored equity {3:F2}.' -f $output.CashPv,$output.Terminal.PV,$output.Excess,$output.Unfloored)
        $markdown += ''
    }
    $markdown | Set-Content -Encoding UTF8 (Join-Path $OutputFolder '02-model-schedules.md')
}

$opening = Get-OpeningCapital
$historicalTax = 0.185
$fy24Ic = $fy24.Equity+$fy24.LoansAndNotes+$fy24.Lease-$fy24.CashAndTermOnly-$fy24.Portfolio+.18*$fy24.Revenue
$fy25Ic = $fy25.Equity+$fy25.LoansAndNotes+$fy25.Lease-$fy25.CashAndTermOnly-$fy25.Portfolio+.18*$fy25.Revenue
$metaCapital = (($metaBook.Equity24+$metaBook.Debt24-$metaBook.Cash24-$metaBook.Private24)+($metaBook.Equity25+$metaBook.Debt25-$metaBook.Cash25-$metaBook.Private25))/2
$stats = [pscustomobject]@{
    Rate=$baseRate; Treasury=[double]$treasury; Premium=[double]$erp; Growth=$terminalGrowth
    ADS=$adsBillions; L=$opening.L; SepInvestedCapital=$opening.SepBookCapital; SepDebt=$opening.Sep.Debt
    OpeningDebt=$opening.State.Debt; OpeningIc=(Get-OperatingCapital $opening.State); StrategicBook=$opening.StrategicBook
    ValueDateCash=$opening.ValueDateCash; ValueDateExcessCash=$opening.ExcessCash
    Listed=$opening.Listed; Unlisted=$opening.Unlisted; OtherTreasury=$opening.OtherTreasury; SeparateClaims=$opening.SeparateClaims; Excess=$opening.Excess; StubFcf=$opening.StubFcf
    Fy24Capital=$fy24Ic/$fx; Fy25Capital=$fy25Ic/$fx
    Fy24EndRoic=($fy24.Ebit*(1-$historicalTax)/$fy24Ic)
    Fy25Roic=($fy25.Ebit*(1-$historicalTax)/(($fy24Ic+$fy25Ic)/2))
    TtmEndRoic=($reportedTtm.Ebit*(1-$historicalTax)/($opening.SepBookCapital*$fx))
    MetaBenchRoic=($metaBook.Ebit25*(1-.21)/$metaCapital)
}
[decimal]$totalProbability = 0
$outputs = @()
$comparisons = @()
$values = @()
$default = Get-DefaultValue $opening $baseRate
foreach ($id in $cases.Keys) {
    $scenario = $cases[$id]
    $totalProbability += [decimal]$scenario.P
    if ($id -eq 'H') {
        $values += [pscustomobject]@{ID=$id;Name=$scenario.Name;Probability=$scenario.P;Base=$default.ShareValue
            MinusBp=(Get-DefaultValue $opening ($baseRate-.01)).ShareValue
            PlusBp=(Get-DefaultValue $opening ($baseRate+.01)).ShareValue
            NoBorrow=$default.ShareValue; PeakRatios=$default.ShareValue; PeakPeriod=$null
            DollarsPvAnnual=0;DollarsPvTerminal=0;ExcessAssets=0;UnflooredEquity=$default.PvUnfloored}
        continue
    }
    $path = @(Build-Revenues $id $scenario)
    $result = Get-CaseValue $id $baseRate $opening.L $opening $path
    $lower = Get-CaseValue $id ($baseRate-.01) $opening.L $opening $path
    $higher = Get-CaseValue $id ($baseRate+.01) $opening.L $opening $path
    $noBorrow = Get-CaseValue $id $baseRate 0 $opening $path
    $holdPeak = Get-CaseValue $id $baseRate $opening.L $opening $path $result.Peak
    $outputs += $result
    $values += [pscustomobject]@{ID=$id;Name=$scenario.Name;Probability=$scenario.P;Base=$result.ShareValue
        MinusBp=$lower.ShareValue;PlusBp=$higher.ShareValue;NoBorrow=$noBorrow.ShareValue;PeakRatios=$holdPeak.ShareValue
        PeakPeriod=$result.Peak.Period;DollarsPvAnnual=$result.CashPv;DollarsPvTerminal=$result.Terminal.PV
        ExcessAssets=$result.Excess;UnflooredEquity=$result.Unfloored}
    $p5 = $result.Rows[4].Revenue
    $p10 = $result.Rows[9].Revenue
    $gap5 = $p5/$scenario.Size5-1
    $gap10 = $p10/$scenario.Size10-1
    $comparisons += [pscustomobject]@{ID=$id;Period5=$p5;Research5=$scenario.Size5;Gap5=$gap5
        Period10=$p10;Research10=$scenario.Size10;Gap10=$gap10;LastGrowth=$result.Rows[-1].Growth
        LastMargin=$result.Rows[-1].Margin;LastCapexRatio=$result.Rows[-1].Capex/$result.Rows[-1].Revenue
        LastRdRatio=$result.Rows[-1].ResearchCash/$result.Rows[-1].Revenue
        TroughMargin=$result.Rows[1].Margin;InitialMargin=$result.Rows[0].Margin;ExitMargin=$result.Rows[-1].Margin}
    if ([Math]::Abs($gap5) -gt .25 -or [Math]::Abs($gap10) -gt .25) {
        Write-Warning ('Research size check exceeded 25% for {0}: P5 {1:P1}, P10 {2:P1}.' -f $id,$gap5,$gap10)
    }
    if ([Math]::Abs($result.Rows[-1].Growth-$terminalGrowth) -gt .021) {
        Write-Warning ('Ending growth outside convergence for {0}: {1:P1}.' -f $id,$result.Rows[-1].Growth)
    }
}
if ($totalProbability -ne 1) { throw 'Scenario probabilities must sum to 1.00.' }
Export-Model $outputs $values $default $comparisons $stats
$stats | Format-List
$values | Format-Table -AutoSize
$comparisons | Format-Table ID,Period5,Period10,Gap5,Gap10,LastGrowth,LastMargin,LastCapexRatio -AutoSize
$outputs.Terminal | Format-Table ID,Year,Revenue,CommonProfit,Investment,CashFlow,PV,Return -AutoSize
$default | Format-List
