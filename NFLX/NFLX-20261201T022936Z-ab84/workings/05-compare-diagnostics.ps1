param([switch]$Json)

$ErrorActionPreference = 'Stop'

# MarketScreener NFLX financials, USD billions; fiscal years end in December.
$consensusAnnual = @{
    Y26 = @{ Revenue=[decimal]51.126; Income=[decimal]15.174; Eps=[decimal]3.572 }
    Y27 = @{ Revenue=[decimal]56.582; Income=[decimal]15.535; Eps=[decimal]3.764; EBIT=[decimal]18.857; Pretax=[decimal]18.315; Interest=[decimal]0.7651 }
    Y28 = @{ Revenue=[decimal]62.144; Income=[decimal]18.000; Eps=[decimal]4.483 }
}
$consensusQ4 = @{
    Y26 = @{ Revenue=[decimal]13.446; Income=[decimal]2.806; EBIT=[decimal]3.504; Pretax=[decimal]3.346; Interest=[decimal]0.2038 }
    Y27 = @{ Revenue=[decimal]14.888; Income=[decimal]3.500; EBIT=[decimal]4.276; Pretax=[decimal]4.127; Interest=[decimal]0.1869 }
}
$consensus28FirstThreeRevenue = [decimal[]]@(14.955, 15.240, 15.584)

# Published method parameters used exclusively in bridge diagnostics.
$morningstarWacc = [decimal]0.082 # April 16, 2026 company workbook snapshot.
$morningstarTerminalYear = 15
$morningstarShares = [decimal]4.300
$morningstarEquity = [decimal]335.799
$oldMorningstarWacc = [decimal]0.081 # October 21, 2025 workbook snapshot.
$oldMorningstarPostSplitShares = [decimal]0.438 * [decimal]10
$oldMorningstarEquity = [decimal]314.036
$guruRate = [decimal]0.11
$guruTerminalGrowth = [decimal]0.04
$guruTerminalYears = 10
$guruSourceEPS = [decimal]3.01
$guruSourceGrowth = [decimal]0.551
$multiple = [decimal]26
$moschovakisSourceEPS = [decimal]2.75

function Compare-Sum($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    $total
}

function Compare-Factor([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $Years; $year++) { $factor *= [decimal]1 + $Rate }
    $factor
}

if ([decimal]121 / (Compare-Factor ([decimal]0.10) 2) -ne [decimal]100) { throw 'Known calculation failed.' }

$refuteSource = Join-Path $PSScriptRoot '04-refute-rebuild.ps1'
$run = & {
    . $refuteSource -Json > $null
    [pscustomobject]@{
        Report=$output; Weight=$weights; ShareCount=$shares; BaseRate=$discountRate
        DebtAtStart=$debtSep-$noteMaturity; FinancingSwap=$finSwap; BookTaxRates=$bookRates
        Rates=@{ A=$coreScale.Rates; B=$coreScale.Rates; C=$coreFragment.Rates }
        Growth=@{ A=$coreScale.G; B=$coreScale.G; C=$coreFragment.G }
        Return=@{ A=$coreScale.R; B=$coreScale.R; C=$discountRate }
    }
}
$ids = @('A','B','C')
$goingConcernWeight = Compare-Sum ($ids | ForEach-Object { $run.Weight[$_] })
if ((Compare-Sum $run.Weight.Values) -ne [decimal]1) { throw 'Outcome weights do not sum to one.' }

$consensusQ4['Y28'] = @{
    Revenue=$consensusAnnual.Y28.Revenue - (Compare-Sum $consensus28FirstThreeRevenue)
    Income=$consensusAnnual.Y28.Income * $consensusQ4.Y27.Income / $consensusAnnual.Y27.Income
}

# Shift one month of each December-ending fiscal year. An inferred 2028 Q4
# uses the disclosed FY2027 Q4 income share when quarterly income is absent.
$series = @()
$gaps = @()
for ($i = 0; $i -lt 2; $i++) {
    $fiscal = @('Y27','Y28')[$i]
    $prior = @('Y26','Y27')[$i]
    $aggregateRevenue = $consensusAnnual[$fiscal].Revenue + ($consensusQ4[$prior].Revenue - $consensusQ4[$fiscal].Revenue) / [decimal]3
    $aggregateIncome = $consensusAnnual[$fiscal].Income + ($consensusQ4[$prior].Income - $consensusQ4[$fiscal].Income) / [decimal]3
    $mostLikely = $run.Report.Results.A.Corrected.Rows[$i]
    $weightedRevenue = Compare-Sum ($ids | ForEach-Object { $run.Weight[$_] * $run.Report.Results[$_].Corrected.Rows[$i].Revenue })
    $weightedIncome = Compare-Sum ($ids | ForEach-Object { $run.Weight[$_] * $run.Report.Results[$_].Corrected.Rows[$i].NetIncome })
    $series += [pscustomobject]@{
        Period=$i+1; ConsensusRevenue=$aggregateRevenue; ConsensusIncome=$aggregateIncome; ConsensusEPS=$aggregateIncome/$run.ShareCount
        ARevenue=$mostLikely.Revenue; AIncome=$mostLikely.NetIncome; AEPS=$mostLikely.NetIncome/$run.ShareCount
        WeightedCoveredRevenue=$weightedRevenue; WeightedCoveredIncome=$weightedIncome
        ConditionalRevenue=$weightedRevenue/$goingConcernWeight; ConditionalIncome=$weightedIncome/$goingConcernWeight
        ConditionalEPS=$weightedIncome/$goingConcernWeight/$run.ShareCount
    }
    $incomeGap = $aggregateIncome - $mostLikely.NetIncome
    $scale = ($aggregateRevenue - $mostLikely.Revenue) * $mostLikely.NetIncome / $mostLikely.Revenue
    $gaps += [pscustomobject]@{ Period=$i+1; Gap=$incomeGap; Scale=$scale; UnseparatedBasisAndMargin=$incomeGap-$scale }
}

