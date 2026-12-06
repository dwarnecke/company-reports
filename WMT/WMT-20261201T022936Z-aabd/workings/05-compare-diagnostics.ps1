# Diagnostic inputs only. The corrected owner-cash model is loaded from stage 04.
# Quarterly MarketScreener values use total revenue as identified against filed Q3 FY27.
# Rows are USD billions and give revenue, net income to common.
$consensusQuarter = @{
    FY27Q4 = @(200.292d,6.122d)
    FY28Q1 = @(185.214d,5.854d)
    FY28Q2 = @(196.058d,6.722d)
    FY28Q3 = @(196.788d,5.885d)
    FY28Q4 = @(209.278d,7.024d)
    FY29Q1 = @(195.413d,6.679d)
    FY29Q2 = @(207.075d,7.789d)
}
$consensusFY29 = @(822.320d,28.157d)
[decimal]$morningstarWacc = .0700d
$morningstarFadeYears = 10
[decimal]$henryWacc = .0709d
[decimal]$henryGrowth = .0300d
[decimal]$henryShares = 7.97d
[decimal]$henryMultiple = 25.8d
$henryHorizon = 5
[decimal]$moschovakisShares = 7.96d
$moschovakisMultiples = 22d,24d
[decimal]$symboticCommitment = 6.000d
[decimal]$symboticDevelopment = .125d

. (Join-Path $PSScriptRoot '04-refute-audit.ps1') | Out-Null

[decimal]$testDenominator = 1d
foreach ($period in 1..2) { $testDenominator *= 1.10d }
if (121d / $testDenominator -ne 100d) { throw 'Decimal discount test failed.' }

$caseResults = [ordered]@{}
[decimal]$baseline = 0d
foreach ($id in $scenarios.Keys) {
    $spec = $scenarios[$id]
    $caseResult = Calculate-Scenario $spec $rate $adjustedL $spec.CorrectedReturn -LegacyClaim $legacyIndemnity
    $caseResults[$id] = $caseResult
    $baseline += $caseResult.Value * $spec.Probability
}
if ($probabilityTotal -ne 1d -or [math]::Abs($baseline-40.890070937d) -gt .000000001d) {
    throw 'Stage 04 results do not reconcile.'
}

'Known check: 121 / 1.10 / 1.10 = 100.'
'Refute value {0:F9}; probability including F {1}; shares {2}; L {3:P8}; net nonoperating assets {4:F3}.' -f
    $baseline,$probabilityTotal,$shares,$adjustedL,($excess-$legacyIndemnity)

$consensusRebased = @{}
for ($metric=0; $metric -lt 2; $metric++) {
    [decimal]$fy28Nine = $consensusQuarter.FY28Q1[$metric]+$consensusQuarter.FY28Q2[$metric]+$consensusQuarter.FY28Q3[$metric]
    [decimal]$fy28Quarter = $consensusQuarter.FY28Q4[$metric]
    [decimal]$q4Share = $fy28Quarter/($fy28Nine+$fy28Quarter)
    [decimal]$fy29Q4 = $consensusFY29[$metric]*$q4Share
    [decimal]$fy29Q3 = $consensusFY29[$metric]-$consensusQuarter.FY29Q1[$metric]-$consensusQuarter.FY29Q2[$metric]-$fy29Q4
    $consensusRebased[$metric] = @(
        $remaining*$consensusQuarter.FY27Q4[$metric]+$fy28Nine+$holiday.NovemberShare*$fy28Quarter
        $remaining*$fy28Quarter+$consensusFY29[$metric]-$remaining*$fy29Q4
    )
    'Consensus metric {0}: P1/P2 {1:F6}/{2:F6}, FY28 Q4 share {3:P6}, inferred FY29 Q3/Q4 {4:F6}/{5:F6}.' -f
        $metric,$consensusRebased[$metric][0],$consensusRebased[$metric][1],$q4Share,$fy29Q3,$fy29Q4
}

foreach ($index in 0..1) {
    [decimal]$expectedRevenue = 0d
    [decimal]$expectedIncome = 0d
    foreach ($id in $caseResults.Keys) {
        $row = $caseResults[$id].Rows[$index]
        $expectedRevenue += $row.Revenue*$scenarios[$id].Probability
        $expectedIncome += $row.NI*$scenarios[$id].Probability
    }
    $a = $caseResults.A.Rows[$index]
    [decimal]$survival = 1d-$failure.Probability
    [decimal]$outsideRevenue = $consensusRebased[0][$index]
    [decimal]$outsideNetIncome = $consensusRebased[1][$index]
    [decimal]$netIncomeGap = $outsideNetIncome-$a.NI
    [decimal]$scale = ($outsideRevenue-$a.Revenue)*$a.NI/$a.Revenue
    'P{0} A revenue/income/EPS {1:F6}/{2:F6}/{3:F6}; conditional weighted {4:F6}/{5:F6}/{6:F6}.' -f
        ($index+1),$a.Revenue,$a.NI,($a.NI/$shares),($expectedRevenue/$survival),($expectedIncome/$survival),($expectedIncome/$survival/$shares)
    '  Outside revenue/income/EPS {0:F6}/{1:F6}/{2:F6}; net income gap {3:F6}; scale {4:F6}; combined basis and margin {5:F6}.' -f
        $outsideRevenue,$outsideNetIncome,($outsideNetIncome/$shares),$netIncomeGap,$scale,($netIncomeGap-$scale)
}

