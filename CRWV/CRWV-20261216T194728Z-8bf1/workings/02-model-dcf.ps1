param([switch]$WriteFiles, [switch]$SkipRanges, [switch]$Initial)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Min([decimal]$A, [decimal]$B) { [math]::Min($A, $B) }
function Max([decimal]$A, [decimal]$B) { [math]::Max($A, $B) }
function Curve([decimal]$From, [decimal]$To, [decimal]$Weight) { $From + ($To - $From) * $Weight }
function Pick($Knobs, [string]$Key, [decimal]$Default) {
    if ($Knobs.ContainsKey($Key)) { return [decimal]$Knobs[$Key] }
    return $Default
}

$culture = [Globalization.CultureInfo]::InvariantCulture
foreach ($case in $cases.Values) {
    if ($case.Horizon -eq 0) { continue }
    foreach ($key in 'GW','Legacy','BookYield','Take','Software','SiteUnit','SiteFixed','BuildUnit','Refresh','Wip','Advances','Trade') {
        $case[$key] = [decimal[]]@($case[$key].Split(' ') | ForEach-Object { [decimal]::Parse($_, $culture) })
        if ($key -ne 'Legacy' -and $case[$key].Count -ne $case.Horizon) { throw "Missing schedule data in $($case.Name) $key" }
    }
}

function Get-Discount([decimal]$Rate, [int]$Year) {
    $denominator = [decimal]1
    for ($j=0; $j -lt $Year; $j++) { $denominator *= (1+$Rate) }
    1 / $denominator
}

if ([decimal]::Round((Get-Discount 0.10 2) * 121,8) -ne 100) { throw 'Discount factor validation failed.' }
if ((Curve 10 20 0.5) -ne 15) { throw 'Interpolation validation failed.' }

$r = $treasuryYield + $equityRiskPremium
$ninetyTwo = [decimal]92
$stubPast = [decimal]77 / $ninetyTwo
$stubFuture = [decimal]15 / $ninetyTwo
$janToValDate = [decimal]350 / 365
$stubQuarterDa = $q4Revenue*(1-$q4Site-$q4Engineering-$q4Overhead-$q4SBC)-$q4EBIT
$openingCash = $sepCashAndSecurities + $netEquityReceipts + $q4OtherNetDebt + $q4ProjectCashReleased +
    $stubPast*($q4CashFromCustomersNetOfOperatingSpendBeforeInterest-$q4NetInterest-$q4EstimatedTax-$q4OldAssetCashDeployment)
$openingRestricted = $sepRestrictedCash + $q4ProjectDebt - $q4ProjectCashReleased
$excess = (Max 0 ($openingCash-$minimumCash)) + $unquotedStrategicSecurities
$L = $sepDebt / ($sepDebt+$sepEquity-($sepCashAndSecurities-$minimumCash)-$unquotedStrategicSecurities)
$openingDebt = $sepDebt + $q4ProjectDebt + $q4OtherNetDebt
$openingPpe = $sepPPE + $stubPast*($q4Placed+$q4WipIncrease-$stubQuarterDa)
$openingWip = $sepWIP + $stubPast*$q4WipIncrease
$openingAdvances = $sepCustomerAdvances + $stubPast*$q4AdvanceIncrease
$openingTrade = $sepTradeCapital + $stubPast*($q4OldAssetCashDeployment-$q4Placed-$q4WipIncrease)
$openingOther = $sepOperatingOther + $openingRestricted + $minimumCash
$openingI = $openingPpe + $openingTrade - $openingAdvances + $openingOther

function Get-CohortDa($Cohorts, [decimal]$From, [decimal]$To) {
    $sum = [decimal]0
    foreach ($vintage in $Cohorts) {
        $overlap = (Min $To ($vintage.Start+$vintage.Life)) - (Max $From $vintage.Start)
        if ($overlap -gt 0) { $sum += ($vintage.Amount/$vintage.Life)*$overlap }
    }
    return $sum
}

