# Stage 05: date-align outside consensus and recompute valuation convention bridges.
# Units are USD millions except EPS, share counts, rates and per-share values.

[decimal]$consensusFy2026Revenue = 978
[decimal]$consensusFy2027Revenue = 1346
[decimal]$consensusFy2028Revenue = 1758
[decimal]$consensusFy2026NetIncome = -194
[decimal]$consensusFy2027NetIncome = -79
[decimal]$consensusFy2028NetIncome = 35
[decimal]$reported9m2026Revenue = 702.248
[decimal]$reported9m2026NetIncome = -173.957
[decimal]$daysRemainingQ4AtValuation = 50
[decimal]$daysInQ4 = 92
[decimal]$daysAtStartOfCalendarYear = 315
[decimal]$daysAtEndOfCalendarYear = 50
[decimal]$daysInYear = 365
[decimal]$guidedQ4NetInterestIncome = 45
[decimal]$valueInvestingShares = 598.46
[decimal]$evercoreShares = 671
[decimal]$oscConditionalLoan = 150
[decimal]$reportedBacklog = 3572.965
[decimal]$backlogTwelveMonthShare = 0.33

[decimal]$known = 100
[decimal]$knownFactor = 1
1..2 | ForEach-Object { $knownFactor *= (1 + [decimal]0.10) }
if (($known * $knownFactor) -ne [decimal]121) { throw 'Decimal test failed.' }

# Reuse the independently reconstructed cases and corrected owner-cash schedules.
. .\04-refute-recompute.ps1 | Out-Null

function Get-WeightedValue {
    param([object[]]$InputCases)
    [decimal]$answer = 0
    foreach ($case in $InputCases) {
        $answer += $case.Probability * (Invoke-Recompute $case $true).Value
    }
    $answer
}

function Get-CaseValueFromRowsAtRate {
    param($case,$corrected,[decimal]$Rate)
    [decimal]$df = 1
    [decimal]$pv = 0
    foreach ($row in $corrected.Rows) {
        $df *= (1+$Rate)
        $pv += $row.OwnerCash/$df
    }
    if (-not $case.Default) {
        [int]$j = $corrected.Rows.Count-1
        [decimal]$tailRevenue = $corrected.Rows[$j].Revenue
        [decimal]$tailPreviousRevenue = $tailRevenue
        [decimal]$tailDebt = $corrected.Rows[$j].Debt
        for ($n=1;$n -le 500;$n++) {
            $tailRevenue *= (1+$g)
            [decimal]$tailDa = $tailRevenue*$case.DaRatio[$j]
            [decimal]$tailEbit = $tailRevenue*($case.EbitdaMargin[$j]-$case.DaRatio[$j])
            [decimal]$tailInterest = $tailDebt*$case.InterestRate[$j]
            [decimal]$tailPretax = $tailEbit-$tailInterest
            [decimal]$tailTax = if($tailPretax -gt 0){$tailPretax*[decimal]0.25}else{0}
            [decimal]$tailNi = $tailPretax-$tailTax
            [decimal]$tailCapex = $tailRevenue*$case.CapexRatio[$j]
            [decimal]$tailWc = ($tailRevenue-$tailPreviousRevenue)*$case.WcRate[$j]
            [decimal]$tailOther = $tailRevenue*$case.OtherRatio[$j]
            [decimal]$tailNetInvestment = $tailCapex-$tailDa+$tailWc+$tailOther
            [decimal]$tailBorrow = $case.L*$tailNetInvestment
            [decimal]$tailOwnerCash = $tailNi+$tailDa-$tailCapex-$tailWc-$tailOther+$tailBorrow
            $df *= (1+$Rate)
            [decimal]$contribution = $tailOwnerCash/$df
            $pv += $contribution
            $tailDebt += $tailBorrow
            $tailPreviousRevenue = $tailRevenue
            if ([math]::Abs([double]$contribution) -lt 0.000000001) { break }
        }
    }
    [decimal]$unfloored = ($pv+$corrected.Excess)*$corrected.Ownership/$shares
    if($unfloored -lt 0){[decimal]0}else{$unfloored}
}

function Get-WeightedValueAtRate {
    param([decimal]$Rate)
    [decimal]$answer = 0
    foreach ($bundle in $bundles) {
        $answer += $bundle.Case.Probability*(Get-CaseValueFromRowsAtRate $bundle.Case $bundle.Corrected $Rate)
    }
    $answer
}

