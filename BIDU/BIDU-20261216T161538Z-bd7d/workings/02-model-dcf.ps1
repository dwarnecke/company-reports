param([switch]$WriteSchedules, [switch]$Rank, [switch]$BeforeEvidence)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-16'
$fx = [decimal]6.7061
$treasury = [decimal]'0.0484'
$premium = [decimal]'0.0462'
$r = $treasury + $premium
$shares = ([decimal]2211354192 - 17214732 + 524020320 + 19000000) / 8 / 1000000000
$iqOutside = [decimal]'0.549'
$base = @{
    Trapped = [decimal]35; Stakes = [decimal]'0.75'; LongGrowth = [decimal]'0.03'
    CloudScale = [decimal]190; AdRemainder = [decimal]24; AdServing = [decimal]'0.195'
    CloudDelivery = [decimal]'0.60'; CloudCapex = [decimal]'0.23'; CloudReceivables = [decimal]'0.27'
    Tax = [decimal]'0.20'; Interest = [decimal]'0.0325'; Rides = [decimal]3.75
    RightsCash = [decimal]70; ContentRatio = [decimal]'0.595'; AdTrough = [decimal]'0.07'
    AdRetained = [decimal]78; CloudSpecialist = [decimal]65; AutoCost = [decimal]15
    UpfrontCloud = [decimal]'0.55'; MinimumCash = [decimal]12; RightsDebt = [decimal]62
}
if ($BeforeEvidence) {
    $base.CloudDelivery = [decimal]'0.615'
    $base.UpfrontCloud = [decimal]'0.52'
}
# Source amounts (RMB bn unless identified otherwise) are converted on entry.
$range = [ordered]@{
    Trapped = @(20,60); Stakes = @(.55,.90); LongGrowth = @(.02,.04)
    CloudScale = @(150,220); AdRemainder = @(17,31); AdServing = @(.155,.235)
    CloudDelivery = @(.565,.665); CloudCapex = @(.18,.30); CloudReceivables = @(.15,.42)
    Tax = @(.16,.25); Interest = @(.026,.045); Rides = @(2.25,4.75)
    RightsCash = @(50,89); ContentRatio = @(.55,.63); AdTrough = @(.06,.12)
    AdRetained = @(65,88); CloudSpecialist = @(55,80); AutoCost = @(13,18)
    UpfrontCloud = @(.44,.64); MinimumCash = @(9,16); RightsDebt = @(45,82)
}
$cases = [ordered]@{
    A = @{Name='Search Retained'; P=[decimal]'0.20'; Years=10; Fade=7; FY27=@(49,40,18,24.5,0); P5=@(62,45,26,26,0); P10=@(78,65,29,28,0); Policy='Retain'; Cloud='Specialist'}
    B = @{Name='Dual Engines'; P=[decimal]'0.15'; Years=20; Fade=10; FY27=@(49,43,18,24.5,0); P5=@(62,95,27,27,0); P10=@(78,190,34,30,0); Policy='Retain'; Cloud='Scale'}
    C = @{Name='Search Erosion'; P=[decimal]'0.30'; Years=10; Fade=7; FY27=@(44,39,18,24,0); P5=@(30,45,23,24,0); P10=@(24,65,25,25,0); Policy='Erode'; Cloud='Specialist'}
    D = @{Name='Cloud Pivot'; P=[decimal]'0.25'; Years=20; Fade=10; FY27=@(44,43,18,24,0); P5=@(30,95,26,25,0); P10=@(24,190,29,27,0); Policy='Erode'; Cloud='Scale'}
    E = @{Name='Robotaxi Network'; P=[decimal]'0.05'; Years=20; Fade=12; FY27=@(44,39,18,24,0); P5=@(30,47,21,24,.45); P10=@(24,60,22,24,3.75); Policy='Erode'; Cloud='Auto'}
    F = @{Name='Rights Disruption'; P=[decimal]'0.04'; Years=20; Fade=10; FY27=@(44,39,18,24,0); P5=@(7,46,9,2,0); P10=@(9,82,11,3,0); Policy='Rights'; Cloud='Direct'}
    G = @{Name='Financial Restructuring'; P=[decimal]'0.01'; Years=0}
}
$q4 = @([decimal]13.2,[decimal]9,[decimal]4.7,[decimal]6.3,[decimal]0)
$q4Cfo = [decimal]3.5
$q4CashCapex = [decimal]8
$buybacks = [decimal]'0.6'
$financeLeaseLiability = [decimal]9.454 - [decimal]7.215
$financeLeaseAssets = [decimal]25.274 - [decimal]8.583
$financeLeaseAdditions = [decimal]1.2
$debtRmb = [decimal]23.222 + [decimal]2.164 + [decimal]'0.001' + [decimal]6.031 + [decimal]25.560 + [decimal]41.586 + [decimal]6.585 + $financeLeaseLiability
$liquidRmb = [decimal]31.013 + [decimal]155.331 + [decimal]47.357
$restrictedRmb = [decimal]'0.199'
$investmentRmb = [decimal]43.127
$equityRmb = [decimal]282.710
$redeemableRmb = [decimal]12.699
$iqDebtRmb = [decimal]13.808
$iqPAG = [decimal]'0.6366'
$iqPAGRecovery = [decimal]'0.95'
$iqExcessRmb = [decimal]2.0
$iqEquityRmb = [decimal]12.109573
$otherNciRmb = [decimal]9.223 - $iqOutside * ($iqEquityRmb + [decimal]'0.058703')
$rightsRecovery = @([decimal]42,[decimal]10,[decimal]8,[decimal]105,[decimal]12.699)
$baseInterestIq = [decimal]'0.065'
$openingContent = [decimal]19.316 / $fx
$openingPlant = ([decimal]31.035 + $financeLeaseAssets) / $fx
$timingPast = [decimal]($valuationDate - [datetime]'2026-09-30').Days / 92
$timingStub = [decimal]([datetime]'2026-12-31' - $valuationDate).Days / 92
$timingFY = [decimal]($valuationDate.AddYears(1) - [datetime]'2026-12-31').Days / 365

