$ErrorActionPreference = 'Stop'

# USD millions. Simply Wall St Future Growth table, fiscal Dec 2026-28.
$streetAnnualSales = [decimal[]]@(14100,18300,21700)
$streetAnnualEarnings = [decimal[]]@(-585.7,-340.2,130.3)
$streetPublishedEPS = [decimal[]]@(-0.83,-0.56,-0.19)
$filedNineMonthsSales = [decimal]9871
$filedNineMonthsCommon = [decimal]-555
$filedNineMonthsConsolidated = [decimal]-405
$refuteRevision = 7
$mostLikely = 'W2'

$compareWorkingFolder = $PSScriptRoot
$engine = Get-Content -LiteralPath (Join-Path $compareWorkingFolder '04-refute-recompute.ps1') -Raw
$definitions = [regex]::Match($engine, '(?ms)^\$ErrorActionPreference\s*=.*?(?=^\$caseSnapshots\s*=)')
if (!$definitions.Success) { throw 'Refute calculation functions unavailable.' }
. ([scriptblock]::Create($definitions.Value.Replace('$PSScriptRoot', '$compareWorkingFolder')))

if ([decimal]121 / (Compound ([decimal]0.10) 2) -ne 100) { throw 'Known calculation failed.' }
$forecastDecemberWeight = $decShare * (Add-Values $q4Forecast) / $fiscalRevenue
$streetRevenue = [decimal[]]@(
    (($streetAnnualSales[0] - $filedNineMonthsSales) * $decShare + $streetAnnualSales[1] * (1 - $forecastDecemberWeight)),
    ($streetAnnualSales[1] * $forecastDecemberWeight + $streetAnnualSales[2] * (1 - $forecastDecemberWeight)))
$streetEarnings = [decimal[]]@(
    (($streetAnnualEarnings[0] - $filedNineMonthsCommon) * $decShare + $streetAnnualEarnings[1] * (1 - $forecastDecemberWeight)),
    ($streetAnnualEarnings[1] * $forecastDecemberWeight + $streetAnnualEarnings[2] * (1 - $forecastDecemberWeight)))
$consolidatedStubAlternative = $streetEarnings[0] + ($filedNineMonthsCommon - $filedNineMonthsConsolidated) * $decShare

$forecasts = @{}
$coveredProbability = [decimal]0
foreach ($id in $caseOrder[0..2]) {
    $forecasts[$id] = Reconstruct $id $rate $refuteRevision
    $coveredProbability += $weights[$id]
}
if ($coveredProbability + $weights.W4 -ne 1) { throw 'Weights fail to reconcile.' }
$results = foreach ($i in 0..1) {
    $knownSales = [decimal]0
    $knownIncome = [decimal]0
    foreach ($id in $caseOrder[0..2]) {
        $forecast = $forecasts[$id].Rows[$i]
        $knownSales += $weights[$id] * $forecast.Sales
        $knownIncome += $weights[$id] * $forecast.NI
    }
    $local = $forecasts[$mostLikely].Rows[$i]
    if ($cases[$mostLikely].MNA[$i] -ne 0) { throw 'The deferred tax diagnostic expects no acquisitions in these periods.' }
    $identifiedBookTaxBenefit = ($local.DA - $local.Dep) * $dtlRunoffRate
    $gap = $streetEarnings[$i] - $local.NI
    $scale = ($streetRevenue[$i] - $local.Sales) * ($local.NI / $local.Sales)
    $unallocated = $gap - $identifiedBookTaxBenefit - $scale
    if ([math]::Abs($gap - ($identifiedBookTaxBenefit + $scale + $unallocated)) -gt [decimal]0.000001) {
        throw 'Gap decomposition fails to add.'
    }
    [pscustomobject]@{
        Period=$i+1; Ends=$local.Date.ToString('yyyy-MM-dd'); ForwardDecemberWeight=$forecastDecemberWeight
        CoveredProbability=$coveredProbability; Shares=$shares
        StreetRevenue=$streetRevenue[$i]; StreetEarnings=$streetEarnings[$i]; StreetSyntheticEPS=$streetEarnings[$i]/$shares
        KnownWeightedSales=$knownSales; KnownWeightedIncome=$knownIncome; KnownWeightedEPS=$knownIncome/$shares
        ConditionalSales=$knownSales/$coveredProbability; ConditionalIncome=$knownIncome/$coveredProbability
        ConditionalEPS=$knownIncome/$coveredProbability/$shares
        W2Sales=$local.Sales; W2CashNetCommon=$local.NI; W2CashEPS=$local.NI/$shares; W2SBC=$local.SBC
        W2BookNetCommon=$local.NI+$identifiedBookTaxBenefit; W2BookEPS=($local.NI+$identifiedBookTaxBenefit)/$shares
        Gap=$gap; IdentifiedBookTaxBasis=$identifiedBookTaxBenefit; Scale=$scale; Unallocated=$unallocated
    }
}
$results | Format-List
[pscustomobject]@{
    StreetFY2026EPS=$streetPublishedEPS[0]; StreetFY2027EPS=$streetPublishedEPS[1]; StreetFY2028EPS=$streetPublishedEPS[2]
    StreetPeriod1IfConsolidatedStub=$consolidatedStubAlternative
    Period1StubAmbiguity=$consolidatedStubAlternative-$streetEarnings[0]
} | Format-List
