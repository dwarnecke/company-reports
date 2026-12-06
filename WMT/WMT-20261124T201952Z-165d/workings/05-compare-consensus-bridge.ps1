$ErrorActionPreference = 'Stop'

# Walmart compare-stage calculations. USD millions except per-share amounts.
# The corrected refute model is deliberately reused so later stages can change
# its inputs once. All new inputs are [decimal], and discount factors are built
# by repeated multiplication (never [math]::Pow).

# Required small known calculation.
[decimal]$compareKnownLeft = 9
[decimal]$compareKnownRight = 6
[decimal]$compareKnownResult = $compareKnownLeft * $compareKnownRight
if ($compareKnownResult -ne [decimal]54) { throw 'Decimal arithmetic check failed.' }

# Consensus fiscal-year inputs (years end January 31).
# QDD Research consensus snapshot dated 2026-11-23; EPS is normalized/adjusted.
[decimal]$consensusFy27Revenue = 753968
[decimal]$consensusFy28Revenue = 785236
[decimal]$consensusFy29Revenue = 822362
[decimal]$consensusFy27Eps = 2.89
[decimal]$consensusFy28Eps = 3.22
[decimal]$consensusFy29Eps = 3.60
[decimal]$daysValuationToFy27End = 68
[decimal]$daysFy28AfterJanuary = 297
[decimal]$daysPeriod2InFy28 = 68
[decimal]$daysPeriod2InFy29 = 298
[decimal]$daysFy27 = 365
[decimal]$daysFy28 = 365
[decimal]$daysFy29 = 366

# Disclosed outside-method conventions.
[decimal]$morningstarRate = 0.0700
[int]$morningstarHorizon = 10
[decimal]$henryRate = 0.0709
[int]$henryHorizon = 5
[decimal]$henryTerminalGrowth = 0.030
[decimal]$henryTerminalReturn = 0.203

# Import the independently recomputed, corrected model and suppress its report.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Invoke-HorizonValue {
    param(
        [Parameter(Mandatory)]$Case,
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][int]$Horizon,
        [decimal]$TerminalGrowth = -1,
        [decimal]$TerminalReturn = -1
    )

    if ($Horizon -lt 1 -or $Horizon -gt 10) { throw 'Horizon must be from 1 through 10.' }
    [decimal]$us = 0
    [decimal]$intl = 0
    [decimal]$sams = 0
    [decimal]$priorNwc = $openingNwc
    [decimal]$debt = $openingDebt
    [decimal]$discountFactor = 1
    [decimal]$explicitPv = 0
    $schedule = @()

    for ($period = 0; $period -lt $Horizon; $period++) {
        if ($period -eq 0) {
            $us = $fy27Us * (($remainingFy27Days / $yearDays) + ($nextFyDays / $yearDays) * (1 + $Case.UsGrowth[$period]))
            $intl = $fy27International * (($remainingFy27Days / $yearDays) + ($nextFyDays / $yearDays) * (1 + $Case.IntlGrowth[$period]))
            $sams = $fy27Sams * (($remainingFy27Days / $yearDays) + ($nextFyDays / $yearDays) * (1 + $Case.SamsGrowth[$period]))
        } else {
            $us *= 1 + $Case.UsGrowth[$period]
            $intl *= 1 + $Case.IntlGrowth[$period]
            $sams *= 1 + $Case.SamsGrowth[$period]
        }

        [decimal]$revenue = $us + $intl + $sams + $corporateRevenue
        [decimal]$operatingIncome = ($us * $Case.UsMargin[$period]) + ($intl * $Case.IntlMargin[$period]) + ($sams * $Case.SamsMargin[$period]) - ($revenue * $Case.CorpCost[$period])
        [decimal]$interest = $debt * $interestRate
        [decimal]$netIncomeCommon = ($operatingIncome - $interest) * (1 - $taxRate) * (1 - $nciRate)
        [decimal]$da = $revenue * $Case.Da[$period]
        [decimal]$capex = $revenue * $Case.Capex[$period]
        [decimal]$endingNwc = $revenue * $Case.Nwc[$period]
        [decimal]$wcInvestment = $endingNwc - $priorNwc
        [decimal]$otherInvestment = ($revenue * $Case.Other[$period]) + $Case.Reset[$period]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowing = $debtFraction * $netInvestment
        [decimal]$ownerCashFlow = $netIncomeCommon - $netInvestment + $borrowing
        $debt += $borrowing
        $discountFactor *= 1 + $Rate
        $explicitPv += $ownerCashFlow / $discountFactor
        $schedule += [pscustomobject]@{ Period=$period+1; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncomeCommon=$netIncomeCommon; Debt=$debt }
        $priorNwc = $endingNwc
    }

    $last = $schedule[-1]
    [decimal]$g = $Case.G
    if ($TerminalGrowth -ge 0) { $g = $TerminalGrowth }
    [decimal]$returnOnNewCapital = $Rate
    if ($Case.Moat) { $returnOnNewCapital = $Case.R }
    if ($TerminalReturn -ge 0) { $returnOnNewCapital = $TerminalReturn }
    [decimal]$periodNextRevenue = $last.Revenue * (1 + $g)
    [decimal]$periodNextOperatingIncome = $periodNextRevenue * ($last.OperatingIncome / $last.Revenue)
    [decimal]$periodNextNetIncome = ($periodNextOperatingIncome - ($last.Debt * $interestRate)) * (1 - $taxRate) * (1 - $nciRate)
    [decimal]$periodNextNopat = $periodNextOperatingIncome * (1 - $taxRate)
    [decimal]$periodNextNetInvestment = ($g / $returnOnNewCapital) * $periodNextNopat
    [decimal]$periodNextBorrowing = $debtFraction * $periodNextNetInvestment
    [decimal]$periodNextOwnerCashFlow = $periodNextNetIncome - $periodNextNetInvestment + $periodNextBorrowing
    [decimal]$terminalValue = $periodNextOwnerCashFlow / ($Rate - $g)
    [decimal]$equityValue = $explicitPv + ($terminalValue / $discountFactor) + $excessAssets
    [decimal]$perShare = $equityValue / $shares
    if ($perShare -lt 0) { $perShare = 0 }
    return [pscustomobject]@{ PerShare=$perShare; Schedule=$schedule; G=$g; R=$returnOnNewCapital }
}

