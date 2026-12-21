param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$q4Start = [datetime]'2026-09-30'
$q4End = [datetime]'2026-12-31'
$q4Elapsed = ($ValuationDate-$q4Start).Days/($q4End-$q4Start).Days
$q4Remaining = 1-$q4Elapsed
$nextFiscalFraction = 1-($q4End-$ValuationDate).Days/365
$q4Capex = $Observed.Fiscal26CapexMidpoint-$Observed.CapexNineMonths
$marketableCash = $Observed.SeptemberCashDebtSecurities + $q4Elapsed*($Bridge.QuarterOCF-$q4Capex) + $Observed.NovemberParentProceeds + $Observed.WaymoOctoberDebt - $Bridge.CommonDividend - $Bridge.PreferredDividend - $Bridge.AnthropicCashInvestment
$anthropic = $Bridge.AnthropicShares*$Bridge.AnthropicPublicReference*(1-$Bridge.AnthropicDiscount)
$spaceX = $Bridge.SpaceXShares*$Bridge.SpaceXReference*(1-$Bridge.SpaceXDiscount)
$otherPrivate = $Bridge.OtherPrivate*(1-$Bridge.OtherPrivateDiscount)
$taxableGain = @(
    ($anthropic-$Bridge.AnthropicTaxBasis)
    ($spaceX-$Bridge.SpaceXTaxBasis)
    ($Bridge.OtherPublic-$Bridge.OtherPublicTaxBasis)
    ($otherPrivate-$Bridge.OtherPrivateTaxBasis)
) | ForEach-Object { [math]::Max($_,0) } | Measure-Object -Sum
$portfolioTax = $Bridge.RealizationTax*$taxableGain.Sum
$excess = $marketableCash-$Bridge.MinimumCash-$Bridge.RestrictedCashReserve+$anthropic+$spaceX+$Bridge.OtherPublic+$otherPrivate-$portfolioTax+$Bridge.GFiberProceeds-$Bridge.ExistingLitigation-$Bridge.NewFtc-$Bridge.LegacyTaxClaims-$Bridge.EquityFundingCommitmentsReserved

$sepReceivables = $Observed.SeptemberReceivables
$sepOtherOperating = $Observed.SeptemberInventory+$Observed.OtherOperatingCurrent+$Observed.OtherOperatingNoncurrent
$sepTradeOperating = $Observed.SeptemberAP+$Observed.SeptemberCompensation+$Observed.SeptemberRevenueShare+$Observed.SeptemberOtherOperatingAccrual+$Observed.SeptemberDeferredRevenue+$Observed.SeptemberCapitalAccrual
$sepWorking = $Bridge.MinimumCash+$sepReceivables+$sepOtherOperating-$sepTradeOperating
$sepLeaseNet = $Observed.SeptemberRou-$Observed.SeptemberOperatingLease
$sepIc = $Observed.SeptemberPPe+$Observed.SeptemberGoodwill+$Observed.SeptemberIntangibles+$sepWorking+$sepLeaseNet
$sepDebt = $Observed.SeptemberDebtCarrying+$Observed.FinanceLeases
$leverage = $sepDebt/$sepIc
$openingDebt = $sepDebt+$Observed.NovemberParentProceeds+$Observed.WaymoOctoberDebt
$minority = .12
$minorDebt = $minority*$Observed.WaymoOctoberDebt
$fleetCost = .065

function Get-Interpolated ($first, $last, $portion) {
    $first+($last-$first)*[math]::Max(0.0,[math]::Min(1.0,$portion))
}

function Move-Capital ($previous, $capex, $fraction, $fastShare, $resetRate) {
    $retirement = $resetRate*$previous.Fast
    $commissioned = $CapitalEngine.CompletionOfOpeningCip*$fraction*$previous.Cip + $CapitalEngine.ImmediatePlacement*$capex
    $fastAddition = $fastShare*$commissioned
    $slowAddition = (1-$fastShare)*$commissioned
    $fastDep = ($previous.Fast-$retirement)*$fraction/$CapitalEngine.FastRemainingLife + $fastAddition*$fraction/2/$CapitalEngine.FastNewLife
    $slowDep = $previous.Slow*$fraction/$CapitalEngine.SlowRemainingLife + $slowAddition*$fraction/2/$CapitalEngine.SlowNewLife
    $next = @{ Fast=$previous.Fast-$retirement+$fastAddition-$fastDep; Slow=$previous.Slow+$slowAddition-$slowDep; Cip=$previous.Cip+$capex-$commissioned }
    [pscustomobject]@{ Next=$next; Dep=$fastDep+$slowDep; Retirement=$retirement }
}

