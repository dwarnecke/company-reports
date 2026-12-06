# META research-stage baseline calculations.
# Source units are USD millions except per-share amounts, people, and shares.
# Filing inputs: FY2025 Form 10-K and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known check required by the common policy.
[decimal]$knownNumerator = 6
[decimal]$knownDenominator = 3
[decimal]$knownResult = $knownNumerator / $knownDenominator
if ($knownResult -ne [decimal]2) { throw 'Decimal arithmetic check failed.' }

# Consolidated income statement inputs.
[decimal]$fy2025Revenue = 200966
[decimal]$fy2024Revenue = 164501
[decimal]$fy2023Revenue = 134902
[decimal]$ytd2026Revenue = 181712
[decimal]$ytd2025Revenue = 141073

[decimal]$fy2025OperatingIncome = 83276
[decimal]$fy2024OperatingIncome = 69380
[decimal]$fy2023OperatingIncome = 46751
[decimal]$ytd2026OperatingIncome = 54635
[decimal]$ytd2025OperatingIncome = 58531

[decimal]$fy2025NetIncome = 60458
[decimal]$fy2024NetIncome = 62360
[decimal]$fy2023NetIncome = 39098
[decimal]$ytd2026NetIncome = 52481
[decimal]$ytd2025NetIncome = 37690

# Cash flow/reinvestment inputs.
[decimal]$fy2025DA = 18616
[decimal]$fy2024DA = 15498
[decimal]$fy2023DA = 11178
[decimal]$ytd2026DA = 19509
[decimal]$ytd2025DA = 13205

[decimal]$fy2025PPE = 69691
[decimal]$fy2024PPE = 37256
[decimal]$fy2023PPE = 27045
[decimal]$ytd2026PPE = 83055
[decimal]$ytd2025PPE = 48308

[decimal]$fy2025FinanceLeasePrincipal = 2524
[decimal]$fy2024FinanceLeasePrincipal = 1969
[decimal]$fy2023FinanceLeasePrincipal = 1058
[decimal]$ytd2026FinanceLeasePrincipal = 2769
[decimal]$ytd2025FinanceLeasePrincipal = 1770

[decimal]$fy2025SBC = 20427
[decimal]$fy2024SBC = 16690
[decimal]$fy2023SBC = 14027
[decimal]$ytd2026SBC = 21053
[decimal]$ytd2025SBC = 14537

[decimal]$fy2025Acquisitions = 4231
[decimal]$fy2024Acquisitions = 270
[decimal]$fy2023Acquisitions = 629
[decimal]$ytd2026Acquisitions = 584
[decimal]$ytd2025Acquisitions = 815

[decimal]$fy2025NonMarketableInvestments = 18330
[decimal]$fy2024NonMarketableInvestments = 11
[decimal]$fy2023NonMarketableInvestments = 1
[decimal]$ytd2026NonMarketableInvestments = 2544
[decimal]$ytd2025NonMarketableInvestments = 18260

[decimal]$fy2025HeldForSaleAssets = 2432
[decimal]$fy2024HeldForSaleAssets = 0
[decimal]$fy2023HeldForSaleAssets = 0
[decimal]$ytd2026HeldForSaleAssets = 1612
[decimal]$ytd2025HeldForSaleAssets = 1797

[decimal]$fy2025RAndD = 57372
[decimal]$fy2024RAndD = 43873
[decimal]$fy2023RAndD = 38483
[decimal]$ytd2026RAndD = 59409
[decimal]$ytd2025RAndD = 40237

[decimal]$fy2025CFO = 115800
[decimal]$fy2024CFO = 91328
[decimal]$fy2023CFO = 71113
[decimal]$ytd2026CFO = 96873
[decimal]$ytd2025CFO = 79586

