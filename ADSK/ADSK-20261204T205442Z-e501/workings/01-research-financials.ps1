$ErrorActionPreference = 'Stop'
# USD millions. Order: FY26, FY25, FY24, 9M FY27, 9M FY26.
# Autodesk FY26 10-K, Item 8 and Note 17, and Q3 FY27 10-Q, Part I Item 1 and Notes 17–18.
$Inputs = [ordered]@{
    'Revenue' = 7206, 6131, 5497, 6140, 5249
    'Operating income' = 1578, 1354, 1128, 1691, 1147
    'Net income' = 1124, 1112, 906, 1546, 808
    'D&A and accretion' = 195, 180, 139, 190, 145
    'Capex' = 43, 40, 31, 44, 26
    'SBC' = 788, 683, 703, 525, 607
    'Accounts receivable cash change' = -431, -132, 86, 520, 202
    'Prepaids and other assets cash change' = -1051, -488, -256, -454, -819
    'Payables and other liabilities cash change' = 455, 238, 27, -342, 95
    'Deferred revenue cash change' = 555, -134, -316, -517, -286
    'Accrued income taxes cash change' = -29, 58, 8, 48, 50
    'Contract-cost amortization' = 536, 212, 140, 520, 364
    'Hosted-system implementation amortization' = 43, 53, 42, 43, 31
    'Cash acquisition spend net' = 0, 825, 70, 3584, 0
    'Bought intangible cash spend' = 33, 62, 30, 96, 27
    'Strategic investment cash spend' = 216, 22, 27, 14, 9
    'Expensed R&D' = 1643, 1485, 1373, 1384, 1223
    'Reported restructuring expense' = 216, 15, 0, 30, 116
    'Interest expense' = 80, 71, 71, 90, 59
    'Cash from operations' = 2452, 1607, 1313, 1986, 1463
    'Cash repurchases' = 1402, 852, 795, 1251, 1071
}
$Cash = [decimal]1677
$CurrentSecurities = [decimal]36
$LongTermSecurities = [decimal]188
$SeniorPrincipal = [decimal]3500
$CommercialPaper = [decimal]1000
$Revolver = [decimal]2000
$BasicShares = [decimal]208
$QuarterDilution = [decimal]1
$WorkingCapitalLines = @(
    'Accounts receivable cash change'
    'Prepaids and other assets cash change'
    'Payables and other liabilities cash change'
    'Deferred revenue cash change'
)
$WorkingCapital = foreach ($column in 0..4) {
    [decimal]$Investment = 0
    foreach ($line in $WorkingCapitalLines) {
        $Investment -= [decimal]$Inputs[$line][$column]
    }
    $Investment
}
$Inputs['Operating working-capital investment'] = $WorkingCapital
$Inputs['Working-capital investment less contract-cost amortization'] = foreach ($column in 0..4) {
    [decimal]$WorkingCapital[$column] - [decimal]$Inputs['Contract-cost amortization'][$column]
}
$Inputs['EBIT before reported restructuring'] = foreach ($column in 0..4) {
    [decimal]$Inputs['Operating income'][$column] + [decimal]$Inputs['Reported restructuring expense'][$column]
}
$Output = [ordered]@{}
$Table = foreach ($line in $Inputs.Keys) {
    $fy26, $fy25, $fy24, $nm27, $nm26 = $Inputs[$line]
    $ttm = [decimal]$fy26 + [decimal]$nm27 - [decimal]$nm26
    $Output[$line] = $ttm
    "| $line | $ttm | $fy26 | $fy25 | $fy24 | $nm27 | $nm26 |"
}
if ($Output['Revenue'] -ne 8097 -or $Output['Operating income'] -ne 2122) {
    throw 'TTM reconciliation failed.'
}
'| Line | TTM Oct 2026 | FY26 | FY25 | FY24 | 9M FY27 input | 9M FY26 input |'
'|---|---:|---:|---:|---:|---:|---:|'
$Table
"Historical TTM EBIT / interest: $([decimal]::Round($Output['Operating income'] / $Output['Interest expense'], 2))"
"Principal debt less cash and marketable securities: $($SeniorPrincipal + $CommercialPaper - $Cash - $CurrentSecurities - $LongTermSecurities)"
"Revolver availability after CP: $($Revolver - $CommercialPaper)"
"Point-in-time diluted shares proxy (million): $($BasicShares + $QuarterDilution)"