$period1ConsensusEBIT = $consensusAnnual.Y27.EBIT + ($consensusQ4.Y26.EBIT - $consensusQ4.Y27.EBIT)/[decimal]3
$period1ConsensusPretax = $consensusAnnual.Y27.Pretax + ($consensusQ4.Y26.Pretax - $consensusQ4.Y27.Pretax)/[decimal]3
$period1ConsensusInterest = $consensusAnnual.Y27.Interest + ($consensusQ4.Y26.Interest - $consensusQ4.Y27.Interest)/[decimal]3
$basisDiagnostic = [pscustomobject]@{
    ConsensusEBIT=$period1ConsensusEBIT; ConsensusPretax=$period1ConsensusPretax; ConsensusInterest=$period1ConsensusInterest
    ConsensusImpliedOther=$period1ConsensusPretax-$period1ConsensusEBIT+$period1ConsensusInterest
    ConsensusTaxResidual=$period1ConsensusPretax-$series[0].ConsensusIncome
}

# Reprice our cash flows on a disclosed convention. Other assumptions remain
# fixed until the next row. D's equity recovery is zero in all diagnostics.
function Compare-BridgeValue([string]$CashBasis, [decimal]$Rate, [bool]$CommonGrowth, [int]$FiniteYears,
    [decimal]$ShareCount, [bool]$AtCost, [int]$FadeYears) {
    $aggregate = [decimal]0
    foreach ($id in $ids) {
        $case = $run.Report.Results[$id].Corrected
        $growth = $run.Growth[$id]
        if ($CommonGrowth) { $growth = $guruTerminalGrowth }
        $investmentReturn = $run.Return[$id]
        $finalReturn = $investmentReturn
        if ($AtCost) { $finalReturn = $Rate }
        $pv = [decimal]0
        $decade = $case.Rows[-1]
        for ($i = 0; $i -lt 10; $i++) {
            $row = $case.Rows[$i]
            $cash = $row.Owner
            switch ($CashBasis) {
                'FCFF' { $cash = $row.EBIT * ([decimal]1-$run.BookTaxRates[$i]) - $row.CapitalMove - $row.NonrecurringCash }
                'Income' { $cash = $row.NetIncome }
                'OwnerExBorrow' { $cash = $row.Owner - $row.Borrow }
            }
            $pv += $cash / (Compare-Factor $Rate ($i+1))
        }
        $baseNopat = $decade.EBIT * ([decimal]1 - $run.BookTaxRates[-1])
        $nextNopat = $baseNopat * ([decimal]1 + $growth)
        $year11DebtInterest = $decade.Debt * $run.Rates[$id][-1] * ([decimal]1 - $run.BookTaxRates[-1])
        $inv = $growth/$finalReturn * $nextNopat
        $cash11 = $nextNopat - $year11DebtInterest - $inv + $inv*$run.Report.L
        $assets = $run.Report.Excess
        switch ($CashBasis) {
            'FCFF' { $cash11 = $nextNopat-$inv; $assets -= $run.DebtAtStart + $run.FinancingSwap }
            'Income' { $cash11 = $nextNopat-$year11DebtInterest }
            'OwnerExBorrow' { $cash11 = $nextNopat-$year11DebtInterest-$inv }
        }
        if ($FiniteYears -gt 0) {
            $terminalCash = $cash11
            for ($year = 11; $year -le (10+$FiniteYears); $year++) {
                $pv += $terminalCash / (Compare-Factor $Rate $year)
                $terminalCash *= [decimal]1+$growth
            }
        }
        elseif ($FadeYears -gt 0 -and $CashBasis -eq 'FCFF') {
            $nopat = $nextNopat
            for ($year = 11; $year -lt (11+$FadeYears); $year++) {
                $position = [decimal]($year-10)/[decimal]$FadeYears
                $fadedReturn = $investmentReturn + ($finalReturn-$investmentReturn)*$position
                $pv += ($nopat - $growth/$fadedReturn*$nopat) / (Compare-Factor $Rate $year)
                $nopat *= [decimal]1+$growth
            }
            $pv += ($nopat - $growth/$finalReturn*$nopat)/($Rate-$growth)/(Compare-Factor $Rate (10+$FadeYears))
        }
        else { $pv += $cash11/($Rate-$growth)/(Compare-Factor $Rate 10) }
        $aggregate += $run.Weight[$id]*[math]::Max([decimal]0,($pv+$assets)/$ShareCount)
    }
    $aggregate
}