function Mix([decimal]$Start, [decimal]$End, [decimal]$Fraction) {
    return $Start + ($End - $Start) * $Fraction
}

function Terms([int]$Year, [int]$Horizon) {
    $stage = [decimal]($Year - 1) / ($Horizon - 1)
    [pscustomobject]@{
        AdYield = Mix 1 ([decimal]'0.88') $stage
        SoftwareShare = Mix ([decimal]'0.12') ([decimal]'0.24') $stage
        Utilization = Mix ([decimal]'0.58') ([decimal]'0.72') $stage
        CloudYield = Mix 1 ([decimal]'0.65') $stage
        IqYield = Mix ([decimal]15.5) ([decimal]17) $stage
        AppShare = Mix ([decimal]'0.53') ([decimal]'0.62') $stage
        AppYield = Mix 1 ([decimal]'0.96') $stage
    }
}

function Activity($Anchor, $Terms) {
    @(
        ([decimal]$Anchor[0] / $Terms.AdYield)
        ([decimal]$Anchor[1] * (1 - $Terms.SoftwareShare) / ($Terms.Utilization * $Terms.CloudYield))
        ([decimal]$Anchor[2] * $Terms.AppShare / $Terms.AppYield)
        ([decimal]$Anchor[3] * [decimal]'0.69' / $Terms.IqYield)
        ([decimal]$Anchor[4])
        ([decimal]$Anchor[1] * $Terms.SoftwareShare)
        ([decimal]$Anchor[2] * (1 - $Terms.AppShare))
        ([decimal]$Anchor[3] * [decimal]'0.31')
    )
}

