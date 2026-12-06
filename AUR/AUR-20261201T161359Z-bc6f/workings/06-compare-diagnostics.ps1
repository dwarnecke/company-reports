param([ValidateSet('All','Consensus','Bridge')][string]$Mode = 'All')
$ErrorActionPreference = 'Stop'

# MarketScreener Financials table as retrieved on 2026-12-01. USD millions.
# The consensus is used exclusively in the calendar and earnings diagnostics.
$consensus = [ordered]@{
    Revenue   = @{ FY27 = [decimal]150; FY28 = [decimal]803.5; Q426 = [decimal]3.161; Q427 = [decimal]70.6; Q1to328 = @([decimal]100,[decimal]122,[decimal]197.9) }
    EBIT      = @{ FY27 = [decimal]-1024; FY28 = [decimal]-771.1; Q426 = [decimal]-251.5; Q427 = [decimal]-276.2; Q1to328 = @([decimal]-232,[decimal]-215,[decimal]-170) }
    Pretax    = @{ FY27 = [decimal]-1018; FY28 = [decimal]-773.1; Q426 = [decimal]-253.8; Q427 = [decimal]-272.2; Q1to328 = @([decimal]-217,[decimal]-200,[decimal]-155) }
    NetIncome = @{ FY27 = [decimal]-1018; FY28 = [decimal]-772.9; Q426 = [decimal]-253.8; Q427 = [decimal]-272.2; Q1to328 = @([decimal]-217,[decimal]-200,[decimal]-155) }
}
$fiscal2026Revenue = [decimal]9.115
$fiscal2026NetIncome = [decimal]-976.9
$reportedConsensusEps = @([decimal]-0.4883,[decimal]-0.4825,[decimal]-0.3482)
$consensusFY27ReportedQuarters = @{ Revenue = @(12.29,26.4,47.09,70.6); NetIncome = @(-237.4,-265.8,-268.6,-272.2) }

# Outside conventions for the bridge only. The Morningstar Aurora WACC is
# from the reproduced report; the Stage III rule is in its published method.
$morningstarWacc = [decimal]0.125
$valueInvestingWacc = [decimal]0.072
$valueInvestingGrowth = [decimal]0.04
$valueInvestingHorizon = 5
$factorsBullShareLow = [decimal]2300
$factorsBullShareHigh = [decimal]2600
$terminalTax = [decimal]0.25
$terminalGrowth = @{ A = [decimal]0.035; B = [decimal]0.0325; C = [decimal]0.0275 }
$knownWeighted = [decimal]'1.2068885691696239272517083710'

function Get-Factor {
    param([decimal]$Discount,[int]$Years)
    $factor = [decimal]1
    for ($year = 1; $year -le $Years; $year++) { $factor *= 1 + $Discount }
    $factor
}
if ([math]::Round([decimal]100 / (Get-Factor 0.1 2), 6) -ne [decimal]82.644628) {
    throw 'Known decimal discount check failed.'
}

$refute = @(& (Join-Path $PSScriptRoot '05-refute-rebuild.ps1'))
$totals = $refute[-1]
$cases = @($refute | Where-Object Id -in @('A','B','C'))
$likely = $cases | Sort-Object Weight -Descending | Select-Object -First 1
$shares = [decimal]$totals.ShareCount
$rate = [decimal]$totals.Rates[2]
if ($totals.Final -ne $knownWeighted -or $totals.Probability -ne 1 -or $totals.DebtShare -ne 0) {
    throw 'The Refute anchor changed. Recheck the comparison assumptions.'
}

