$ErrorActionPreference = 'Stop'

# USD thousands. Source inputs are from the FY 2025 Form 10-K, Q3 2026 Form 10-Q
# and September 2024 Form S-1. Cash flow changes retain their filed signs.
$financialInputs = @'
Line,FY2025,FY2024,FY2023,9M2026,9M2025,FY2022,FY2021
Revenue,6062513,5237161,4563284,4783999,4462493,4150478,3479886
OperatingIncome,551069,403219,337358,472645,401835,262632,157664
NetIncome,277417,10974,-35061,270007,198776,-21000,-30990
InterestExpense,174217,282507,309645,119933,132192,242987,205262
IncomeTaxExpense,99435,70783,40180,82705,70867,42996,-13772
DepreciationAndAmortization,193664,187080,197104,147193,145329,195223,196357
StockCompensation,13237,17376,0,15743,10017,0,0
AccountsReceivableChange,-73722,-58268,18714,-257237,-122580,-101957,66748
ContractAssetsChange,-156503,-92368,-130101,-263884,-210300,-79733,-175609
InventoriesChange,19327,-138008,-91245,75159,-109713,-53052,-113563
PrepaidsChange,-15816,5231,26262,4756,-21150,-26825,29077
PayablesAndAccrualsChange,41385,104375,-25743,140367,92353,95060,97626
ContractLiabilitiesChange,11296,43169,137353,-35836,28633,4439,82547
RelatedPartyChange,-907,1483,-276,-438,-475,0,0
IncomeTaxWorkingCapitalChange,12440,-9671,-34274,-10974,-24699,18105,17242
OperatingCashFlow,316705,76330,67893,81671,-6304,27261,130747
CashCapex,82408,102935,55129,67343,66733,41240,36568
CashIntangiblePurchases,30403,20250,30180,180595,30000,2975,29152
CashAcquisitions,-1285,114073,31054,33142,-1285,19906,232545
PPEDisposalProceeds,5124,1812,3508,1799,4341,3369,3621
CostOfRevenue,5165060,4483019,3927965,4013943,3785429,3604782,3063411
'@ | ConvertFrom-Csv

$unitEconomics = @{
    FY2025Material = [decimal]3691654
    FY2025Labor = [decimal]1128124
    FY2025OtherCostOfRevenue = [decimal]345282
    FY2025CustomersApprox = [decimal]5000
    FY2025EngineSegmentRevenue = [decimal]5353953
    FY2025ComponentSegmentRevenue = [decimal]708560
    FY2025EngineSegmentAdjustedEbitda = [decimal]706883
    FY2025ComponentSegmentAdjustedEbitda = [decimal]202704
    FY2025Corporate = [decimal]101414
    FY2025Transformation = [decimal]26028
    NineMonths2026Transformation = [decimal]10320
    NineMonths2025Transformation = [decimal]21433
    FY2025Integration = [decimal]5601
    FY2025OtherAdjustments = [decimal]18574
    FY2025AeroTurbineIncrementalRevenue = [decimal]64500
    NineMonths2026AdjustedEbitda = [decimal]657977
    NineMonths2025AdjustedEbitda = [decimal]598424
}

if (([decimal]100 + [decimal]75 - [decimal]50) -ne [decimal]125) {
    throw 'Trailing period arithmetic check failed.'
}

$periods = 'LTM', 'FY2025', 'FY2024', 'FY2023', '9M2026', '9M2025', 'FY2022', 'FY2021'
$data = [ordered]@{}
foreach ($row in $financialInputs) {
    $amounts = [ordered]@{
        LTM = [decimal]$row.FY2025 + [decimal]$row.'9M2026' - [decimal]$row.'9M2025'
    }
    foreach ($period in $periods[1..7]) {
        $amounts[$period] = [decimal]$row.$period
    }
    $data[$row.Line] = $amounts
}

