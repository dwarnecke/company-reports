# QXO stage 06 review: independent post-refute/compare recomputation as of 2026-11-09.
# Amounts are USD millions except per-share values and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load only the previously recorded drivers and constants. The review below uses
# a separate model function and does not consume the prior calculated schedules.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Review-Round2([decimal]$Value) { [decimal]::Round($Value, 2) }
function Review-Abs([decimal]$Value) { if ($Value -lt 0) { -$Value } else { $Value } }
function Review-Max0([decimal]$Value) { if ($Value -gt 0) { $Value } else { Dec '0' } }

# Required known calculation test.
[decimal]$reviewKnown = (Dec '7') * (Dec '6') - (Dec '2')
if ($reviewKnown -ne (Dec '40')) { throw 'Review known arithmetic test failed.' }

$valuationDate = [datetime]'2026-11-09'
$periodEnds = @(1..10 | ForEach-Object { $valuationDate.AddYears($_).ToString('yyyy-MM-dd') })
$benchmarkOrganicGrowth = Arr @('-0.04','-0.01','0.02','0.03','0.03','0.03','0.025','0.025','0.02','0.02')

function Review-Model($Scenario, [bool]$CorrectPeriodOne, [bool]$CapO4TerminalAtR) {
    [decimal[]]$segment = @($openingSegments[0], $openingSegments[1], $openingSegments[2])
    [decimal[]]$organicSegment = @($openingSegments[0], $openingSegments[1], $openingSegments[2])
    [decimal]$nwc = $openingNwc
    [decimal]$netPpe = $openingNetPpe
    [decimal]$otherAssets = $openingOtherAssets
    [decimal]$debt = $openingDebt
    [decimal]$discountFactor = Dec '1'
    [decimal]$explicitPv = Dec '0'
    [decimal]$cumulativeAcquiredRevenue = Dec '0'
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        if ($Scenario.DistressPeriod -gt 0 -and $period -gt $Scenario.DistressPeriod) {
            $rows += [pscustomobject][ordered]@{ Period=$period; End=$periodEnds[$i]; Applicable=$false }
            continue
        }

        [decimal]$acquiredRevenue = $Scenario.AcquiredRevenue[$i]
        [decimal[]]$acquiredBySegment = @(
            ($acquiredRevenue * (Dec '0.25'))
            ($acquiredRevenue * (Dec '0.55'))
            ($acquiredRevenue * (Dec '0.20'))
        )
        [decimal]$priorOrganicRevenue = $organicSegment[0] + $organicSegment[1] + $organicSegment[2]
        [decimal]$revenue = Dec '0'
        [decimal]$currentPerimeterRevenue = Dec '0'

        for ($s = 0; $s -lt 3; $s++) {
            [decimal]$growthFactor = ((Dec '1') + $Scenario.Price[$s][$i]) * ((Dec '1') + $Scenario.Volume[$s][$i])
            if ($period -eq 1 -and $CorrectPeriodOne) {
                [decimal]$knownWeight = (Dec '0.25') * (Dec '52') / (Dec '92')
                [decimal]$futureWeight = (Dec '1') - $knownWeight
                [decimal]$mixedFactor = $knownWeight + $futureWeight * $growthFactor
                $segment[$s] = $segment[$s] * $mixedFactor + $acquiredBySegment[$s]
                $organicSegment[$s] = $organicSegment[$s] * $mixedFactor
            } else {
                $segment[$s] = $segment[$s] * $growthFactor + $acquiredBySegment[$s]
                $organicSegment[$s] = $organicSegment[$s] * $growthFactor
            }
            $revenue += $segment[$s]
            $currentPerimeterRevenue += $organicSegment[$s]
        }
        [decimal]$organicGrowth = $currentPerimeterRevenue / $priorOrganicRevenue - (Dec '1')
        $cumulativeAcquiredRevenue += $acquiredRevenue

        [decimal]$ebitda = $revenue * $Scenario.EbitdaMargin[$i]
        [decimal]$sbc = $revenue * $Scenario.SbcMargin[$i]
        [decimal]$integration = $revenue * $Scenario.IntegrationMargin[$i]
        [decimal]$depreciation = $revenue * $Scenario.DepMargin[$i]
        [decimal]$amortization = $revenue * $Scenario.AmortMargin[$i]
        [decimal]$da = $depreciation + $amortization
        [decimal]$ebit = $ebitda - $sbc - $integration - $da
        [decimal]$interest = $debt * $Scenario.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = Dec '0'
        if ($pretax -gt 0) { $tax = $pretax * $Scenario.TaxRate[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$capex = $revenue * $Scenario.CapexMargin[$i]
        [decimal]$newNwc = $revenue * $Scenario.NwcRatio[$i]
        [decimal]$wcInvestment = $newNwc - $nwc
        [decimal]$otherReinvestment = $acquiredRevenue # recorded model assumption: 1.0x acquired sales
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $leverage * $netInvestment
        [decimal]$ownerCashPreBorrow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$ownerCash = $ownerCashPreBorrow + $netBorrowing

        $debt += $netBorrowing
        $netPpe += $capex - $depreciation
        $otherAssets += $otherReinvestment - $amortization
        $nwc = $newNwc
        [decimal]$investedCapital = $operatingCash + $nwc + $netPpe + $otherAssets
        [decimal]$operatingEquity = $investedCapital - $debt
        [decimal]$balanceDifference = $investedCapital - ($debt + $operatingEquity)
        if ((Review-Abs $balanceDifference) -gt (Dec '0.000000000000000001')) {
            throw "Review balance sheet failed for $($Scenario.Id) P${period}: $balanceDifference"
        }
        [decimal]$nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ((Dec '1') - $Scenario.TaxRate[$i]) }
        [decimal]$currentPerimeterEbitda = $currentPerimeterRevenue * $Scenario.EbitdaMargin[$i]
        $discountFactor *= ((Dec '1') + $r)
        [decimal]$pv = $ownerCash / $discountFactor
        $explicitPv += $pv

        $rows += [pscustomobject][ordered]@{
            Period=$period; End=$periodEnds[$i]; Applicable=$true
            Revenue=$revenue; OrganicGrowth=$organicGrowth
            CumulativeAcquiredRevenue=$cumulativeAcquiredRevenue
            CurrentPerimeterRevenue=$currentPerimeterRevenue
            CurrentPerimeterEBITDA=$currentPerimeterEbitda
            EBITDA=$ebitda; EbitdaMargin=$Scenario.EbitdaMargin[$i]
            NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCashPreBorrow=$ownerCashPreBorrow
            OwnerCash=$ownerCash; NWC=$nwc; Debt=$debt
            InvestedCapital=$investedCapital; OperatingEquity=$operatingEquity
            NOPAT=$nopat; DiscountFactor=$discountFactor; PV=$pv
        }
    }

    if ($Scenario.DistressPeriod -gt 0) {
        [decimal]$unflooredDistressEquity = $explicitPv + $excessAssets
        return [pscustomobject][ordered]@{
            Id=$Scenario.Id; Rows=$rows; ExplicitPV=$explicitPv; Terminal=$null
            TerminalPV=(Dec '0'); EquityUnfloored=$unflooredDistressEquity
            EquityValue=(Review-Max0 $unflooredDistressEquity)
            PerShare=(Review-Max0 $unflooredDistressEquity) / $shares
        }
    }

    $last = $rows[-1]
    [decimal]$g = $Scenario.TerminalGrowth
    [decimal]$revenue11 = $last.Revenue * ((Dec '1') + $g)
    [decimal]$ebitda11 = $revenue11 * $Scenario.EbitdaMargin[9]
    [decimal]$sbc11 = $revenue11 * $Scenario.SbcMargin[9]
    [decimal]$integration11 = $revenue11 * $Scenario.IntegrationMargin[9]
    [decimal]$depreciation11 = $revenue11 * $Scenario.DepMargin[9]
    [decimal]$amortization11 = $revenue11 * $Scenario.AmortMargin[9]
    [decimal]$da11 = $depreciation11 + $amortization11
    [decimal]$ebit11 = $ebitda11 - $sbc11 - $integration11 - $da11
    [decimal]$nopat11 = $ebit11 * ((Dec '1') - $Scenario.TaxRate[9])
    [decimal]$interest11 = $last.Debt * $Scenario.InterestRate[9]
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = Dec '0'
    if ($pretax11 -gt 0) { $tax11 = $pretax11 * $Scenario.TaxRate[9] }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$capex11 = $revenue11 * $Scenario.CapexMargin[9]
    [decimal]$nwc11 = $revenue11 * $Scenario.NwcRatio[9]
    [decimal]$wcInvestment11 = $nwc11 - $last.NWC
    [decimal]$terminalNetInvestment = $last.InvestedCapital * $g
    if ($Scenario.Id -eq 'O3' -or $Scenario.Id -eq 'O5' -or ($Scenario.Id -eq 'O4' -and $CapO4TerminalAtR)) {
        [decimal]$minimumInvestmentAtR = $nopat11 * $g / $r
        if ($minimumInvestmentAtR -gt $terminalNetInvestment) { $terminalNetInvestment = $minimumInvestmentAtR }
    }
    [decimal]$otherReinvestment11 = $terminalNetInvestment - ($capex11 - $da11 + $wcInvestment11)
    [decimal]$netBorrowing11 = $leverage * $terminalNetInvestment
    [decimal]$ownerCash11 = $netIncome11 + $da11 - $capex11 - $wcInvestment11 - $otherReinvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCash11 / ($r - $g)
    [decimal]$terminalPv = $terminalValue / $last.DiscountFactor
    [decimal]$equityUnfloored = $explicitPv + $terminalPv + $excessAssets
    [decimal]$equityValue = Review-Max0 $equityUnfloored
    [decimal]$terminalRonic = $nopat11 * $g / $terminalNetInvestment

    [pscustomobject][ordered]@{
        Id=$Scenario.Id; Rows=$rows; ExplicitPV=$explicitPv
        Terminal=[pscustomobject][ordered]@{
            Revenue=$revenue11; EBITDA=$ebitda11; NetIncome=$netIncome11; DA=$da11
            Capex=$capex11; WCInvestment=$wcInvestment11
            OtherReinvestment=$otherReinvestment11; NetInvestment=$terminalNetInvestment
            NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11; NOPAT=$nopat11
            RONIC=$terminalRonic; Growth=$g; Value=$terminalValue
        }
        TerminalPV=$terminalPv; EquityUnfloored=$equityUnfloored
        EquityValue=$equityValue; PerShare=$equityValue / $shares
    }
}

