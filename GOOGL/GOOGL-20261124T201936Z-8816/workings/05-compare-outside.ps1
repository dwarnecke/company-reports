$ErrorActionPreference = 'Stop'

# Alphabet compare-stage calculations as of 2026-11-24.
# USD millions except rates and per-share figures. Inputs are at the top.

# Latest consensus snapshot available before the valuation date (2026-11-23).
[decimal]$consensusQ42026Revenue = 142300
[decimal]$consensusQ42026Eps = 3.18
[decimal]$consensusFY2027Revenue = 637080
[decimal]$consensusFY2027Eps = 14.97
[decimal]$consensusFY2028Revenue = 785130
[decimal]$consensusFY2028Eps = 18.37

# Primary guidance bridge and conservative compare-stage correction.
[decimal]$fy2026CapexGuidanceMidpoint = 200000
[decimal]$nineMonth2026Capex = 131953
[decimal]$fy2027CapexPlanningJudgment = 250000
$capexCorrectionIds = @('O1','O3','O4','O6')

# Outside-method bridge inputs.
[decimal]$sondeDiscountRate = 0.095
[decimal]$sondeTerminalGrowth = 0.030
[decimal]$sondeNonOperatingValue = 29500 + 58100 + 6400 + 117700 + 77400
[decimal]$sondeShares = 12348
[decimal]$cmbiFY2027OtherIncomePretax = 6536
[decimal]$cmbiFY2028OtherIncomePretax = 7914

# Reuse the independently recomputed model and its functions/inputs.
$priorOutput = . .\04-refute-recompute.ps1

# Required decimal/repeated-multiplication known check.
[decimal]$knownFactor = [decimal]1 / ([decimal]1 + [decimal]0.10)
[decimal]$knownTwoPeriod = $knownFactor * $knownFactor
if ([decimal]::Round($knownTwoPeriod,6) -ne [decimal]0.826446) {
    throw 'Known decimal calculation failed.'
}

function Copy-Case([hashtable]$source) {
    $copy = [ordered]@{}
    foreach ($key in $source.Keys) { $copy[$key] = $source[$key] }
    $copy.Capex = [decimal[]]@($source.Capex | ForEach-Object { [decimal]$_ })
    return $copy
}

$revisedCases = [ordered]@{}
foreach ($item in $cases.GetEnumerator()) {
    $revisedCases[$item.Key] = Copy-Case $item.Value
}

# Q4 annualized capex is the residual needed to reach the midpoint of guidance.
[decimal]$q42026AnnualizedCapex = ($fy2026CapexGuidanceMidpoint - $nineMonth2026Capex) * [decimal]4
[decimal]$period1CapexTarget = $q4Weight * $q42026AnnualizedCapex +
    $fy27Weight * $fy2027CapexPlanningJudgment

# Set only period-one capex in demand-led paths; all later ratios and all other
# drivers remain as refute left them.
foreach ($id in $capexCorrectionIds) {
    [decimal]$p1Revenue = [decimal]$corrected[$id].Rows[0].Revenue
    $revisedCases[$id].Capex[0] = $period1CapexTarget / $p1Revenue
}

function Calculate-Portfolio {
    param(
        [decimal]$DiscountRate,
        [decimal]$TerminalGrowth,
        [decimal]$EquityExcessAssets,
        [decimal]$ShareDenominator,
        [switch]$ReturnDetails
    )
    [decimal]$savedG = $g
    $script:g = $TerminalGrowth
    try {
        $details = [ordered]@{}
        [decimal]$weighted = 0
        foreach ($item in $revisedCases.GetEnumerator()) {
            $details[$item.Key] = Value-Case -Case $item.Value -DiscountRate $DiscountRate `
                -DebtShare $correctedL -OpeningOperatingCapital $correctedInvestedCapital `
                -EquityExcessAssets $EquityExcessAssets -AlignFadeToTerminalReinvestment `
                -MoveTerminalRWithDiscountRate
            [decimal]$equityAtRequestedShares = [decimal]$details[$item.Key].Equity
            [decimal]$perShareAtRequestedShares = $equityAtRequestedShares / $ShareDenominator
            $details[$item.Key] | Add-Member -NotePropertyName RequestedPerShare `
                -NotePropertyValue $perShareAtRequestedShares
            $weighted += [decimal]$item.Value.Probability * $perShareAtRequestedShares
        }
        [decimal]$o7OperatingValue = ([decimal]$details.O1.PVForecast + [decimal]$details.O1.PVTerminal) *
            ([decimal]1-$splitHaircut)
        [decimal]$o7 = ($o7OperatingValue + $EquityExcessAssets) / $ShareDenominator
        $weighted += [decimal]0.02 * $o7
        $result = [pscustomobject]@{ Weighted=$weighted; Details=$details; O7=$o7 }
        return $result
    }
    finally {
        $script:g = $savedG
    }
}