if ($Mode -ne 'Bridge') {
    $aligned = @(@{},@{})
    foreach ($metric in $consensus.Keys) {
        $f = $consensus[$metric]
        $early2028 = [decimal]0
        foreach ($quarter in $f.Q1to328) { $early2028 += $quarter }
        $q428 = $f.FY28 - $early2028
        $aligned[0][$metric] = $f.FY27 + ($f.Q426 - $f.Q427) / 3
        $aligned[1][$metric] = $f.FY28 + ($f.Q427 - $q428) / 3
    }
    $goingConcernWeight = [decimal]0
    foreach ($case in $cases) { $goingConcernWeight += [decimal]$case.Weight }
    foreach ($i in 0..1) {
        $row = $likely.FinalRows[$i]
        $outside = $aligned[$i]
        $salesContribution = [decimal]0
        $niContribution = [decimal]0
        foreach ($case in $cases) {
            $salesContribution += $case.Weight * $case.FinalRows[$i].Sales
            $niContribution += $case.Weight * $case.FinalRows[$i].NI
        }
        $contrast = $outside.NetIncome - $row.NI
        $nonOperating = $outside.Pretax - $outside.EBIT
        $taxEffect = $outside.NetIncome - $outside.Pretax + $row.Tax
        $basis = $nonOperating + $taxEffect
        $scale = ($outside.Revenue - $row.Sales) * ($row.NI / $row.Sales)
        $margin = $contrast - $basis - $scale
        if ([math]::Abs($basis + $scale + $margin - $contrast) -gt [decimal]0.0000000001) { throw 'Consensus gap did not reconcile.' }
        [pscustomobject]@{
            Kind = 'Consensus'; Period = $i + 1; ConsensusSales = $outside.Revenue; ConsensusNI = $outside.NetIncome
            ConsensusEPS = $outside.NetIncome / $shares; ConsensusEBIT = $outside.EBIT; ConsensusPretax = $outside.Pretax
            BSales = $row.Sales; BNI = $row.NI; BEPS = $row.NI / $shares
            WeightedSalesPartial = $salesContribution; WeightedNIPartial = $niContribution; WeightedEPSPartial = $niContribution / $shares
            ConditionalSales = $salesContribution / $goingConcernWeight; ConditionalNI = $niContribution / $goingConcernWeight
            ConditionalEPS = $niContribution / $goingConcernWeight / $shares
            NetIncomeGap = $contrast; Basis = $basis; BelowEBITBeforeTax = $nonOperating; TaxEffect = $taxEffect
            Scale = $scale; MarginResidual = $margin; BNetMargin = $row.NI / $row.Sales
            OutsideGrossOperatingCost = $outside.Revenue - $outside.EBIT; BGrossOperatingCost = $row.Sales - $row.EBIT
        }
    }
    [pscustomobject]@{
        Kind = 'EqualMonthsCheck'
        P1Revenue = $fiscal2026Revenue / 12 + $consensus.Revenue.FY27 * 11 / 12
        P1NI = $fiscal2026NetIncome / 12 + $consensus.NetIncome.FY27 * 11 / 12
        P2Revenue = $consensus.Revenue.FY27 / 12 + $consensus.Revenue.FY28 * 11 / 12
        P2NI = $consensus.NetIncome.FY27 / 12 + $consensus.NetIncome.FY28 * 11 / 12
        RawPublishedEPS = $reportedConsensusEps
    }
    foreach ($metric in $consensusFY27ReportedQuarters.Keys) {
        $quarterSum = [decimal]0
        foreach ($quarter in $consensusFY27ReportedQuarters[$metric]) { $quarterSum += [decimal]$quarter }
        [pscustomobject]@{ Kind = 'QuarterlyCheck'; Metric = $metric; Q1toQ4 = $quarterSum; Annual = $consensus[$metric].FY27 }
    }
    if ($Mode -eq 'Consensus') { return }
}

