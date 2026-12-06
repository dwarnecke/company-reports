$ErrorActionPreference = 'Stop'

# MarketScreener, CRWD US22788C1053, December 1 US page, projected income
# statement, USD millions. FY29 Q4 is an annual less Q1-Q3 reconciliation.
$reportedConsensus = [ordered]@{
    FY27Q4 = @(1643d,54.31d)
    FY28Q1 = @(1727d,40.54d)
    FY28Q2 = @(1823d,63.37d)
    FY28Q3 = @(1944d,84.15d)
    FY28Q4 = @(2031d,116.40d)
    FY29Q1 = @(2077d,97.50d)
    FY29Q2 = @(2237d,130.90d)
    FY29Q3 = @(2380d,146.80d)
    FY29   = @(9317d,749.70d)
}
$runShares = 1.056955521d
$filedQuarterDilutedShares = 1.052189d
$valuation = 29.212109040015824480151764116d
$rate = 0.0968d
$growth = 0.035d
$legacy = 0.841d
$openingExcess = 4.769596d
$targetExcess = 3.591241d
$parentDebtFace = 0.750d
$targetDebtFace = 1.725d
$probability = @{ A=0.40d; B=0.30d; C=0.20d; D=0.09d; E=0.01d }
$excludedProbability = $probability.E
# DCF method diagnostic only. 8.9% was published August 27, 2025
# before the proposed Zscaler transaction. It is not a November 2026 WACC.
$datedMorningstarWacc = 0.089d
$wideMoatFade = 10
# Same tax inputs as the corrected model. Only the tax base is unlevered
# for the convention bridge, with the same federal pool and cash floor.
$incomeTaxRate = 0.24d
$cashTaxFloor = 0.008d
$federalShare = 0.65d
$federalTaxRate = 0.21d
$federalLossCap = 0.80d
$creditUseCap = 0.25d
$sourceNol = 2.60d
$sourceCredits = 0.227d
# Same-window historical cash presentation check, USD billions. CRWD uses
# the research consistent net deferred-compensation proceeds treatment.
$crwdCompanyStyleCash = 1.696712d
$crwdReportedSbcAddback = 1.319349d
$crwdCapitalizedSbc = 0.071322d
$zsCompanyStyleCash = 0.782331d
$zsReportedSbcAddback = 0.866416d
$latestBasicShares = 1.030596521d
$targetSigningBasic = 0.164128422d
$minimumIssueUnit = 0.000000001d
$exchangeRatio = 1.135d