function Get-RevenueRows($Case, $Knobs) {
    $priceScalar = Pick $Knobs 'Price' 1
    $capacityScalar = Pick $Knobs 'Capacity' 1
    $legacyDelta = Pick $Knobs 'Legacy' 0
    $takeDelta = Pick $Knobs 'Reserve' 0
    $attach = 1
    if ($Case.Horizon -eq 20) { $attach = Pick $Knobs 'MoatAttach' 1 }
    $lastGW = $q4EndGW
    $priorFullRevenue = $q4Revenue * 4
    for ($i=0; $i -lt $Case.Horizon; $i++) {
        $gw = $q4EndGW + ($Case.GW[$i]-$q4EndGW)*$capacityScalar
        if ($Case.Name -eq 'Independent Capacity Supplier' -and $i -eq 9) { $gw -= [decimal]0.04*$capacityScalar }
        $avg = ($lastGW+$gw)/2
        $year = 2027+$i
        $days = ([datetime]::new($year+1,1,1)-[datetime]::new($year,1,1)).Days
        $elapsed = [decimal]($days-15)/$days
        $signed = [decimal]0
        if ($i -lt $Case.Legacy.Count) {
            $signed = $pastRpo[$i+1] * (Min 1 ($Case.Legacy[$i]+$legacyDelta))
        }
        $yield = $Case.BookYield[$i]*$priceScalar
        $available = Max 0 ($avg-$signed/$Case.BookYield[$i])
        $take = Min 0.99 ($Case.Take[$i]+$takeDelta)
        $incremental = $available*$take*$yield
        $spot = $available*(1-$take)*([decimal]0.46)*([decimal]0.72)*$yield
        $software = ($signed+$incremental+$spot)*$Case.Software[$i]*$attach
        $revenue = $signed+$incremental+$spot+$software
        $priorFractionRevenue = $priorFullRevenue*(1-$elapsed)
        if ($i -eq 0) { $priorFractionRevenue = $q4Revenue*$stubFuture }
        $timedRevenue = $priorFractionRevenue + $revenue*$elapsed
        $periodLegacy = $signed*$elapsed
        if ($i -eq 0) { $periodLegacy += $pastRpo[0]*$stubFuture }
        if ($i -gt 0) { $periodLegacy += $previousSigned*(1-$elapsed) }
        $periodSoftware = $software*$elapsed
        if ($i -gt 0) { $periodSoftware += $previousSoftware*(1-$elapsed) }
        $periodSpot = $spot*$elapsed
        if ($i -gt 0) { $periodSpot += $previousSpot*(1-$elapsed) }
        [pscustomobject]@{ GW=$gw; AvgGW=$avg; Revenue=$timedRevenue; Legacy=$periodLegacy;
            Spot=$periodSpot; Software=$periodSoftware; New=$timedRevenue-$periodLegacy-$periodSoftware-$periodSpot;
            Yield=$yield; Fraction=$elapsed; FullRevenue=$revenue }
        $lastGW = $gw
        $priorFullRevenue = $revenue
        $previousSigned = $signed
        $previousSoftware = $software
        $previousSpot = $spot
    }
}

function Get-Recovery($Recovery) {
    $assets = [decimal]$Recovery.Unrestricted + $Recovery.Restricted + $Recovery.CollectableReceivables +
        $Recovery.GPUsAndOtherPPe + $Recovery.SoftwareAndNoncore + $Recovery.ContractAssignmentAndGoingConcern
    $claims = [decimal]$Recovery.CashAdminAndPriority + $Recovery.FundedDebtAndFinanceLeases + $Recovery.OtherClaims
    $raw = ($assets-$claims)*(Get-Discount $r 2)/$shares
    [pscustomobject]@{ Gross=$assets; Claims=$claims; Raw=$raw; Value=(Max 0 $raw) }
}