$workingCapitalLines = @(
    'AccountsReceivableChange', 'ContractAssetsChange', 'InventoriesChange',
    'PrepaidsChange', 'PayablesAndAccrualsChange', 'ContractLiabilitiesChange',
    'RelatedPartyChange'
)
$data['OperatingWorkingCapitalInvestment'] = [ordered]@{}
$data['CfoLessCapexAndIntangibles'] = [ordered]@{}
$data['CfoLessCapexAndIntangiblesAndAcquisitions'] = [ordered]@{}
$data['OperatingMarginPercent'] = [ordered]@{}
$data['GrossMarginPercent'] = [ordered]@{}
$data['EffectiveTaxRatePercent'] = [ordered]@{}
foreach ($period in $periods) {
    $workingCapitalCashFlow = [decimal]0
    foreach ($line in $workingCapitalLines) {
        $workingCapitalCashFlow += $data[$line][$period]
    }
    $data['OperatingWorkingCapitalInvestment'][$period] = -$workingCapitalCashFlow
    $afterCapexAndIntangibles = $data.OperatingCashFlow[$period] - $data.CashCapex[$period] - $data.CashIntangiblePurchases[$period]
    $data['CfoLessCapexAndIntangibles'][$period] = $afterCapexAndIntangibles
    $data['CfoLessCapexAndIntangiblesAndAcquisitions'][$period] = $afterCapexAndIntangibles - $data.CashAcquisitions[$period]
    $revenue = $data.Revenue[$period]
    $data['OperatingMarginPercent'][$period] = $data.OperatingIncome[$period] / $revenue * [decimal]100
    $data['GrossMarginPercent'][$period] = ($revenue - $data.CostOfRevenue[$period]) / $revenue * [decimal]100
    $data['EffectiveTaxRatePercent'][$period] = $data.IncomeTaxExpense[$period] / ($data.IncomeTaxExpense[$period] + $data.NetIncome[$period]) * [decimal]100
}

$outputRows = foreach ($line in $data.Keys) {
    $row = [ordered]@{ Line = $line }
    foreach ($period in $periods) {
        $row[$period] = [decimal]::Round($data[$line][$period], 3)
    }
    [pscustomobject]$row
}
$outputRows | Format-Table -AutoSize | Out-String -Width 220

$annualRevenue = $data.Revenue.FY2025
$segmentEbitda = $unitEconomics.FY2025EngineSegmentAdjustedEbitda + $unitEconomics.FY2025ComponentSegmentAdjustedEbitda
$consolidatedAdjustedEbitda = $segmentEbitda - $unitEconomics.FY2025Corporate
$nonCorporateAdjustments = $data.DepreciationAndAmortization.FY2025 + $data.StockCompensation.FY2025 +
    $unitEconomics.FY2025Transformation + $unitEconomics.FY2025Integration + $unitEconomics.FY2025OtherAdjustments
if (($consolidatedAdjustedEbitda - $nonCorporateAdjustments) -ne $data.OperatingIncome.FY2025) {
    throw 'FY2025 segment-to-operating-income bridge did not reconcile.'
}

[pscustomobject][ordered]@{
    MaterialPerThousandRevenue = $unitEconomics.FY2025Material / $annualRevenue * [decimal]1000
    LaborPerThousandRevenue = $unitEconomics.FY2025Labor / $annualRevenue * [decimal]1000
    OtherCostOfRevenuePerThousandRevenue = $unitEconomics.FY2025OtherCostOfRevenue / $annualRevenue * [decimal]1000
    RevenuePerCustomerUsd = $annualRevenue * [decimal]1000 / $unitEconomics.FY2025CustomersApprox
    EngineRevenueSharePercent = $unitEconomics.FY2025EngineSegmentRevenue / $annualRevenue * [decimal]100
    ConsolidatedAdjustedEbitdaThousands = $consolidatedAdjustedEbitda
    LtmAdjustedEbitdaThousands = $consolidatedAdjustedEbitda + $unitEconomics.NineMonths2026AdjustedEbitda -
        $unitEconomics.NineMonths2025AdjustedEbitda
    LtmTransformationCostThousands = $unitEconomics.FY2025Transformation + $unitEconomics.NineMonths2026Transformation -
        $unitEconomics.NineMonths2025Transformation
    ConsolidatedEbitdaRetainingSbcThousands = $data.OperatingIncome.FY2025 + $data.DepreciationAndAmortization.FY2025
    LtmEbitdaRetainingSbcThousands = $data.OperatingIncome.LTM + $data.DepreciationAndAmortization.LTM
    FourthQuarter2025OperatingCashFlowThousands = $data.OperatingCashFlow.FY2025 - $data.OperatingCashFlow.'9M2025'
    RevenueGrowthExcludingAeroTurbineContributionPercent = (($annualRevenue - $unitEconomics.FY2025AeroTurbineIncrementalRevenue) / $data.Revenue.FY2024 - [decimal]1) * [decimal]100
} | Format-List | Out-String -Width 160