function Get-WeightedValue {
    param(
        [Parameter(Mandatory)][decimal]$Rate,
        [Parameter(Mandatory)][int]$Horizon,
        [decimal]$TerminalGrowth = -1,
        [decimal]$TerminalReturn = -1
    )
    [decimal]$weighted = 0
    foreach ($case in $cases) {
        $result = Invoke-HorizonValue -Case $case -Rate $Rate -Horizon $Horizon -TerminalGrowth $TerminalGrowth -TerminalReturn $TerminalReturn
        $weighted += $case.Probability * $result.PerShare
    }
    return $weighted
}

# Rebase fiscal consensus to exact valuation-date annual periods. Period 2 has
# 366 days; its two components use the actual length of each fiscal year.
[decimal]$consensusP1Revenue = ($consensusFy27Revenue * $daysValuationToFy27End / $daysFy27) + ($consensusFy28Revenue * $daysFy28AfterJanuary / $daysFy28)
[decimal]$consensusP2Revenue = ($consensusFy28Revenue * $daysPeriod2InFy28 / $daysFy28) + ($consensusFy29Revenue * $daysPeriod2InFy29 / $daysFy29)
[decimal]$consensusP1Eps = ($consensusFy27Eps * $daysValuationToFy27End / $daysFy27) + ($consensusFy28Eps * $daysFy28AfterJanuary / $daysFy28)
[decimal]$consensusP2Eps = ($consensusFy28Eps * $daysPeriod2InFy28 / $daysFy28) + ($consensusFy29Eps * $daysPeriod2InFy29 / $daysFy29)
[decimal]$consensusP1NetIncome = $consensusP1Eps * $shares
[decimal]$consensusP2NetIncome = $consensusP2Eps * $shares

$baseResults = @{}
foreach ($case in $cases) { $baseResults[$case.Id] = Invoke-Recomputation -Case $case -Rate $discountRate }
[decimal]$weightedP1Revenue = 0
[decimal]$weightedP1NetIncome = 0
[decimal]$weightedP2Revenue = 0
[decimal]$weightedP2NetIncome = 0
foreach ($case in $cases) {
    $weightedP1Revenue += $case.Probability * $baseResults[$case.Id].Schedule[0].Revenue
    $weightedP1NetIncome += $case.Probability * $baseResults[$case.Id].Schedule[0].NetIncomeCommon
    $weightedP2Revenue += $case.Probability * $baseResults[$case.Id].Schedule[1].Revenue
    $weightedP2NetIncome += $case.Probability * $baseResults[$case.Id].Schedule[1].NetIncomeCommon
}
$mostLikely = $baseResults['O1']
[decimal]$o1P1Margin = $mostLikely.Schedule[0].NetIncomeCommon / $mostLikely.Schedule[0].Revenue
[decimal]$o1P2Margin = $mostLikely.Schedule[1].NetIncomeCommon / $mostLikely.Schedule[1].Revenue
[decimal]$p1Gap = $consensusP1NetIncome - $mostLikely.Schedule[0].NetIncomeCommon
[decimal]$p2Gap = $consensusP2NetIncome - $mostLikely.Schedule[1].NetIncomeCommon
[decimal]$p1Scale = ($consensusP1Revenue - $mostLikely.Schedule[0].Revenue) * $o1P1Margin
[decimal]$p2Scale = ($consensusP2Revenue - $mostLikely.Schedule[1].Revenue) * $o1P2Margin
# Basis is unknown B because the aggregator does not publish its adjustment set.
# The computable residual is therefore (gap - scale - B).
[decimal]$p1MarginBeforeBasis = $p1Gap - $p1Scale
[decimal]$p2MarginBeforeBasis = $p2Gap - $p2Scale