function Invoke-Outcome([string]$Id, $Case, $Knobs=@{}, [decimal]$Rate=$r, [switch]$NoBorrow, [switch]$HoldRatios) {
    if ($Case.Horizon -eq 0) {
        $recovered = Get-Recovery $recovery
        return [pscustomobject]@{Id=$Id; Name=$Case.Name; Prob=$Case.Prob; Value=$recovered.Value; Raw=$recovered.Raw; Recovery=$recovered}
    }
    $termGrowth = Pick $Knobs 'Growth' $growthInPerpetuity
    $matureRefi = Pick $Knobs 'Refi' $matureRate
    $matureTax = Pick $Knobs 'Tax' $netMatureTax
    $life = Pick $Knobs 'Life' $termEconomicLife
    $siteScalar = Pick $Knobs 'SiteCost' 1
    $buildScalar = Pick $Knobs 'BuildCost' 1
    $refreshScalar = Pick $Knobs 'Refresh' 1
    $advanceScalar = Pick $Knobs 'Prepay' 1
    $sbcScalar = Pick $Knobs 'SBC' 1
    $maxAdvance = Pick $Knobs 'Advance' $projectLoanAdvance
    $nolCap = Pick $Knobs 'NOL' $realizableNolAnnualCap
    $earlyBuildScalar = Pick $Knobs 'EarlyBuild' 1
    $otherScalar = Pick $Knobs 'OtherSpend' 1
    $overheadScalar = Pick $Knobs 'Overheads' 1
    $cashRevision = Pick $Knobs 'OpeningCash' 0
    $terminalR = $Rate
    if ($Id -eq 'B') { $terminalR = Pick $Knobs 'MoatReturn' $moatReturn }
    $yearRows = @(Get-RevenueRows $Case $Knobs)
    $cohorts = [Collections.Generic.List[object]]::new()
    $historicPlacedSum = [decimal]0
    foreach ($item in $historicalCohorts) {
        $residual = $item.Remaining - ([decimal]77/365)
        $currentNet = $item.Net*$residual/$item.Remaining
        $cohorts.Add(@{Amount=$currentNet; Life=$residual; Start=[decimal]0})
        $historicPlacedSum += $currentNet
    }
    $cohorts.Add(@{Amount=$openingPpe-$openingWip-$historicPlacedSum; Life=$life; Start=[decimal]0})
    $schedule = [Collections.Generic.List[object]]::new()
    $debt = $openingDebt
    $ppe = $openingPpe
    $wip = $openingWip
    $trade = $openingTrade
    $adv = $openingAdvances
    $other = $openingOther
    $opEquity = $openingI-$openingDebt
    $nol = $baseFederalNOL
    $interestCarry = [decimal]0
    $lastGW = $q4EndGW
    $lastRevenue = $q4Revenue*4
    $oldRestricted = $openingRestricted
    $operatingCash = $minimumCash
    $pv = [decimal]0
    $anchor = $null
    for ($i=0; $i -lt $Case.Horizon; $i++) {
        $period = $i+1
        $inputRow = $yearRows[$i]
        $rev = $inputRow.Revenue
        $startingDebt = $debt
        $prevCapital = $ppe + $trade - $adv + $other
        $inheritedDa = Get-CohortDa $cohorts $i $period
        $commissioning = (Max 0 ($inputRow.GW-$lastGW))*$Case.BuildUnit[$i]*$buildScalar*
            (Curve $earlyBuildScalar 1 (Min 1 ([decimal]$i/3)))
        # Use the cost to refresh the current useful footprint. Past build costs inform book D&A,
        # but neither the original equipment invoice nor declining demand fixes its future replacement bill.
        $refreshUnitCost = Curve 28 $refreshCostByScenario[$Id] (Min 1 ([decimal]$i/7))
        $replacement = $inputRow.AvgGW*$refreshUnitCost/$physicalRefreshInterval*$Case.Refresh[$i]*$refreshScalar
        $placed = $commissioning+$replacement
        if ($period -eq 1) { $placed += $q4Placed*$stubFuture }
        $nextWip = $Case.Wip[$i]
        $assetCapex = $placed+$nextWip-$wip
        $vintage = @{Amount=$placed; Life=$life; Start=([decimal]$i+[decimal]0.5)}
        $cohorts.Add($vintage)
        $da = $inheritedDa + $placed*([decimal]0.5/$life)
        $maturity = Min 1 ([decimal]$i/($Case.Fade+1))
        $engineering = $rev*(Curve 0.076 $Case.EngEnd $maturity)*$overheadScalar
        $overhead = $rev*(Curve 0.063 $Case.OverEnd $maturity)*$overheadScalar
        $sbc = $rev*(Curve 0.039 $Case.SBCEnd $maturity)*$sbcScalar
        $site = ($inputRow.AvgGW*$Case.SiteUnit[$i]+$Case.SiteFixed[$i])*$siteScalar + [decimal]0.21*$inputRow.Software
        if ($period -eq 1) {
            $site = $site*$janToValDate + $q4Revenue*$stubFuture*$q4Site
            $startRevenue = $inputRow.FullRevenue*$janToValDate
            $engineering = ($startRevenue*[decimal]0.076+$q4Revenue*$stubFuture*$q4Engineering)*$overheadScalar
            $overhead = ($startRevenue*[decimal]0.063+$q4Revenue*$stubFuture*$q4Overhead)*$overheadScalar
            $sbc = ($startRevenue*[decimal]0.039+$q4Revenue*$stubFuture*$q4SBC)*$sbcScalar
        }
        $nextTrade = $rev*$Case.Trade[$i]
        $nextAdv = ($Case.Advances[$i]+[decimal]0.37*($rev-$inputRow.Software-$inputRow.Spot))*$advanceScalar
        $reserve = Max $sepRestrictedCash ($startingDebt*$newProjectRestrictedReserve)
        $nextMinimum = Max $minimumCash ($rev*[decimal]0.022)
        $otherInvestment = $rev * (Curve 0.020 $Case.OtherEnd $maturity) * $otherScalar
        $ebit = $rev-$site-$engineering-$overhead-$sbc-$da
        if ($HoldRatios -and $period -gt $Case.Fade) {
            $site=$rev*$anchor.Site; $engineering=$rev*$anchor.Eng; $overhead=$rev*$anchor.OH; $sbc=$rev*$anchor.SBC
            $da=$rev*$anchor.DA; $assetCapex=$rev*$anchor.Capex; $ebit=$rev*$anchor.Ebit
            $nextTrade=$rev*$anchor.Trade; $nextAdv=$rev*$anchor.Adv
            $reserve=$rev*$anchor.Reserve; $nextMinimum=$rev*$anchor.Cash
        }
        $nextOther = $other + $otherInvestment + ($reserve-$oldRestricted) + ($nextMinimum-$operatingCash)
        $wc = ($nextTrade-$nextAdv)-($trade-$adv)+($reserve-$oldRestricted)+($nextMinimum-$operatingCash)
        $netInvest = $assetCapex-$da+$wc+$otherInvestment
        $refi = Curve $baseRate $matureRefi (Min 1 ([decimal]$i/7))
        if ($Id -in 'C','D','F') { $refi += [decimal]0.004*(1-(Min 1 ([decimal]$i/10))) }
        $interest = $startingDebt*$refi
        if ($period -eq 1) { $interest = $interest*$janToValDate+$q4NetInterest*$stubFuture }
        $netBorrow = [decimal]0
        if (!$NoBorrow) {
            $incrementalEligible = Max 0 ($assetCapex-$da)
            $netBorrow = Min ($L*$netInvest) ($maxAdvance*$incrementalEligible)
            if ($netInvest -lt 0) { $netBorrow = Max (-$startingDebt) $netBorrow }
        }
        # Use EBITDA as a simplified ATI proxy for federal Section 163(j).
        $limit = Max 0 (($ebit+$da)*$labInterestLimit)
        $deductInterest = Min $limit ($interest+$interestCarry)
        $interestCarry += $interest-$deductInterest
        $currentTaxProfit = $ebit-$deductInterest
        $nolUsed = Min (Max 0 ($currentTaxProfit*[decimal]0.80)) (Min $nol $nolCap)
        $nol += (Max 0 (-$currentTaxProfit))-$nolUsed
        $tax = $federalTax*(Max 0 ($currentTaxProfit-$nolUsed)) +
            (Max ($cashLeakage*$rev) (($matureTax-$federalTax)*(Max 0 ($ebit-$interest))))
        $ni = $ebit-$interest-$tax
        $ownerCash = $ni-$netInvest+$netBorrow
        $ppe += $assetCapex-$da
        $debt += $netBorrow
        $opEquity += $ni-$ownerCash
        $trade=$nextTrade; $adv=$nextAdv; $other=$nextOther; $wip=$nextWip
        $invested = $ppe+$trade-$adv+$other
        if ([math]::Abs($invested-$debt-$opEquity) -gt [decimal]0.00001) { throw "Operating balance sheet does not balance. $Id P$period" }
        if ($ppe -lt 0) { throw "Negative net PP&E. $Id P$period" }
        $pvCash = $ownerCash*(Get-Discount $Rate $period)
        $pv += $pvCash
        $schedule.Add([pscustomobject]@{ID=$Id; Period=$period; EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd');
            GW=$inputRow.GW; Revenue=$rev; Growth=$rev/$lastRevenue-1; Legacy=$inputRow.Legacy; New=$inputRow.New;
            Spot=$inputRow.Spot; Software=$inputRow.Software; Site=$site; Engineering=$engineering; Overhead=$overhead; SBC=$sbc;
            DA=$da; EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; Tax=$tax; NI=$ni;
            Capex=$assetCapex; WorkingCapitalInvestment=$wc; OtherReinvestment=$otherInvestment; NetInvestment=$netInvest;
            NetBorrowing=$netBorrow; OwnerCash=$ownerCash; PVCash=$pvCash; PPE=$ppe; WIP=$wip;
            TradeWC=$trade; Advances=$adv; OtherCapital=$other; Invested=$invested; Debt=$debt; OperatingEquity=$opEquity;
            NOL=$nol; InterestCarry=$interestCarry; Refi=$refi; HistoricalStyleROIC=($ebit*(1-$matureTax))/(($prevCapital+$invested)/2)})
        if ($period -eq $Case.Fade) {
            $anchor=@{Site=$site/$rev; Eng=$engineering/$rev; OH=$overhead/$rev; SBC=$sbc/$rev; DA=$da/$rev;
                Capex=$assetCapex/$rev; Ebit=$ebit/$rev; Trade=$trade/$rev; Adv=$adv/$rev;
                Reserve=$reserve/$rev; Cash=$operatingCash/$rev}
        }
        $lastGW = $inputRow.GW
        $lastRevenue=$rev
        $oldRestricted=$reserve
        $operatingCash=$nextMinimum
    }
    $last = $schedule[$schedule.Count-1]
    $terminalRevenue = $last.Revenue*(1+$termGrowth)
    $terminalEbit = $terminalRevenue*$last.Margin
    $terminalInterest = $last.Debt*$matureRefi
    $terminalInterestDeductible = Min $terminalInterest (Max 0 (($terminalEbit+$last.DA*(1+$termGrowth))*$labInterestLimit))
    $terminalNI = $terminalEbit-$terminalInterest - (Max 0 ($terminalEbit-$terminalInterestDeductible))*$matureTax
    $terminalNopat = $terminalEbit*(1-$matureTax)
    $terminalNetInvestment = ($termGrowth/$terminalR)*$terminalNopat
    $terminalBorrowing = $L*$terminalNetInvestment
    if ($NoBorrow) { $terminalBorrowing = 0 }
    $terminalOwnerCash = $terminalNI-$terminalNetInvestment+$terminalBorrowing
    $terminalValue = $terminalOwnerCash/($Rate-$termGrowth)
    $terminalPV = $terminalValue*(Get-Discount $Rate $Case.Horizon)
    $valuationCash = $openingCash+$cashRevision
    $cashAssets = (Max 0 ($valuationCash-$minimumCash))+$unquotedStrategicSecurities
    $liquidityDeficit = Min 0 ($valuationCash-$minimumCash)
    $raw = ($pv+$terminalPV+$cashAssets+$liquidityDeficit)/$shares
    return [pscustomobject]@{Id=$Id; Name=$Case.Name; Prob=$Case.Prob; Value=(Max 0 $raw); Raw=$raw; Schedule=$schedule;
        R=$terminalR; G=$termGrowth; ReinvestmentRate=$termGrowth/$terminalR; TerminalRevenue=$terminalRevenue;
        TerminalEBIT=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNI=$terminalNI;
        TerminalInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalOwnerCash;
        TerminalValue=$terminalValue; TerminalPV=$terminalPV; ExplicitPV=$pv; P5=$schedule[4].Revenue; P10=$schedule[9].Revenue}
}