$reviewOriginal = [ordered]@{}
$reviewTimingOnly = [ordered]@{}
$reviewFinal = [ordered]@{}
foreach ($scenario in $scenarios) {
    $reviewOriginal[$scenario.Id] = Review-Model $scenario $false $false
    $reviewTimingOnly[$scenario.Id] = Review-Model $scenario $true $false
    $reviewFinal[$scenario.Id] = Review-Model $scenario $true $true
}

# Independently compare the reconstructed values with the post-refute values.
$postRefuteValues = [ordered]@{ O1=(Dec '0.00'); O2=(Dec '0.00'); O3=(Dec '10.69'); O4=(Dec '15.17'); O5=(Dec '9.14') }
foreach ($id in $postRefuteValues.Keys) {
    if ((Review-Round2 $reviewFinal[$id].PerShare) -ne $postRefuteValues[$id]) {
        throw "Post-refute value mismatch for $id"
    }
}

# Reproduce the changes in sequence.
$r1Effects = [ordered]@{}
foreach ($scenario in $scenarios) {
    $id = $scenario.Id
    $r1Effects[$id] = $reviewTimingOnly[$id].PerShare - $reviewOriginal[$id].PerShare
}
[decimal]$r2O4Effect = $reviewFinal['O4'].PerShare - $reviewTimingOnly['O4'].PerShare
[decimal]$weightedOriginal = Dec '0'
[decimal]$weightedTimingOnly = Dec '0'
[decimal]$weightedFinalRaw = Dec '0'
foreach ($scenario in $scenarios) {
    $weightedOriginal += $scenario.Probability * $reviewOriginal[$scenario.Id].PerShare
    $weightedTimingOnly += $scenario.Probability * $reviewTimingOnly[$scenario.Id].PerShare
    $weightedFinalRaw += $scenario.Probability * $reviewFinal[$scenario.Id].PerShare
}