function Get-Revenues ($id, $case) {
    $trend = @{}
    foreach ($line in $RevenueLines) { $trend[$line]=$q4Remaining*$Observed.Q4FY26[$line]+$nextFiscalFraction*$case["P1$line"] }
    $lastAdTrend = $trend.Search+$trend.Video+$trend.Network
    for ($year=1; $year -le $case.Years; $year++) {
        if ($year -gt 1) {
            foreach ($line in $RevenueLines) {
                $rate = $BaseDrivers[$line]
                if ($DriverOverrides.ContainsKey($id) -and $DriverOverrides[$id].ContainsKey($line)) { $rate=$DriverOverrides[$id][$line] }
                if ($year -le 5) { $v=$rate[0]; $p=$rate[1] }
                else {
                    $fade = if ($case.Years -eq 20) {
                        $fadeYears = if ($line -in 'Core','AI','Workspace','Systems') { 7 } else { 10 }
                        [math]::Max(0.0,($year-10)/$fadeYears)
                    } else { [math]::Max(0.0,($year-7)/3) }
                    $v=Get-Interpolated $rate[2] $TerminalDrivers[$line][0] $fade
                    $p=Get-Interpolated $rate[3] $TerminalDrivers[$line][1] $fade
                }
                $trend[$line] *= (1+$v)*(1+$p)
            }
            if ($id -eq 'B05' -and $year -le 3) {
                $trend.AI *= $(if ($year -eq 2) { .89 } else { .83 })
                $trend.Systems *= $(if ($year -eq 2) { .74 } else { .64 })
                $trend.Core *= .975
            }
        }
        $adTrend = $trend.Search+$trend.Video+$trend.Network
        $adShock = 1.0
        if ($year -eq 3) { $adShock=.78*.97+.22*.92*$lastAdTrend/$adTrend }
        if ($year -eq 4) { $adShock=.982 }
        $lastAdTrend=$adTrend
        $served = @{}
        foreach ($line in $RevenueLines) { $served[$line]=$trend[$line] }
        foreach ($line in 'Search','Video','Network') { $served[$line]*=$adShock }
        if ($year -eq 3) { $served.Consumer*=.983; $served.Core*=.970; $served.AI*=.975; $served.Systems*=.954 }
        $fleetPath = if ($case.GrowthBets) { $GrowthFleet } else { $NormalFleet }
        $vehicles = if ($year -le 10) { $fleetPath[$year-1] } else { $fleetPath[9]*[math]::Pow(1.04,$year-10) }
        $ridesPerDay = Get-Interpolated 12 15 (($year-1)/5)
        $fare = Get-Interpolated 10.50 9.00 (($year-1)/8)
        $waymo = $vehicles*$ridesPerDay*365*$fare/1000
        $bets = $waymo+(0.58*[math]::Pow(1.03,$year-1))
        if ($year -eq 1) { $bets=$bets*$nextFiscalFraction+$Observed.Q4FY26.Bets*$q4Remaining }
        $services=$served.Search+$served.Video+$served.Network+$served.Consumer
        $cloud=$served.Core+$served.AI+$served.Workspace+$served.Systems
        [pscustomobject]@{ Year=$year; Lines=$served; Services=$services; Cloud=$cloud; Bets=$bets; Revenue=$services+$cloud+$bets; Fleet=$vehicles; RidesPerDay=$ridesPerDay; Fare=$fare; AdShock=$adShock; Waymo=$waymo }
    }
}