function Invoke-Portfolio($Knobs=@{}, [decimal]$Rate=$r, [switch]$NoBorrow, [switch]$HoldRatios) {
    foreach ($item in $cases.GetEnumerator()) {
        Invoke-Outcome $item.Key $item.Value $Knobs $Rate -NoBorrow:$NoBorrow -HoldRatios:$HoldRatios
    }
}

function Get-Weighted($Results) {
    $sum = [decimal]0
    $prob = [decimal]0
    foreach ($result in $Results) { $sum+=$result.Prob*$result.Value; $prob+=$result.Prob }
    if ($prob -ne 1) { throw 'Probability validation failed.' }
    return $sum
}

$finalEdits = @{}
$editsPath = Join-Path $PSScriptRoot '02-model-evidence-edits.ps1'
if (!$Initial -and (Test-Path $editsPath)) { . $editsPath }
$portfolio = @(Invoke-Portfolio $finalEdits)
$base = Get-Weighted $portfolio
$minus = @(Invoke-Portfolio $finalEdits ($r-[decimal]0.01))
$plus = @(Invoke-Portfolio $finalEdits ($r+[decimal]0.01))
$noNewDebt = @(Invoke-Portfolio $finalEdits -NoBorrow)
$hold = @(Invoke-Portfolio $finalEdits -HoldRatios)
$sensitivity = for($n=0;$n -lt $portfolio.Count;$n++) {
    [pscustomobject]@{ID=$portfolio[$n].Id; Minus=$minus[$n].Value; Plus=$plus[$n].Value;
        NoBorrow=$noNewDebt[$n].Value; NoBorrowRaw=$noNewDebt[$n].Raw; Hold=$hold[$n].Value; HoldRaw=$hold[$n].Raw}
}
$evidenceValues = @()
if (!$SkipRanges) {
    $evidenceValues = @(foreach ($range in $rangeTests.GetEnumerator()) {
        $lo=$finalEdits.Clone(); $lo[$range.Key]=$range.Value.Low
        $hi=$finalEdits.Clone(); $hi[$range.Key]=$range.Value.High
        $lowValue = Get-Weighted @(Invoke-Portfolio $lo)
        $highValue = Get-Weighted @(Invoke-Portfolio $hi)
        [pscustomobject]@{Assumption=$range.Key; Low=$range.Value.Low; High=$range.Value.High;
            ValueLow=$lowValue; ValueHigh=$highValue; Swing=[math]::Abs($highValue-$lowValue)}
    })
    $evidenceValues = @($evidenceValues | Sort-Object Swing -Descending)
}