$revised = Calculate-Portfolio -DiscountRate $r -TerminalGrowth $g `
    -EquityExcessAssets $correctedExcessAssets -ShareDenominator $shares -ReturnDetails

# Recompute the four required sensitivities for every changed outcome.
$revisedSensitivities = [ordered]@{}
foreach ($id in $capexCorrectionIds) {
    $case = $revisedCases[$id]
    $revisedSensitivities[$id] = [pscustomobject]@{
        Minus100=(Value-Case -Case $case -DiscountRate ($r-[decimal]0.01) -DebtShare $correctedL `
            -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets `
            -AlignFadeToTerminalReinvestment -MoveTerminalRWithDiscountRate).PerShare
        Plus100=(Value-Case -Case $case -DiscountRate ($r+[decimal]0.01) -DebtShare $correctedL `
            -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets `
            -AlignFadeToTerminalReinvestment -MoveTerminalRWithDiscountRate).PerShare
        NoBorrowing=(Value-Case -Case $case -DiscountRate $r -DebtShare $correctedL `
            -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets `
            -AlignFadeToTerminalReinvestment -NoNewBorrowing).PerShare
        HoldRatios=(Value-Case -Case $case -DiscountRate $r -DebtShare $correctedL `
            -OpeningOperatingCapital $correctedInvestedCapital -EquityExcessAssets $correctedExcessAssets `
            -HoldPreFadeRatios).PerShare
    }
}
$revisedO7Sensitivities = [pscustomobject]@{
    Minus100=((([decimal]$revisedSensitivities.O1.Minus100*$shares)-$correctedExcessAssets)*
        ([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
    Plus100=((([decimal]$revisedSensitivities.O1.Plus100*$shares)-$correctedExcessAssets)*
        ([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
    NoBorrowing=((([decimal]$revisedSensitivities.O1.NoBorrowing*$shares)-$correctedExcessAssets)*
        ([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
    HoldRatios=((([decimal]$revisedSensitivities.O1.HoldRatios*$shares)-$correctedExcessAssets)*
        ([decimal]1-$splitHaircut)+$correctedExcessAssets)/$shares
}

# Consensus rebased to the run's exact 38/365 stub + 327/365 next-FY convention.
[decimal]$consensusP1Revenue = $q4Weight * ([decimal]4*$consensusQ42026Revenue) +
    $fy27Weight * $consensusFY2027Revenue
[decimal]$consensusP1Eps = $q4Weight * ([decimal]4*$consensusQ42026Eps) +
    $fy27Weight * $consensusFY2027Eps
[decimal]$consensusP1NetIncome = $consensusP1Eps * $shares
[decimal]$consensusP2Revenue = $q4Weight * $consensusFY2027Revenue +
    $fy27Weight * $consensusFY2028Revenue
[decimal]$consensusP2Eps = $q4Weight * $consensusFY2027Eps +
    $fy27Weight * $consensusFY2028Eps
[decimal]$consensusP2NetIncome = $consensusP2Eps * $shares

$modelWeights = [ordered]@{ O1=[decimal]0.37; O2=[decimal]0.20; O3=[decimal]0.15; O4=[decimal]0.15; O5=[decimal]0.08; O6=[decimal]0.05 }
[decimal[]]$weightedRevenue = @([decimal]0,[decimal]0)
[decimal[]]$weightedNetIncome = @([decimal]0,[decimal]0)
foreach ($id in $modelWeights.Keys) {
    for ($p=0; $p -lt 2; $p++) {
        $weightedRevenue[$p] += [decimal]$modelWeights[$id] * [decimal]$revised.Details[$id].Rows[$p].Revenue
        $weightedNetIncome[$p] += [decimal]$modelWeights[$id] * [decimal]$revised.Details[$id].Rows[$p].NetIncome
    }
}
[decimal[]]$weightedEps = @(
    ([decimal]$weightedNetIncome[0] / $shares),
    ([decimal]$weightedNetIncome[1] / $shares)
)

# Consensus-to-most-likely O1 net-income gap decomposition.
[decimal[]]$consensusRevenue = @($consensusP1Revenue,$consensusP2Revenue)
[decimal[]]$consensusNetIncome = @($consensusP1NetIncome,$consensusP2NetIncome)
[decimal[]]$gap = @([decimal]0,[decimal]0)
[decimal[]]$basis = @([decimal]0,[decimal]0)
[decimal[]]$scale = @([decimal]0,[decimal]0)
[decimal[]]$margin = @([decimal]0,[decimal]0)
$basis[0] = $fy27Weight * $cmbiFY2027OtherIncomePretax * ([decimal]1-$taxRate)
$basis[1] = ($q4Weight*$cmbiFY2027OtherIncomePretax + $fy27Weight*$cmbiFY2028OtherIncomePretax) *
    ([decimal]1-$taxRate)
for ($p=0; $p -lt 2; $p++) {
    [decimal]$o1Revenue = [decimal]$revised.Details.O1.Rows[$p].Revenue
    [decimal]$o1NetIncome = [decimal]$revised.Details.O1.Rows[$p].NetIncome
    [decimal]$o1NetMargin = $o1NetIncome / $o1Revenue
    $gap[$p] = $consensusNetIncome[$p] - $o1NetIncome
    $scale[$p] = ($consensusRevenue[$p] - $o1Revenue) * $o1NetMargin
    $margin[$p] = $gap[$p] - $basis[$p] - $scale[$p]
}

# One-convention-at-a-time diagnostic bridges to Sonde's disclosed method.
$sondeRateOnly = Calculate-Portfolio -DiscountRate $sondeDiscountRate -TerminalGrowth $g `
    -EquityExcessAssets $correctedExcessAssets -ShareDenominator $shares