$base = $run.Report.Weighted.Corrected
$baseReprice = Compare-BridgeValue 'Owner' $run.BaseRate $false 0 $run.ShareCount $false 0
if ([math]::Abs([decimal]($base-$baseReprice)) -gt [decimal]0.00000001) { throw 'Bridge does not start at corrected valuation.' }
$fcff = Compare-BridgeValue 'FCFF' $run.BaseRate $false 0 $run.ShareCount $false 0
$bridges = [ordered]@{}
$latestAtCostProxy = Compare-BridgeValue 'FCFF' $run.BaseRate $false 0 $run.ShareCount $true 0
$bridges['October2026MethodOnly'] = @($base,$fcff,$latestAtCostProxy)
foreach ($snapshot in @('April2026','October2025')) {
    $rate = $morningstarWacc
    $count = $morningstarShares
    if ($snapshot -eq 'October2025') { $rate=$oldMorningstarWacc; $count=$oldMorningstarPostSplitShares }
    $newWacc = Compare-BridgeValue 'FCFF' $rate $false 0 $run.ShareCount $false 0
    $atCost = Compare-BridgeValue 'FCFF' $rate $false 0 $run.ShareCount $true 0
    $fade = Compare-BridgeValue 'FCFF' $rate $false 0 $run.ShareCount $true ($morningstarTerminalYear-10)
    $sharesStep = Compare-BridgeValue 'FCFF' $rate $false 0 $count $true ($morningstarTerminalYear-10)
    $bridges[$snapshot] = @($base,$fcff,$newWacc,$atCost,$fade,$sharesStep)
}
$guruRateStep = Compare-BridgeValue 'Owner' $guruRate $false 0 $run.ShareCount $false 0
$guruGrowthStep = Compare-BridgeValue 'Owner' $guruRate $true 0 $run.ShareCount $false 0
$guruHorizonStep = Compare-BridgeValue 'Owner' $guruRate $true $guruTerminalYears $run.ShareCount $false 0
$guruIncomeStep = Compare-BridgeValue 'Income' $guruRate $true $guruTerminalYears $run.ShareCount $false 0
$guruFCFPartial = Compare-BridgeValue 'OwnerExBorrow' $guruRate $true $guruTerminalYears $run.ShareCount $false 0
# GuruFocus's published formula includes the finite standalone cash stream,
# with no separate asset add-on. The A–C diagnostic values are all positive.
$excessPerWeightedShare = $run.Report.Excess * $goingConcernWeight / $run.ShareCount
$bridges['GuruEarnings'] = @($base,$guruRateStep,$guruGrowthStep,$guruHorizonStep,$guruIncomeStep,($guruIncomeStep-$excessPerWeightedShare))
$bridges['GuruFCF'] = @($base,$guruRateStep,$guruGrowthStep,$guruHorizonStep,$guruFCFPartial,($guruFCFPartial-$excessPerWeightedShare))
$forwardMultiple = $multiple*$series[0].WeightedCoveredIncome/$run.ShareCount
$bridges['ForwardMultiple'] = @($base,$forwardMultiple)

$sourceEPS = $guruSourceEPS
$sourceFirst = [decimal]0
$sourceSecond = [decimal]0
for ($year = 1; $year -le 20; $year++) {
    if ($year -le 10) {
        $sourceEPS *= [decimal]1+$guruSourceGrowth
        $sourceFirst += $sourceEPS/(Compare-Factor $guruRate $year)
    }
    else {
        $sourceEPS *= [decimal]1+$guruTerminalGrowth
        $sourceSecond += $sourceEPS/(Compare-Factor $guruRate $year)
    }
}

$report = [pscustomobject]@{
    Consensus=$series; Gaps=$gaps; Q4=$consensusQ4; BasisDiagnostic=$basisDiagnostic; Bridges=$bridges
    GuruSourceCheck=@{ Stage1=$sourceFirst; Stage2=$sourceSecond; Total=$sourceFirst+$sourceSecond }
    MorningstarPrintedRatios=@{ April2026=$morningstarEquity/$morningstarShares; October2025=$oldMorningstarEquity/$oldMorningstarPostSplitShares }
    MoschovakisSourceCheck=$moschovakisSourceEPS*$multiple
    UnchangedValuation=$base
}
if ($Json) { $report | ConvertTo-Json -Depth 10 -Compress }
else {
    $series | Format-List
    $gaps | Format-List
    $basisDiagnostic | Format-List
    foreach ($key in $bridges.Keys) { "$key cumulative values"; $bridges[$key] }
    $report.GuruSourceCheck.GetEnumerator() | Format-Table -AutoSize
    $report.MorningstarPrintedRatios.GetEnumerator() | Format-Table -AutoSize
    "Unchanged valuation: $base"
}