# Cash-flow-statement changes in operating assets and liabilities.
# Signs are the cash-flow effects reported by Meta. Investment is the inverse:
# positive = cash invested/absorbed; negative = a cash release/source.
[decimal[]]$fy2025WorkingCapitalCashEffects = @(-1815, -89, -481, -14, 1077, 437)
[decimal[]]$fy2024WorkingCapitalCashEffects = @(-1485, -698, -270, 373, 323, 2805)
[decimal[]]$fy2023WorkingCapitalCashEffects = @(-2399, 559, -80, 51, 5081, 624)
[decimal[]]$ytd2026WorkingCapitalCashEffects = @(-3272, -4166, -4973, 1242, 7602, 2910)
[decimal[]]$ytd2025WorkingCapitalCashEffects = @(660, -348, -209, -637, -2883, 868)

# Segment inputs.
[decimal]$fy2025FoARevenue = 198759
[decimal]$fy2024FoARevenue = 162355
[decimal]$ytd2026FoARevenue = 180436
[decimal]$ytd2025FoARevenue = 139821
[decimal]$fy2025RLRevenue = 2207
[decimal]$fy2024RLRevenue = 2146
[decimal]$ytd2026RLRevenue = 1276
[decimal]$ytd2025RLRevenue = 1252
[decimal]$fy2025FoAOperatingIncome = 102469
[decimal]$ytd2026FoAOperatingIncome = 67410
[decimal]$ytd2025FoAOperatingIncome = 71702
[decimal]$fy2025RLOperatingIncome = -19193
[decimal]$ytd2026RLOperatingIncome = -12775
[decimal]$ytd2025RLOperatingIncome = -13171

# Q3 2026 unit economics inputs.
[decimal]$q32026FoARevenue = 64158
[decimal]$q32026FoACosts = 47041
[decimal]$q32026ARPP = 17.72
[decimal]$q32026SpecificLegalCharge = 9890
[decimal]$q32026RLRevenue = 443
[decimal]$q32026RLCosts = 4572

# Identified normalization items.
[decimal]$ytd2026SpecificLegalCharges = 11890
[decimal]$ytd2026Severance = 1180
[decimal]$ytd2026DiscreteTaxBenefit = 8030
[decimal]$fy2025DiscreteTaxCharge = 15930
[decimal]$fy2024LegalAccrualRelease = 1550
[decimal]$fy2024FacilitiesImpairment = 383
[decimal]$fy2023FacilitiesImpairment = 2432
[decimal]$fy2023TotalRestructuring = 3452

# 2022 cycle-check inputs from the FY2023 Form 10-K. Meta's advertising
# revenue declined in 2022, so this extra year helps frame cyclicality.
[decimal]$fy2022Revenue = 116609
[decimal]$fy2022OperatingIncome = 28944
[decimal]$fy2022NetIncome = 23200
[decimal]$fy2022DA = 8686
[decimal]$fy2022NetPPE = 31186
[decimal]$fy2022FinanceLeasePrincipal = 850
[decimal]$fy2022SBC = 11992
[decimal]$fy2022Acquisitions = 1312
[decimal]$fy2022RAndD = 35338
[decimal]$fy2022CFO = 50475
[decimal[]]$fy2022WorkingCapitalCashEffects = @(231, 162, -106, 210, 90, 4210, 886)
[decimal]$fy2022TotalRestructuring = 4615

# Shares and post-quarter financing commitments.
[decimal]$q32026DilutedWeightedAverageShares = 2573
[decimal]$classAOutstanding = 2214.472367
[decimal]$classBOutstanding = 341.768886
[decimal]$forwardSharesCommitted = 46
[decimal]$preferredDepositarySharesIssued = 250
[decimal]$preferredMinimumSharesPerDepositary = 0.0681
[decimal]$preferredMaximumSharesPerDepositary = 0.0800

# Period-end face debt and post-quarter debt issuance. Euro debt is kept in
# euros rather than translated with an arbitrary valuation-date FX rate.
[decimal]$fy2023FaceDebtUSD = 18500
[decimal]$fy2024FaceDebtUSD = 29000
[decimal]$fy2025FaceDebtUSD = 59000
[decimal]$q32026FaceDebtUSD = 84000
[decimal]$postQ3NotesIssuedUSD = 15000
[decimal]$postQ3NotesIssuedEUR = 9000

function Sum-DecimalArray {
    param([decimal[]]$Values)
    [decimal]$sum = 0
    foreach ($value in $Values) { $sum += $value }
    return $sum
}