function Get-WeightedValueAtGrowth {
    param([decimal]$Growth)
    [decimal]$saved = $script:g
    $script:g = $Growth
    [decimal]$answer = Get-WeightedValue $cases
    $script:g = $saved
    $answer
}

function Get-WeightedValueAtShares {
    param([decimal]$ShareCount)
    [decimal]$savedShares = $script:shares
    [decimal]$savedOwnership = $script:correctedOwnership
    $script:shares = $ShareCount
    $script:correctedOwnership = $ShareCount / ($ShareCount + $correctedTxnShares)
    [decimal]$answer = Get-WeightedValue $cases
    $script:shares = $savedShares
    $script:correctedOwnership = $savedOwnership
    $answer
}

function Get-TruncatedCase {
    param($case,[int]$Years)
    [int]$n = [math]::Min($Years,$case.Space.Count)
    New-Case $case.Id $case.Name $case.Probability $case.Close $case.Default `
      ([decimal[]]$case.ElectronMissions[0..($n-1)]) ([decimal[]]$case.ElectronAsp[0..($n-1)]) `
      ([decimal[]]$case.NeutronMissions[0..($n-1)]) ([decimal[]]$case.NeutronAsp[0..($n-1)]) `
      ([decimal[]]$case.Space[0..($n-1)]) ([decimal[]]$case.Subscribers[0..($n-1)]) `
      ([decimal[]]$case.Arpu[0..($n-1)]) ([decimal[]]$case.NetworkOther[0..($n-1)]) `
      ([decimal[]]$case.EbitdaMargin[0..($n-1)]) ([decimal[]]$case.DaRatio[0..($n-1)]) `
      ([decimal[]]$case.CapexRatio[0..($n-1)]) ([decimal[]]$case.WcRate[0..($n-1)]) `
      ([decimal[]]$case.OtherRatio[0..($n-1)]) ([decimal[]]$case.TaxRate[0..($n-1)]) `
      ([decimal[]]$case.InterestRate[0..($n-1)]) $case.PreviousRevenue $case.L
}

$fiveYearCases = @($cases | ForEach-Object { Get-TruncatedCase $_ 5 })
[decimal]$baseValue = Get-WeightedValue $cases
[decimal]$fiveYearValue = Get-WeightedValue $fiveYearCases

# Period 1 starts on 2026-11-12. Use the current FY2026 consensus less filed
# 9M actuals for the Q4 consensus, prorated for the 50 days still to come; then
# add 315/365 of FY2027. Period 2 uses adjacent calendar-year estimates.
[decimal]$consensusQ4Revenue = $consensusFy2026Revenue - $reported9m2026Revenue
[decimal]$consensusQ4NetIncome = $consensusFy2026NetIncome - $reported9m2026NetIncome
[decimal]$consensusP1Revenue = $consensusQ4Revenue*$daysRemainingQ4AtValuation/$daysInQ4 + $consensusFy2027Revenue*$daysAtStartOfCalendarYear/$daysInYear
[decimal]$consensusP1NetIncome = $consensusQ4NetIncome*$daysRemainingQ4AtValuation/$daysInQ4 + $consensusFy2027NetIncome*$daysAtStartOfCalendarYear/$daysInYear
[decimal]$consensusP2Revenue = $consensusFy2027Revenue*$daysAtEndOfCalendarYear/$daysInYear + $consensusFy2028Revenue*$daysAtStartOfCalendarYear/$daysInYear
[decimal]$consensusP2NetIncome = $consensusFy2027NetIncome*$daysAtEndOfCalendarYear/$daysInYear + $consensusFy2028NetIncome*$daysAtStartOfCalendarYear/$daysInYear

