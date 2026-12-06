$ErrorActionPreference = 'Stop'

# OPEN Stage 02 (Weigh) reproducible arithmetic.
# All dollars are USD millions except per-home and transaction-value figures.

[decimal]$smoke = [decimal]2 + [decimal]3
if ($smoke -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }

# Research-stage baseline.
[decimal]$ttmRevenue = 3361
[decimal]$ttmNetLoss = -1649
[decimal]$ttmDA = 35
[decimal]$ttmCapex = 16
[decimal]$ttmWorkingCapitalInvestment = 1588
[decimal]$ttmOtherReinvestment = 10
[decimal]$ttmNetBorrowing = 358
[decimal]$ttmDebtExtinguishmentLoss = 934

# Latest quarter and management guideposts.
[decimal]$q3Revenue = 1022
[decimal]$q3ContributionProfit = 34
[decimal]$q3AdjustedEBITDA = -31
[decimal]$q3AdjustedNetIncome = -66
[decimal]$q3HomesPurchased = 4865
[decimal]$q3PriorYearHomesPurchased = 1169
[decimal]$q3SignedSharePct = 0.56
[decimal]$q4PriorYearRevenue = 736
[decimal]$q4GrowthFloor = 0.40
[decimal]$q4AdjustedEBITDALossLow = 70
[decimal]$q4AdjustedEBITDALossHigh = 85

# Management's Q2 illustrative break-even framework, not adopted as a forecast.
[decimal]$quarterlyTransactions = 6000
[decimal]$averageHomePrice = 375000

# Principal balances of drawn asset-backed facilities maturing during 2027.
[decimal]$debt2019_2 = 432
[decimal]$debt2021_S1 = 100
[decimal]$debt2021_S3 = 625
[decimal]$debt2022_M1 = 150

# Subjective, evidence-based unconditional outcome probabilities.
$probabilities = [ordered]@{
    O1_TransactionPlatform = [decimal]0.16
    O2_ScaledHybrid       = [decimal]0.22
    O3_NicheSurvivor      = [decimal]0.29
    O4_DilutiveChurn      = [decimal]0.21
    O5_Restructuring      = [decimal]0.12
}

[decimal]$probabilitySum = 0
foreach ($p in $probabilities.Values) { $probabilitySum += $p }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probabilities do not sum to one: $probabilitySum"
}

# A disclosed judgment used only to explain the branches, not an empirical rate.
[decimal]$roadMaterialConstraintProbability = 0.35
$roadBranch = [ordered]@{
    O1_TransactionPlatform = [decimal]0.0875
    O2_ScaledHybrid       = [decimal]0.0000
    O3_NicheSurvivor      = [decimal]0.0875
    O4_DilutiveChurn      = [decimal]0.1050
    O5_Restructuring      = [decimal]0.0700
}
$noRoadBranch = [ordered]@{
    O1_TransactionPlatform = [decimal]0.0725
    O2_ScaledHybrid       = [decimal]0.2200
    O3_NicheSurvivor      = [decimal]0.2025
    O4_DilutiveChurn      = [decimal]0.1050
    O5_Restructuring      = [decimal]0.0500
}

[decimal]$roadBranchSum = 0
[decimal]$noRoadBranchSum = 0
foreach ($p in $roadBranch.Values) { $roadBranchSum += $p }
foreach ($p in $noRoadBranch.Values) { $noRoadBranchSum += $p }
if ($roadBranchSum -ne $roadMaterialConstraintProbability) { throw 'ROAD branch mismatch.' }
if ($noRoadBranchSum -ne ([decimal]1 - $roadMaterialConstraintProbability)) { throw 'No-ROAD branch mismatch.' }

foreach ($key in $probabilities.Keys) {
    if (($roadBranch[$key] + $noRoadBranch[$key]) -ne $probabilities[$key]) {
        throw "Outcome branch mismatch for $key"
    }
}

[decimal]$ttmOwnerCash = $ttmNetLoss + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment + $ttmNetBorrowing
[decimal]$debtLossAdjustedPreWcPreBorrowing = $ttmNetLoss + $ttmDebtExtinguishmentLoss + $ttmDA - $ttmCapex - $ttmOtherReinvestment
[decimal]$q3AdjustedOperatingCost = $q3ContributionProfit - $q3AdjustedEBITDA
[decimal]$q3BelowEbitdaBurden = [math]::Abs([double]$q3AdjustedNetIncome) - [math]::Abs([double]$q3AdjustedEBITDA)
[decimal]$q3ContributionNeededForANI = $q3AdjustedOperatingCost + [decimal]$q3BelowEbitdaBurden
[decimal]$q4RevenueFloor = $q4PriorYearRevenue * ([decimal]1 + $q4GrowthFloor)
[decimal]$q4LossMid = ($q4AdjustedEBITDALossLow + $q4AdjustedEBITDALossHigh) / [decimal]2
[decimal]$annualRevenueFramework = $quarterlyTransactions * [decimal]4 * $averageHomePrice / [decimal]1000000
[decimal]$maturing2027Principal = $debt2019_2 + $debt2021_S1 + $debt2021_S3 + $debt2022_M1