function Get-DiagnosticEquity {
    param(
        [decimal]$Discount,
        [int]$Years = 10,
        [Nullable[decimal]]$NewGrowth,
        [switch]$TerminalReturnEqualsDiscount,
        [switch]$GrowLastOwnerFlow,
        [decimal]$AOnlyShares = 0
    )
    $weighted = [decimal]0
    foreach ($case in $cases) {
        $last = $case.FinalRows[$Years - 1]
        $growth = [decimal]$terminalGrowth[$case.Id]
        if ($null -ne $NewGrowth) { $growth = [decimal]$NewGrowth }
        $newCapitalReturn = [decimal]$case.Final.R
        if ($TerminalReturnEqualsDiscount) { $newCapitalReturn = $Discount }
        if ($Discount -le $growth -or $newCapitalReturn -le $growth) { throw 'Invalid diagnostic terminal spread.' }
        $pv = [decimal]0
        for ($j = 0; $j -lt $Years; $j++) {
            $pv += $case.FinalRows[$j].Flow / (Get-Factor $Discount ($j + 1))
        }
        # When shortening the horizon, remove the finite amortization charge
        # from the terminal EBIT anchor. The explicit cash flows stay as filed.
        $ebit = $last.EBIT + $last.AcquisitionDA
        $flow11 = $ebit * (1 + $growth) * (1 - $terminalTax) * (1 - $growth / $newCapitalReturn)
        if ($GrowLastOwnerFlow) { $flow11 = $last.Flow * (1 + $growth) }
        $terminalPv = $flow11 / ($Discount - $growth) / (Get-Factor $Discount $Years)
        $denominator = $shares
        if ($case.Id -eq 'A' -and $AOnlyShares -gt 0) { $denominator = $AOnlyShares }
        $weighted += $case.Weight * [math]::Max([decimal]0,($pv + $terminalPv + $totals.Excess) / $denominator)
    }
    # The signed distress recovery remains negative at all diagnostic rates.
    if ($totals.DRecovery -ge 0) { throw 'Add the positive distressed recovery to the bridge.' }
    $weighted
}

$base = Get-DiagnosticEquity -Discount $rate
if ([math]::Abs($base - $knownWeighted) -gt [decimal]0.0000000001) { throw 'Bridge anchor does not reproduce Refute.' }

$msRate = Get-DiagnosticEquity -Discount $morningstarWacc
$msTerminal = Get-DiagnosticEquity -Discount $morningstarWacc -TerminalReturnEqualsDiscount
$viRate = Get-DiagnosticEquity -Discount $valueInvestingWacc
$viGrowth = Get-DiagnosticEquity -Discount $valueInvestingWacc -NewGrowth $valueInvestingGrowth
$viHorizon = Get-DiagnosticEquity -Discount $valueInvestingWacc -NewGrowth $valueInvestingGrowth -Years $valueInvestingHorizon
$viExit = Get-DiagnosticEquity -Discount $valueInvestingWacc -NewGrowth $valueInvestingGrowth -Years $valueInvestingHorizon -GrowLastOwnerFlow
$factorsLow = Get-DiagnosticEquity -Discount $rate -AOnlyShares $factorsBullShareLow
$factorsHigh = Get-DiagnosticEquity -Discount $rate -AOnlyShares $factorsBullShareHigh

[pscustomobject]@{ Kind = 'Bridge'; Method = 'Morningstar'; Change = 'FCFF basis on existing zero-debt schedule'; Value = $base; Effect = [decimal]0 }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'Morningstar'; Change = 'Discount rate only'; Value = $msRate; Effect = $msRate - $base }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'Morningstar'; Change = 'Terminal return equals WACC'; Value = $msTerminal; Effect = $msTerminal - $msRate }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'ValueInvesting.io'; Change = 'Discount rate only'; Value = $viRate; Effect = $viRate - $base }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'ValueInvesting.io'; Change = 'Terminal growth only'; Value = $viGrowth; Effect = $viGrowth - $viRate }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'ValueInvesting.io'; Change = 'Five-period operating anchor'; Value = $viHorizon; Effect = $viHorizon - $viGrowth }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'ValueInvesting.io'; Change = 'Growth exit on last owner cash flow'; Value = $viExit; Effect = $viExit - $viHorizon }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'FactorsToday'; Change = 'A share denominator at low dilution endpoint'; Value = $factorsLow; Effect = $factorsLow - $base }
[pscustomobject]@{ Kind = 'Bridge'; Method = 'FactorsToday'; Change = 'A share denominator at high dilution endpoint'; Value = $factorsHigh; Effect = $factorsHigh - $base }