[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NetIncome = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NetIncome = 0
foreach ($bundle in $bundles) {
    $weightedP1Revenue += $bundle.Case.Probability*$bundle.Corrected.Rows[0].Revenue
    $weightedP1NetIncome += $bundle.Case.Probability*$bundle.Corrected.Rows[0].NI
    $weightedP2Revenue += $bundle.Case.Probability*$bundle.Corrected.Rows[1].Revenue
    $weightedP2NetIncome += $bundle.Case.Probability*$bundle.Corrected.Rows[1].NI
}

$o2Bundle = $bundles | Where-Object { $_.Case.Id -eq 'O2' }
$o2Case = $o2Bundle.Case
$o2 = $o2Bundle.Corrected
$o2Components = Get-Components $o2Case
[decimal]$o2P1NetworkRevenue = $o2Components[0].NetworkRecognized
[decimal]$o2P2NetworkRevenue = $o2Components[1].NetworkRecognized
[decimal]$o2P1RocketRevenue = $o2Components[0].Rocket
[decimal]$o2P2RocketRevenue = $o2Components[1].Rocket
[decimal]$o2P1NetMargin = $o2.Rows[0].NI/$o2.Rows[0].Revenue
[decimal]$o2P2NetMargin = $o2.Rows[1].NI/$o2.Rows[1].Revenue

# Acquisition-basis diagnostic: acquired network revenue at each period's
# consolidated EBIT margin, plus identifiable retained Iridium term-loan
# interest. For P2, include the P1 borrowing attributable to network investment.
[decimal]$o2P1NetworkEbit = $o2P1NetworkRevenue*($o2Case.EbitdaMargin[0]-$o2Case.DaRatio[0])
[decimal]$o2P1AcquiredDebtInterest = [decimal]1775*[decimal]0.0675*$partial
[decimal]$o2P1AcquisitionNi = $o2P1NetworkEbit-$o2P1AcquiredDebtInterest
[decimal]$o2P1NetworkWc = (($o2Components[0].NetworkFull-$iridiumTtmRevenue)*$partial)*$o2Case.WcRate[0]
[decimal]$o2P1NetworkNetInvestment = $o2P1NetworkRevenue*($o2Case.CapexRatio[0]-$o2Case.DaRatio[0]+$o2Case.OtherRatio[0])+$o2P1NetworkWc
[decimal]$o2P1NetworkBorrow = $o2Case.L*$o2P1NetworkNetInvestment
[decimal]$o2P2NetworkEbit = $o2P2NetworkRevenue*($o2Case.EbitdaMargin[1]-$o2Case.DaRatio[1])
[decimal]$o2P2AcquiredDebtInterest = ([decimal]1775+$o2P1NetworkBorrow)*$o2Case.InterestRate[1]
[decimal]$o2P2AcquisitionNi = $o2P2NetworkEbit-$o2P2AcquiredDebtInterest

[decimal]$p1Gap = $consensusP1NetIncome-$o2.Rows[0].NI
[decimal]$p2Gap = $consensusP2NetIncome-$o2.Rows[1].NI
[decimal]$p1GuidedInterestBasis = $guidedQ4NetInterestIncome*$daysRemainingQ4AtValuation/$daysInQ4
[decimal]$p1Basis = -$o2P1AcquisitionNi+$p1GuidedInterestBasis
[decimal]$p2Basis = -$o2P2AcquisitionNi
[decimal]$p1Scale = ($consensusP1Revenue-$o2P1RocketRevenue)*$o2P1NetMargin
[decimal]$p2Scale = ($consensusP2Revenue-$o2P2RocketRevenue)*$o2P2NetMargin
[decimal]$p1MarginResidual = $p1Gap-$p1Basis-$p1Scale
[decimal]$p2MarginResidual = $p2Gap-$p2Basis-$p2Scale

Write-Output ('Known decimal test: 100 x 1.1 x 1.1 = {0:F2}' -f ($known*$knownFactor))
Write-Output ('Consensus Q4 implied|Revenue={0:F6}|NI={1:F6}' -f $consensusQ4Revenue,$consensusQ4NetIncome)
Write-Output ('Consensus P1|Revenue={0:F6}|NI={1:F6}|EPS={2:F6}' -f $consensusP1Revenue,$consensusP1NetIncome,($consensusP1NetIncome/$shares))
Write-Output ('Consensus P2|Revenue={0:F6}|NI={1:F6}|EPS={2:F6}' -f $consensusP2Revenue,$consensusP2NetIncome,($consensusP2NetIncome/$shares))
Write-Output ('Weighted P1|Revenue={0:F6}|NI={1:F6}|EPS={2:F6}' -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$shares))
Write-Output ('Weighted P2|Revenue={0:F6}|NI={1:F6}|EPS={2:F6}' -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$shares))
Write-Output ('O2 P1|Revenue={0:F6}|NI={1:F6}|EPS={2:F6}|Rocket={3:F6}|Network={4:F6}' -f $o2.Rows[0].Revenue,$o2.Rows[0].NI,($o2.Rows[0].NI/$shares),$o2P1RocketRevenue,$o2P1NetworkRevenue)
Write-Output ('O2 P2|Revenue={0:F6}|NI={1:F6}|EPS={2:F6}|Rocket={3:F6}|Network={4:F6}' -f $o2.Rows[1].Revenue,$o2.Rows[1].NI,($o2.Rows[1].NI/$shares),$o2P2RocketRevenue,$o2P2NetworkRevenue)
Write-Output ('P1 gap|Gap={0:F6}|Basis={1:F6}|Scale={2:F6}|MarginResidual={3:F6}|AcquisitionNI={4:F6}|GuidedInterest={5:F6}|Check={6:F6}' -f $p1Gap,$p1Basis,$p1Scale,$p1MarginResidual,$o2P1AcquisitionNi,$p1GuidedInterestBasis,($p1Basis+$p1Scale+$p1MarginResidual))
Write-Output ('P2 gap|Gap={0:F6}|Basis={1:F6}|Scale={2:F6}|MarginResidual={3:F6}|AcquisitionNI={4:F6}|Check={5:F6}' -f $p2Gap,$p2Basis,$p2Scale,$p2MarginResidual,$o2P2AcquisitionNi,($p2Basis+$p2Scale+$p2MarginResidual))
Write-Output ('Bridge base={0:F6}' -f $baseValue)
foreach ($altRate in @([decimal]0.0834,[decimal]0.15,[decimal]0.165,[decimal]0.18)) {
    [decimal]$v = Get-WeightedValueAtRate $altRate
    Write-Output ('Bridge rate {0:P2}|Value={1:F6}|Effect={2:F6}' -f $altRate,$v,($v-$baseValue))
}
[decimal]$g22 = Get-WeightedValueAtGrowth ([decimal]0.022)
Write-Output ('Bridge g 2.20%|Value={0:F6}|Effect={1:F6}' -f $g22,($g22-$baseValue))
Write-Output ('Bridge horizon 5|Value={0:F6}|Effect={1:F6}' -f $fiveYearValue,($fiveYearValue-$baseValue))
foreach ($altShares in @($valueInvestingShares,$evercoreShares)) {
    [decimal]$v = Get-WeightedValueAtShares $altShares
    Write-Output ('Bridge shares {0:F3}|Value={1:F6}|Effect={2:F6}' -f $altShares,$v,($v-$baseValue))
}

