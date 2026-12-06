$ErrorActionPreference = 'Stop'

# SNPS compare-stage calculations. USD millions except per-share values.
# Import the corrected refute-stage paths and independently calculate period
# consensus rebasing, gap attribution and outside-method diagnostics.
. .\04-refute-recompute.ps1 | Out-Null

$control = [decimal]0.1 + [decimal]0.2
if ($control -ne [decimal]0.3) { throw 'Decimal arithmetic control failed.' }

# Outside adjusted consensus. FY2027-28 are QDD's multi-analyst consensus;
# FY2029 is a one-contributor FMP estimate exposed by PerpEquities and is
# retained only to complete the 15-day tail of period 2.
$consensusAnnual = [ordered]@{
    FY2027Revenue = [decimal]11026
    FY2027Eps = [decimal]18.71
    FY2028Revenue = [decimal]12536
    FY2028Eps = [decimal]22.99
    FY2029Revenue = [decimal]14600
    FY2029Eps = [decimal]28.61
}

function Get-Blend([decimal]$CurrentFiscal, [decimal]$NextFiscal) {
    return ($CurrentFiscal * [decimal]350 + $NextFiscal * [decimal]15) / [decimal]365
}

$consensusP1Revenue = Get-Blend $consensusAnnual.FY2027Revenue $consensusAnnual.FY2028Revenue
$consensusP1Eps = Get-Blend $consensusAnnual.FY2027Eps $consensusAnnual.FY2028Eps
$consensusP1NetIncome = $consensusP1Eps * $shares
$consensusP2Revenue = Get-Blend $consensusAnnual.FY2028Revenue $consensusAnnual.FY2029Revenue
$consensusP2Eps = Get-Blend $consensusAnnual.FY2028Eps $consensusAnnual.FY2029Eps
$consensusP2NetIncome = $consensusP2Eps * $shares

function Get-WeightedModelPeriod([int]$PeriodIndex) {
    $revenue = [decimal]0
    $netIncome = [decimal]0
    foreach ($x in $audit) {
        $revenue += $x.Final.Rows[$PeriodIndex].Revenue * $x.Probability
        $netIncome += $x.Final.Rows[$PeriodIndex].NetIncome * $x.Probability
    }
    [pscustomobject]@{
        Revenue = $revenue
        NetIncome = $netIncome
        EPS = $netIncome / $shares
    }
}

$weightedP1 = Get-WeightedModelPeriod 0
$weightedP2 = Get-WeightedModelPeriod 1
$o3 = $audit | Where-Object { $_.Id -eq 'O3' }
$o3P1 = $o3.Final.Rows[0]
$o3P2 = $o3.Final.Rows[1]
$o3P1Eps = $o3P1.NetIncome / $shares
$o3P2Eps = $o3P2.NetIncome / $shares

# Consensus-vs-O3 gap decomposition. O3 already normalizes restructuring and
# uses the guided 18% tax rate, so only acquired amortization and SBC are basis
# differences. Use management's FY2027 pretax expense midpoints and O3's tax
# convention. No corresponding primary reconciliation exists for FY2028-29.
$gapP1 = $consensusP1NetIncome - $o3P1.NetIncome
$o3P1NetMargin = $o3P1.NetIncome / $o3P1.Revenue
$scaleP1 = ($consensusP1Revenue - $o3P1.Revenue) * $o3P1NetMargin
$basisPretax = [ordered]@{
    AcquiredAmortization = [decimal]1545
    SBC = [decimal]970
}
$o3P1TaxRate = [decimal]0.18
$basisP1 = [decimal]0
$basisP1Parts = [ordered]@{}
foreach ($key in $basisPretax.Keys) {
    $amount = $basisPretax[$key] * ([decimal]1 - $o3P1TaxRate) * [decimal]350 / [decimal]365
    $basisP1Parts[$key] = $amount
    $basisP1 += $amount
}
$marginResidualP1 = $gapP1 - $basisP1 - $scaleP1

# The company's full adjusted-EPS bridge is separately calculated to prevent
# it from being mistaken for the model-comparable basis: O3 already excludes
# restructuring, and the company's tax-adjustment line is not disaggregated.
$companyBridgeEps = [decimal]8.09 + [decimal]5.08 + [decimal]0.39 - [decimal]2.865
$companyBridgeP1 = $companyBridgeEps * $shares * [decimal]350 / [decimal]365