# Partition checks using the corrected schedules and the already-recorded benchmark.
function Review-Partition($Scenario, $Model) {
    [decimal]$cumulativePeerDelta = Dec '0'
    $weakPrior = $false
    $earlyOutgrowth = 0
    $lateOutgrowth = 0
    $lateCash = 0
    $erosionFirstPass = 0
    foreach ($row in @($Model.Rows | Where-Object { $_.Applicable })) {
        $i = $row.Period - 1
        $cumulativePeerDelta += $row.OrganicGrowth - $benchmarkOrganicGrowth[$i]
        $weak = ($cumulativePeerDelta -le (Dec '-0.05') -and $row.EbitdaMargin -lt (Dec '0.09'))
        if ($row.Period -ge 3 -and $weakPrior -and $weak -and $erosionFirstPass -eq 0) { $erosionFirstPass = $row.Period }
        $weakPrior = $weak
        $outgrowth = $row.OrganicGrowth -gt $benchmarkOrganicGrowth[$i]
        if ($row.Period -ge 2 -and $row.Period -le 4 -and $outgrowth) { $earlyOutgrowth++ }
        if ($row.Period -ge 5 -and $outgrowth) { $lateOutgrowth++ }
        if ($row.Period -ge 5 -and ($row.OwnerCashPreBorrow / $row.Revenue) -ge (Dec '0.05')) { $lateCash++ }
    }
    $p4 = $Model.Rows[3]
    [decimal]$p4AcquiredEbitda = Dec '0'
    [bool]$acquisitionPassP4 = $false
    if ($p4.Applicable) {
        $p4AcquiredEbitda = $p4.CumulativeAcquiredRevenue * $Scenario.EbitdaMargin[3]
        $acquisitionPassP4 = ($p4.CumulativeAcquiredRevenue -ge (Dec '5000') -or $p4AcquiredEbitda -ge (Dec '500'))
    }
    [bool]$platformPass = $false
    if ($p4.Applicable) {
        $platformPass = (
            $p4.CurrentPerimeterEBITDA -ge (Dec '3500') -and
            ($p4.OwnerCashPreBorrow / $p4.Revenue) -ge (Dec '0.05') -and
            $lateCash -ge 4 -and $earlyOutgrowth -ge 2 -and $lateOutgrowth -ge 3
        )
    }
    [pscustomobject][ordered]@{
        Id=$Scenario.Id; ErosionFirstPass=$erosionFirstPass
        P4CumulativeAcquiredRevenue=if ($p4.Applicable) { $p4.CumulativeAcquiredRevenue } else { $null }
        P4AcquiredEBITDA=if ($p4.Applicable) { $p4AcquiredEbitda } else { $null }
        AcquisitionPassP4=$acquisitionPassP4
        P4CurrentPerimeterEBITDA=if ($p4.Applicable) { $p4.CurrentPerimeterEBITDA } else { $null }
        P4PreBorrowMargin=if ($p4.Applicable) { $p4.OwnerCashPreBorrow / $p4.Revenue } else { $null }
        EarlyOutgrowthCount=$earlyOutgrowth; LateOutgrowthCount=$lateOutgrowth
        LateCashCount=$lateCash; PlatformPass=$platformPass
    }
}
$partitionChecks = @{}
foreach ($scenario in $scenarios) { $partitionChecks[$scenario.Id] = Review-Partition $scenario $reviewFinal[$scenario.Id] }
if ($partitionChecks['O2'].ErosionFirstPass -ne 4) { throw 'O2 erosion resolution no longer occurs in P4.' }
if (-not $partitionChecks['O3'].AcquisitionPassP4) { throw 'O3 acquisition EBITDA test does not pass in P4.' }
if (-not $partitionChecks['O4'].PlatformPass) { throw 'O4 platform tests fail after correction.' }
if ($partitionChecks['O5'].AcquisitionPassP4 -or $partitionChecks['O5'].PlatformPass) { throw 'O5 is no longer the residual path.' }