function Get-TTM {
    param(
        [decimal]$FiscalYear,
        [decimal]$CurrentYTD,
        [decimal]$PriorYTD
    )
    return $FiscalYear + $CurrentYTD - $PriorYTD
}

[decimal]$ttmRevenue = Get-TTM $fy2025Revenue $ytd2026Revenue $ytd2025Revenue
[decimal]$ttmOperatingIncome = Get-TTM $fy2025OperatingIncome $ytd2026OperatingIncome $ytd2025OperatingIncome
[decimal]$ttmNetIncome = Get-TTM $fy2025NetIncome $ytd2026NetIncome $ytd2025NetIncome
[decimal]$ttmDA = Get-TTM $fy2025DA $ytd2026DA $ytd2025DA
[decimal]$ttmPPE = Get-TTM $fy2025PPE $ytd2026PPE $ytd2025PPE
[decimal]$ttmFinanceLeasePrincipal = Get-TTM $fy2025FinanceLeasePrincipal $ytd2026FinanceLeasePrincipal $ytd2025FinanceLeasePrincipal
[decimal]$ttmCapex = $ttmPPE + $ttmFinanceLeasePrincipal
[decimal]$ttmSBC = Get-TTM $fy2025SBC $ytd2026SBC $ytd2025SBC
[decimal]$ttmAcquisitions = Get-TTM $fy2025Acquisitions $ytd2026Acquisitions $ytd2025Acquisitions
[decimal]$ttmNonMarketableInvestments = Get-TTM $fy2025NonMarketableInvestments $ytd2026NonMarketableInvestments $ytd2025NonMarketableInvestments
[decimal]$ttmHeldForSaleAssets = Get-TTM $fy2025HeldForSaleAssets $ytd2026HeldForSaleAssets $ytd2025HeldForSaleAssets
[decimal]$ttmRAndD = Get-TTM $fy2025RAndD $ytd2026RAndD $ytd2025RAndD
[decimal]$ttmCFO = Get-TTM $fy2025CFO $ytd2026CFO $ytd2025CFO
[decimal]$ttmFCF = $ttmCFO - $ttmCapex

[decimal]$fy2025WCCashEffect = Sum-DecimalArray $fy2025WorkingCapitalCashEffects
[decimal]$fy2024WCCashEffect = Sum-DecimalArray $fy2024WorkingCapitalCashEffects
[decimal]$fy2023WCCashEffect = Sum-DecimalArray $fy2023WorkingCapitalCashEffects
[decimal]$ytd2026WCCashEffect = Sum-DecimalArray $ytd2026WorkingCapitalCashEffects
[decimal]$ytd2025WCCashEffect = Sum-DecimalArray $ytd2025WorkingCapitalCashEffects
[decimal]$ttmWCCashEffect = Get-TTM $fy2025WCCashEffect $ytd2026WCCashEffect $ytd2025WCCashEffect
[decimal]$fy2025WCInvestment = -$fy2025WCCashEffect
[decimal]$fy2024WCInvestment = -$fy2024WCCashEffect
[decimal]$fy2023WCInvestment = -$fy2023WCCashEffect
[decimal]$ttmWCInvestment = -$ttmWCCashEffect
[decimal]$fy2022WCCashEffect = Sum-DecimalArray $fy2022WorkingCapitalCashEffects
[decimal]$fy2022WCInvestment = -$fy2022WCCashEffect
[decimal]$fy2022Capex = $fy2022NetPPE + $fy2022FinanceLeasePrincipal
[decimal]$fy2022FCF = $fy2022CFO - $fy2022Capex

[decimal]$ttmFoARevenue = Get-TTM $fy2025FoARevenue $ytd2026FoARevenue $ytd2025FoARevenue
[decimal]$ttmRLRevenue = Get-TTM $fy2025RLRevenue $ytd2026RLRevenue $ytd2025RLRevenue
[decimal]$ttmFoAOperatingIncome = Get-TTM $fy2025FoAOperatingIncome $ytd2026FoAOperatingIncome $ytd2025FoAOperatingIncome
[decimal]$ttmRLOperatingIncome = Get-TTM $fy2025RLOperatingIncome $ytd2026RLOperatingIncome $ytd2025RLOperatingIncome