'Automation initial spending {0:F3}; development subset {1:F3}; remaining approximate hardware and systems {2:F3}.' -f
    $symboticCommitment,$symboticDevelopment,($symboticCommitment-$symboticDevelopment)
foreach ($id in $caseResults.Keys) {
    [decimal]$capexEnvelope = 0d
    foreach ($index in 0..3) { $capexEnvelope += $caseResults[$id].Rows[$index].Capex }
    '  {0} four-period capex envelope {1:F3}.' -f $id,$capexEnvelope
}
'Physical channel diagnostic: estimated nondigital comp contribution {0:F1}pp ex fuel and {1:F1}pp with fuel.' -f
    (2.9d-5.3d),(3.4d-5.1d)

function Get-EnterpriseDiagnostic {
    param([decimal]$Discount,[int]$Horizon=10,[int]$FadeYears=0,[decimal]$GrowthOverride=0d,[decimal]$ShareCount=$shares)
    [decimal]$result = 0d
    foreach ($id in $caseResults.Keys) {
        $spec = $scenarios[$id]
        $rows = $caseResults[$id].Rows
        [decimal]$factor = 1d
        [decimal]$presentValue = 0d
        foreach ($index in 0..($Horizon-1)) {
            $row = $rows[$index]
            [decimal]$taxRate = $spec.Tax/100d
            if ($index -eq 0) { $taxRate = $stubTax }
            [decimal]$reinvestment = $row.Capex-$row.DA+$row.WC+$row.Other
            $factor *= (1d+$Discount)
            $presentValue += ($row.EBIT*(1d-$taxRate)-$reinvestment)/$factor
        }
        [decimal]$growth = $spec.Growth/100d
        if ($GrowthOverride -ne 0d) { $growth = $GrowthOverride }
        [decimal]$returnOnCapital = $spec.CorrectedReturn/100d
        [decimal]$continuingReturn = $returnOnCapital
        [decimal]$nopat = $rows[$Horizon-1].EBIT*(1d-$spec.Tax/100d)
        if ($FadeYears -gt 0) {
            foreach ($offset in 0..($FadeYears-1)) {
                [decimal]$fadingReturn = $returnOnCapital+($Discount-$returnOnCapital)*$offset/$FadeYears
                $nopat *= 1d+$growth
                $factor *= 1d+$Discount
                $presentValue += $nopat*(1d-$growth/$fadingReturn)/$factor
            }
            $continuingReturn = $Discount
        }
        $nopat *= 1d+$growth
        $presentValue += $nopat*(1d-$growth/$continuingReturn)/($Discount-$growth)/$factor
        [decimal]$commonEquity = $presentValue+$excess-$legacyIndemnity-$debt-$hedges-$minorityCapital
        $result += $spec.Probability*[math]::Max($commonEquity/$ShareCount,0d)
    }
    $result
}

function Get-ForwardMultipleDiagnostic {
    param([decimal]$ShareCount,[decimal]$Multiple)
    [decimal]$result = 0d
    foreach ($id in $caseResults.Keys) {
        $result += $scenarios[$id].Probability*$caseResults[$id].Rows[0].NI/$ShareCount*$Multiple
    }
    $result
}

function Write-BridgeStep {
    param([string]$Description,[decimal]$Before,[decimal]$After)
    '{0,-42} {1,12:F6} {2,12:F6} {3,12:F6}' -f $Description,$Before,$After,($After-$Before)
}

[decimal]$firmBaseline = Get-EnterpriseDiagnostic $rate
[decimal]$msRate = Get-EnterpriseDiagnostic $morningstarWacc
[decimal]$msFade = Get-EnterpriseDiagnostic $morningstarWacc -FadeYears $morningstarFadeYears
[decimal]$henryRate = Get-EnterpriseDiagnostic $henryWacc
[decimal]$henryShort = Get-EnterpriseDiagnostic $henryWacc -Horizon $henryHorizon
[decimal]$henryLongGrowth = Get-EnterpriseDiagnostic $henryWacc -Horizon $henryHorizon -GrowthOverride $henryGrowth
[decimal]$henryCapital = Get-EnterpriseDiagnostic $henryWacc -Horizon $henryHorizon -GrowthOverride $henryGrowth -ShareCount $henryShares
[decimal]$moschovakisOwner = $baseline*$shares/$moschovakisShares

'Bridge (start, end, incremental effect; outside methods do not change the model):'
Write-BridgeStep 'Owner cash to firm cash at same rate' $baseline $firmBaseline
Write-BridgeStep 'Morningstar rate proxy' $firmBaseline $msRate
Write-BridgeStep 'Morningstar staged competitive fade' $msRate $msFade
Write-BridgeStep 'Henry Fund firm discount rate' $firmBaseline $henryRate
Write-BridgeStep 'Henry Fund five forecast years' $henryRate $henryShort
Write-BridgeStep 'Henry Fund continuing growth' $henryShort $henryLongGrowth
Write-BridgeStep 'Henry Fund historical share convention' $henryLongGrowth $henryCapital
Write-BridgeStep 'Henry Fund peer P/E, separate method' $baseline (Get-ForwardMultipleDiagnostic $shares $henryMultiple)
Write-BridgeStep 'Moschovakis historical share convention' $baseline $moschovakisOwner
foreach ($multiple in $moschovakisMultiples) {
    Write-BridgeStep "Moschovakis $multiple x forward EPS" $moschovakisOwner (Get-ForwardMultipleDiagnostic $moschovakisShares $multiple)
}
