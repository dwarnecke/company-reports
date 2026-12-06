# QXO stage 05 comparison: consensus rebasing and outside-method diagnostics.
# Valuation date 2026-11-09. Amounts are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the corrected, independently reconstructed schedules from stage 04.
$null = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

function D05([string]$Text) { [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture) }
function R05([decimal]$Value) { [decimal]::Round($Value, 2) }
function Pos05([decimal]$Value) { if ($Value -gt 0) { $Value } else { D05 '0' } }

# Required known-value test.
[decimal]$known05 = (D05 '7') * (D05 '8') - (D05 '6')
if ($known05 -ne (D05 '50')) { throw 'Known arithmetic test failed.' }

# QDD/S&P-style annual consensus as displayed 2026-11-05. EPS is non-GAAP adjusted.
# FY2026/FY2027/FY2028 revenue: 14,045 / 18,678 / 22,355.
# FY2026/FY2027/FY2028 EPS: 0.23 / 0.54 / 0.94.
$consensusRevenue = @((D05 '14045'), (D05 '18678'), (D05 '22355'))
$consensusEps = @((D05 '0.23'), (D05 '0.54'), (D05 '0.94'))

# Period 1 is 52/92 of Q4 2026 plus the balance through 2027-11-09.
# Under the model's even-quarter convention this is 14.1304348% FY2026 and
# 85.8695652% FY2027. Period 2 rolls the same weights one year forward.
[decimal]$oldFiscalWeight = (D05 '0.25') * (D05 '52') / (D05 '92')
[decimal]$newFiscalWeight = (D05 '1') - $oldFiscalWeight

$consensusPeriods = @()
for ($p=0; $p -lt 2; $p++) {
    [decimal]$revenue = $oldFiscalWeight * $consensusRevenue[$p] + $newFiscalWeight * $consensusRevenue[$p+1]
    [decimal]$eps = $oldFiscalWeight * $consensusEps[$p] + $newFiscalWeight * $consensusEps[$p+1]
    [decimal]$netIncome = $eps * $shares
    $consensusPeriods += [pscustomobject]@{Period=$p+1; Revenue=$revenue; NetIncome=$netIncome; EPS=$eps}
}

# Staleness check using the same-day primary preliminary release. First nine
# months revenue is H1 2026 plus preliminary Q3 2026.
[decimal]$firstNineMonthRevenue = (D05 '4976') + (D05 '4895')
[decimal]$consensusImpliedQ4Revenue = $consensusRevenue[0] - $firstNineMonthRevenue
[decimal]$consensusImpliedQ4SequentialChange = $consensusImpliedQ4Revenue / (D05 '4895') - (D05 '1')