[decimal]$q32026AveragePeopleBillions = $q32026FoARevenue / $q32026ARPP / 1000
[decimal]$q32026FoACostPerPerson = $q32026FoACosts / ($q32026AveragePeopleBillions * 1000)
[decimal]$q32026FoAOperatingIncomePerPerson = ($q32026FoARevenue - $q32026FoACosts) / ($q32026AveragePeopleBillions * 1000)
[decimal]$q32026AdjustedFoACostPerPerson = ($q32026FoACosts - $q32026SpecificLegalCharge) / ($q32026AveragePeopleBillions * 1000)
[decimal]$q32026AdjustedFoAOperatingIncomePerPerson = ($q32026FoARevenue - $q32026FoACosts + $q32026SpecificLegalCharge) / ($q32026AveragePeopleBillions * 1000)
[decimal]$q32026RLCostPerRevenueDollar = $q32026RLCosts / $q32026RLRevenue

[decimal]$ttmOperatingIncomeBeforeIdentifiedLegalAndSeverance = $ttmOperatingIncome + $ytd2026SpecificLegalCharges + $ytd2026Severance
[decimal]$ttmNetIncomeBeforeDiscreteTaxBenefit = $ttmNetIncome - $ytd2026DiscreteTaxBenefit
[decimal]$fy2025NetIncomeBeforeDiscreteTaxCharge = $fy2025NetIncome + $fy2025DiscreteTaxCharge
[decimal]$fy2024OperatingIncomeWithoutLegalReleaseOrFacilitiesImpairment = $fy2024OperatingIncome - $fy2024LegalAccrualRelease + $fy2024FacilitiesImpairment
[decimal]$fy2023OperatingIncomeBeforeRestructuring = $fy2023OperatingIncome + $fy2023TotalRestructuring
[decimal]$fy2022OperatingIncomeBeforeRestructuring = $fy2022OperatingIncome + $fy2022TotalRestructuring

[decimal]$actualCommonSharesOutstanding = $classAOutstanding + $classBOutstanding
[decimal]$preferredMinimumConversionShares = $preferredDepositarySharesIssued * $preferredMinimumSharesPerDepositary
[decimal]$preferredMaximumConversionShares = $preferredDepositarySharesIssued * $preferredMaximumSharesPerDepositary
[decimal]$proFormaDilutedSharesMinimumPreferred = $q32026DilutedWeightedAverageShares + $forwardSharesCommitted + $preferredMinimumConversionShares
[decimal]$proFormaDilutedSharesMaximumPreferred = $q32026DilutedWeightedAverageShares + $forwardSharesCommitted + $preferredMaximumConversionShares
[decimal]$valuationDateFaceDebtUSD = $q32026FaceDebtUSD + $postQ3NotesIssuedUSD