$sondeGrowthOnly = Calculate-Portfolio -DiscountRate $r -TerminalGrowth $sondeTerminalGrowth `
    -EquityExcessAssets $correctedExcessAssets -ShareDenominator $shares
$sondeAssetsOnly = Calculate-Portfolio -DiscountRate $r -TerminalGrowth $g `
    -EquityExcessAssets $sondeNonOperatingValue -ShareDenominator $shares
$sondeSharesOnly = Calculate-Portfolio -DiscountRate $r -TerminalGrowth $g `
    -EquityExcessAssets $correctedExcessAssets -ShareDenominator $sondeShares

Write-Output 'Known calculation PASS: 1/(1+10%)^2 = 0.826446 by repeated multiplication.'
Write-Output ("Capex bridge: Q4-2026 annualized={0:N3}; FY2027 judgment={1:N3}; P1 target={2:N3}" -f `
    $q42026AnnualizedCapex,$fy2027CapexPlanningJudgment,$period1CapexTarget)
Write-Output ("Weighted value: refute={0:N6}; revised={1:N6}; effect={2:N6}" -f `
    $correctedWeightedValue,$revised.Weighted,($revised.Weighted-$correctedWeightedValue))

Write-Output "`nREVISED OUTCOMES"
foreach ($item in $revisedCases.GetEnumerator()) {
    $id=$item.Key
    Write-Output ("{0}|probability={1:N2}|value={2:N6}|P1 revenue={3:N3}|P1 NI={4:N3}|P1 capex={5:N3}|P2 revenue={6:N3}|P2 NI={7:N3}" -f `
        $id,$item.Value.Probability,$revised.Details[$id].RequestedPerShare,
        $revised.Details[$id].Rows[0].Revenue,$revised.Details[$id].Rows[0].NetIncome,$revised.Details[$id].Rows[0].Capex,
        $revised.Details[$id].Rows[1].Revenue,$revised.Details[$id].Rows[1].NetIncome)
}
Write-Output ("O7|probability=0.02|value={0:N6}" -f $revised.O7)

Write-Output "`nREVISED SENSITIVITIES"
foreach ($id in $capexCorrectionIds) {
    $s=$revisedSensitivities[$id]
    Write-Output ("{0}|minus100={1:N6}|plus100={2:N6}|no borrowing={3:N6}|hold ratios={4:N6}" -f `
        $id,$s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios)
}
Write-Output ("O7|minus100={0:N6}|plus100={1:N6}|no borrowing={2:N6}|hold ratios={3:N6}" -f `
    $revisedO7Sensitivities.Minus100,$revisedO7Sensitivities.Plus100,
    $revisedO7Sensitivities.NoBorrowing,$revisedO7Sensitivities.HoldRatios)

Write-Output "`nCONSENSUS AND MODEL"
Write-Output ("P1|consensus revenue={0:N3}|NI={1:N3}|EPS={2:N6}|weighted revenue={3:N3}|NI={4:N3}|EPS={5:N6}|O1 revenue={6:N3}|NI={7:N3}|EPS={8:N6}" -f `
    $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps,$weightedRevenue[0],$weightedNetIncome[0],$weightedEps[0],
    $revised.Details.O1.Rows[0].Revenue,$revised.Details.O1.Rows[0].NetIncome,([decimal]$revised.Details.O1.Rows[0].NetIncome/$shares))
Write-Output ("P2|consensus revenue={0:N3}|NI={1:N3}|EPS={2:N6}|weighted revenue={3:N3}|NI={4:N3}|EPS={5:N6}|O1 revenue={6:N3}|NI={7:N3}|EPS={8:N6}" -f `
    $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps,$weightedRevenue[1],$weightedNetIncome[1],$weightedEps[1],
    $revised.Details.O1.Rows[1].Revenue,$revised.Details.O1.Rows[1].NetIncome,([decimal]$revised.Details.O1.Rows[1].NetIncome/$shares))
Write-Output ("P1 gap={0:N3}|basis={1:N3}|scale={2:N3}|margin={3:N3}|check={4:N6}" -f `
    $gap[0],$basis[0],$scale[0],$margin[0],($gap[0]-$basis[0]-$scale[0]-$margin[0]))
Write-Output ("P2 gap={0:N3}|basis={1:N3}|scale={2:N3}|margin={3:N3}|check={4:N6}" -f `
    $gap[1],$basis[1],$scale[1],$margin[1],($gap[1]-$basis[1]-$scale[1]-$margin[1]))

Write-Output "`nSONDE BRIDGE (each change independently from revised base)"
Write-Output ("rate 9.33% to 9.50%|value={0:N6}|effect={1:N6}" -f $sondeRateOnly.Weighted,($sondeRateOnly.Weighted-$revised.Weighted))
Write-Output ("g 4.00% to 3.00%|value={0:N6}|effect={1:N6}" -f $sondeGrowthOnly.Weighted,($sondeGrowthOnly.Weighted-$revised.Weighted))
Write-Output ("non-operating value {0:N3} to {1:N3}|value={2:N6}|effect={3:N6}" -f `
    $correctedExcessAssets,$sondeNonOperatingValue,$sondeAssetsOnly.Weighted,($sondeAssetsOnly.Weighted-$revised.Weighted))
Write-Output ("shares {0:N3} to {1:N3}|value={2:N6}|effect={3:N6}" -f `
    $shares,$sondeShares,$sondeSharesOnly.Weighted,($sondeSharesOnly.Weighted-$revised.Weighted))
