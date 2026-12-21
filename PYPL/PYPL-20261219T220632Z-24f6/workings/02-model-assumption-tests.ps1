param([switch]$Export, [switch]$BeforeEvidence)

$ErrorActionPreference = 'Stop'
$dcf = Join-Path $PSScriptRoot '02-model-dcf.ps1'
# Ranges fixed after the first open-case run and before new key-assumption searches.
# Endpoints represent evidence-supported conditions rather than equal relative shocks.
$ranges = @(
    @{Key='TerminalGrowth'; Low=[decimal]0.021; High=[decimal]0.038; Scope='A-D'; Test='Raise with sustained nominal retail growth and pricing. Lower with mature cashless penetration, faster rate compression or weaker real spending.'},
    @{Key='TerminalCheckoutYieldShift'; Low=[decimal]-0.0017; High=[decimal]0.0009; Scope='A-D'; Test='Raise with comparable paid merchant renewals and conversion advantage after rebates. Lower with lower-cost bundled or integrated options and customer incentives.'},
    @{Key='CheckoutSelection'; Low=[decimal]0.875; High=[decimal]1.115; Scope='A-D'; Test='Raise with independent merchant adoption or durable default choice. Lower with documented removal, reduced placement or neutral interoperability favoring alternatives.'},
    @{Key='CheckoutFundingRate'; Low=[decimal]0.0101; High=[decimal]0.0120; Scope='A-D'; Test='Raise with card funding and higher effective network costs. Lower with ACH, balances, regulation or verified network incentive savings.'},
    @{Key='ProcessorSpreadShift'; Low=[decimal]-0.00065; High=[decimal]0.00075; Scope='A-D'; Test='Raise cost or erode spread with interchange pass-through and enterprise discounting. Lower cost or widen spread with genuinely incremental attached services or measured processing-cost savings.'},
    @{Key='NetOperatingSavings'; Low=[decimal]0.26; High=[decimal]1.00; Scope='A-D'; Test='Raise if labor and savings convert to lower net spend without losing activity. Lower if capacity, risk controls, checkout incentives or technology absorb most savings.'},
    @{Key='CashTax'; Low=[decimal]0.183; High=[decimal]0.242; Scope='A-D'; Test='Raise with broader minimum taxes, higher US mix or expiring credits. Lower with recurring usable credits and faster deductions without offset.'},
    @{Key='RefinanceCost'; Low=[decimal]0.046; High=[decimal]0.064; Scope='A-D'; Test='Raise with PayPal term issuance above plan, downgrades or widening spreads. Lower with shorter maturities and actual lower issuance spreads.'},
    @{Key='MatureSbc'; Low=[decimal]0.022; High=[decimal]0.034; Scope='A-D'; Test='Raise if software and risk labor require sustained grants. Lower with measured reduction in grant intensity and retention holding.'},
    @{Key='ConsumerMonetization'; Low=[decimal]0.78; High=[decimal]1.22; Scope='A-D'; Test='Raise with repeat-funded cohorts that earn more after rewards and credit. Lower with lower spend, cap on interchange or reward-matching.'},
    @{Key='MatureLoanIntensityShift'; Low=[decimal]-0.045; High=[decimal]0.032; Scope='A-D'; Test='Raise if buyers fund fewer qualifying loans or Paidy remains retained. Lower if durable whole-loan forward flows reduce owned balances.'},
    @{Key='CapexShift'; Low=[decimal]-0.0025; High=[decimal]0.007; Scope='A-D'; Test='Raise with multi-year integration or reliability needs. Lower with proven cloud transitions and sustainable low cash capex, including software.'},
    @{Key='MatureWcShift'; Low=[decimal]-0.035; High=[decimal]0.045; Scope='A-D'; Test='Raise with merchant settlement collateral or risk buffers. Lower with faster settlement, stronger liquidity fungibility or customer funding.'},
    @{Key='MoatReturn'; Low=[decimal]0.113; High=[decimal]0.174; Scope='A,C,D'; Test='Raise if comparable wallet economics sustain high economic return after goodwill, funding and necessary cash. Lower with persistent wallet competition and higher capital needs.'},
    @{Key='StrategicRecovery'; Low=[decimal]0.50; High=[decimal]0.95; Scope='A-D'; Test='Raise with liquid exits near book and low tax leakage. Lower with observable impairments or sale restrictions.'},
    @{Key='MinimumOperatingCash'; Low=[decimal]4.2; High=[decimal]7.0; Scope='A-D'; Test='Raise with regulator-designated funds, settlement support or funding concentration. Lower with ready clearance facilities and documented fungibility.'},
    @{Key='CarveoutMultiple'; Low=[decimal]7.4; High=[decimal]12.0; Scope='D'; Test='Raise with firm stand-alone margins and fit for strategic buyers. Lower with TSAs, merchant repricing and limited bidders.'},
    @{Key='CycleRetention'; Low=[decimal]0.68; High=[decimal]1.20; Scope='A-D'; Test='Raise company exposure with lower online offset or more cross-border and credit losses. Lower with volume migration online and resilient merchant mix. The assumed industry shock itself stays 10%.'}
)
$base = & $dcf -ReturnObject -BeforeEvidence:$BeforeEvidence
$rank = foreach ($range in $ranges) {
    $low = & $dcf -Assumption $range.Key -Value $range.Low -ReturnObject -BeforeEvidence:$BeforeEvidence
    $high = & $dcf -Assumption $range.Key -Value $range.High -ReturnObject -BeforeEvidence:$BeforeEvidence
    [pscustomobject][ordered]@{
        Assumption=$range.Key; Scope=$range.Scope; Low=$range.Low; High=$range.High
        WeightedLow=$low.Weighted; WeightedHigh=$high.Weighted
        Spread=[math]::Abs([decimal]($high.Weighted - $low.Weighted)); Test=$range.Test
    }
}
$rank = @($rank | Sort-Object -Property Spread -Descending)
$sensitivities = [ordered]@{}
foreach ($mode in @('Minus100','Plus100','NoNewDebt','PreFade')) {
    $sensitivities[$mode] = & $dcf -Mode $mode -ReturnObject -BeforeEvidence:$BeforeEvidence
}
$results = foreach ($case in $base.Cases) {
    $id = $case.Id
    $minus = $sensitivities.Minus100.Cases | Where-Object Id -eq $id
    $plus = $sensitivities.Plus100.Cases | Where-Object Id -eq $id
    $noDebt = $sensitivities.NoNewDebt.Cases | Where-Object Id -eq $id
    $preFade = $sensitivities.PreFade.Cases | Where-Object Id -eq $id
    [pscustomobject][ordered]@{
        Id=$id; Base=$case.Value; Minus100=$minus.Value; Plus100=$plus.Value
        NoNewDebt=$noDebt.Value; PreFade=$preFade.Value
    }
}
if ($Export) {
    $rank | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')
    $results | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
}
$rank | Format-Table Assumption,Scope,Low,High,@{n='WeightedLow';e={'{0:F2}' -f $_.WeightedLow}},@{n='WeightedHigh';e={'{0:F2}' -f $_.WeightedHigh}},@{n='Spread';e={'{0:F2}' -f $_.Spread}} -AutoSize
$results | Format-Table Id,@{n='Base';e={'{0:F2}' -f $_.Base}},@{n='Minus100';e={'{0:F2}' -f $_.Minus100}},@{n='Plus100';e={'{0:F2}' -f $_.Plus100}},@{n='NoNewDebt';e={'{0:F2}' -f $_.NoNewDebt}},@{n='PreFade';e={'{0:F2}' -f $_.PreFade}} -AutoSize
foreach ($entry in $sensitivities.GetEnumerator()) { '{0}: {1:F4}' -f $entry.Key,$entry.Value.Weighted }