function Assert-Amount([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([Math]::Abs($actual-$expected) -gt 0.000000001d) { throw "$label did not reconcile." }
}
Assert-Amount (121d / (1.10d * 1.10d)) 100d 'Known discount example'

# Load and validate the corrected schedules. Outside data are never passed to Refute.
$raw = & (Join-Path $PSScriptRoot '05-refute-recompute.ps1') -Schedules
$bridgeIndex = [array]::IndexOf($raw,'BRIDGE')
$outcomeIndex = [array]::IndexOf($raw,'OUTCOMES')
$checkIndex = [array]::IndexOf($raw,'ECONOMICS CHECKS')
$scheduleIndex = [array]::IndexOf($raw,'SCHEDULES')
$baseSummary = $raw[($bridgeIndex+1)..($outcomeIndex-1)] | ConvertFrom-Csv | Select-Object -Last 1
Assert-Amount ([decimal]$baseSummary.Weighted) $valuation 'Refute value'
$outcomes = $raw[($outcomeIndex+1)..($checkIndex-1)] | ConvertFrom-Csv
$sensitivityIndex = [array]::IndexOf($raw,'SENSITIVITIES')
$annual = $raw[($scheduleIndex+1)..($raw.Count-1)] | ConvertFrom-Csv
$outcomesById = @{}
$annualById = @{}
foreach ($case in $outcomes) {
    Assert-Amount ([decimal]$case.Prob) $probability[$case.ID] 'Outcome probability'
    $outcomesById[$case.ID] = $case
    $annualById[$case.ID] = @($annual | Where-Object ID -eq $case.ID)
}

$q4FY29 = for ($i=0; $i -lt 2; $i++) {
    $reportedConsensus.FY29[$i] - $reportedConsensus.FY29Q1[$i] -
        $reportedConsensus.FY29Q2[$i] - $reportedConsensus.FY29Q3[$i]
}
$weights = @(
    [ordered]@{ FY27Q4=(2d/3d); FY28Q1=1d; FY28Q2=1d; FY28Q3=1d; FY28Q4=(1d/3d) },
    [ordered]@{ FY28Q4=(2d/3d); FY29Q1=1d; FY29Q2=1d; FY29Q3=1d; FY29Q4=(1d/3d) }
)
$reportedConsensus.FY29Q4 = @($q4FY29)
'HISTORICAL CHECKS'
[pscustomobject][ordered]@{
    CrwdCashAfterBothFormsOfSbc=$crwdCompanyStyleCash-$crwdReportedSbcAddback-$crwdCapitalizedSbc
    ZsCashAfterReportedSbcAddback=$zsCompanyStyleCash-$zsReportedSbcAddback
    SigningBasicSharesIssued=$targetSigningBasic*$exchangeRatio
    SigningSnapshotShareCap=$latestBasicShares*0.20d-$minimumIssueUnit
} | ConvertTo-Csv -NoTypeInformation

$gaps = @()
$rebased = foreach ($period in 1,2) {
    $consSales = 0d
    $consNI = 0d
    foreach ($quarter in $weights[$period-1].Keys) {
        $fraction = $weights[$period-1][$quarter]
        $consSales += $fraction * $reportedConsensus[$quarter][0] / 1000d
        $consNI += $fraction * $reportedConsensus[$quarter][1] / 1000d
    }
    $expectedSales = 0d
    $expectedNI = 0d
    foreach ($id in $annualById.Keys) {
        $modelYear = $annualById[$id][$period-1]
        $ownerShare = if ($period -eq 2 -and $id -ne 'C') { $legacy } else { 1d }
        $expectedSales += $probability[$id] * [decimal]$modelYear.Sales
        $expectedNI += $probability[$id] * $ownerShare * [decimal]$modelYear.NI
    }
    $likelyYear = $annualById.A[$period-1]
    $likelyIncomeBeforeOwnership = [decimal]$likelyYear.NI
    $likelySales = [decimal]$likelyYear.Sales
    $likelyOwnerShare = if ($period -eq 2) { $legacy } else { 1d }
    $likelyNI = $likelyIncomeBeforeOwnership * $likelyOwnerShare
    $gap = $consNI - $likelyNI
    # Use the same A net income and revenue shown in the comparison.
    $scale = ($consSales - $likelySales) * $likelyNI / $likelySales
    $capitalizedSbcExpense = [decimal]$likelyYear.CapitalizedSbcExpense
    $noExtraSbcPretax = [decimal]$likelyYear.EBIT + $capitalizedSbcExpense - [decimal]$likelyYear.Interest
    if ($noExtraSbcPretax * $incomeTaxRate -gt $likelySales * $cashTaxFloor) {
        throw 'Near-term capitalized SBC adjustment requires a tax bridge.'
    }
    $basisOwnership = $likelyIncomeBeforeOwnership - $likelyNI
    $knownBasis = $basisOwnership + $capitalizedSbcExpense
    $combinedResidual = $gap - $scale - $knownBasis
    Assert-Amount ($scale + $knownBasis + $combinedResidual) $gap "Consensus P$period gap"
    $gaps += [pscustomobject][ordered]@{
        Period=$period; Gap=$gap; BasisKnown=$knownBasis; BasisSbc=$capitalizedSbcExpense
        BasisOwnership=$basisOwnership; Scale=$scale; OtherBasisAndMargin=$combinedResidual
        StandaloneModelSales=([decimal]$likelyYear.Falcon + [decimal]$likelyYear.Services)
        ModelZscalerSales=[decimal]$likelyYear.Zscaler
    }
    foreach ($pair in @(
        @('Consensus', $consSales, $consNI),
        @('Weighted A-D contribution', $expectedSales, $expectedNI),
        @('Conditional on going concern', ($expectedSales/(1d-$excludedProbability)), ($expectedNI/(1d-$excludedProbability))),
        @('A, most likely', $likelySales, $likelyNI)
    )) {
        [pscustomobject][ordered]@{
            Period=$period; Series=$pair[0]; Revenue=$pair[1]; NI=$pair[2]; EPS=$pair[2]/$runShares
        }
    }
}
'CONSENSUS'
$rebased | ConvertTo-Csv -NoTypeInformation
'GAPS'
$gaps | ConvertTo-Csv -NoTypeInformation
'FY29Q4 CONSENSUS IMPLIED FROM ANNUAL'
[pscustomobject]@{ RevenueMillions=$q4FY29[0]; IncomeMillions=$q4FY29[1] } | ConvertTo-Csv -NoTypeInformation
$annualQ429 = @(($reportedConsensus.FY29[0] / 4d),($reportedConsensus.FY29[1] / 4d))
'P2 WITH A FLAT FY29 MONTHLY ALLOCATION'
[pscustomobject]@{
    RevenueBillions=(2d*$reportedConsensus.FY28Q4[0]+10d*$annualQ429[0])/3000d
    IncomeBillions=(2d*$reportedConsensus.FY28Q4[1]+10d*$annualQ429[1])/3000d
} | ConvertTo-Csv -NoTypeInformation

function Get-UnleveredTax([decimal]$operating,[decimal]$sales,$attributes) {
    $floor = $cashTaxFloor*$sales
    $grossTax = [Math]::Max($floor,$incomeTaxRate*$operating)
    $eligibleIncome = [Math]::Max(0d,$operating*$federalShare)
    $useLoss = [Math]::Min($attributes.Nol,[Math]::Min($eligibleIncome*$federalLossCap,($grossTax-$floor)/$federalTaxRate))
    $grossTax -= $useLoss*$federalTaxRate
    $useCredit = [Math]::Min($attributes.Credit,[Math]::Min($grossTax-$floor,($eligibleIncome-$useLoss)*$federalTaxRate*$creditUseCap))
    $attributes.Nol -= $useLoss
    $attributes.Credit -= $useCredit
    $grossTax-$useCredit
}

function Measure-Unlevered([decimal]$discount,[bool]$useHurdle,[int]$fade,[bool]$includeSbcAddbacks) {
    $weightedValue = 0d
    foreach ($id in $annualById.Keys) {
        $case = $outcomesById[$id]
        $years = $annualById[$id]
        $holding = if ($id -eq 'C') { 1d } else { $legacy }
        $attributes = @{ Nol=$sourceNol; Credit=$sourceCredits }
        $presentFraction = 1d
        $pv = $openingExcess - $parentDebtFace
        if ($id -ne 'C') { $pv += ($targetExcess-$targetDebtFace) * $legacy/(1d+$discount) }
        foreach ($year in $years) {
            $presentFraction /= 1d+$discount
            $ebit = [decimal]$year.EBIT
            $corporate = $ebit - (Get-UnleveredTax $ebit ([decimal]$year.Sales) $attributes) - [decimal]$year.NetInvest
            if ($includeSbcAddbacks) { $corporate += [decimal]$year.Sbc }
            $pv += $corporate * $presentFraction * $(if ($year.P -eq '1') { 1d } else { $holding })
        }
        $initialReturn = [decimal]$case.Return
        $finalReturn = if ($useHurdle) { $discount } else { $initialReturn }
        $fadeYears = if ($id -eq 'D') { 0 } else { $fade }
        $typicalYear = 1d
        $baseSales = [decimal]$case.Sales11
        $baseEbit = [decimal]$case.EBIT11
        $sbc = [decimal]$years[-1].Sbc * (1d+$growth)
        for ($n = 0; $n -lt $fadeYears; $n++) {
            $capitalReturn = $initialReturn + ($finalReturn-$initialReturn)*[decimal]$n/[decimal]$fadeYears
            $recurringTax = [Math]::Max($cashTaxFloor*$baseSales,$incomeTaxRate*$baseEbit)
            $steadyCash = $baseEbit - $recurringTax - $growth/$capitalReturn*$baseEbit*(1d-$incomeTaxRate)
            if ($includeSbcAddbacks) { $steadyCash += $sbc }
            $presentFraction /= 1d+$discount
            $pv += $steadyCash * $typicalYear * $holding * $presentFraction
            $typicalYear *= 1d+$growth
        }
        $goingTax = [Math]::Max($cashTaxFloor*$baseSales,$incomeTaxRate*$baseEbit)
        $continuingCash = $baseEbit-$goingTax-$growth/$finalReturn*$baseEbit*(1d-$incomeTaxRate)
        if ($includeSbcAddbacks) { $continuingCash += $sbc }
        $pv += $continuingCash * $typicalYear * $holding * $presentFraction / ($discount-$growth)

        # Like Refute, recognize demonstrable finite federal losses separately,
        # even when they are used in the fade rather than after it.
        $tailAttributes = @{ Nol=$attributes.Nol; Credit=0d }
        $finiteFrac = 1d
        $explicitFactor = 1d
        for ($p=0; $p -lt 10; $p++) { $explicitFactor /= 1d+$discount }
        for ($n=1; $tailAttributes.Nol -gt 0d -and $n -le 70 -and $baseEbit*$incomeTaxRate -gt $cashTaxFloor*$baseSales; $n++) {
            $finiteFrac /= 1d+$discount
            $saved = [Math]::Max($cashTaxFloor*$baseSales,$incomeTaxRate*$baseEbit) -
                (Get-UnleveredTax $baseEbit $baseSales $tailAttributes)
            $pv += $saved * $holding * $finiteFrac * $explicitFactor
            $baseSales *= 1d+$growth
            $baseEbit *= 1d+$growth
        }
        $weightedValue += $probability[$id]*[Math]::Max(0d,$pv/$runShares)
    }
    $weightedValue
}

function Measure-OwnerSbcAddBack {
    $weightedValue = 0d
    foreach ($id in $annualById.Keys) {
        $case = $outcomesById[$id]
        $years = $annualById[$id]
        $holding = if ($id -eq 'C') { 1d } else { $legacy }
        $pv = 0d
        $factor = 1d
        foreach ($year in $years) {
            $factor /= 1d+$rate
            $pv += [decimal]$year.Sbc * $factor * $(if ($year.P -eq '1') { 1d } else { $holding })
        }
        $pv += [decimal]$years[-1].Sbc * (1d+$growth) / ($rate-$growth) * $factor * $holding
        $weightedValue += $probability[$id] * [Math]::Max(0d,[decimal]$case.Unfloored+$pv/$runShares)
    }
    $weightedValue
}

$unlevered = Measure-Unlevered $rate $false 0 $false
$terminalHurdle = Measure-Unlevered $rate $true 0 $false
$morningstarFade = Measure-Unlevered $rate $true $wideMoatFade $false
$morningstarOlderRate = Measure-Unlevered $datedMorningstarWacc $true $wideMoatFade $false
$fpiEquityAddback = Measure-OwnerSbcAddBack
$fpiUnlevered = Measure-Unlevered $rate $false 0 $true
$fpiQuarterShareProxy = $fpiUnlevered * $runShares / $filedQuarterDilutedShares
'BRIDGES'
@(
    [pscustomobject]@{ Method='Morningstar'; Step='FCFF'; Value=$unlevered; Effect=$unlevered-$valuation }
    [pscustomobject]@{ Method='Morningstar'; Step='No excess returns in perpetuity'; Value=$terminalHurdle; Effect=$terminalHurdle-$unlevered }
    [pscustomobject]@{ Method='Morningstar'; Step='Ten-year fade for A-C'; Value=$morningstarFade; Effect=$morningstarFade-$terminalHurdle }
    [pscustomobject]@{ Method='Morningstar historical rate illustration'; Step='8.9% WACC'; Value=$morningstarOlderRate; Effect=$morningstarOlderRate-$morningstarFade }
    [pscustomobject]@{ Method='FPI proxy'; Step='Ten explicit years'; Value=$valuation; Effect=0d }
    [pscustomobject]@{ Method='FPI proxy'; Step='Company-style SBC addback'; Value=$fpiEquityAddback; Effect=$fpiEquityAddback-$valuation }
    [pscustomobject]@{ Method='FPI proxy'; Step='Unlevered basis before unavailable WACC'; Value=$fpiUnlevered; Effect=$fpiUnlevered-$fpiEquityAddback }
    [pscustomobject]@{ Method='FPI proxy'; Step='Filed quarter diluted average'; Value=$fpiQuarterShareProxy; Effect=$fpiQuarterShareProxy-$fpiUnlevered }
) | ConvertTo-Csv -NoTypeInformation
'REFUTE SENSITIVITIES'
$raw[($sensitivityIndex+1)..($scheduleIndex-1)]