# O5 description check from the recalculated schedule.
[decimal]$o5AverageOwnerCashMargin = Dec '0'
foreach ($row in $reviewFinal['O5'].Rows) { $o5AverageOwnerCashMargin += $row.OwnerCash / $row.Revenue }
$o5AverageOwnerCashMargin /= (Dec '10')
[decimal]$o5P10OwnerCashMargin = $reviewFinal['O5'].Rows[9].OwnerCash / $reviewFinal['O5'].Rows[9].Revenue
[decimal]$o5P10PreBorrowMargin = $reviewFinal['O5'].Rows[9].OwnerCashPreBorrow / $reviewFinal['O5'].Rows[9].Revenue

# Final outcome table and weighted value use per-outcome values rounded to cents,
# exactly as the requested outcomes.json will record them.
$descriptions = [ordered]@{
    O1='A financing or liquidity break causes restructuring, default, or another capital reset before the operating plan can create value for common shareholders.'
    O2='Absent a capital reset, two consecutive periods of company-specific integration damage or material relative underperformance with sub-9% adjusted EBITDA margin produce persistently weak owner cash and halt growth M&A.'
    O3='Absent a capital reset or integration erosion, post-valuation acquisitions add at least $5 billion of revenue, $500 million of annualized adjusted EBITDA, or one deal of at least 20% of immediately preceding revenue or assets.'
    O4='Absent the first three outcomes, the current perimeter reaches at least $3.5 billion of adjusted EBITDA by period 4, clears the owner-cash and organic-outgrowth tests, and sustains cash conversion.'
    O5='QXO remains a going concern without the capital-reset, integration-erosion, material-acquisition, or platform-breakthrough conditions, while achieving moderate distribution improvement and smaller tuck-ins.'
}
$names = [ordered]@{ O1='Capital Reset'; O2='Integration Erosion'; O3='Acquisition Expansion'; O4='Platform Breakthrough'; O5='Durable Distribution' }
$finalOutcomes = @()
foreach ($scenario in $scenarios) {
    $id = $scenario.Id
    $finalOutcomes += [pscustomobject][ordered]@{
        id=$id; name=$names[$id]; description=$descriptions[$id]
        probability=[decimal]$scenario.Probability
        fair_value=[decimal](Review-Round2 $reviewFinal[$id].PerShare)
    }
}
[decimal]$probabilitySum = Dec '0'
[decimal]$weightedFromTable = Dec '0'
foreach ($outcome in $finalOutcomes) {
    $probabilitySum += $outcome.probability
    $weightedFromTable += $outcome.probability * $outcome.fair_value
}
if ((Review-Abs ($probabilitySum - (Dec '1'))) -gt (Dec '0.000000001')) { throw 'Final probability sum failed.' }
if ((Review-Round2 $weightedFromTable) -ne (Dec '8.22')) { throw 'Final weighted table value failed.' }

