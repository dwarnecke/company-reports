$ErrorActionPreference = 'Stop'

# Quantinuum Q3 10-Q cover, balance sheet, cash flow statement and Notes 11, 12, 16 and 19.
$classA = [decimal]45555575
$classBWithExchangeableLLCUnits = [decimal]220260482
$legalGovernmentShares = [decimal]2369528
$unvestedRsu2023 = [decimal]189452
$unvestedRsu2026 = [decimal]5584728
$optionsOutstanding = [decimal]122791
$juneUnvestedRestrictedGranted = [decimal]2898904
$juneRestrictedVested = [decimal]1744726
$juneIPO = [decimal]28500000
$juneBlocker = [decimal]1963991
$juneNetAwardSettlement = [decimal]3180065
$juneUnitExchanges = [decimal]1335965
$juneClassA = [decimal]36134196
$juneUnits = [decimal]262906073
$treasuryShares = [decimal]72863
$treasuryCostMillion = [decimal]3.803
$cashMillion = [decimal]1936.114
$nineMonthOperatingCashUse = [decimal]229.912
$nineMonthCapex = [decimal]64.705
$licenseCurrent = [decimal]4.607
$licenseNoncurrent = [decimal]55.345

if (([decimal]18 / [decimal]3) -ne [decimal]6) { throw 'The decimal check failed.' }
'Known calculation: 18 / 3 = 6'
$grossBasic = $classA + $classBWithExchangeableLLCUnits
$grossDiluted = $grossBasic + $unvestedRsu2023 + $unvestedRsu2026 + $optionsOutstanding
$annualizedBurn = ($nineMonthOperatingCashUse + $nineMonthCapex) * [decimal]4 / [decimal]3

[pscustomobject]@{
    NovemberLegalEconomicEquivalents = $grossBasic
    ExcludingConditionalGovernmentShares = $grossBasic - $legalGovernmentShares
    GrossDilutedLatestAvailableEstimate = $grossDiluted
    JuneLegalSharesFromUnvestedRestrictedStock = $juneClassA - $juneIPO - $juneBlocker - $juneNetAwardSettlement - $juneUnitExchanges
    JuneUnvestedRestrictedAwards = $juneUnvestedRestrictedGranted - $juneRestrictedVested
    JuneToNovemberGrowthExcludingGovernment = ($grossBasic - $legalGovernmentShares) - $juneUnits
    TreasuryCostPerShare = $treasuryCostMillion * [decimal]1000000 / $treasuryShares
    AnnualizedNineMonthCashUseMillion = $annualizedBurn
    StaticCashRunwayYears = $cashMillion / $annualizedBurn
    DeferredLicensePrincipalBookMillion = $licenseCurrent + $licenseNoncurrent
} | Format-List