# Recompute GAAP-like net income from the corrected model drivers rather than
# reading it from a prior output table. Also calculate the modeled after-tax
# add-backs used in QXO's adjusted EPS definition: amortization, SBC and
# restructuring/transaction/transformation costs (the model's integration line).
$modelSeries = [ordered]@{}
foreach ($scenario in $scenarios) {
    $series = @()
    for ($i=0; $i -lt 2; $i++) {
        [decimal]$revenue = $corrected[$scenario.Id].Rows[$i].Revenue
        [decimal]$debtOpen = if ($i -eq 0) { $openingDebt } else { $corrected[$scenario.Id].Rows[$i-1].Debt }
        [decimal]$ebitda = $revenue * $scenario.EbitdaMargin[$i]
        [decimal]$sbc = $revenue * $scenario.SbcMargin[$i]
        [decimal]$integration = $revenue * $scenario.IntegrationMargin[$i]
        [decimal]$depreciation = $revenue * $scenario.DepMargin[$i]
        [decimal]$amortization = $revenue * $scenario.AmortMargin[$i]
        [decimal]$ebit = $ebitda - $sbc - $integration - $depreciation - $amortization
        [decimal]$interest = $debtOpen * $scenario.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = D05 '0'
        if ($pretax -gt 0) { $tax = $pretax * $scenario.TaxRate[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$adjustedBasis = ($amortization + $sbc + $integration) * ((D05 '1') - $scenario.TaxRate[$i])
        $series += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$shares
            NetMargin=$netIncome/$revenue; AdjustedBasis=$adjustedBasis
            Amortization=$amortization; SBC=$sbc; Integration=$integration
        }
    }
    $modelSeries[$scenario.Id] = $series
}

$weightedSeries = @()
for ($i=0; $i -lt 2; $i++) {
    [decimal]$revenue = D05 '0'
    [decimal]$netIncome = D05 '0'
    foreach ($scenario in $scenarios) {
        $revenue += $scenario.Probability * $modelSeries[$scenario.Id][$i].Revenue
        $netIncome += $scenario.Probability * $modelSeries[$scenario.Id][$i].NetIncome
    }
    $weightedSeries += [pscustomobject]@{Period=$i+1; Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$shares}
}

# Gap convention: consensus adjusted net income minus O5 GAAP-like net income.
# Basis is the modeled after-tax amount of QXO's named adjusted-EPS exclusions.
# Scale is the consensus revenue difference at O5's GAAP-like net margin.
# Margin is the exact residual, including unidentified definition differences.
$gaps = @()
for ($i=0; $i -lt 2; $i++) {
    $o5 = $modelSeries['O5'][$i]
    $c = $consensusPeriods[$i]
    [decimal]$gap = $c.NetIncome - $o5.NetIncome
    [decimal]$basis = $o5.AdjustedBasis
    [decimal]$scale = ($c.Revenue - $o5.Revenue) * $o5.NetMargin
    [decimal]$margin = $gap - $basis - $scale
    if (($basis + $scale + $margin) -ne $gap) { throw "Gap did not add in period $($i+1)." }
    $gaps += [pscustomobject]@{Period=$i+1; Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin}
}

# Revalue the unchanged corrected cash flows at another discount rate. This
# isolates the rate convention: cash flows, terminal growth and terminal
# reinvestment remain those of the corrected model.
function Revalue-AtRate05([decimal]$NewRate) {
    [decimal]$weighted = D05 '0'
    $perOutcome = [ordered]@{}
    foreach ($scenario in $scenarios) {
        [decimal]$factor = D05 '1'
        [decimal]$pv = D05 '0'
        foreach ($row in $corrected[$scenario.Id].Rows) {
            $factor *= ((D05 '1') + $NewRate)
            $pv += $row.OwnerCash / $factor
        }
        if ($scenario.DistressPeriod -eq 0) {
            [decimal]$terminal = $corrected[$scenario.Id].TerminalOwnerCash / ($NewRate - $scenario.TerminalGrowth)
            $pv += $terminal / $factor
        }
        [decimal]$perShare = (Pos05 ($pv + $excessAssets)) / $shares
        $perOutcome[$scenario.Id] = $perShare
        $weighted += $scenario.Probability * $perShare
    }
    [pscustomobject]@{Rate=$NewRate; Weighted=$weighted; Outcomes=$perOutcome}
}

# Change only the explicit horizon from ten years to five, taking terminal
# economics from period 5 and retaining each outcome's original terminal growth.
function Revalue-AtHorizonFive05 {
    [decimal]$weighted = D05 '0'
    $perOutcome = [ordered]@{}
    foreach ($scenario in $scenarios) {
        if ($scenario.DistressPeriod -gt 0) {
            $perShare = $corrected[$scenario.Id].PerShare
            $perOutcome[$scenario.Id] = $perShare
            $weighted += $scenario.Probability * $perShare
            continue
        }
        [decimal]$explicitPv = D05 '0'
        for ($i=0; $i -lt 5; $i++) { $explicitPv += $corrected[$scenario.Id].Rows[$i].PV }
        $last = $corrected[$scenario.Id].Rows[4]
        [decimal]$g = $scenario.TerminalGrowth
        [decimal]$revenueNext = $last.Revenue * ((D05 '1') + $g)
        [decimal]$ebitda = $revenueNext * $scenario.EbitdaMargin[4]
        [decimal]$sbc = $revenueNext * $scenario.SbcMargin[4]
        [decimal]$integration = $revenueNext * $scenario.IntegrationMargin[4]
        [decimal]$dep = $revenueNext * $scenario.DepMargin[4]
        [decimal]$amort = $revenueNext * $scenario.AmortMargin[4]
        [decimal]$da = $dep + $amort
        [decimal]$ebit = $ebitda - $sbc - $integration - $da
        [decimal]$pretax = $ebit - $last.Debt * $scenario.InterestRate[4]
        [decimal]$tax = D05 '0'
        if ($pretax -gt 0) { $tax = $pretax * $scenario.TaxRate[4] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ((D05 '1') - $scenario.TaxRate[4]) }
        [decimal]$capex = $revenueNext * $scenario.CapexMargin[4]
        [decimal]$nwcNext = $revenueNext * $scenario.NwcRatio[4]
        [decimal]$wcInvestment = $nwcNext - ($last.Revenue * $scenario.NwcRatio[4])
        [decimal]$netInvestment = $last.InvestedCapital * $g
        if ($scenario.Id -in @('O3','O4','O5')) {
            [decimal]$minimumAtR = $nopat * $g / $r
            if ($minimumAtR -gt $netInvestment) { $netInvestment = $minimumAtR }
        }
        [decimal]$otherReinvestment = $netInvestment - ($capex - $da + $wcInvestment)
        [decimal]$netBorrowing = $leverage * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$terminalPv = ($ownerCash / ($r - $g)) / $last.Discount
        [decimal]$perShare = (Pos05 ($explicitPv + $terminalPv + $excessAssets)) / $shares
        $perOutcome[$scenario.Id] = $perShare
        $weighted += $scenario.Probability * $perShare
    }
    [pscustomobject]@{Weighted=$weighted; Outcomes=$perOutcome}
}

# Change only terminal growth to 2.5% for all going concerns, the terminal fade
# used by Fundamentalytics. Explicit schedules and all other assumptions stay put.
function Revalue-AtCommonGrowth05([decimal]$CommonGrowth) {
    [decimal]$weighted = D05 '0'
    $perOutcome = [ordered]@{}
    foreach ($scenario in $scenarios) {
        if ($scenario.DistressPeriod -gt 0) {
            $perShare = $corrected[$scenario.Id].PerShare
            $perOutcome[$scenario.Id] = $perShare
            $weighted += $scenario.Probability * $perShare
            continue
        }
        $last = $corrected[$scenario.Id].Rows[-1]
        [decimal]$revenueNext = $last.Revenue * ((D05 '1') + $CommonGrowth)
        [decimal]$ebitda = $revenueNext * $scenario.EbitdaMargin[9]
        [decimal]$sbc = $revenueNext * $scenario.SbcMargin[9]
        [decimal]$integration = $revenueNext * $scenario.IntegrationMargin[9]
        [decimal]$dep = $revenueNext * $scenario.DepMargin[9]
        [decimal]$amort = $revenueNext * $scenario.AmortMargin[9]
        [decimal]$da = $dep + $amort
        [decimal]$ebit = $ebitda - $sbc - $integration - $da
        [decimal]$pretax = $ebit - $last.Debt * $scenario.InterestRate[9]
        [decimal]$tax = D05 '0'
        if ($pretax -gt 0) { $tax = $pretax * $scenario.TaxRate[9] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ((D05 '1') - $scenario.TaxRate[9]) }
        [decimal]$capex = $revenueNext * $scenario.CapexMargin[9]
        [decimal]$nwcNext = $revenueNext * $scenario.NwcRatio[9]
        [decimal]$wcInvestment = $nwcNext - ($last.Revenue * $scenario.NwcRatio[9])
        [decimal]$netInvestment = $last.InvestedCapital * $CommonGrowth
        if ($scenario.Id -in @('O3','O4','O5')) {
            [decimal]$minimumAtR = $nopat * $CommonGrowth / $r
            if ($minimumAtR -gt $netInvestment) { $netInvestment = $minimumAtR }
        }
        [decimal]$otherReinvestment = $netInvestment - ($capex - $da + $wcInvestment)
        [decimal]$netBorrowing = $leverage * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$terminalPv = ($ownerCash / ($r - $CommonGrowth)) / $last.Discount
        [decimal]$equity = $corrected[$scenario.Id].ExplicitPV + $terminalPv + $excessAssets
        [decimal]$perShare = (Pos05 $equity) / $shares
        $perOutcome[$scenario.Id] = $perShare
        $weighted += $scenario.Probability * $perShare
    }
    [pscustomobject]@{Growth=$CommonGrowth; Weighted=$weighted; Outcomes=$perOutcome}
}

[decimal]$correctedWeighted = D05 '0'
foreach ($scenario in $scenarios) { $correctedWeighted += $scenario.Probability * $corrected[$scenario.Id].PerShare }
$rate85 = Revalue-AtRate05 (D05 '0.085')
$rate100 = Revalue-AtRate05 (D05 '0.10')
$rate1175 = Revalue-AtRate05 (D05 '0.1175')
$horizonFive = Revalue-AtHorizonFive05
$growth25 = Revalue-AtCommonGrowth05 (D05 '0.025')

if ([decimal]::Round($correctedWeighted,2) -ne (D05 '8.22')) { throw "Corrected weighted value is not 8.22: $correctedWeighted" }

Write-Output 'CONSENSUS REBASE'
$consensusPeriods | Select-Object Period,@{n='Revenue';e={R05 $_.Revenue}},@{n='NetIncome';e={R05 $_.NetIncome}},@{n='EPS';e={R05 $_.EPS}} | Format-Table -AutoSize
Write-Output ("FY2026 consensus implied Q4 revenue={0:N2}; sequential change vs preliminary Q3={1:N2}%" -f $consensusImpliedQ4Revenue, ($consensusImpliedQ4SequentialChange*(D05 '100')))
Write-Output 'MODEL COMPARISON'
$modelComparisonOutput = @(for ($i=0; $i -lt 2; $i++) {
    [pscustomobject]@{Period=$i+1; Series='Probability-weighted model'; Revenue=R05 $weightedSeries[$i].Revenue; NetIncome=R05 $weightedSeries[$i].NetIncome; EPS=R05 $weightedSeries[$i].EPS}
    [pscustomobject]@{Period=$i+1; Series='O5 Durable Distribution'; Revenue=R05 $modelSeries['O5'][$i].Revenue; NetIncome=R05 $modelSeries['O5'][$i].NetIncome; EPS=R05 $modelSeries['O5'][$i].EPS}
})
$modelComparisonOutput | Format-Table -AutoSize
Write-Output 'GAP SPLIT: CONSENSUS ADJUSTED NI MINUS O5 GAAP-LIKE NI'
$gaps | Select-Object Period,@{n='Gap';e={R05 $_.Gap}},@{n='Basis';e={R05 $_.Basis}},@{n='Scale';e={R05 $_.Scale}},@{n='MarginResidual';e={R05 $_.Margin}} | Format-Table -AutoSize
Write-Output 'O5 BASIS COMPONENTS'
$modelSeries['O5'] | Select-Object Period,@{n='Amort';e={R05 $_.Amortization}},@{n='SBC';e={R05 $_.SBC}},@{n='Integration';e={R05 $_.Integration}},@{n='AfterTaxBasis';e={R05 $_.AdjustedBasis}} | Format-Table -AutoSize
Write-Output 'OUTSIDE-METHOD DIAGNOSTICS'
@(
    [pscustomobject]@{Convention='Base corrected'; Value=R05 $correctedWeighted; Effect=R05 (D05 '0')}
    [pscustomobject]@{Convention='Discount rate 8.5%'; Value=R05 $rate85.Weighted; Effect=R05 ($rate85.Weighted-$correctedWeighted)}
    [pscustomobject]@{Convention='Discount rate 10.0%'; Value=R05 $rate100.Weighted; Effect=R05 ($rate100.Weighted-$correctedWeighted)}
    [pscustomobject]@{Convention='Discount rate 11.75%'; Value=R05 $rate1175.Weighted; Effect=R05 ($rate1175.Weighted-$correctedWeighted)}
    [pscustomobject]@{Convention='Five-year explicit horizon'; Value=R05 $horizonFive.Weighted; Effect=R05 ($horizonFive.Weighted-$correctedWeighted)}
    [pscustomobject]@{Convention='Common terminal growth 2.5%'; Value=R05 $growth25.Weighted; Effect=R05 ($growth25.Weighted-$correctedWeighted)}
) | Format-Table -AutoSize
Write-Output 'RATE EFFECTS BY OUTCOME'
$rateOutcomeOutput = @(foreach ($scenario in $scenarios) {
    [pscustomobject]@{
        Outcome=$scenario.Id
        Base=R05 $corrected[$scenario.Id].PerShare
        At8_5=R05 $rate85.Outcomes[$scenario.Id]
        Effect8_5=R05 ($rate85.Outcomes[$scenario.Id]-$corrected[$scenario.Id].PerShare)
        At10=R05 $rate100.Outcomes[$scenario.Id]
        Effect10=R05 ($rate100.Outcomes[$scenario.Id]-$corrected[$scenario.Id].PerShare)
    }
})
$rateOutcomeOutput | Format-Table -AutoSize