"Constants: r=$r g=$growthInPerpetuity L=$L shares=$shares excess=$excess"
"Stub: Opening cash=$openingCash restricted=$openingRestricted debt=$openingDebt PPE=$openingPpe WIP=$openingWip trade=$openingTrade advances=$openingAdvances other=$openingOther invested capital=$openingI"
"Weighted value: $('{0:F4}' -f $base); down $('{0:F4}' -f (Get-Weighted $minus)); up $('{0:F4}' -f (Get-Weighted $plus)); no new $('{0:F4}' -f (Get-Weighted $noNewDebt)); no fade $('{0:F4}' -f (Get-Weighted $hold))"
$portfolio | Select-Object Id,Prob,Value,Raw,P5,P10,ExplicitPV,TerminalPV,TerminalInterest,TerminalInvestment,TerminalCash,R | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
$evidenceValues | Format-Table -AutoSize
if ($WriteFiles) {
    $portfolio | Select-Object Id,Name,Prob,Value,Raw,P5,P10,ExplicitPV,TerminalPV,TerminalInterest,TerminalInvestment,TerminalCash,R,G,ReinvestmentRate,TerminalRevenue,TerminalEBIT,TerminalNopat,TerminalNI,TerminalBorrowing,TerminalValue |
        Export-Csv -Path (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    $sensitivity | Export-Csv -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
    $evidenceValues | Export-Csv -Path (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -NoTypeInformation
    foreach ($outcome in $portfolio) {
        if ($outcome.Schedule) { $outcome.Schedule | Export-Csv -Path (Join-Path $PSScriptRoot "02-model-schedule-$($outcome.Id).csv") -NoTypeInformation }
    }
}
