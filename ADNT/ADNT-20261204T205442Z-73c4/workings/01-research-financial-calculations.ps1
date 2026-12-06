$ErrorActionPreference = 'Stop'

# USD millions, in FY order from 2017 to 2026. Adient Forms 10-K Item 8.
$years = 2017..2026
[decimal[]]$sales = 16213, 17439, 16526, 12670, 13680, 14121, 15395, 14688, 14535, 15168
[decimal[]]$ebit = 1144, -1020, 229, -195, 1726, 259, 523, 343, 115, 375
[decimal[]]$equityIncome = 522, -13, 275, 22, 1484, 75, 84, 90, 68, 80
[decimal[]]$depreciation = 337, 400, 278, 295, 285, 298, 290, 285, 279, 286
[decimal[]]$amortization = 21, 47, 40, 37, 45, 52, 50, 47, 46, 47
[decimal[]]$receivables = 30, 73, 131, 190, 483, -576, 16, 12, 31, -140
[decimal[]]$inventory = -10, -106, 8, 78, -263, -62, 126, 93, 75, -4
[decimal[]]$otherAssets = 13, 46, 150, 140, 82, 32, -26, -57, -121, 180
[decimal[]]$payables = -113, 143, -191, -251, -388, 542, 34, 90, -69, 47
[decimal[]]$cfo = 746, 679, 308, 246, 260, 274, 667, 543, 449, 533
[decimal[]]$capex = 577, 536, 468, 326, 260, 227, 252, 266, 245, 311
[decimal]$operatingInterest2026 = 198
[decimal]$cashInterest2026 = 204
[decimal]$adjustedEbitda2026 = 884
[decimal]$cash = 886
[decimal]$ablAvailable = 857
[decimal]$longTermPrincipal = 2378
[decimal]$otherDebt = 5
[decimal]$debtIssuanceCosts = 31
[decimal]$novemberRetirement = 25
[decimal]$novemberPremium = 1
[decimal]$totalEquity2026 = 1927
[decimal]$totalEquity2025 = 2063
[decimal]$redeemableMinority2026 = 88
[decimal]$redeemableMinority2025 = 95
[decimal]$grossDebt2025 = 2428
[decimal]$cash2025 = 958
[decimal]$affiliateInvestment2026 = 267
[decimal]$affiliateInvestment2025 = 276
[decimal]$illustrativeTax = 0.25
[decimal]$basicAtSeptember2026 = 74790776
[decimal]$latestQuarterAdjustedDilutedShares = 77400000
[decimal]$latestQuarterBasicWeightedShares = 76100000
[decimal]$rsus = 2356719
[decimal]$psus = 1715552
[decimal]$priorBuybackSpending = 465000000
[decimal]$priorRepurchases = 17297377
[decimal]$repurchases2026 = 4877462
[decimal]$buybackSpending2026 = 100000000
[decimal]$disposalGain2021 = 1230

if ((([decimal]15 - [decimal]12) / [decimal]12) -ne [decimal]0.25) {
    throw 'Known percentage check failed.'
}

$annual = for ($i = 0; $i -lt $years.Count; $i++) {
    $workingCapitalCash = $receivables[$i] + $inventory[$i] + $otherAssets[$i] + $payables[$i]
    [pscustomobject]@{
        Year = $years[$i]
        EBITMarginPct = [decimal]100 * $ebit[$i] / $sales[$i]
        EBITExEquityIncome = $ebit[$i] - $equityIncome[$i]
        DA = $depreciation[$i] + $amortization[$i]
        OperatingAssetInvestment = -$workingCapitalCash
        CFOAfterCapex = $cfo[$i] - $capex[$i]
    }
}
$annual | Format-Table -AutoSize

[decimal]$ebitOnCycle = 0
[decimal]$salesOnCycle = 0
foreach ($i in 2..6) {
    $ebitOnCycle += $ebit[$i]
    $salesOnCycle += $sales[$i]
}
$grossDebt = $longTermPrincipal + $otherDebt
$netDebt = $grossDebt - $cash
$consolidatedCapital2026 = $grossDebt + $totalEquity2026 + $redeemableMinority2026 - $cash - $affiliateInvestment2026
$consolidatedCapital2025 = $grossDebt2025 + $totalEquity2025 + $redeemableMinority2025 - $cash2025 - $affiliateInvestment2025
$averageConsolidatedCapital = ($consolidatedCapital2026 + $consolidatedCapital2025) / [decimal]2
[pscustomobject]@{
    Cycle2019To2023FiledMarginPct = [decimal]100 * $ebitOnCycle / $salesOnCycle
    Cycle2019To2023MarginEx2021GainPct = [decimal]100 * ($ebitOnCycle - $disposalGain2021) / $salesOnCycle
    GrossPrincipalIncludingOther = $grossDebt
    DebtCarryingAmount = $grossDebt - $debtIssuanceCosts
    NetPrincipalDebt = $netDebt
    NetPrincipalDebtAfterKnownNovemberTransactionOnly = ($grossDebt - $novemberRetirement) - ($cash - $novemberRetirement - $novemberPremium)
    StartingCashAndAvailableCredit = $cash + $ablAvailable
    ReportedEBITToAccruedInterest = $ebit[9] / $operatingInterest2026
    OperatingEBITToAccruedInterest = ($ebit[9] - $equityIncome[9]) / $operatingInterest2026
    AdjustedEBITDAToCashInterest = $adjustedEbitda2026 / $cashInterest2026
    NetPrincipalDebtToAdjustedEBITDA = $netDebt / $adjustedEbitda2026
    AverageOperatingCapital = $averageConsolidatedCapital
    IllustrativeFY2026OperatingROIC = ($ebit[9] - $equityIncome[9]) * ([decimal]1 - $illustrativeTax) / $averageConsolidatedCapital
    IllustrativeShareCount = $basicAtSeptember2026 + $latestQuarterAdjustedDilutedShares - $latestQuarterBasicWeightedShares
    GrossAwardCountExposure = $basicAtSeptember2026 + $rsus + $psus
    FY23ToFY25RepurchaseAverage = $priorBuybackSpending / $priorRepurchases
    FY26RepurchaseAverage = $buybackSpending2026 / $repurchases2026
    ProgramRepurchaseAverage = ($priorBuybackSpending + $buybackSpending2026) / ($priorRepurchases + $repurchases2026)
} | Format-List