$gapP2 = $consensusP2NetIncome - $o3P2.NetIncome
$o3P2NetMargin = $o3P2.NetIncome / $o3P2.Revenue
$scaleP2 = ($consensusP2Revenue - $o3P2.Revenue) * $o3P2NetMargin
$basisAndMarginResidualP2 = $gapP2 - $scaleP2

# Outside-method diagnostic: MCH uses a 9.0% WACC, five explicit years and a
# 26x final-year FCF exit multiple. Apply one convention at a time to the
# corrected outcome paths. The 26x step uses policy owner cash because MCH's
# underlying FCF schedule is not disclosed in sufficient detail to reproduce.
$correctedWeighted = $weightedFinal
$savedRate = $r
$r = [decimal]0.09
$rateNineBundles = [System.Collections.Generic.List[object]]::new()
$weightedRateNine = [decimal]0
foreach ($o in $outcomes) {
    $marginOverride = if ($o.Id -eq 'O5') { $o5CorrectedMargins } else { $null }
    $z = Get-IndependentModel $o $modelDaysCurrent $modelDaysNext $correctExcessAssets $marginOverride
    $rateNineBundles.Add([pscustomobject]@{ Outcome = $o; Result = $z })
    $weightedRateNine += $z.PerShare * $o.Probability
}

function Get-FiveYearValue {
    param(
        [pscustomobject]$Outcome,
        [pscustomobject]$TenYearResult,
        [ValidateSet('Gordon','Multiple')][string]$TerminalMethod
    )
    $explicitPv = [decimal]0
    for ($i = 0; $i -lt 5; $i++) { $explicitPv += $TenYearResult.Rows[$i].PV }
    $p5 = $TenYearResult.Rows[4]
    if ($TerminalMethod -eq 'Gordon') {
        $nextRevenue = $p5.Revenue * ([decimal]1 + $Outcome.TerminalGrowth)
        $nextOperatingIncome = $nextRevenue * $p5.Margin
        $nextInterest = $p5.ClosingDebt * $debtRates[4]
        $nextPretax = $nextOperatingIncome - $nextInterest
        $nextNetIncome = $nextPretax * ([decimal]1 - $Outcome.TaxRates[4])
        $nextDa = $nextRevenue * $Outcome.DaRatios[4]
        $nextCapex = $nextRevenue * $Outcome.CapexRatios[4]
        $nextWc = ($nextRevenue - $p5.Revenue) * $Outcome.WcIntensity
        $nextOther = $nextRevenue * $Outcome.OtherReinvestmentRatio
        $nextNetInvestment = $nextCapex - $nextDa + $nextWc + $nextOther
        $nextNetBorrowing = $L * $nextNetInvestment
        $terminalCash = $nextNetIncome + $nextDa - $nextCapex - $nextWc - $nextOther + $nextNetBorrowing
        $terminalValue = $terminalCash / ([decimal]0.09 - $Outcome.TerminalGrowth)
    } else {
        $terminalValue = $p5.OwnerCash * [decimal]26
    }
    $pvTerminal = $terminalValue / $p5.DiscountFactor
    return ($explicitPv + $pvTerminal + $correctExcessAssets) / $shares
}

$weightedFiveYearGordon = [decimal]0
$weightedFiveYearMultiple = [decimal]0
foreach ($bundle in $rateNineBundles) {
    $weightedFiveYearGordon += (Get-FiveYearValue $bundle.Outcome $bundle.Result 'Gordon') * $bundle.Outcome.Probability
    $weightedFiveYearMultiple += (Get-FiveYearValue $bundle.Outcome $bundle.Result 'Multiple') * $bundle.Outcome.Probability
}
$r = $savedRate

function F2([decimal]$x) { $x.ToString('0.00') }
function F3([decimal]$x) { $x.ToString('0.000') }
function F6([decimal]$x) { $x.ToString('0.000000') }

