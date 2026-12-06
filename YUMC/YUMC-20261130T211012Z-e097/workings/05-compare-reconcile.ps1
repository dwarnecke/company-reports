# Compare YUMC's refuted forecasts with published estimates, then rerun primary-source changes.
$ErrorActionPreference = 'Stop'

# Nov 30, 2026 MarketScreener USD projected annual income statement, FY2026 through FY2028.
$consensusRevenue = [decimal[]](12945,13879,14607)
$consensusNetIncome = [decimal[]](1021,1142,1236)
$consensusEBIT = [decimal[]](1471,1643,1775)
$consensusEBT = [decimal[]](1499,1671,1808)
# UOB Kay Hian, Nov 4, p. 1, Bloomberg consensus net profit.
$earlierNetIncome = [decimal[]](1022.5,1131.8,1228.0)
# UOB Kay Hian, Nov 4, pp. 1 and 3, broker's own calendar fiscal forecasts.
$uobNetIncome = [decimal[]](1023.5,1133.3,1236.1)
$uobRevenue = [decimal[]](12781.4,13575.3,14470.2)
$uobNetBelowEbit = [decimal[]](65.6,91.5,123.9)
$uobFiscalEps = [decimal[]](2.759,3.055,3.332)
# Yum China Q4 and FY2025 Results, consolidated income statement.
$latestActualQuarter = @{Revenue=[decimal]2823; CommonNI=[decimal]140}
$latestActualYear = @{Revenue=[decimal]11797; CommonNI=[decimal]929}

# C1: Q3 2026 call p. 13 revised FY2027 and FY2028 Pizza Hut opening guidance.
$pizzaOpenings = [decimal]800
# C2: pp. 13-14 target approximately 17% by 2028. These are conditional judgments.
$pizza28Margin = @{A=[decimal]0.165; B=[decimal]0.1675; D=[decimal]0.165}
$transitionPeriod = 2
$lastPeriod = 10

# Diagnostic conventions, never used to set the forecast drivers or probabilities.
$slateRate = [decimal]0.094
$slateConflictingRate = [decimal]0.0494 + [decimal]0.05
$slateGrowth = [decimal]0.025
$slateDenominator = [decimal]343
$slateNetCash = [decimal]118
$firmRate = [decimal]0.085
$firmHorizon = 10
$firmFadeStart = 5
$firmTerminalGrowth = [decimal]0.025
$firmDenominator = [decimal]339
$firmNetClaims = [decimal]-617
$morningstarFebruaryWacc = [decimal]0.088
$morningstarIllustrativeMoatEnd = 20
$uobTargetHKD = [decimal]513.70
$morningstarReportedHKD = [decimal]600
$hkdInCnyPer100 = [decimal]85.656
$usdInCnyPer100 = [decimal]670.8
$expectedRefute = [decimal]52.542347708