function Get-CashOperatingCosts ($id, $row, $case, $phase, $sbcRatio) {
    $line=$row.Lines
    $tac = $line.Search*(Get-Interpolated .167 $case.EndTac $phase)+$line.Network*(Get-Interpolated .710 .692 $phase)
    $videoShare=$line.Video*.488
    $consumerCogs=$line.Consumer*.320
    $serving=$row.Services*(Get-Interpolated .061 $case.ServeEnd $phase)
    $servicesSbc=$row.Services*$sbcRatio*.91
    $rds=$row.Services*(Get-Interpolated .096 $case.ResearchEnd $phase)
    $servicesOpex=$row.Services*(Get-Interpolated .099 $case.MarketingEnd $phase)
    $recurring=$row.Cloud-$line.Systems
    $cloudRun=$recurring*(Get-Interpolated .307 $case.CloudRunEnd $phase)
    $cloudOpex=$recurring*(Get-Interpolated .224 $case.CloudOpexEnd $phase)
    $systemsCost=$line.Systems*$(if ($id -eq 'B02') { .756 } elseif ($id -eq 'B05') { .880 } else { .814 })
    $cloudSbc=$row.Cloud*$sbcRatio*1.07
    $waymoUnitCostRatio = if ($case.GrowthBets) { Get-Interpolated 1.05 .58 $phase } else { Get-Interpolated 1.05 .64 $phase }
    $waymoCashCost=$row.Waymo*$waymoUnitCostRatio + $row.Bets*.09 + (Get-Interpolated 4.8 3.1 $phase)
    $betsSbc=$row.Bets*$sbcRatio*.86
    $sharedSbc=$row.Revenue*$sbcRatio*.125
    $sharedBeforeSbc=$row.Revenue*(Get-Interpolated .046 $case.SharedEnd $phase)
    $idle = if ($row.Year -eq 3) { .008*$row.Revenue } else { 0 }
    $cycleAllowance = .0045*$row.Revenue*(Get-Interpolated 0 1 (($row.Year-6)/3))
    $resetCash = if ($id -eq 'B05' -and $row.Year -eq 3) { 8.0 } elseif ($id -eq 'B05' -and $row.Year -eq 4) { 3.0 } else { 0 }
    $additionalCompliance = if ($id -eq 'B04') { $row.Services*.009*$phase } else { 0 }
    @{
        Services=$tac+$videoShare+$consumerCogs+$serving+$servicesSbc+$rds+$servicesOpex+($idle+$cycleAllowance)*.68+$additionalCompliance
        Cloud=$cloudRun+$cloudOpex+$systemsCost+$cloudSbc+($idle+$cycleAllowance)*.32+$resetCash
        Bets=$waymoCashCost+$betsSbc
        Shared=$sharedBeforeSbc+$sharedSbc
        SBC=$servicesSbc+$cloudSbc+$betsSbc+$sharedSbc
        RnD=$rds+.43*$cloudOpex+.81*$sharedBeforeSbc+2.65+.38*($servicesSbc+$cloudSbc+$betsSbc+$sharedSbc)
        TAC=$tac; VideoShare=$videoShare; ServicesServing=$serving; CloudOperations=$cloudRun; SystemsCost=$systemsCost
    }
}