Write-Output 'DECIMAL CONTROL'
Write-Output "0.1 + 0.2 = $control"
Write-Output ''
Write-Output 'CONSENSUS ANNUAL INPUTS'
foreach ($key in $consensusAnnual.Keys) { Write-Output "$key|$($consensusAnnual[$key])" }
Write-Output ''
Write-Output 'REBASED PERIOD COMPARISON'
Write-Output 'Period|Series|Revenue|NetIncome|EPS'
Write-Output ("P1|Adjusted consensus|{0}|{1}|{2}" -f (F3 $consensusP1Revenue),(F3 $consensusP1NetIncome),(F6 $consensusP1Eps))
Write-Output ("P1|Probability-weighted model|{0}|{1}|{2}" -f (F3 $weightedP1.Revenue),(F3 $weightedP1.NetIncome),(F6 $weightedP1.EPS))
Write-Output ("P1|O3 Durable franchise|{0}|{1}|{2}" -f (F3 $o3P1.Revenue),(F3 $o3P1.NetIncome),(F6 $o3P1Eps))
Write-Output ("P2|Adjusted consensus thin FY29 tail|{0}|{1}|{2}" -f (F3 $consensusP2Revenue),(F3 $consensusP2NetIncome),(F6 $consensusP2Eps))
Write-Output ("P2|Probability-weighted model|{0}|{1}|{2}" -f (F3 $weightedP2.Revenue),(F3 $weightedP2.NetIncome),(F6 $weightedP2.EPS))
Write-Output ("P2|O3 Durable franchise|{0}|{1}|{2}" -f (F3 $o3P2.Revenue),(F3 $o3P2.NetIncome),(F6 $o3P2Eps))
Write-Output ''
Write-Output 'O3 NET-INCOME GAP ATTRIBUTION'
Write-Output ("P1 gap|{0}" -f (F3 $gapP1))
foreach ($key in $basisP1Parts.Keys) { Write-Output ("P1 basis $key|{0}" -f (F3 $basisP1Parts[$key])) }
Write-Output ("P1 model-comparable basis total known FY27 350 days|{0}" -f (F3 $basisP1))
Write-Output ("P1 company total non-GAAP bridge, not model-comparable basis|{0}" -f (F3 $companyBridgeP1))
Write-Output ("P1 scale|{0}" -f (F3 $scaleP1))
Write-Output ("P1 margin plus unavailable FY28 15-day basis residual|{0}" -f (F3 $marginResidualP1))
Write-Output ("P1 addition audit|{0}" -f (F3 ($basisP1 + $scaleP1 + $marginResidualP1)))
Write-Output ("P2 gap|{0}" -f (F3 $gapP2))
Write-Output ("P2 scale|{0}" -f (F3 $scaleP2))
Write-Output ("P2 basis-plus-margin residual|{0}" -f (F3 $basisAndMarginResidualP2))
Write-Output ("P2 addition audit|{0}" -f (F3 ($scaleP2 + $basisAndMarginResidualP2)))
Write-Output ''
Write-Output 'OUTSIDE METHOD SEQUENTIAL BRIDGE'
Write-Output ("Corrected model 9.56%, 10-year Gordon|{0}" -f (F6 $correctedWeighted))
Write-Output ("Change r only to 9.0%|{0}|Effect {1}" -f (F6 $weightedRateNine),(F6 ($weightedRateNine - $correctedWeighted)))
Write-Output ("Then shorten explicit horizon to 5 years, retain Gordon|{0}|Effect {1}" -f (F6 $weightedFiveYearGordon),(F6 ($weightedFiveYearGordon - $weightedRateNine)))
Write-Output ("Then replace Gordon with 26x P5 owner cash|{0}|Effect {1}" -f (F6 $weightedFiveYearMultiple),(F6 ($weightedFiveYearMultiple - $weightedFiveYearGordon)))
Write-Output ''
Write-Output 'OUTSIDE METHOD BRIDGE BY OUTCOME'
Write-Output 'ID|Corrected|RateNine|FiveYearGordon|FiveYearMultiple|TotalEffect'
foreach ($bundle in $rateNineBundles) {
    $base = ($audit | Where-Object { $_.Id -eq $bundle.Outcome.Id }).Final.PerShare
    $fiveGordon = Get-FiveYearValue $bundle.Outcome $bundle.Result 'Gordon'
    $fiveMultiple = Get-FiveYearValue $bundle.Outcome $bundle.Result 'Multiple'
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $bundle.Outcome.Id,
        (F6 $base),(F6 $bundle.Result.PerShare),(F6 $fiveGordon),
        (F6 $fiveMultiple),(F6 ($fiveMultiple - $base)))
}