Write-Output "Known decimal check: $knownNumerator / $knownDenominator = $knownResult"
Write-Output ''
Write-Output 'Baseline (USD millions):'
Write-Output "TTM revenue: $ttmRevenue"
Write-Output "TTM operating income: $ttmOperatingIncome"
Write-Output "TTM net income: $ttmNetIncome"
Write-Output "TTM depreciation and amortization: $ttmDA"
Write-Output "TTM purchases of property and equipment: $ttmPPE"
Write-Output "TTM finance-lease principal: $ttmFinanceLeasePrincipal"
Write-Output "TTM capex including finance-lease principal: $ttmCapex"
Write-Output "TTM share-based compensation: $ttmSBC"
Write-Output "TTM acquisitions of businesses and intangible assets: $ttmAcquisitions"
Write-Output "TTM purchases of non-marketable equity investments: $ttmNonMarketableInvestments"
Write-Output "TTM payments for held-for-sale assets: $ttmHeldForSaleAssets"
Write-Output "TTM expensed R&D: $ttmRAndD"
Write-Output "TTM operating cash flow: $ttmCFO"
Write-Output "TTM FCF (CFO less capex including finance leases): $ttmFCF"
Write-Output "TTM working-capital investment (negative means cash source): $ttmWCInvestment"
Write-Output "FY2025 working-capital investment: $fy2025WCInvestment"
Write-Output "FY2024 working-capital investment: $fy2024WCInvestment"
Write-Output "FY2023 working-capital investment: $fy2023WCInvestment"
Write-Output ''
Write-Output 'Segments (USD millions):'
Write-Output "TTM FoA revenue / operating income: $ttmFoARevenue / $ttmFoAOperatingIncome"
Write-Output "TTM RL revenue / operating income: $ttmRLRevenue / $ttmRLOperatingIncome"
Write-Output ''
Write-Output 'Q3 2026 unit economics:'
Write-Output ("Implied average Family people from FoA revenue / ARPP (billions): {0:N3}" -f $q32026AveragePeopleBillions)
Write-Output ('FoA reported cost / operating income per average person: ${0:N2} / ${1:N2}' -f $q32026FoACostPerPerson, $q32026FoAOperatingIncomePerPerson)
Write-Output ('FoA cost / operating income per average person before the Q3 specific legal charge: ${0:N2} / ${1:N2}' -f $q32026AdjustedFoACostPerPerson, $q32026AdjustedFoAOperatingIncomePerPerson)
Write-Output ('RL cost per $1 of revenue: ${0:N2}' -f $q32026RLCostPerRevenueDollar)
Write-Output ''
Write-Output 'Mechanical normalization bridges (USD millions; not forecasts):'
Write-Output "TTM operating income before identified 2026 multistate charges and severance: $ttmOperatingIncomeBeforeIdentifiedLegalAndSeverance"
Write-Output "TTM net income before the 2026 discrete CAMT tax benefit: $ttmNetIncomeBeforeDiscreteTaxBenefit"
Write-Output "FY2025 net income before discrete OBBBA tax charge: $fy2025NetIncomeBeforeDiscreteTaxCharge"
Write-Output "FY2024 operating income without legal-accrual release benefit or facilities impairment: $fy2024OperatingIncomeWithoutLegalReleaseOrFacilitiesImpairment"
Write-Output "FY2023 operating income before total restructuring charges: $fy2023OperatingIncomeBeforeRestructuring"
Write-Output ''
Write-Output 'FY2022 advertising-cycle check (USD millions):'
Write-Output "Revenue / operating income / net income: $fy2022Revenue / $fy2022OperatingIncome / $fy2022NetIncome"
Write-Output "D&A / capex including finance leases / SBC: $fy2022DA / $fy2022Capex / $fy2022SBC"
Write-Output "Working-capital investment / acquisitions / expensed R&D: $fy2022WCInvestment / $fy2022Acquisitions / $fy2022RAndD"
Write-Output "CFO / FCF: $fy2022CFO / $fy2022FCF"
Write-Output "Operating income before total restructuring charges: $fy2022OperatingIncomeBeforeRestructuring"
Write-Output ''
Write-Output 'Share counts (millions):'
Write-Output "Actual Class A plus Class B outstanding at 2026-10-16: $actualCommonSharesOutstanding"
Write-Output "Q3 2026 diluted weighted-average shares: $q32026DilutedWeightedAverageShares"
Write-Output "Preferred conversion shares, minimum / maximum: $preferredMinimumConversionShares / $preferredMaximumConversionShares"
Write-Output "Pro forma Q3 diluted base plus 46 forward shares plus preferred conversion, minimum / maximum: $proFormaDilutedSharesMinimumPreferred / $proFormaDilutedSharesMaximumPreferred"
Write-Output ''
Write-Output 'Face debt (currency millions):'
Write-Output "FY2023 / FY2024 / FY2025 USD debt: $fy2023FaceDebtUSD / $fy2024FaceDebtUSD / $fy2025FaceDebtUSD"
Write-Output "2026-09-30 USD debt: $q32026FaceDebtUSD"
Write-Output "Valuation-date debt after post-quarter issuances: USD $valuationDateFaceDebtUSD plus EUR $postQ3NotesIssuedEUR"