$valuationDate = [datetime]'2026-11-09'
$roadEffectiveDate = [datetime]'2027-01-07'
$daysToRoad = ($roadEffectiveDate - $valuationDate).Days

Write-Output "DECIMAL TEST: 2 + 3 = $smoke"
Write-Output ""
Write-Output "BASELINE AND LATEST-QUARTER CHECKS"
Write-Output ("TTM owner cash = {0}; margin = {1:N2}%" -f $ttmOwnerCash, (($ttmOwnerCash / $ttmRevenue) * 100))
Write-Output ("Debt-loss-adjusted pre-working-capital, pre-borrowing bridge = {0}; margin = {1:N2}%" -f $debtLossAdjustedPreWcPreBorrowing, (($debtLossAdjustedPreWcPreBorrowing / $ttmRevenue) * 100))
Write-Output ("Q3 contribution margin = {0:N2}%" -f (($q3ContributionProfit / $q3Revenue) * 100))
Write-Output ("Q3 adjusted EBITDA margin = {0:N2}%" -f (($q3AdjustedEBITDA / $q3Revenue) * 100))
Write-Output ("Q3 adjusted net-income margin = {0:N2}%" -f (($q3AdjustedNetIncome / $q3Revenue) * 100))
Write-Output ("Q3 implied adjusted operating cost below contribution = {0}; EBITDA break-even contribution margin = {1:N2}%" -f $q3AdjustedOperatingCost, (($q3AdjustedOperatingCost / $q3Revenue) * 100))
Write-Output ("Q3 contribution needed for adjusted-net-income break-even, holding other items fixed = {0}; margin = {1:N2}%" -f $q3ContributionNeededForANI, (($q3ContributionNeededForANI / $q3Revenue) * 100))
Write-Output ("Q4 revenue floor = {0}; adjusted EBITDA loss guide midpoint = {1}; margin at revenue floor = {2:N2}%" -f $q4RevenueFloor, $q4LossMid, ((-$q4LossMid / $q4RevenueFloor) * 100))
Write-Output ("Q4 adjusted EBITDA guide margin range at revenue floor = {0:N2}% to {1:N2}%" -f ((-$q4AdjustedEBITDALossHigh / $q4RevenueFloor) * 100), ((-$q4AdjustedEBITDALossLow / $q4RevenueFloor) * 100))
Write-Output ("Cash Now, More Later disclosed Q3 purchase lower bound = {0} / {1} = {2:N2}%" -f $q3PriorYearHomesPurchased, $q3HomesPurchased, (($q3PriorYearHomesPurchased / $q3HomesPurchased) * 100))
Write-Output ("Management Q2 illustrative annual revenue framework = {0} quarterly transactions * 4 * USD {1:N0} / 1m = {2}" -f $quarterlyTransactions, $averageHomePrice, $annualRevenueFramework)
Write-Output ("Scale from Q3 signed share 0.56%: to 2% = {0:N2}x; to 6% = {1:N2}x; to 10% = {2:N2}x" -f ([decimal]2 / $q3SignedSharePct), ([decimal]6 / $q3SignedSharePct), ([decimal]10 / $q3SignedSharePct))
Write-Output ("Drawn asset-backed principal in facilities maturing in 2027 = {0}" -f $maturing2027Principal)
Write-Output ("Days from valuation date to ROAD Act effective date = {0}" -f $daysToRoad)

Write-Output ""
Write-Output "OUTCOME PROBABILITIES"
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0} = {1:N2}%" -f $entry.Key, ($entry.Value * 100))
}
Write-Output ("Sum = {0:N12}" -f $probabilitySum)
Write-Output ("Material ROAD-constraint judgment = {0:N2}%; branch sum = {1:N2}%; no-constraint branch sum = {2:N2}%" -f ($roadMaterialConstraintProbability * 100), ($roadBranchSum * 100), ($noRoadBranchSum * 100))

Write-Output ""
Write-Output "TWELVE-MONTH PERIOD ENDS"
1..10 | ForEach-Object {
    Write-Output ("P{0} end = {1:yyyy-MM-dd}" -f $_, $valuationDate.AddYears($_))
}