function Hypothesis($inputs, [decimal]$rate, [switch]$NoNew, [switch]$Hold) {
    $workingCash = $inputs.MinimumCash / $fx
    $bookCapital = ($debtRmb + $equityRmb + $redeemableRmb - $liquidRmb - $restrictedRmb - $investmentRmb) / $fx - $iqPAG + $workingCash
    $l = ($debtRmb / $fx) / $bookCapital
    $excessSep = ($liquidRmb - $inputs.MinimumCash - $inputs.Trapped + $investmentRmb * $inputs.Stakes - $redeemableRmb - $otherNciRmb - $iqOutside * $iqExcessRmb) / $fx + (1 - $iqOutside) * $iqPAG * $iqPAGRecovery
    $valuationCashChange = (($q4Cfo - $q4CashCapex) * $timingPast - $buybacks) / $fx
    $excess = $excessSep + $valuationCashChange
    $assetsAtStart = ([decimal]13.631 + [decimal]'0.762' + [decimal]28.168 + [decimal]28.699) / $fx - $iqPAG + $workingCash
    $liabilitiesAtStart = ([decimal]40.130 + [decimal]12.729 + [decimal]'0.324' + [decimal]1.783 + [decimal]'0.753' + [decimal]'0.153' + [decimal]'0.023' + [decimal]'0.992') / $fx
    $wcAtStart = $assetsAtStart - $liabilitiesAtStart
    $plantAtStart = $openingPlant + ($q4CashCapex + $financeLeaseAdditions - [decimal]3.1) * $timingPast / $fx
    $contentAtStart = $openingContent
    $intangAtStart = $bookCapital - $wcAtStart - $openingPlant - $openingContent
    $outputs = [ordered]@{}
    $weighted = [decimal]0
    foreach ($id in $cases.Keys) {
        $case = $cases[$id]
        if ($case.Years -eq 0) {
            $preFloor = ($rightsRecovery[0] + $rightsRecovery[1] + $rightsRecovery[2] - $rightsRecovery[3] - $rightsRecovery[4]) / $fx / (1 + $rate) / $shares
            $outputs[$id] = [pscustomobject]@{ Value=[decimal]0; Unfloored=$preFloor; TVPV=[decimal]0; ExplicitPV=[decimal]0; Excess=[decimal]0 }
            continue
        }

        $end = $case.Years
        $debt = $debtRmb / $fx + $financeLeaseAdditions * $timingPast / $fx
        $iqDebt = $iqDebtRmb / $fx
        $financeShare = $l
        $thisExcess = $excess
        if ($id -eq 'F') {
            # Value cash and residual stakes accessible to the issuer after ring-fencing.
            $thisExcess = ($inputs.RightsCash - [decimal]5) / $fx + $valuationCashChange
            $financeShare = [decimal]0
        }
        if ($NoNew) { $financeShare = [decimal]0 }
        $wc = $wcAtStart
        $plant = $plantAtStart
        $content = $contentAtStart
        $intangible = $intangAtStart
        $openingEquity = $wc + $plant + $content + $intangible - $debt
        $equity = $openingEquity
        $liqFactor = [decimal]1
        $pv = [decimal]0
        $discount = [decimal]1
        $rows = [System.Collections.Generic.List[object]]::new()
        $p1 = for ($stream=0; $stream -lt 5; $stream++) { ([decimal]$q4[$stream] * $timingStub + [decimal]$case.FY27[$stream] * $timingFY) }
        $p2 = @()
        if ($id -eq 'F') { $p2 = @(6,29,7,1.5,0) }
        $p5 = $case.P5.Clone()
        $p10 = $case.P10.Clone()
        if ($case.Cloud -eq 'Scale') {
            $p5[1] = [decimal]95 + ($inputs.CloudScale - 190) * [decimal]'0.425'
            $p10[1] = $inputs.CloudScale
        } elseif ($case.Cloud -eq 'Specialist') {
            $p5[1] = [decimal]45 + ($inputs.CloudSpecialist - 65) * [decimal]'0.38'
            $p10[1] = $inputs.CloudSpecialist
        }
        if ($case.Policy -eq 'Retain') {
            $p5[0] = [decimal]62 + ($inputs.AdRetained - 78) * [decimal]'0.50'
            $p10[0] = $inputs.AdRetained
        } elseif ($case.Policy -eq 'Erode') {
            $p5[0] = [decimal]30 + ($inputs.AdRemainder - 24) * [decimal]'0.52'
            $p10[0] = $inputs.AdRemainder
        }
        if ($id -eq 'E') {
            $p5[4] = $inputs.Rides * [decimal]'0.12'
            $p10[4] = $inputs.Rides
        }
        $termPath = foreach ($period in 1..$end) { Terms $period $end }
        $anchor1 = Activity $p1 $termPath[0]
        if ($id -eq 'F') { $anchor2 = Activity $p2 $termPath[1] }
        $anchor5 = Activity $p5 $termPath[4]
        $anchor10 = Activity $p10 $termPath[9]

        for ($y=1; $y -le $end; $y++) {
            $liqFactor = [decimal]1
            if ($id -eq 'F' -and $y -eq 2) { $liqFactor = [decimal]'0.65' }
            # F removes stranded operating capital and matched nonrecourse debt.
            # An exceptional recourse paydown is a separate common cash outflow.
            $writeOff = [decimal]0
            $debtExit = [decimal]0
            $forcedPay = [decimal]0
            if ($liqFactor -lt 1) {
                $writeOff = ($wc + $plant + $content + $intangible) * (1 - $liqFactor)
                $wc *= $liqFactor
                $plant *= $liqFactor
                $content *= $liqFactor
                $intangible *= $liqFactor
                $debtExit = $debt - $inputs.RightsDebt / $fx - [decimal]7 / $fx
                $debt -= $debtExit
                $forcedPay = [decimal]7 / $fx
                $iqDebt = [decimal]1 / $fx
                $equity -= ($writeOff - $debtExit)
            }

            # The anchors represent products of price and demand. Disclosed monetized units are
            # absent, so interpolate paid quantities using explicit price and utilization indexes.
            $terms = $termPath[$y - 1]
            if ($y -gt 10) {
                $age = [decimal]($y - 11) / 9
                $spread = @([decimal]'0.005',[decimal]'0.095',[decimal]'0.025',[decimal]'0.008',[decimal]'0.19')
                $revenueParts = for ($stream=0; $stream -lt 5; $stream++) {
                    $startGrowth = $inputs.LongGrowth + $spread[$stream]
                    if ($stream -eq 1 -and $id -eq 'E') { $startGrowth = [decimal]'0.048' }
                    if ($stream -eq 0 -and $case.Policy -eq 'Erode') { $startGrowth = [decimal]'0.008' }
                    [decimal]$previousAmounts[$stream] * (1 + (Mix $startGrowth $inputs.LongGrowth $age))
                }
                $activities = Activity $revenueParts $terms
            } else {
                $activities = for ($stream=0; $stream -lt 8; $stream++) {
                if ($y -eq 1) {
                    $anchor1[$stream]
                } elseif ($y -le 5) {
                    $start = $anchor1
                    $startYear = 1
                    if ($id -eq 'F') { $start = $anchor2; $startYear = 2 }
                    $part = [decimal]($y - $startYear) / (5 - $startYear)
                    if ($stream -eq 4) { $part *= $part }
                    if ($stream -eq 0 -and $case.Policy -eq 'Erode') { $part = 1 - (1 - $part) * (1 - $part) }
                    Mix $start[$stream] $anchor5[$stream] $part
                } else {
                    $part = [decimal]($y - 5) / 5
                    if ($stream -eq 4) { $part *= $part }
                    if ($end -eq 10) { $part = [decimal]'0.80' * $part + [decimal]'0.20' * (1 - (1 - $part) * (1 - $part)) }
                    Mix $anchor5[$stream] $anchor10[$stream] $part
                }
                }
            }
            # Ads: monetize eligible volume at a fixed-index yield with a cyclical reset.
            $adPrice = $terms.AdYield
            $adVolume = $activities[0]
            if ($y -eq 3) { $adPrice *= (1 - $inputs.AdTrough) }
            if ($y -eq 4) { $adPrice *= (1 - $inputs.AdTrough / 3) }
            # Cloud: quantity of installed accelerator equivalents x utilization x yield,
            # plus external platform software and implementation.
            $cloudSoftware = $activities[5]
            $yieldFactor = $terms.CloudYield
            $util = $terms.Utilization
            $computeUnits = $activities[1]
            # Other is external after elimination. iQIYI units are paid member-months.
            $iqYield = $terms.IqYield
            $iqMemberMonths = $activities[3]
            $iqAdsAndLicense = $activities[7]
            $ads = $adVolume * $adPrice / $fx
            $cloud = ($computeUnits * $util * $yieldFactor + $cloudSoftware) / $fx
            $other = ($activities[2] * $terms.AppYield + $activities[6]) / $fx
            $iq = ($iqMemberMonths * $iqYield + $iqAdsAndLicense) / $fx
            $rides = $activities[4]
            $auto = $rides * 20 / $fx
            $revenue = $ads + $cloud + $other + $iq + $auto
            $previousAmounts = @(($adVolume * $terms.AdYield), ($cloud * $fx), ($other * $fx), ($iq * $fx), $rides)

            $testedYear = $y
            if ($Hold -and $y -gt $case.Fade) { $testedYear = $case.Fade }
            $progress = [decimal]($testedYear - 1) / ($end - 1)
            $ramp = [decimal]($testedYear - 1) / 4
            if ($ramp -gt 1) { $ramp = [decimal]1 }
            $retains = $case.Policy -eq 'Retain'
            $tac = Mix ([decimal]'0.115') ([decimal]'0.135') $progress
            $adSales = (Mix ([decimal]'0.235') ([decimal]'0.215') $ramp) + [decimal]'0.012' * $progress
            $adResearch = Mix ([decimal]'0.17') ([decimal]'0.145') $ramp
            $adServe = Mix ([decimal]'0.225') $inputs.AdServing $progress
            if (-not $retains) {
                $tac += [decimal]'0.035' * $ramp
                $adSales += [decimal]'0.055' * $ramp
                $adResearch += [decimal]'0.015' * $ramp
            }
            $cloudCashDelivery = Mix ([decimal]'0.655') $inputs.CloudDelivery $progress
            $cloudSupport = Mix ([decimal]'0.155') ([decimal]'0.092') $ramp
            if ($case.Cloud -eq 'Scale') {
                $cloudCashDelivery -= [decimal]'0.022' * $ramp
                $cloudSupport -= [decimal]'0.012' * $ramp
            }
            if ($id -eq 'F' -and $y -gt 1) {
                $adResearch += [decimal]'0.06' * (1 - $progress)
                $cloudSupport += [decimal]'0.06' * (1 - $progress)
            }
            $otherOperating = Mix ([decimal]'0.875') ([decimal]'0.835') $progress
            $iqContent = Mix ([decimal]'0.595') $inputs.ContentRatio $progress
            $iqDelivery = Mix ([decimal]'0.385') ([decimal]'0.335') $progress
            $autoCostPerRide = Mix ([decimal]22) $inputs.AutoCost $progress
            $cashLikeCosts = $ads * ($tac + $adSales + $adResearch + $adServe) + $cloud * ($cloudCashDelivery + $cloudSupport) +
                $other * $otherOperating + $iq * $iqDelivery + $rides * $autoCostPerRide / $fx
            # SBC is expensed separately and retained in owner cash flow.
            $sbc = ($ads + $cloud + $other + $auto) * (Mix ([decimal]'0.026') ([decimal]'0.022') $progress) + $iq * [decimal]'0.009'
            $adDaRatio = Mix ([decimal]'0.055') ([decimal]'0.04') $progress
            $cloudDaRatio = Mix ([decimal]'0.19') ([decimal]'0.205') $progress
            $otherDaRatio = [decimal]'0.060'
            $iqFixedDa = $iq * [decimal]'0.017'
            $autoDaRatio = Mix ([decimal]'0.27') ([decimal]'0.11') $progress
            $fixedDa = $ads * $adDaRatio + $cloud * $cloudDaRatio + $other * $otherDaRatio + $iqFixedDa + $auto * $autoDaRatio
            $contentDa = $iq * ($iqContent - [decimal]'0.05')
            $contentServices = $iq * [decimal]'0.05'
            $ebit = $revenue - $cashLikeCosts - $sbc - $fixedDa - $contentDa - $contentServices
            $iqEbit = $iq - $iq * ($iqDelivery + $iqContent + [decimal]'0.009') - $iqFixedDa
            $taxRate = Mix ([decimal]'0.185') $inputs.Tax $progress
            $iqInterest = $iqDebt * $baseInterestIq
            $nonIqRate = Mix ([decimal]'0.027') $inputs.Interest $progress
            if ($id -eq 'F' -and $y -gt 1) { $nonIqRate += [decimal]'0.0225' }
            $interest = ($debt - $iqDebt) * $nonIqRate + $iqInterest
            $reportedPretax = $ebit - $interest
            $tax = [decimal]0
            if ($reportedPretax -gt 0) { $tax = $reportedPretax * $taxRate }
            # Losses in iQIYI do not shelter an otherwise profitable parent.
            if ($iqInterest -gt $iqEbit -and $reportedPretax -gt 0) { $tax += ($iqInterest - $iqEbit) * $taxRate }
            $iqTax = [decimal]0
            if ($iqEbit -gt $iqInterest) { $iqTax = ($iqEbit - $iqInterest) * $taxRate }
            $ni = $reportedPretax - $tax
            $iqNi = $iqEbit - $iqInterest - $iqTax
            $niCommon = $ni - $iqOutside * $iqNi
            $adCapex = Mix ([decimal]'0.105') ([decimal]'0.050') $progress
            $cloudCapex = Mix $inputs.UpfrontCloud $inputs.CloudCapex $progress
            $otherCapex = Mix ([decimal]'0.11') ([decimal]'0.065') $progress
            $autoCapex = Mix ([decimal]'0.46') ([decimal]'0.14') $progress
            $iqCapex = $iq * [decimal]'0.018'
            $capex = $ads * $adCapex + $cloud * $cloudCapex + $other * $otherCapex + $iqCapex + $auto * $autoCapex
            $cashContent = $contentDa * (Mix ([decimal]'0.96') ([decimal]1.02) $progress)
            $software = ($cloud + $other) * (Mix ([decimal]'0.009') ([decimal]'0.005') $progress)
            $otherInvestment = $cashContent + $software
            $da = $fixedDa + $contentDa
            $nextWcAssets = $workingCash * (Mix 1 ($revenue / ([decimal]126.947 / $fx)) $ramp) + $ads * [decimal]'0.19' + $cloud * ([decimal]'0.17' + $inputs.CloudReceivables) + $other * [decimal]'0.24' + $iq * [decimal]'0.20' + $auto * [decimal]'0.13'
            $nextWcLiab = $ads * [decimal]'0.25' + $cloud * [decimal]'0.17' + $other * [decimal]'0.15' + $iq * [decimal]'0.38' + $auto * [decimal]'0.10'
            if ($y -lt 5 -and ($id -ne 'F' -or $y -eq 1)) {
                $nextWcAssets += ($assetsAtStart - $workingCash - ($ads * [decimal]'0.19' + $cloud * ([decimal]'0.17' + $inputs.CloudReceivables) + $other * [decimal]'0.24' + $iq * [decimal]'0.20' + $auto * [decimal]'0.13')) * (1 - $ramp) * [decimal]'0.80'
                $nextWcLiab += ($liabilitiesAtStart - $nextWcLiab) * (1 - $ramp) * [decimal]'0.80'
            }
            if ($Hold -and $y -gt $case.Fade) {
                $lastReal = $rows[$case.Fade - 1]
                $ebit = $revenue * $lastReal.Margin
                $capex = $revenue * $lastReal.Capex / $lastReal.Revenue
                $newDa = $revenue * $lastReal.DA / $lastReal.Revenue
                $fixedDa = $newDa - $contentDa
                $da = $newDa
                $nextWcAssets = $revenue * $lastReal.WcAssets / $lastReal.Revenue
                $nextWcLiab = $revenue * $lastReal.WcLiab / $lastReal.Revenue
                $holdPreTax = $ebit - $interest
                $tax = [decimal]0
                if ($holdPreTax -gt 0) { $tax = $holdPreTax * $taxRate }
                if ($iqInterest -gt $iqEbit -and $holdPreTax -gt 0) { $tax += ($iqInterest - $iqEbit) * $taxRate }
                $ni = $holdPreTax - $tax
                $niCommon = $ni - $iqOutside * $iqNi
            }
            $wcNext = $nextWcAssets - $nextWcLiab
            $wcInvestment = $wcNext - $wc
            $iqWcInvestment = [decimal]0
            if ($y -gt 1 -and $liqFactor -eq 1) { $iqWcInvestment = ($iq - $previousIq) * [decimal](-.18) }
            if ($y -eq 1) { $iqWcInvestment = ($iq - [decimal]25.3 / $fx) * [decimal](-.18) }
            $net = $capex - $da + $wcInvestment + $otherInvestment
            $iqNet = $iqCapex - $iqFixedDa - $contentDa + $cashContent + $iqWcInvestment
            $borrowing = $financeShare * $net - $forcedPay
            $iqBorrowing = $financeShare * $iqNet
            $cashFlow = $ni + $borrowing - $net
            $owner = $niCommon + $borrowing - $net + $iqOutside * ($iqNet - $iqBorrowing)
            $debt += $borrowing
            $iqDebt += $iqBorrowing
            $intangAmort = ($ads + $cloud + $other) * [decimal]'0.006'
            $plant += $capex - ($fixedDa - $intangAmort)
            $content += $cashContent - $contentDa
            $intangible += $software - $intangAmort
            $wc = $wcNext
            $equity += $ni - $cashFlow
            $capital = $wc + $plant + $content + $intangible
            $check = $capital - $debt - $equity
            if ([math]::Abs($check) -gt [decimal]'0.000000001') { throw "Balance failed for $id / $y / $check" }
            if ($plant -lt 0 -or $content -lt 0 -or $debt -lt 0 -or $iqDebt -lt 0) { throw "Negative stock for $id / $y" }
            $discount *= (1 + $rate)
            $pv += $owner / $discount
            $growth = $revenue / ([decimal]126.947 / $fx) - 1
            if ($y -gt 1) { $growth = $revenue / $previousRevenue - 1 }
            $margin = $ebit / $revenue
            $rows.Add([pscustomobject][ordered]@{
                ID=$id; Year=$y; Date=$valuationDate.AddYears($y).ToString('yyyy-MM-dd'); Ads=$ads; Cloud=$cloud; Other=$other; iQIYI=$iq; Auto=$auto; Revenue=$revenue; Growth=$growth; AdsPaidIndex=$adVolume; AdsYield=$adPrice
                CloudUnitsIndex=$computeUnits; CloudUtil=$util; CloudYield=$yieldFactor; CloudSoftware=$cloudSoftware/$fx; IQMemberMonths=$iqMemberMonths; IQYield=$iqYield/$fx; Rides=$rides
                CashLikeCosts=$cashLikeCosts; SBC=$sbc; FixedDA=$fixedDa; ContentDA=$contentDa; EBITDA=$ebit+$da; EBIT=$ebit; Margin=$margin; Interest=$interest; Tax=$tax; NetIncome=$ni; IQNetIncome=$iqNi; NetIncomeCommon=$niCommon
                DA=$da; Capex=$capex; WCInvestment=$wcInvestment; CashContent=$cashContent; Software=$software; OtherInvestment=$otherInvestment; NetInvestment=$net; Borrowing=$borrowing; IQNetInvestment=$iqNet; IQBorrowing=$iqBorrowing; MinorityCash=$cashFlow-$owner; OwnerCF=$owner; DFactor=1/$discount; PV=$owner/$discount
                WcAssets=$nextWcAssets; WcLiab=$nextWcLiab; Wc=$wc; Plant=$plant; Content=$content; IntangiblesEtc=$intangible; InvestedCapital=$capital; Debt=$debt; Equity=$equity; Balance=$check
                LostCapital=$writeOff; DebtExit=$debtExit; ForcedPay=$forcedPay
            })
            $previousRevenue = $revenue
            $previousIq = $iq
        }

        $g = $inputs.LongGrowth
        $returnNew = $rate
        $terminalRev = $revenue * (1 + $g)
        $terminalEbit = $ebit * (1 + $g)
        $terminalIqEbit = $iqEbit * (1 + $g)
        $terminalInterestIq = $iqDebt * $baseInterestIq
        $terminalInterest = ($debt - $iqDebt) * $nonIqRate + $terminalInterestIq
        $terminalTax = [decimal]0
        if ($terminalEbit -gt $terminalInterest) { $terminalTax = ($terminalEbit - $terminalInterest) * $taxRate }
        $terminalIqTax = [decimal]0
        if ($terminalIqEbit -gt $terminalInterestIq) { $terminalIqTax = ($terminalIqEbit - $terminalInterestIq) * $taxRate }
        if ($terminalIqEbit -lt $terminalInterestIq -and $terminalEbit -gt $terminalInterest) {
            $terminalTax += ($terminalInterestIq - $terminalIqEbit) * $taxRate
        }
        $terminalIqNI = $terminalIqEbit - $terminalInterestIq - $terminalIqTax
        $terminalNI = $terminalEbit - $terminalInterest - $terminalTax - $iqOutside * $terminalIqNI
        $nopat = ($terminalEbit - $iqOutside * $terminalIqEbit) * (1 - $taxRate)
        $terminalNet = ($g / $returnNew) * $nopat
        $terminalBorrow = $financeShare * $terminalNet
        $terminalFlow = $terminalNI - $terminalNet + $terminalBorrow
        $tv = $terminalFlow / ($rate - $g)
        $tvPV = $tv / $discount
        $unfloored = ($pv + $tvPV + $thisExcess) / $shares
        $value = $unfloored
        if ($value -lt 0) { $value = [decimal]0 }
        $weighted += $case.P * $value
        $outputs[$id] = [pscustomobject][ordered]@{
            Value=$value; Unfloored=$unfloored; ExplicitPV=$pv; TVPV=$tvPV; Excess=$thisExcess; TV=$tv; TerminalRevenue=$terminalRev; TerminalEBIT=$terminalEbit
            TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNI=$terminalNI; TerminalNOPAT=$nopat; TerminalNet=$terminalNet; TerminalBorrow=$terminalBorrow
            TerminalFlow=$terminalFlow; Rate=$rate; R=$returnNew; G=$g; FinanceShare=$financeShare; End=$rows[-1]; P5=$rows[4].Revenue; P10=$rows[9].Revenue; EquityOpen=$openingEquity
            Rows=$rows
        }
    }
    [pscustomobject]@{Cases=$outputs; Weighted=$weighted; L=$l; IC=$bookCapital; Excess=$excess; CashChange=$valuationCashChange; OpCash=$workingCash; Wc0=$wcAtStart; Plant0=$plantAtStart; Other0=$intangAtStart; StakeNci=$otherNciRmb/$fx}
}