if ([decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne [decimal]100) { throw 'Decimal timing check failed' }
$refuteScript = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
. $refuteScript > $null

$openingFinancingDebt = $debtAtStart
$refuted = @{}
foreach ($id in @('A','B','C','D')) { $refuted[$id] = Rebuild $id $r $actualBuybacks $true }
$recovery = Recover $r $actualBuybacks

function Get-WeightedValue($valuations) {
    $weighted = $eProbability*$recovery.Value
    foreach ($id in @('A','B','C','D')) { $weighted += $case[$id].Probability*$valuations[$id].Value }
    return $weighted
}

$refutedWeight = Get-WeightedValue $refuted
if ([Math]::Abs($refutedWeight - $expectedRefute) -gt [decimal]0.00000001) {
    throw 'Failed to reproduce the Refute baseline'
}

function Get-NovemberWindow([decimal[]]$values,[decimal]$decemberShare,[int]$period) {
    return $values[$period-1]*$decemberShare + $values[$period]*(1-$decemberShare)
}

function Write-ConsensusRows([int]$period,$evaluations,[string]$version,[decimal]$outsideIncome,[decimal]$outsideSales) {
    $a = $evaluations.A.Rows[$period-1]
    $wcSales = [decimal]0
    $wcNI = [decimal]0
    foreach ($id in @('A','B','C','D')) {
        $row = $evaluations[$id].Rows[$period-1]
        $wcSales += $case[$id].Probability*$row.Revenue
        $wcNI += $case[$id].Probability*$row.CommonNI
    }
    $survival = 1-$eProbability
    $gap = $outsideIncome-$a.CommonNI
    $scale = ($outsideSales-$a.Revenue)*($a.CommonNI/$a.Revenue)
    Write-Output ('{0} | P{1} | A sales/NI/EPS {2:F4}/{3:F4}/{4:F6} | conditional sales/NI/EPS {5:F4}/{6:F4}/{7:F6} | going-concern contributions {8:F4}/{9:F4}' -f
        $version,$period,$a.Revenue,$a.CommonNI,($a.CommonNI/$shares),($wcSales/$survival),($wcNI/$survival),
        ($wcNI/$survival/$shares),$wcSales,$wcNI)
    Write-Output ('{0} | P{1} | Net gap {2:F4} | scale {3:F4} | unresolved basis+margin {4:F4} | A interest {5:F4} | A EBIT {6:F4}' -f
        $version,$period,$gap,$scale,($gap-$scale),$a.Interest,$a.EBIT)
}

$decSales = $latestActualQuarter.Revenue/$latestActualYear.Revenue/3
$decNI = $latestActualQuarter.CommonNI/$latestActualYear.CommonNI/3
$consensusOther = [decimal[]]::new(3)
for ($i=0; $i -lt 3; $i++) { $consensusOther[$i] = $consensusEBT[$i]-$consensusEBIT[$i] }
Write-Output ('Historical December shares sales={0:P6}, common NI={1:P6}' -f $decSales,$decNI)
for ($p=1; $p -le 2; $p++) {
    $outsideSales = Get-NovemberWindow $consensusRevenue $decSales $p
    $outsideNI = Get-NovemberWindow $consensusNetIncome $decNI $p
    $blNI = Get-NovemberWindow $earlierNetIncome $decNI $p
    $uobSales = Get-NovemberWindow $uobRevenue $decSales $p
    $uobNI = Get-NovemberWindow $uobNetIncome $decNI $p
    $outsidePretaxOther = Get-NovemberWindow $consensusOther ([decimal]1/12) $p
    $uobPretaxOther = Get-NovemberWindow $uobNetBelowEbit ([decimal]1/12) $p
    $aInterest = $refuted.A.Rows[$p-1].Interest
    $aggregateProxy = ($outsidePretaxOther+$aInterest)*(1-$tax)
    $a = $refuted.A.Rows[$p-1]
    $scale = ($outsideSales-$a.Revenue)*($a.CommonNI/$a.Revenue)
    $unexplainedAfterProxy = $outsideNI-$a.CommonNI-$scale-$aggregateProxy
    Write-Output ('Consensus P{0} sales/NI/EPS {1:F4}/{2:F4}/{3:F6}; Bloomberg NI/EPS {4:F4}/{5:F6}; UOB P{0} sales/NI/EPS {6:F4}/{7:F4}/{8:F6}' -f
        $p,$outsideSales,$outsideNI,($outsideNI/$shares),$blNI,($blNI/$shares),$uobSales,$uobNI,($uobNI/$shares))
    Write-Output ('P{0} unpaired consensus EBT less EBIT {1:F4}; same-tax diagnostic plus opening-debt interest {2:F4}; UOB net below EBIT {3:F4}; unexplained after proxy {4:F4}' -f
        $p,$outsidePretaxOther,$aggregateProxy,$uobPretaxOther,$unexplainedAfterProxy)
    Write-ConsensusRows $p $refuted 'Refute' $outsideNI $outsideSales
}

$openingsOnly = @{}
foreach ($id in @('A','B','C','D')) {
    if ($pizza28Margin.ContainsKey($id)) {
        $basePizza = $fiscalUnits[2]+$fiscalUnits[3]
        $p1RateBefore = $allDrivers[$id].Pg[1]
        $p2RateBefore = $allDrivers[$id].Pg[2]
        $p1OpenBefore = $basePizza*$p1RateBefore
        $p2OpenBefore = $p2RateBefore*($basePizza+$p1OpenBefore*11/12)
        $allDrivers[$id].Pg[1] = $pizzaOpenings/$basePizza
        $allDrivers[$id].Pg[2] = $pizzaOpenings/($basePizza+$pizzaOpenings*11/12)
        Write-Output ('C1 {0} opening inputs P1 {1:F3} to {2:F3}, P2 {3:F3} to {2:F3}, growth rates {4:P6}/{5:P6}' -f
            $id,$p1OpenBefore,$pizzaOpenings,$p2OpenBefore,$allDrivers[$id].Pg[1],$allDrivers[$id].Pg[2])
    }
    $openingsOnly[$id] = Rebuild $id $r $actualBuybacks $true
}

$corrected = @{}
foreach ($id in @('A','B','C','D')) {
    if ($pizza28Margin.ContainsKey($id)) {
        $drivers = $allDrivers[$id]
        $priorMargin = 1-$drivers.Pfood[2]-$drivers.Plabor[2]-$drivers.Pocc[2]
        $delta = $pizza28Margin[$id]-$priorMargin
        for ($p=$transitionPeriod; $p -le $lastPeriod; $p++) {
            $percentageRemaining = [decimal]($lastPeriod-$p)/($lastPeriod-$transitionPeriod)
            $drivers.Pocc[$p] -= $delta*$percentageRemaining
        }
        Write-Output ('C2 {0} P2 PH restaurant margin {1:P6} to {2:P6}; occupancy down {3:P6}' -f
            $id,$priorMargin,$pizza28Margin[$id],$delta)
    }
    $corrected[$id] = Rebuild $id $r $actualBuybacks $true
    if ($pizza28Margin.ContainsKey($id)) {
        $minus = Rebuild $id ($r-[decimal]0.01) $actualBuybacks $true
        $plus = Rebuild $id ($r+[decimal]0.01) $actualBuybacks $true
        $noBorrow = Rebuild $id $r $actualBuybacks $true NoBorrow
        $hold = Rebuild $id $r $actualBuybacks $true Hold
        Write-Output ('{0} value {1:F7} -> {2:F7} -> {3:F7}; final sensitivities {4:F7} {5:F7} {6:F7} {7:F7}; P10 margin {8:P6}; P10 growth {9:P6}' -f
            $id,$refuted[$id].Value,$openingsOnly[$id].Value,$corrected[$id].Value,$minus.Value,$plus.Value,
            $noBorrow.Value,$hold.Value,$corrected[$id].Rows[9].Margin,$corrected[$id].Rows[9].Growth)
        $old = $refuted[$id].Fiscal27
        $new = $corrected[$id].Fiscal27
        Write-Output ('{0} FY27 forecast: sales {1:F3} -> {2:F3}; capex {3:F3} -> {4:F3}; EBIT {5:F3} -> {6:F3}' -f
            $id,$old.Sales,$new.Sales,$old.Capex,$new.Capex,$old.EBIT,$new.EBIT)
    }
}
$c1Weight = Get-WeightedValue $openingsOnly
$finalWeight = Get-WeightedValue $corrected
Write-Output ('Weighted {0:F9} -> {1:F9} -> {2:F9}; signed effects {3:+0.000000000;-0.000000000;0}, {4:+0.000000000;-0.000000000;0}' -f
    $refutedWeight,$c1Weight,$finalWeight,($c1Weight-$refutedWeight),($finalWeight-$c1Weight))
for ($p=1; $p -le 2; $p++) {
    $outsideSales = Get-NovemberWindow $consensusRevenue $decSales $p
    $outsideNI = Get-NovemberWindow $consensusNetIncome $decNI $p
    Write-ConsensusRows $p $corrected 'Compare' $outsideNI $outsideSales
}

# Enterprise-style cash-flow conversion for the common scope, keeping the model's
# annual and terminal minority claims netted and subtracting opening financing debt.
function Get-WeightedFirmValue([decimal]$rate,[int]$horizon,[decimal]$denominator,[decimal]$gOverride=-1,
    [decimal]$rOverride=-1,[switch]$MinorityAsClaim,[switch]$FadeCash,[switch]$GrowFinalCash,
    [Nullable[decimal]]$NetCash) {
    $weighted = $eProbability*$recovery.Value
    foreach ($id in @('A','B','C','D')) {
        $rows = $refuted[$id].Rows
        $g = $case[$id].G
        if ($gOverride -ge 0) { $g = $gOverride }
        $return = $case[$id].R
        if ($rOverride -ge 0) { $return = $rOverride }
        if ($g -ge $rate) { throw 'Growth must be below the discount rate' }
        $balanceAdjustment = $refuted[$id].Excess - $openingFinancingDebt
        if ($MinorityAsClaim) { $balanceAdjustment -= $bs.MinorityEquity }
        if ($PSBoundParameters.ContainsKey('NetCash')) { $balanceAdjustment = $NetCash }
        $pv = [decimal]0
        $divisor = [decimal]1
        $previousCash = [decimal]0
        $transitionGrowth = [decimal]0
        $terminalScale = [decimal]1
        for ($i=0; $i -lt $horizon; $i++) {
            $row = $rows[$i]
            $firmCash = $row.EBIT*(1-$tax)-$row.NetInvestment
            if (!$MinorityAsClaim) { $firmCash -= $row.NCI }
            if ($FadeCash -and $i -eq $firmFadeStart-1) {
                $transitionGrowth = $firmCash/$previousCash-1
            } elseif ($FadeCash -and $i -ge $firmFadeStart) {
                $fraction = [decimal]($i+1-$firmFadeStart)/($horizon-$firmFadeStart)
                $growth = $transitionGrowth + $fraction*($g-$transitionGrowth)
                $fadedCash = $previousCash*(1+$growth)
                $terminalScale = $fadedCash/$firmCash
                $firmCash = $fadedCash
            }
            $divisor *= 1+$rate
            $pv += $firmCash/$divisor
            $previousCash = $firmCash
        }
        $last = $rows[$horizon-1]
        $nextNopat = $last.EBIT*(1+$g)*(1-$tax)*$terminalScale
        $nextMinority = $last.NCI*(1+$g)
        if ($MinorityAsClaim) { $nextMinority = [decimal]0 }
        $nextCash = $nextNopat - $nextMinority - $g/$return*$nextNopat
        if ($GrowFinalCash) { $nextCash = $previousCash*(1+$g) }
        $pv += $nextCash/($rate-$g)/$divisor
        $equity = [Math]::Max([decimal]0,$pv + $balanceAdjustment)
        $weighted += $case[$id].Probability*$equity/$denominator
    }
    return $weighted
}

function Write-Bridge([string]$method,[string]$step,[decimal]$prior,[decimal]$current) {
    Write-Output ('{0} | {1} | effect {2:+0.000000;-0.000000;0} | diagnostic value {3:F6}' -f
        $method,$step,($current-$prior),$current)
}

function Get-WeightedReturnFade([decimal]$rate,[int]$endPeriod) {
    $value = Get-WeightedFirmValue $rate 10 $shares -1 $rate
    foreach ($id in @('A','B','C','D')) {
        $g = $case[$id].G
        $initialReturn = $case[$id].R
        $nopat = $refuted[$id].Rows[9].EBIT*(1-$tax)
        $discount = [decimal]1
        for ($period=1; $period -le 10; $period++) { $discount *= 1+$rate }
        for ($period=11; $period -le $endPeriod; $period++) {
            $fraction = [decimal]($period-10)/($endPeriod-10)
            $return = $initialReturn + ($rate-$initialReturn)*$fraction
            $nopat *= 1+$g
            $discount *= 1+$rate
            $increment = $g*$nopat*(1/$rate-1/$return)
            $value += $case[$id].Probability*$increment/$discount/$shares
        }
    }
    return $value
}

$firmBase = Get-WeightedFirmValue $r 10 $shares
$msRate = Get-WeightedFirmValue $morningstarFebruaryWacc 10 $shares
$msTerminal = Get-WeightedFirmValue $morningstarFebruaryWacc 10 $shares -1 $morningstarFebruaryWacc
$msFade = Get-WeightedReturnFade $morningstarFebruaryWacc $morningstarIllustrativeMoatEnd
Write-Bridge 'Morningstar' 'Enterprise cash-flow basis at same numerical rate' $refutedWeight $firmBase
Write-Bridge 'Morningstar February' 'Disclosed February 8.8% WACC' $firmBase $msRate
Write-Bridge 'Morningstar February' 'Perpetuity incremental return = 8.8% WACC' $msRate $msTerminal
Write-Bridge 'Morningstar February' 'Illustrative 20-year moat with gradual convergence from P11' $msTerminal $msFade

$slateDiscounted = Get-WeightedFirmValue $slateRate 10 $shares
$slateReturns = Get-WeightedFirmValue $slateRate 10 $shares -1 $slateRate
$slateG = Get-WeightedFirmValue $slateRate 10 $shares $slateGrowth $slateRate
$slateCash = Get-WeightedFirmValue $slateRate 10 $shares $slateGrowth $slateRate -NetCash $slateNetCash
$slateShare = Get-WeightedFirmValue $slateRate 10 $slateDenominator $slateGrowth $slateRate -NetCash $slateNetCash
$slateAlt = Get-WeightedFirmValue $slateConflictingRate 10 $shares
Write-Bridge 'Slate Finch' 'Enterprise cash-flow basis at same numerical rate' $refutedWeight $firmBase
Write-Bridge 'Slate Finch' 'Displayed discount rate 9.4%' $firmBase $slateDiscounted
Write-Bridge 'Slate Finch' 'Terminal R = displayed 9.4% rate' $slateDiscounted $slateReturns
Write-Bridge 'Slate Finch' 'Terminal g = 2.5%' $slateReturns $slateG
Write-Bridge 'Slate Finch' 'Published 118 million net cash adjustment' $slateG $slateCash
Write-Bridge 'Slate Finch' 'Denominator 343 million' $slateCash $slateShare
Write-Bridge 'Slate Finch alternative' 'Use the conflicting printed rate components' $firmBase $slateAlt

$fundDiscount = Get-WeightedFirmValue $firmRate $firmHorizon $shares
$fundMinority = Get-WeightedFirmValue $firmRate $firmHorizon $shares -MinorityAsClaim
$fundGrowth = Get-WeightedFirmValue $firmRate $firmHorizon $shares $firmTerminalGrowth -MinorityAsClaim
$fundFade = Get-WeightedFirmValue $firmRate $firmHorizon $shares $firmTerminalGrowth -MinorityAsClaim -FadeCash
$fundTerminal = Get-WeightedFirmValue $firmRate $firmHorizon $shares $firmTerminalGrowth -MinorityAsClaim -FadeCash -GrowFinalCash
$fundClaims = Get-WeightedFirmValue $firmRate $firmHorizon $shares $firmTerminalGrowth -MinorityAsClaim -FadeCash -GrowFinalCash -NetCash $firmNetClaims
$fundShares = Get-WeightedFirmValue $firmRate $firmHorizon $firmDenominator $firmTerminalGrowth -MinorityAsClaim -FadeCash -GrowFinalCash -NetCash $firmNetClaims
Write-Bridge 'Fundamentalytics' 'Enterprise cash-flow basis at same numerical rate' $refutedWeight $firmBase
Write-Bridge 'Fundamentalytics' 'Displayed 8.5% firm rate' $firmBase $fundDiscount
Write-Bridge 'Fundamentalytics' 'Minority as an opening claim' $fundDiscount $fundMinority
Write-Bridge 'Fundamentalytics' 'Terminal g = 2.5%' $fundMinority $fundGrowth
Write-Bridge 'Fundamentalytics' 'Fade firm cash-flow growth over P6-P10' $fundGrowth $fundFade
Write-Bridge 'Fundamentalytics' 'Capitalize actual P10 firm cash at g' $fundFade $fundTerminal
Write-Bridge 'Fundamentalytics' 'Published net claims of 617 million' $fundTerminal $fundClaims
Write-Bridge 'Fundamentalytics' 'Denominator 339 million' $fundClaims $fundShares
Write-Bridge 'Valueman' 'Enterprise cash-flow basis at same numerical rate' $refutedWeight $firmBase

# Date-only diagnostic to P1, ex period-one owner cash, with idle assets kept fixed.
$rolled = [decimal]0
foreach ($id in @('A','B','C','D')) {
    $v = $refuted[$id]
    $operatingPV = $v.PeriodPV + $v.TerminalPV
    $equityNext = $operatingPV*(1+$r) - $v.Rows[0].Cash + $v.Excess
    $rolled += $case[$id].Probability*[Math]::Max([decimal]0,$equityNext)/$shares
}
Write-Bridge 'UOB' 'P1 date roll, after P1 owner payout' $refutedWeight $rolled
Write-Output ('UOB and reported Morningstar HKD targets converted at SAFE cross: {0:F4} and {1:F4}' -f
    ($uobTargetHKD*$hkdInCnyPer100/$usdInCnyPer100),($morningstarReportedHKD*$hkdInCnyPer100/$usdInCnyPer100))
Write-Output ('UOB implied earnings denominators FY26-28 {0:F4}, {1:F4}, {2:F4}' -f
    ($uobNetIncome[0]/$uobFiscalEps[0]),($uobNetIncome[1]/$uobFiscalEps[1]),($uobNetIncome[2]/$uobFiscalEps[2]))
Write-Output ('Aggregate September coverage: cash and short deposits less bank debt {0}, less all financing debt {1}, less all financing debt and minority interest {2}' -f
    ($bs.Cash+$bs.ShortDeposits-$bs.BankDebt),($bs.Cash+$bs.ShortDeposits-$openingFinancingDebt),
    ($bs.Cash+$bs.ShortDeposits-$openingFinancingDebt-$bs.MinorityEquity))