$json = $finalOutcomes | ConvertTo-Json -Depth 4
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed -isnot [System.Array]) { $parsed = @($parsed) }
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
$uniqueIds = @($parsed.id | Sort-Object -Unique)
if ($uniqueIds.Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
foreach ($item in $parsed) {
    if ($item.probability -is [string] -or $item.fair_value -is [string]) { throw "JSON numeric type failed for $($item.id)." }
    $match = @($finalOutcomes | Where-Object { $_.id -eq $item.id })[0]
    if ([decimal]$item.probability -ne $match.probability -or [decimal]$item.fair_value -ne $match.fair_value) {
        throw "JSON/table mismatch for $($item.id)."
    }
}

"KNOWN TEST"
$reviewKnown
"BASELINE/TIMING"
[pscustomobject]@{
    PreliminaryQ3Revenue=(Dec '4895'); AnnualizedRunRate=((Dec '4895')*(Dec '4'))
    KnownP1Weight=((Dec '0.25')*(Dec '52')/(Dec '92'))
    FutureP1Weight=((Dec '1')-((Dec '0.25')*(Dec '52')/(Dec '92')))
} | Format-List
"REVIEW VALUES AND SEQUENTIAL EFFECTS"
foreach ($scenario in $scenarios) {
    $id = $scenario.Id
    [pscustomobject]@{
        Outcome=$id
        OriginalPerShare=$reviewOriginal[$id].PerShare
        TimingOnlyPerShare=$reviewTimingOnly[$id].PerShare
        FinalPerShare=$reviewFinal[$id].PerShare
        R1Effect=$r1Effects[$id]
        R2SequentialEffect=if ($id -eq 'O4') { $r2O4Effect } else { Dec '0' }
        OriginalP1Revenue=$reviewOriginal[$id].Rows[0].Revenue
        CorrectedP1Revenue=$reviewFinal[$id].Rows[0].Revenue
    } | Format-List
}
"WEIGHTED"
[pscustomobject]@{
    OriginalRaw=$weightedOriginal; TimingOnlyRaw=$weightedTimingOnly; FinalRaw=$weightedFinalRaw
    R1EffectRaw=($weightedTimingOnly-$weightedOriginal)
    R2EffectRaw=($weightedFinalRaw-$weightedTimingOnly)
    FinalFromRoundedTableRaw=$weightedFromTable
    FinalFromRoundedTable=(Review-Round2 $weightedFromTable)
} | Format-List
"PARTITION CHECKS"
$partitionChecks.Values | Format-List
"O5 DESCRIPTION CHECK"
[pscustomobject]@{AverageOwnerCashMargin=$o5AverageOwnerCashMargin; P10OwnerCashMargin=$o5P10OwnerCashMargin; P10PreBorrowMargin=$o5P10PreBorrowMargin} | Format-List
"CHANGED SCHEDULES"
foreach ($scenario in $scenarios) {
    "SCHEDULE $($scenario.Id)"
    $reviewFinal[$scenario.Id].Rows | Where-Object { $_.Applicable } | Select-Object Period,End,Revenue,EBITDA,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,Debt,DiscountFactor,PV | Format-Table -AutoSize
    "VALUATION $($scenario.Id)"
    [pscustomobject]@{
        ExplicitPV=$reviewFinal[$scenario.Id].ExplicitPV
        TerminalPV=$reviewFinal[$scenario.Id].TerminalPV
        ExcessAssets=$excessAssets
        EquityUnfloored=$reviewFinal[$scenario.Id].EquityUnfloored
        EquityValue=$reviewFinal[$scenario.Id].EquityValue
        PerShare=$reviewFinal[$scenario.Id].PerShare
    } | Format-List
    if ($null -ne $reviewFinal[$scenario.Id].Terminal) {
        "TERMINAL $($scenario.Id)"
        $reviewFinal[$scenario.Id].Terminal | Format-List
    }
}
"FINAL JSON"
$json