function Get-Forecast ($id, $case, [double]$rate, [string]$mode, $peak) {
    $revenues = @(Get-Revenues $id $case)
    $pools = @{}
    $openingPpe = 0.0
    foreach ($segment in $SegmentNames) {
        $split=$SeptemberCapitalShares[$segment]
        $openingInService=($Observed.SeptemberPPe-$SeptemberCipTotal)*$split
        $p0=@{ Fast=$openingInService*$FastCapitalShare[$segment]; Slow=$openingInService*(1-$FastCapitalShare[$segment]); Cip=$SeptemberCipTotal*$split }
        $pre = Move-Capital $p0 ($split*$q4Elapsed*($q4Capex+3)) ($q4Elapsed/4) $FastCapitalShare[$segment] 0
        $pools[$segment]=$pre.Next
        $openingPpe+=$pre.Next.Fast+$pre.Next.Slow+$pre.Next.Cip
    }
    # Note: preperiod spans 80 days, or the elapsed fraction of one fiscal quarter.
    $intangible=$Observed.SeptemberIntangibles-.33
    $leaseLiab=$Observed.SeptemberOperatingLease+2.6
    $leaseNet=$sepLeaseNet
    $working=$sepWorking+1.8
    $prevOperatingCapital=$openingPpe+$Observed.SeptemberGoodwill+$intangible+$working+$leaseNet
    $totalDebt=$openingDebt
    $ownerDebt=$totalDebt-$minorDebt
    $fundingEquity=$prevOperatingCapital-$totalDebt
    $taxDeferred=0.0
    $previousRevenue=$null
    $previousFleet=0.007
    $previousPeakWorking=$null
    $rows = foreach ($row in $revenues) {
        $year=$row.Year
        $timing = if ($year -le 4) { @(2.5,2.0,1.4,.6)[$year-1] } elseif ($year -le 8) { -1.625 } else { 0 }
        $taxDeferred+=$timing
        $phase=[math]::Min(1.0,($year-1)/([math]::Min(12,$case.Years)-1))
        $costs = Get-CashOperatingCosts $id $row $case $phase (Get-Interpolated .062 $case.SBCEnd $phase)
        $capex=@{}
        if ($year -eq 1) {
            $gross = $q4Remaining*($q4Capex+3)+$nextFiscalFraction*$case.PeakCapex
            $capex.Services=.35*$gross; $capex.Bets=3.1; $capex.Shared=.047*$gross
            $capex.Cloud=$gross-$capex.Services-$capex.Bets-$capex.Shared
        } else {
            $capex.Services=$row.Services*(Get-Interpolated .209 $case.EndServiceCapex $phase)
            $capex.Cloud=$row.Cloud*(Get-Interpolated .795 $case.EndCloudCapex $phase)
            if ($id -eq 'B02') { $capex.Cloud *= (Get-Interpolated .95 1.0 $phase) }
            if ($case.Reset -and $year -le 4) { $capex.Cloud *= $(if ($year -eq 2) { .79 } else { .64 }) }
            if ($id -in 'B03','B04' -and $year -le 5) { $capex.Services *= .93 }
            $companyFleetShare = if ($case.GrowthBets) { Get-Interpolated .82 .47 $phase } else { Get-Interpolated .86 .68 $phase }
            $capex.Bets=([math]::Max(0.0,$row.Fleet-$previousFleet)+$row.Fleet/6)*$fleetCost*1000*$companyFleetShare+1.15+$row.Bets*.021
            $capex.Shared=$row.Revenue*(Get-Interpolated .024 .010 $phase)
        }
        $previousFleet=$row.Fleet
        $otherIp=$row.Revenue*(Get-Interpolated .0018 .0013 $phase)
        $amort = [math]::Min($intangible,$intangible/5+.5*$otherIp/6)
        $intangible += $otherIp-$amort
        $ar=$row.Services*.126+$row.Cloud*.185+$row.Bets*.062
        $inv=$row.Lines.Systems*(Get-Interpolated .46 .26 $phase)+$row.Lines.Consumer*.055
        $prepaid=$row.Revenue*(Get-Interpolated .063 .046 $phase)
        $cashReserve=[math]::Max($Bridge.MinimumCash,.056*$row.Revenue)
        $ap=$row.Revenue*.048
        $comp=$row.Revenue*.036
        $partner=$row.Services*.030
        $otherAccrual=$row.Revenue*.044
        $deferred=$row.Services*.018+$row.Cloud*.078
        $workingBeforeCapexAccrual=$cashReserve+$ar+$inv+$prepaid-$ap-$comp-$partner-$otherAccrual-$deferred
        $leaseLiab=$row.Revenue*(Get-Interpolated .057 .055 $phase)
        $newLeaseNet=-.012*$leaseLiab

        # In the last three periods bring gross investment toward the maintenance and growth
        # requirements of a mature firm. This uses the base return even in discount sensitivities.
        if ($year -ge $case.Years-2) {
            $estimatedCapex=($capex.Values | Measure-Object -Sum).Sum
            $estimatedDa=$amort
            foreach ($segment in $SegmentNames) {
                $estimatedDa+=(Move-Capital $pools[$segment] $capex[$segment] 1 $FastCapitalShare[$segment] 0).Dep
            }
            $estimatedOperating=$row.Revenue-$costs.Services-$costs.Cloud-$costs.Bets-$costs.Shared-$estimatedDa
            $estimatedInvestment=$estimatedCapex-$estimatedDa+$workingBeforeCapexAccrual-.105*$estimatedCapex-$working+$otherIp+$newLeaseNet-$leaseNet-$timing
            $targetReturn=if ($id -in 'B03','B04') { $DiscountRate } else { $case.ROIC }
            $requiredInvestment=$Growth/$targetReturn*$estimatedOperating*(1-$case.Tax)
            $ramp=.30*($year-($case.Years-3))
            $capexCorrection=$ramp*($requiredInvestment-$estimatedInvestment)/.85
            $capex.Services += .40*$capexCorrection
            $capex.Cloud += .60*$capexCorrection
        }
        $segmentDa=@{}
        foreach ($segment in $SegmentNames) {
            $sw = Move-Capital $pools[$segment] $capex[$segment] 1 $FastCapitalShare[$segment] 0
            $pools[$segment]=$sw.Next
            $segmentDa[$segment]=$sw.Dep
        }
        $segmentDa.Cloud+=$amort
        $bookCapex=($capex.Values | Measure-Object -Sum).Sum
        $bookDa=($segmentDa.Values | Measure-Object -Sum).Sum
        $ownedService = $row.Services-$costs.Services-$segmentDa.Services
        $ownedCloud = $row.Cloud-$costs.Cloud-$segmentDa.Cloud
        $ownedBets = $row.Bets-$costs.Bets-$segmentDa.Bets
        $ownedShared = -$costs.Shared-$segmentDa.Shared
        $ebit=$ownedService+$ownedCloud+$ownedBets+$ownedShared
        $capitalAccrual=$bookCapex*.105
        $newWorking=$workingBeforeCapexAccrual-$capitalAccrual
        $wcChange=$newWorking-$working
        $otherReinvestment=$otherIp+$newLeaseNet-$leaseNet-$timing
        $working=$newWorking; $leaseNet=$newLeaseNet
        $reportedPpe=0.0; $reportedCip=0.0
        foreach ($segment in $SegmentNames) { $reportedPpe+=$pools[$segment].Fast+$pools[$segment].Slow+$pools[$segment].Cip; $reportedCip+=$pools[$segment].Cip }
        $operatingAssets=$reportedPpe+$Observed.SeptemberGoodwill+$intangible+$cashReserve+$ar+$inv+$prepaid+$leaseLiab+$leaseNet
        $operatingLiabilities=$ap+$comp+$partner+$otherAccrual+$deferred+$capitalAccrual+$leaseLiab+$taxDeferred
        $ic=$operatingAssets-$operatingLiabilities
        $investment=$bookCapex-$bookDa+$wcChange+$otherReinvestment
        if ([math]::Abs($ic-$prevOperatingCapital-$investment) -gt 1e-6) { throw "$id P$year net investment does not reconcile" }
        $prevOperatingCapital=$ic
        $minorInvestment=$minority*($capex.Bets-$segmentDa.Bets+0.02*$row.Waymo)
        $ownerCapex=$bookCapex-$minority*$capex.Bets
        $ownerDa=$bookDa-$minority*$segmentDa.Bets
        $ownerOther=$otherReinvestment-$minority*.02*$row.Waymo
        $ownerWc=$wcChange
        $ownerEbit=$ebit-$minority*$ownedBets
        if ($mode -eq 'Peak' -and $year -ge $peak.Year) {
            $ownerEbit=$row.Revenue*$peak.OwnerEbit/$peak.Revenue
            $ownerCapex=$row.Revenue*$peak.Capex/$peak.Revenue
            $ownerDa=$row.Revenue*$peak.DA/$peak.Revenue
            if ($null -eq $previousPeakWorking) { $previousPeakWorking=$newWorking-$wcChange }
            $heldWorking=$row.Revenue*$peak.WorkingBalance/$peak.Revenue
            $ownerWc=$heldWorking-$previousPeakWorking
            $previousPeakWorking=$heldWorking
        }
        $ownerInvest=$ownerCapex-$ownerDa+$ownerWc+$ownerOther
        $effectiveTax=Get-Interpolated .190 $case.Tax $phase
        $credit = if ($year -le 3) { .35 } else { 0 }
        $ownerInterest=$ownerDebt*$case.Rate
        $interestTotal=$totalDebt*$case.Rate
        $pref=if ($year -le 2) { $AssumedPreferredPrincipal*$PreferredCoupon } elseif ($year -eq 3) { $AssumedPreferredPrincipal*$PreferredCoupon*147/365 } else { 0.0 }
        $ownerTax=[math]::Max(0.0,($ownerEbit-$ownerInterest)*$effectiveTax-$credit)
        $ownerNi=$ownerEbit-$ownerInterest-$ownerTax-$pref
        $borrow = if ($mode -eq 'NoBorrow') { 0.0 } else { $leverage*$ownerInvest }
        $ofcf=$ownerNi-$ownerInvest+$borrow
        $ownerDebt+=$borrow
        $debtRaise=$borrow+$(if ($mode -eq 'NoBorrow') { 0 } else { $leverage*$minorInvestment })
        if ($mode -eq 'Peak') { $debtRaise=$leverage*$investment }
        $totalDebt+=$debtRaise
        $consolidatedNi=$ebit-$interestTotal-[math]::Max(0.0,($ebit-$interestTotal)*$effectiveTax-$credit)-$pref
        $totalCashDistribution=$consolidatedNi-$investment+$debtRaise
        $fundingEquity+=$consolidatedNi-$totalCashDistribution
        $balanceError=$operatingAssets-$operatingLiabilities-$totalDebt-$fundingEquity
        if ([math]::Abs($balanceError) -gt 1e-6) { throw "$id P$year balance sheet does not balance" }
        $growthYoy = if ($null -ne $previousRevenue) { $row.Revenue/$previousRevenue-1 } else { $null }
        $previousRevenue=$row.Revenue
        [pscustomobject]@{
            ID=$id; Year=$year; End=$ValuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$row.Revenue; Growth=$growthYoy
            Services=$row.Services; Cloud=$row.Cloud; Bets=$row.Bets; Search=$row.Lines.Search; Video=$row.Lines.Video; Network=$row.Lines.Network; Consumer=$row.Lines.Consumer
            Core=$row.Lines.Core; AI=$row.Lines.AI; Workspace=$row.Lines.Workspace; Systems=$row.Lines.Systems; Fleet=$row.Fleet; Waymo=$row.Waymo
            ServicesEbit=$ownedService; CloudEbit=$ownedCloud; BetsEbit=$ownedBets; SharedEbit=$ownedShared; EBIT=$ebit; OM=$ebit/$row.Revenue; OwnerEbit=$ownerEbit
            RnD=$costs.RnD; SBC=$costs.SBC; TAC=$costs.TAC; Content=$costs.VideoShare; Serving=$costs.ServicesServing; CloudRun=$costs.CloudOperations; HardwareCost=$costs.SystemsCost
            Interest=$ownerInterest; Tax=$ownerTax; CashTax=$ownerTax-$timing; Preferred=$pref; NI=$ownerNi; Capex=$ownerCapex; DA=$ownerDa; WC=$ownerWc; Other=$ownerOther
            Investment=$ownerInvest; Borrow=$borrow; OC=$ofcf; PV=$ofcf/[math]::Pow(1+$rate,$year)
            CashReserve=$cashReserve; AR=$ar; Inventory=$inv; OtherOpAssets=$prepaid; PPE=$reportedPpe; CIP=$reportedCip; Intangible=$intangible
            ROU=$leaseLiab+$leaseNet; LeaseLiab=$leaseLiab; OpAssets=$operatingAssets; OpLiab=$operatingLiabilities; IC=$ic; WorkingBalance=$newWorking
            EndDebt=$totalDebt; OwnerDebt=$ownerDebt; FundingEquity=$fundingEquity; Balance=$balanceError; GrossCapex=$bookCapex; GrossDA=$bookDa
            CapitalBySegment=$capex; DepreciationBySegment=$segmentDa
        }
    }
    $last=$rows[-1]
    $terminalReturn = if ($id -in 'B03','B04') { $rate } else { [math]::Max($case.ROIC,$rate) }
    $terminalRevenue=$last.Revenue*(1+$Growth)
    $terminalOperating=$last.OwnerEbit*(1+$Growth)
    $terminalNopat=$terminalOperating*(1-$case.Tax)
    $termInterest=$last.OwnerDebt*$case.Rate
    $termNetIncome=($terminalOperating-$termInterest)*(1-$case.Tax)
    $termInvestment=$Growth/$terminalReturn*$terminalNopat
    $termBorrow=if ($mode -eq 'NoBorrow') { 0.0 } else { $leverage*$termInvestment }
    $termOc=$termNetIncome-$termInvestment+$termBorrow
    $terminalValue=$termOc/($rate-$Growth)
    $terminalPv=$terminalValue/[math]::Pow(1+$rate,$case.Years)
    $stagePv=($rows.PV | Measure-Object -Sum).Sum
    $value=($stagePv+$terminalPv+$excess)/$Shares
    [pscustomobject]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Rows=$rows; Last=$last; DiscountRate=$rate; Return=$terminalReturn
        TerminalRevenue=$terminalRevenue; TerminalNopat=$terminalNopat; TerminalNI=$termNetIncome; TerminalInvestment=$termInvestment
        TerminalBorrow=$termBorrow; TerminalInterest=$termInterest; TerminalOC=$termOc; TerminalPV=$terminalPv; StagePV=$stagePv; Equity=$value*$Shares; PerShare=$value
        P5=$rows[4].Revenue; P10=$rows[9].Revenue; P5Gap=$rows[4].Revenue/$case.Target5-1; P10Gap=$rows[9].Revenue/$case.Target10-1
    }
}