[decimal]$oscWeightedGrossCeiling = 0
foreach ($bundle in $bundles) {
    [decimal]$perShareCeiling = if($bundle.Case.Id -in @('O1','O2')) {
        $oscConditionalLoan*$correctedOwnership/$shares
    } elseif($bundle.Case.Id -eq 'O4') {
        $oscConditionalLoan/$shares
    } else { 0 }
    if($perShareCeiling -ne 0) {
        Write-Output ('OSC gross ceiling {0}|PerShare={1:F6}' -f $bundle.Case.Id,$perShareCeiling)
    }
    $oscWeightedGrossCeiling += $bundle.Case.Probability*$perShareCeiling
}
Write-Output ('OSC weighted gross ceiling={0:F6}' -f $oscWeightedGrossCeiling)
Write-Output ('Backlog expected within 12 months={0:F6}' -f ($reportedBacklog*$backlogTwelveMonthShare))

foreach ($bundle in $bundles) {
    [decimal]$enterprise = $bundle.Corrected.Unfloored*$shares/$bundle.Corrected.Ownership
    [decimal]$altOwnership = if($bundle.Case.Close){$valueInvestingShares/($valueInvestingShares+$correctedTxnShares)}else{1}
    [decimal]$altUnfloored = $enterprise*$altOwnership/$valueInvestingShares
    [decimal]$altValue = if($altUnfloored -lt 0){0}else{$altUnfloored}
    Write-Output ('598.46 shares {0}|Value={1:F6}|Effect={2:F6}' -f $bundle.Case.Id,$altValue,($altValue-$bundle.Corrected.Value))
}