# Outside-method bridges, sequential one-convention-at-a-time diagnostics.
[decimal]$baseWeighted = Get-WeightedValue -Rate $discountRate -Horizon 10
[decimal]$morningstarRateValue = Get-WeightedValue -Rate $morningstarRate -Horizon 10
[decimal]$morningstarHorizonValue = Get-WeightedValue -Rate $morningstarRate -Horizon $morningstarHorizon
[decimal]$henryRateValue = Get-WeightedValue -Rate $henryRate -Horizon 10
[decimal]$henryHorizonValue = Get-WeightedValue -Rate $henryRate -Horizon $henryHorizon
[decimal]$henryGrowthValue = Get-WeightedValue -Rate $henryRate -Horizon $henryHorizon -TerminalGrowth $henryTerminalGrowth
[decimal]$henryReturnValue = Get-WeightedValue -Rate $henryRate -Horizon $henryHorizon -TerminalGrowth $henryTerminalGrowth -TerminalReturn $henryTerminalReturn

'KNOWN|{0} x {1} = {2}' -f $compareKnownLeft,$compareKnownRight,$compareKnownResult
'CONSENSUS|P1|Revenue={0:N3}|NI={1:N3}|EPS={2:N6}' -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps
'CONSENSUS|P2|Revenue={0:N3}|NI={1:N3}|EPS={2:N6}' -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps
'MODEL|P1|Weighted revenue={0:N3}|Weighted NI={1:N3}|Weighted EPS={2:N6}|O1 revenue={3:N3}|O1 NI={4:N3}|O1 EPS={5:N6}' -f $weightedP1Revenue,$weightedP1NetIncome,($weightedP1NetIncome/$shares),$mostLikely.Schedule[0].Revenue,$mostLikely.Schedule[0].NetIncomeCommon,($mostLikely.Schedule[0].NetIncomeCommon/$shares)
'MODEL|P2|Weighted revenue={0:N3}|Weighted NI={1:N3}|Weighted EPS={2:N6}|O1 revenue={3:N3}|O1 NI={4:N3}|O1 EPS={5:N6}' -f $weightedP2Revenue,$weightedP2NetIncome,($weightedP2NetIncome/$shares),$mostLikely.Schedule[1].Revenue,$mostLikely.Schedule[1].NetIncomeCommon,($mostLikely.Schedule[1].NetIncomeCommon/$shares)
'GAP|P1|Gap={0:N3}|Scale={1:N3}|Margin before unknown basis={2:N3}|O1 net margin={3:P6}' -f $p1Gap,$p1Scale,$p1MarginBeforeBasis,$o1P1Margin
'GAP|P2|Gap={0:N3}|Scale={1:N3}|Margin before unknown basis={2:N3}|O1 net margin={3:P6}' -f $p2Gap,$p2Scale,$p2MarginBeforeBasis,$o1P2Margin
'BRIDGE|Base={0:N6}' -f $baseWeighted
'BRIDGE|Morningstar rate 7.00%|Value={0:N6}|Effect={1:N6}' -f $morningstarRateValue,($morningstarRateValue-$baseWeighted)
'BRIDGE|Morningstar horizon 10|Value={0:N6}|Effect={1:N6}' -f $morningstarHorizonValue,($morningstarHorizonValue-$morningstarRateValue)
'BRIDGE|Henry rate 7.09%|Value={0:N6}|Effect={1:N6}' -f $henryRateValue,($henryRateValue-$baseWeighted)
'BRIDGE|Henry horizon 5|Value={0:N6}|Effect={1:N6}' -f $henryHorizonValue,($henryHorizonValue-$henryRateValue)
'BRIDGE|Henry g 3.00%|Value={0:N6}|Effect={1:N6}' -f $henryGrowthValue,($henryGrowthValue-$henryHorizonValue)
'BRIDGE|Henry R 20.30%|Value={0:N6}|Effect={1:N6}' -f $henryReturnValue,($henryReturnValue-$henryGrowthValue)