$probability = [decimal]0
foreach ($case in $cases.Values) { $probability += $case.P }
if ($probability -ne 1) { throw 'Probabilities do not sum to 1' }
$smallDiscount = [decimal]1
foreach ($year in 1..2) { $smallDiscount *= [decimal]1.10 }
if ([decimal]121 / $smallDiscount -ne 100) { throw 'Discount calculation failed' }

$result = Hypothesis $base $r
$lower = Hypothesis $base ($r - [decimal]'0.01')
$higher = Hypothesis $base ($r + [decimal]'0.01')
$noNew = Hypothesis $base $r -NoNew
$hold = Hypothesis $base $r -Hold
'r={0:P2} | date={1:yyyy-MM-dd} | ADS bn={2} | excess={3:F4} | L={4:P4} | IC={5:F4} | cash roll={6:F4} | Wc0={7:F4} | Plant0={8:F4} | Other0={9:F4} | non-iQIYI NCI={10:F4}' -f $r,$valuationDate,$shares,$result.Excess,$result.L,$result.IC,$result.CashChange,$result.Wc0,$result.Plant0,$result.Other0,$result.StakeNci
foreach ($id in $cases.Keys) {
    $value = $result.Cases[$id]
    '{0}  {1:P0}  {2:F2} (raw {3:F2})  explicit {4:F3}  term PV {5:F3}  excess {6:F3}  sensitivity {7:F2}/{8:F2}/{9:F2}/{10:F2}' -f $id,$cases[$id].P,$value.Value,$value.Unfloored,$value.ExplicitPV,$value.TVPV,$value.Excess,$lower.Cases[$id].Value,$higher.Cases[$id].Value,$noNew.Cases[$id].Value,$hold.Cases[$id].Value
    if ($cases[$id].Years -gt 0) {
        '  P5 {0:F2}, P10 {1:F2}, final margin {2:P2}, growth {3:P2}; terminal rev {4:F3}, EBIT {5:F3}, int {6:F3}, taxes {7:F3}, NI {8:F3}, NOPAT {9:F3}, net inv {10:F3}, bor {11:F3}, flow {12:F3}, TV {13:F3}' -f $value.P5,$value.P10,$value.End.Margin,$value.End.Growth,$value.TerminalRevenue,$value.TerminalEBIT,$value.TerminalInterest,$value.TerminalTax,$value.TerminalNI,$value.TerminalNOPAT,$value.TerminalNet,$value.TerminalBorrow,$value.TerminalFlow,$value.TV
    }
}
'Weighted {0:F4}; sensitivity {1:F4}/{2:F4}/{3:F4}/{4:F4}' -f $result.Weighted,$lower.Weighted,$higher.Weighted,$noNew.Weighted,$hold.Weighted

