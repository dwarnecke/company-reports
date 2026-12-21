$ErrorActionPreference = 'Stop'

# Filed amounts in USD thousands, unless specified otherwise.
# Kura FY2025 10-K, financial statements F-3 to F-6, and Q3 2026 10-Q, pp. 1–5.
$financials = [ordered]@{
    'Revenue'            = @(67482,53883,0,61978,50146)
    'Net product sales'  = @(2132,0,0,28810,0)
    'Collaboration'      = @(65350,53883,0,33168,50146)
    'Operating income'   = @(-303631,-193195,-165804,-226483,-217363)
    'Net income'         = @(-278666,-173983,-152631,-211875,-197667)
    'D&A'                = @(1032,848,849,1053,629)
    'Capex'              = @(6638,472,168,1229,4317)
    'R&D expensed'       = @(251074,169967,115235,194032,186666)
    'SBC'                = @(37108,33897,28082,24796,25756)
    'Caspian investment' = @(0,0,0,4250,0)
    'Caspian mark gain'  = @(0,0,0,30586,0)
    'Caspian mark loss'  = @(0,0,0,-30586,0)
    'Contract liabilities cash-flow change' = @(195715,278178,0,-30000,39427)
    'Operating cash flow' = @(-64058,134317,-124824,-202847,-181331)
    'Interest expense'   = @(1512,1619,1549,1031,1166)
}
$workingCapitalCashFlows = @(
    @(-6744,-413,-15950,4499,12654),
    @(-2060,0,-6850,-1627,16827),
    @(0,0,-1960,-924,11251),
    @(-5681,-4569,9263,3079,5614),
    @(-33876,0,-18840,3202,11606)
)
$equityThousands = @(420278,397273,413640,174135)
$yearEndCommonMillions = @(74.350,78.229,87.855)
$latestCommon = 92942006  # December 9, 2026 S-3, Selling Stockholder as of November 30.
$initialTpcShares = 687758
$septemberCommon = 91872597
$options = 18921219      # November 10 S-3ASR, Dilution, as of September 30.
$restrictedUnits = 2109060
$performanceUnits = 2480550
$performanceNotProbable = 2286667  # Q3 10-Q Note 11.
$warrants = 26078
$cash = 57937
$shortTermInvestments = 434159
$oberlandPrincipal = 50000
$herculesPayoff = 11600
$initialTpcCash = 5000
$oberlandFloor = 0.0695
$oberlandCap = 0.0895
$oberlandCashFraction = 0.50
$q1Product = 5766
$q2Product = 9122
$q3Product = 13922

$financials['Working capital investment'] = @(
    $workingCapitalCashFlows | ForEach-Object { -($_ | Measure-Object -Sum).Sum }
)
$fiscalRows = foreach ($line in $financials.Keys) {
    $values = $financials[$line]
    [pscustomobject]@{
        Line = $line
        'LTM 2026-09' = ($values[0] + $values[3] - $values[4]) / 1000
        'FY 2025' = $values[0] / 1000
        'FY 2024' = $values[1] / 1000
        'FY 2023' = $values[2] / 1000
    }
}
$fiscalRows | Format-Table -AutoSize

$baseDiluted = $latestCommon + $restrictedUnits + ($performanceUnits - $performanceNotProbable)
$identifiedGrossDiluted = $latestCommon + $restrictedUnits + $performanceUnits + $options + $warrants
$operatingLtm = ($fiscalRows | Where-Object Line -eq 'Operating income').'LTM 2026-09'
$interestLtm = ($fiscalRows | Where-Object Line -eq 'Interest expense').'LTM 2026-09'
$operatingCashLtm = ($fiscalRows | Where-Object Line -eq 'Operating cash flow').'LTM 2026-09'
$capexLtm = ($fiscalRows | Where-Object Line -eq 'Capex').'LTM 2026-09'
$cashPlusInvestments = ($cash + $shortTermInvestments) / 1000
$bridgeLiquidity = ($cash + $shortTermInvestments + $oberlandPrincipal + $initialTpcCash - $herculesPayoff) / 1000
$annualizedOperatingUse = -$financials['Operating cash flow'][3] / 1000 * 4 / 3
$equityReturns = for ($index = 0; $index -lt 3; $index++) {
    $averageEquity = ($equityThousands[$index] + $equityThousands[$index + 1]) / 2
    '{0}: {1:P1}' -f (2023 + $index), ($financials['Net income'][2 - $index] / $averageEquity)
}

[pscustomobject]@{
    CommonShares = $latestCommon
    BaseDilutedSharesBeforeOptionClaims = $baseDiluted
    GrossIdentifiedDilutedShares = $identifiedGrossDiluted
    NovCommonIncreaseExcludingKnownInitialTPC = $latestCommon - $septemberCommon - $initialTpcShares
    FY2023ToLatestCommonGrowth = $latestCommon / ($yearEndCommonMillions[0] * 1000000) - 1
    ReturnOnAverageBookEquity = $equityReturns -join ', '
    ReportedLiquidityM = $cashPlusInvestments
    KnownTransactionsLiquidityBridgeM = $bridgeLiquidity
    KnownTransactionsNetFinancialCashM = $bridgeLiquidity - $oberlandPrincipal / 1000
    HistoricalLtmInterestCoverage = $operatingLtm / $interestLtm
    HistoricalLtmOperatingCashAfterCapexM = $operatingCashLtm - $capexLtm
    HistoricalQuarterlyOperatingCashUseM = $annualizedOperatingUse / 4
    GrossRunwayMonthsFromSeptemberLiquidityAt9MRunRate = $cashPlusInvestments / $annualizedOperatingUse * 12
    InitialAdvanceAnnualInterestFloorM = $oberlandPrincipal * $oberlandFloor / 1000
    InitialAdvanceAnnualInterestCapM = $oberlandPrincipal * $oberlandCap / 1000
    InitialAdvanceAnnualCashInterestFloorM = $oberlandPrincipal * $oberlandFloor * $oberlandCashFraction / 1000
    InitialAdvanceAnnualCashInterestCapM = $oberlandPrincipal * $oberlandCap * $oberlandCashFraction / 1000
    InitialAdvanceRoyaltyCapM = $oberlandPrincipal * 0.20 / 1000
    ProductQ2SequentialGrowth = $q2Product / $q1Product - 1
    ProductQ3SequentialGrowth = $q3Product / $q2Product - 1
    ProductQ3AnnualizedM = $q3Product * 4 / 1000
} | Format-List