$baseModels=@()
$sensitivities=@()
foreach ($id in $Scenarios.Keys) {
    $case=$Scenarios[$id]
    $base=Get-Forecast $id $case $DiscountRate 'Base' $null
    $baseModels+=$base
    $peak = $base.Rows | Sort-Object @{Expression='OM';Descending=$true}, @{Expression='Year';Descending=$false} | Select-Object -First 1
    $minus=Get-Forecast $id $case ($DiscountRate-.01) 'Base' $null
    $plus=Get-Forecast $id $case ($DiscountRate+.01) 'Base' $null
    $noBorrow=Get-Forecast $id $case $DiscountRate 'NoBorrow' $null
    $atPeak=Get-Forecast $id $case $DiscountRate 'Peak' $peak
    $sensitivities += [pscustomobject]@{ ID=$id; Minus100=$minus.PerShare; Plus100=$plus.PerShare; NoBorrow=$noBorrow.PerShare; Peak=$atPeak.PerShare; PeakPeriod=$peak.Year }
}
$proceeds=$Default.RetainedLiquid+$Default.PublicInvestments+$Default.OtherInvestments+$Default.SearchAndVideoProceeds+$Default.CloudAndHardwareProceeds+$Default.OtherProceeds
$claims=$Default.SeniorDebtAndDraws+$Default.LeaseAndSupplyClaims+$Default.Backstops+$Default.TaxLegalAdmin+$Default.SubsidiaryAndMinorityClaims+$Default.Preferred
$recovery=$proceeds-$claims
$defUnfloored=$recovery/[math]::Pow(1+$DiscountRate,$Default.Years)/$Shares
$defValue=[math]::Max(0.0,$defUnfloored)
$probability=[decimal]$Default.Probability
$fairValue=([double]$Default.Probability)*$defValue
foreach ($base in $baseModels) { $probability+=[decimal]$base.Probability; $fairValue+=([double]$base.Probability)*$base.PerShare }
if ($probability -ne 1) { throw "Probabilities total $probability" }