if ($Rank) {
    $impacts = foreach ($key in $range.Keys) {
        $loInput = $base.Clone()
        $hiInput = $base.Clone()
        $loInput[$key] = [decimal]$range[$key][0]
        $hiInput[$key] = [decimal]$range[$key][1]
        $loResult = Hypothesis $loInput $r
        $hiResult = Hypothesis $hiInput $r
        [pscustomobject]@{Input=$key; Base=$base[$key]; Low=$loInput[$key]; High=$hiInput[$key]; ValueLow=[decimal]::Round($loResult.Weighted,4); ValueHigh=[decimal]::Round($hiResult.Weighted,4); Span=[math]::Abs($hiResult.Weighted-$loResult.Weighted)}
    }
    $sorted = $impacts | Sort-Object Span -Descending
    $sorted | Format-Table -AutoSize
    if ($WriteSchedules) { $sorted | Export-Csv (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv') -NoTypeInformation }
}

if ($WriteSchedules) {
    $schedules = foreach ($id in $cases.Keys) {
        if ($cases[$id].Years -gt 0) { $result.Cases[$id].Rows }
    }
    $schedules | Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
    $report = foreach ($id in $cases.Keys) {
        if ($cases[$id].Years -eq 0) { continue }
        "### $id $($cases[$id].Name)"
        ''
        '| P | Ads | Cloud | Other | iQIYI | Rides | Sales | EBIT % | NI common | D&A | Capex | WC inv. | Other inv. | Borrowing | Owner CF |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $result.Cases[$id].Rows) {
            '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:P1} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} |' -f $row.Year,$row.Ads,$row.Cloud,$row.Other,$row.iQIYI,$row.Auto,$row.Revenue,$row.Margin,$row.NetIncomeCommon,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvestment,$row.Borrowing,$row.OwnerCF
        }
        ''
        '| P | Operating WC | Plant | Content | Other assets net | Invested capital | Debt | Operating book equity |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $result.Cases[$id].Rows) {
            '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} |' -f $row.Year,$row.Wc,$row.Plant,$row.Content,$row.IntangiblesEtc,$row.InvestedCapital,$row.Debt,$row.Equity
        }
        ''
    }
    $report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-outcome-schedules.md') -Encoding utf8
}

