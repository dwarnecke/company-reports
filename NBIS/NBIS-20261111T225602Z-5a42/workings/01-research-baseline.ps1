$ErrorActionPreference = 'Stop'

# Nebius Group N.V. (NBIS) research-stage calculations.
# Monetary inputs are USD millions except per-share/share-count data and the
# explicitly labelled 2021 predecessor-company history, which is RUB millions.

# Required arithmetic sanity check.
$known = [decimal]1.2 + [decimal]3.4
if ($known -ne [decimal]4.6) { throw "Decimal arithmetic sanity check failed" }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return [decimal]100 * $numerator / $denominator
}

function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

function Show-Decimal([string]$label, [decimal]$value, [int]$places = 1) {
    $format = 'N' + $places
    Write-Output ("{0,-48} {1,18}" -f $label, $value.ToString($format))
}

# TTM inputs: FY 2025 + H1 2026 - H1 2025.
$baseline = [ordered]@{
    Revenue = @{ FY = [decimal]529.8; Current = [decimal]981.3; Prior = [decimal]156.0 }
    NetIncomeAttributableReported = @{ FY = [decimal]82.5; Current = [decimal]430.8; Prior = [decimal]470.9 }
    NetIncomeContinuingOperations = @{ FY = [decimal]9.8; Current = [decimal]430.8; Prior = [decimal]398.2 }
    DepreciationAmortization = @{ FY = [decimal]417.9; Current = [decimal]471.7; Prior = [decimal]124.3 }
    CapitalExpenditures = @{ FY = [decimal]4066.0; Current = [decimal]8130.3; Prior = [decimal]1054.5 }
    StockBasedCompensation = @{ FY = [decimal]83.2; Current = [decimal]137.8; Prior = [decimal]32.1 }
}

# Cash-flow-statement working-capital changes. Positive means cash source.
$wcFy2025 = [decimal](-714.6 - 17.8 - 29.0 + 1565.8 - 339.2 - 101.8)
$wcH12026 = [decimal](427.9 - 87.0 - 41.8 + 4395.0 - 583.4 + 41.9)
$wcH12025 = [decimal](-44.5 - 5.2 - 50.1 + 3.0 - 91.7 - 137.1)
$wcSourceTtm = Ttm $wcFy2025 $wcH12026 $wcH12025
# Policy convention: investment is the negative of a cash source.
$wcInvestmentFy2025 = -$wcFy2025
$wcInvestmentH12026 = -$wcH12026
$wcInvestmentH12025 = -$wcH12025
$wcInvestmentTtm = -$wcSourceTtm