$constants=[pscustomobject]@{
    R=$DiscountRate; Treasury=$Treasury; ERP=$Premium; Growth=$Growth; Shares=$Shares; Excess=$excess; L=$leverage; SepInvestedCapital=$sepIc; SepFinancingDebt=$sepDebt; OpeningDebt=$openingDebt
    OpeningCashAndDebtSecurities=$marketableCash; RestrictedCashReserve=$Bridge.RestrictedCashReserve; AnthropicValueBeforeTax=$anthropic; SpaceXValueBeforeTax=$spaceX; PortfolioTax=$portfolioTax
    DefaultProceeds=$proceeds; DefaultClaims=$claims; DefaultResidual=$recovery; DefaultUnflooredPerShare=$defUnfloored; DefaultPerShare=$defValue; WeightedPerShare=$fairValue
}
$constants | Format-List
$baseModels | Select-Object ID,PerShare,StagePV,TerminalPV,TerminalOC,TerminalInvestment,Return,P5,P5Gap,P10,P10Gap,@{Name='LastMargin';Expression={$_.Last.OM}},@{Name='LastGrowth';Expression={$_.Last.Growth}},@{Name='LastCapex';Expression={$_.Last.Capex}},@{Name='LastDA';Expression={$_.Last.DA}},@{Name='LastInvest';Expression={$_.Last.Investment}} | Format-List
$sensitivities | Format-Table

if ($WriteTables) { . (Join-Path $PSScriptRoot '02-model-schedules.ps1') }
