$annual = [ordered]@{
    Revenue = @('3','0','0')
    CostOfRevenue = @('17','0','0')
    OperatingIncome = @('-901','-786','-835')
    NetIncome = @('-816','-748','-796')
    DepreciationAndAmortization = @('30','21','21')
    Capex = @('31','34','15')
    OtherOperatingAssetsCashFlow = @('-9','-22','1')
    OtherOperatingLiabilitiesCashFlow = @('67','-3','22')
    StockCompensation = @('188','144','160')
    ResearchAndDevelopment = @('745','676','716')
    SellingGeneralAdministrative = @('142','110','119')
    DerivativesGainLoss = @('29','-24','-20')
    OtherIncome = @('56','62','59')
    OperatingCashFlow = @('-581','-611','-598')
}
# Reported 9M 2026 and 9M 2025, USD millions. Annual data are FY25, FY24, FY23.
$interim = @{
    Revenue = @('6','2')
    CostOfRevenue = @('21','11')
    OperatingIncome = @('-767','-663')
    NetIncome = @('-727','-610')
    DepreciationAndAmortization = @('18','17')
    Capex = @('92','23')
    OtherOperatingAssetsCashFlow = @('-2','-6')
    OtherOperatingLiabilitiesCashFlow = @('2','46')
    StockCompensation = @('160','140')
    ResearchAndDevelopment = @('609','551')
    SellingGeneralAdministrative = @('143','103')
    DerivativesGainLoss = @('-4','12')
    OtherIncome = @('44','41')
    OperatingCashFlow = @('-554','-435')
}
# 2022 filing rounded to USD millions, 2019 filing values converted from USD thousands.
$olderOperatingAssetChanges = @('-19525','-10','-84','37')
$olderOperatingAssetScales = @('1000','1','1','1')

$known = [decimal]'0.1' + [decimal]'0.2'
if ($known -ne [decimal]'0.3') { throw 'Decimal check failed.' }
$annual.WorkingCapitalInvestment = @(for ($i = 0; $i -lt 3; $i++) {
    -([decimal]$annual.OtherOperatingAssetsCashFlow[$i] + [decimal]$annual.OtherOperatingLiabilitiesCashFlow[$i])
})
$interim.WorkingCapitalInvestment = @(for ($i = 0; $i -lt 2; $i++) {
    -([decimal]$interim.OtherOperatingAssetsCashFlow[$i] + [decimal]$interim.OtherOperatingLiabilitiesCashFlow[$i])
})
$annual.GetEnumerator() | ForEach-Object {
    $name = $_.Key
    $values = $_.Value
    [pscustomobject]@{
        Line = $name
        TTM = [decimal]$values[0] + [decimal]$interim[$name][0] - [decimal]$interim[$name][1]
        FY2025 = $values[0]
        FY2024 = $values[1]
        FY2023 = $values[2]
    }
} | Format-Table -AutoSize
for ($i = 0; $i -lt $olderOperatingAssetChanges.Count; $i++) {
    $year = 2019 + $i
    $investment = -[decimal]$olderOperatingAssetChanges[$i] / [decimal]$olderOperatingAssetScales[$i]
    "FY$year working-capital investment proxy, USD millions: $investment"
}
