# Quantinuum (QNT) research-stage baseline calculations
# Units: USD thousands unless stated otherwise.
# Valuation date: 2026-11-24.
# TTM formula: FY2025 + 9M2026 - 9M2025.
# Working-capital investment is the negative of the cash-flow-statement sum of
# changes in operating assets and liabilities (positive means a use of cash).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the run policy.
$known = [decimal]'1.2' + [decimal]'3.4'
if ($known -ne [decimal]'4.6') { throw 'Decimal arithmetic check failed.' }

$fy2025 = [ordered]@{
    Revenue = [decimal]'30931'
    OperatingIncome = [decimal]'-199295'
    NetIncome = [decimal]'-192561'
    DepreciationAndAmortization = [decimal]'29775'
    CapitalExpenditures = [decimal]'65077'
    StockBasedCompensation = [decimal]'0'
    OtherReinvestment = [decimal]'69952' # $10.0m cash + $59.952m non-cash licensed technology
}
$cashFromOperationsFY2025 = [decimal]'-160273'
$warrantFairValueLossFY2025 = [decimal]'2900'

$nineMonths2026 = [ordered]@{
    Revenue = [decimal]'22285'
    OperatingIncome = [decimal]'-764992'
    NetIncome = [decimal]'-850964'
    DepreciationAndAmortization = [decimal]'27868'
    CapitalExpenditures = [decimal]'64705'
    StockBasedCompensation = [decimal]'484699'
    OtherReinvestment = [decimal]'0'
}
$cashFromOperations9M2026 = [decimal]'-229912'
$warrantFairValueLoss9M2026 = [decimal]'111815'

$nineMonths2025 = [ordered]@{
    Revenue = [decimal]'23908'
    OperatingIncome = [decimal]'-133841'
    NetIncome = [decimal]'-139442'
    DepreciationAndAmortization = [decimal]'22442'
    CapitalExpenditures = [decimal]'61021'
    StockBasedCompensation = [decimal]'0'
    OtherReinvestment = [decimal]'0'
}
$cashFromOperations9M2025 = [decimal]'-96859'
$warrantFairValueLoss9M2025 = [decimal]'9900'

$fy2024 = [ordered]@{
    Revenue = [decimal]'22979'
    OperatingIncome = [decimal]'-152754'
    NetIncome = [decimal]'-144071'
    DepreciationAndAmortization = [decimal]'32225'
    CapitalExpenditures = [decimal]'13982'
    StockBasedCompensation = [decimal]'363' # minority-owner $255k + Honeywell $108k
    OtherReinvestment = [decimal]'0'
}

# Cash-flow-statement changes in operating assets and liabilities.
$wcCashFlowFY2025 = @(
    [decimal]'-258', [decimal]'-98', [decimal]'-6762', [decimal]'5773',
    [decimal]'-1161', [decimal]'-5431', [decimal]'1155', [decimal]'0',
    [decimal]'11746', [decimal]'585'
) | Measure-Object -Sum | Select-Object -ExpandProperty Sum

$wcCashFlowFY2024 = @(
    [decimal]'-3773', [decimal]'-469', [decimal]'-9306', [decimal]'0',
    [decimal]'-399', [decimal]'-5140', [decimal]'-2', [decimal]'-86',
    [decimal]'631', [decimal]'0'
) | Measure-Object -Sum | Select-Object -ExpandProperty Sum

$wcCashFlow9M2026 = @(
    [decimal]'1804', [decimal]'224', [decimal]'-20836', [decimal]'4330',
    [decimal]'-16100', [decimal]'4864', [decimal]'-1126', [decimal]'12481',
    [decimal]'-253'
) | Measure-Object -Sum | Select-Object -ExpandProperty Sum

$wcCashFlow9M2025 = @(
    [decimal]'1769', [decimal]'424', [decimal]'-1064', [decimal]'4330',
    [decimal]'926', [decimal]'5718', [decimal]'76', [decimal]'7052',
    [decimal]'84'
) | Measure-Object -Sum | Select-Object -ExpandProperty Sum

$ttm = [ordered]@{}
foreach ($line in $fy2025.Keys) {
    $ttm[$line] = $fy2025[$line] + $nineMonths2026[$line] - $nineMonths2025[$line]
}

$workingCapitalInvestmentFY2025 = -[decimal]$wcCashFlowFY2025
$workingCapitalInvestmentFY2024 = -[decimal]$wcCashFlowFY2024
$workingCapitalInvestmentTTM = -([decimal]$wcCashFlowFY2025 + [decimal]$wcCashFlow9M2026 - [decimal]$wcCashFlow9M2025)
$cashFromOperationsTTM = $cashFromOperationsFY2025 + $cashFromOperations9M2026 - $cashFromOperations9M2025
$freeCashFlowTTM = $cashFromOperationsTTM - $ttm.CapitalExpenditures
$warrantFairValueLossTTM = $warrantFairValueLossFY2025 + $warrantFairValueLoss9M2026 - $warrantFairValueLoss9M2025
$operatingLossBeforeReportedSBCTTM = $ttm.OperatingIncome + $ttm.StockBasedCompensation
$netLossBeforeWarrantRemeasurementTTM = $ttm.NetIncome + $warrantFairValueLossTTM

# Current economic-equivalent shares: public Class A plus Class B/Common Units.
# The November 9, 2026 cover-page counts are the latest filed legal counts.
$classA = [decimal]'45555575'
$classBAndCommonUnits = [decimal]'220260482'
$unvestedRSUsAtSeptember30 = [decimal]'5774180'
$optionsAtSixtyDollarStrike = [decimal]'122791' # Present as a separate gross-dilution sensitivity.
$basicEconomicEquivalentShares = $classA + $classBAndCommonUnits
$dilutedEconomicEquivalentShares = $basicEconomicEquivalentShares + $unvestedRSUsAtSeptember30
$grossFullyDilutedIncludingOptions = $dilutedEconomicEquivalentShares + $optionsAtSixtyDollarStrike

Write-Output "Decimal check: $known"
Write-Output 'TTM bridge (USD thousands)'
foreach ($line in $ttm.Keys) {
    Write-Output ("{0}: {1}" -f $line, $ttm[$line])
}
Write-Output ("WorkingCapitalInvestmentTTM: {0}" -f $workingCapitalInvestmentTTM)
Write-Output ("WorkingCapitalInvestmentFY2025: {0}" -f $workingCapitalInvestmentFY2025)
Write-Output ("WorkingCapitalInvestmentFY2024: {0}" -f $workingCapitalInvestmentFY2024)
Write-Output ("CashFromOperationsTTM: {0}" -f $cashFromOperationsTTM)
Write-Output ("FreeCashFlowTTMBeforeOtherReinvestment: {0}" -f $freeCashFlowTTM)
Write-Output ("WarrantFairValueLossTTM: {0}" -f $warrantFairValueLossTTM)
Write-Output ("OperatingIncomeBeforeReportedSBCTTM: {0}" -f $operatingLossBeforeReportedSBCTTM)
Write-Output ("NetIncomeBeforeWarrantRemeasurementTTM: {0}" -f $netLossBeforeWarrantRemeasurementTTM)
Write-Output ("BasicEconomicEquivalentShares: {0}" -f $basicEconomicEquivalentShares)
Write-Output ("DilutedEconomicEquivalentShares: {0}" -f $dilutedEconomicEquivalentShares)
Write-Output ("GrossFullyDilutedIncludingSixtyDollarStrikeOptions: {0}" -f $grossFullyDilutedIncludingOptions)