Write-Output 'DECIMAL SANITY CHECK'
Show-Decimal '1.2 + 3.4' $known
Write-Output ''
Write-Output 'TRAILING TWELVE MONTHS (FY 2025 + H1 2026 - H1 2025; USDm)'
foreach ($entry in $baseline.GetEnumerator()) {
    $ttmValue = Ttm $entry.Value.FY $entry.Value.Current $entry.Value.Prior
    Write-Output ("{0,-29} FY {1,9:N1} + CYTD {2,9:N1} - PYTD {3,9:N1} = {4,10:N1}" -f `
        $entry.Key, $entry.Value.FY, $entry.Value.Current, $entry.Value.Prior, $ttmValue)
}
Write-Output ("{0,-29} FY {1,9:N1} + CYTD {2,9:N1} - PYTD {3,9:N1} = {4,10:N1}" -f `
    'Working-capital investment', $wcInvestmentFy2025, $wcInvestmentH12026, $wcInvestmentH12025, $wcInvestmentTtm)

# Annual history. WC investment is positive for a cash use, negative for a source.
$history = @(
    [pscustomobject]@{ Year = 2021; Currency = 'RUBm predecessor'; Revenue = [decimal]356171; NetIncome = [decimal]-14669; DA = [decimal]24111; Capex = [decimal]44621; WCInvestment = [decimal]28450; SBC = [decimal]20829 },
    [pscustomobject]@{ Year = 2022; Currency = 'USDm retained+Toloka'; Revenue = [decimal]13.5; NetIncome = [decimal]-180.0; DA = [decimal]27.5; Capex = [decimal]14.6; WCInvestment = [decimal]10.0; SBC = [decimal]9.6 },
    [pscustomobject]@{ Year = 2023; Currency = 'USDm latest restated'; Revenue = [decimal]9.8; NetIncome = [decimal]-299.0; DA = [decimal]29.3; Capex = [decimal]82.9; WCInvestment = [decimal]0.9; SBC = [decimal]28.8 },
    [pscustomobject]@{ Year = 2024; Currency = 'USDm latest restated'; Revenue = [decimal]91.5; NetIncome = [decimal]-352.0; DA = [decimal]77.1; Capex = [decimal]807.5; WCInvestment = [decimal]72.4; SBC = [decimal]54.5 },
    [pscustomobject]@{ Year = 2025; Currency = 'USDm'; Revenue = [decimal]529.8; NetIncome = [decimal]9.8; DA = [decimal]417.9; Capex = [decimal]4066.0; WCInvestment = [decimal]-363.4; SBC = [decimal]83.2 }
)

Write-Output ''
Write-Output 'ANNUAL RATIOS'
Write-Output ('{0,4} {1,-22} {2,11} {3,11} {4,11} {5,11} {6,11}' -f 'Year','Basis','Net margin','D&A/rev','Capex/rev','WC inv/rev','SBC/rev')
foreach ($row in $history) {
    Write-Output ('{0,4} {1,-22} {2,10:N2}% {3,10:N2}% {4,10:N2}% {5,10:N2}% {6,10:N2}%' -f `
        $row.Year, $row.Currency, (Pct $row.NetIncome $row.Revenue), (Pct $row.DA $row.Revenue), `
        (Pct $row.Capex $row.Revenue), (Pct $row.WCInvestment $row.Revenue), (Pct $row.SBC $row.Revenue))
}

# TTM non-recurring items (positive gain, positive expense displayed separately).
$ttmCorpAcquisitionCost = Ttm ([decimal]45.7) ([decimal]60.1) ([decimal]0.4)
$ttmClickHouseGain = Ttm ([decimal]598.9) ([decimal]780.6) ([decimal]597.4)
$ttmTolokaDiscontinuedIncome = Ttm ([decimal]72.7) ([decimal]0.0) ([decimal]72.7)
Write-Output ''
Write-Output 'TTM IDENTIFIED ONE-OFFS (USDm)'
Show-Decimal 'Corporate/acquisition costs (expense)' $ttmCorpAcquisitionCost
Show-Decimal 'Unrealized ClickHouse revaluation gain' $ttmClickHouseGain
Show-Decimal 'Toloka discontinued income' $ttmTolokaDiscontinuedIncome

# Balance sheet and commitments at June 30, 2026.
$cashUnrestricted = [decimal]8042.1
$operatingCashMinimum = [decimal]500.0
$excessCash = $cashUnrestricted - $operatingCashMinimum
$restrictedCashCurrent = [decimal]830.3
$restrictedCashNonCurrent = [decimal]225.7
$restrictedCash = $restrictedCashCurrent + $restrictedCashNonCurrent
$nonMarketableEquity = [decimal]1606.7
$equityMethod = [decimal]13.8
$separateInvestments = $nonMarketableEquity + $equityMethod
$convertibleCarrying = [decimal]8499.0
$currentDebt = [decimal]46.7
$debtCarrying = $convertibleCarrying + $currentDebt
$convertiblePrincipal = [decimal](587.5 + 1818.4 + 612.5 + 1818.4 + 3105.0 + 2100.0)
$leaseLiabilities = [decimal](114.9 + 1510.4)
$futurePowerCommitments = [decimal](81.7 + 541.8 + 542.0 + 540.5 + 535.8 + 3082.3)
$uncommencedLeasePayments = [decimal]12054.1

Write-Output ''
Write-Output 'BALANCE SHEET AND COMMITMENTS AT JUNE 30, 2026 (USDm)'
Show-Decimal 'Unrestricted cash' $cashUnrestricted
Show-Decimal 'Judgmental minimum operating cash' $operatingCashMinimum
Show-Decimal 'Excess cash (valuation convention)' $excessCash
Show-Decimal 'Restricted cash excluded from excess assets' $restrictedCash
Show-Decimal 'Nonmarketable + equity-method investments' $separateInvestments
Show-Decimal 'Debt at carrying amount incl current debt' $debtCarrying
Show-Decimal 'Convertible principal/accreted amount' $convertiblePrincipal
Show-Decimal 'Lease liabilities' $leaseLiabilities
Show-Decimal 'Future power-purchase commitments' $futurePowerCommitments
Show-Decimal 'Uncommenced lease undiscounted payments' $uncommencedLeasePayments

# Point-in-time share count at June 30, 2026. Convertibles are excluded because
# they are treated as debt above. ATM authorization is excluded until issued.
$classA = [decimal]238400165
$classB = [decimal]33455053
$ordinaryOutstanding = $classA + $classB
$nvidiaPrefundedWarrant = [decimal]21065936
$economicBasic = $ordinaryOutstanding + $nvidiaPrefundedWarrant
$unvestedRsus = [decimal]6234091
$employeeOptions = [decimal]6740600
$pointDiluted = $economicBasic + $unvestedRsus + $employeeOptions
$h1DilutedWeightedAverage = [decimal]302618666
$atmRemainingAuthorization = [decimal]12270507

Write-Output ''
Write-Output 'SHARE COUNTS AT JUNE 30, 2026'
Show-Decimal 'Class A + Class B ordinary outstanding' $ordinaryOutstanding 0
Show-Decimal 'Economic basic incl prefunded warrant' $economicBasic 0
Show-Decimal 'Full-award point diluted (no treasury method)' $pointDiluted 0
Show-Decimal 'H1 diluted weighted-average cross-check' $h1DilutedWeightedAverage 0
Show-Decimal 'ATM authorization not yet issued/excluded' $atmRemainingAuthorization 0

# Q2 2026 unit-economics observations.
$q2CloudRevenue = [decimal]574.9
$q2CloudAdjustedEbitda = [decimal]285.7
$q2GroupRevenue = [decimal]582.3
$q2CostRevenueExDa = [decimal]133.6
$q2Da = [decimal]259.7
$q2GrossBeforeDa = $q2GroupRevenue - $q2CostRevenueExDa
$q2GrossAfterDaProxy = $q2GroupRevenue - $q2CostRevenueExDa - $q2Da
$q2Capex = [decimal]5657.4
$assetsNotYetInUse = [decimal]7836.4

Write-Output ''
Write-Output 'Q2 2026 UNIT-ECONOMICS OBSERVATIONS'
Show-Decimal 'Cloud adjusted EBITDA margin (%)' (Pct $q2CloudAdjustedEbitda $q2CloudRevenue) 2
Show-Decimal 'Group gross margin before D&A (%)' (Pct $q2GrossBeforeDa $q2GroupRevenue) 2
Show-Decimal 'Group gross margin after D&A proxy (%)' (Pct $q2GrossAfterDaProxy $q2GroupRevenue) 2
Show-Decimal 'Q2 capital expenditures' $q2Capex
Show-Decimal 'PPE assets not yet in use at June 30' $assetsNotYetInUse

# Current-quarter operating-cash minimum check: roughly one Q2 cash-cost quarter.
$q2CostRevenueExDaForCash = [decimal]133.6
$q2ProductDevelopmentExDa = [decimal]191.0
$q2SgaExDa = [decimal]173.9
$q2CashOperatingCostProxy = $q2CostRevenueExDaForCash + $q2ProductDevelopmentExDa + $q2SgaExDa
Write-Output ''
Write-Output 'OPERATING-CASH MINIMUM CHECK (USDm)'
Show-Decimal 'Q2 cash operating cost proxy' $q2CashOperatingCostProxy
Show-Decimal 'Selected minimum (rounded)' $operatingCashMinimum

# Public-peer scale/economics cross-checks. Segment definitions differ and are
# therefore context, not normalized comparables.
$awsRevenueQ2 = [decimal]42232
$awsOperatingIncomeQ2 = [decimal]16621
$microsoftIntelligentCloudRevenueFy = [decimal]137791
$microsoftIntelligentCloudOperatingIncomeFy = [decimal]56972
$coreweaveRevenueQ2 = [decimal]2575
$coreweaveOperatingLossQ2 = [decimal]-49
$coreweaveAdjustedEbitdaQ2 = [decimal]1510

Write-Output ''
Write-Output 'PUBLIC-PEER ECONOMICS CROSS-CHECKS'
Show-Decimal 'AWS Q2 operating margin (%)' (Pct $awsOperatingIncomeQ2 $awsRevenueQ2) 2
Show-Decimal 'Microsoft FY Intelligent Cloud op margin (%)' (Pct $microsoftIntelligentCloudOperatingIncomeFy $microsoftIntelligentCloudRevenueFy) 2
Show-Decimal 'CoreWeave Q2 operating margin (%)' (Pct $coreweaveOperatingLossQ2 $coreweaveRevenueQ2) 2
Show-Decimal 'CoreWeave Q2 adjusted EBITDA margin (%)' (Pct $coreweaveAdjustedEbitdaQ2 $coreweaveRevenueQ2) 2
