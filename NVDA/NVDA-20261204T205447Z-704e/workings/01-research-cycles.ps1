$ErrorActionPreference = 'Stop'
# NVIDIA FY20 and FY23 Forms 10-K, Item 8, USD millions.
# Chronological fiscal labels; operating assets/current liabilities are cash-flow effects.
$year = 2018, 2019, 2020, 2021, 2022, 2023
$revenue = 9714, 11716, 10918, 16675, 26914, 26974
$operatingIncome = 3210, 3804, 2846, 4532, 10041, 4224
$netIncome = 3047, 4141, 2796, 4332, 9752, 4368
$da = 199, 262, 381, 1098, 1174, 1544
$capex = 593, 600, 489, 1128, 976, 1833
$sbc = 391, 557, 844, 1397, 2004, 2709
$receivables = -440, -149, -233, -550, -2215, 822
$inventory = 0, -776, 597, -524, -774, -2554
$prepaid = 21, -55, 77, -394, -1715, -1517
$payables = 90, -135, 194, 312, 568, -551
$accrued = 33, 256, 54, 290, 581, 1341
$acquisitions = 'Bundled', 'Bundled', 'Bundled', 8524, 263, 49
$recoveryRevenue2024 = [decimal]60922
$recoveryOperatingIncome2024 = [decimal]32972
$industry2018 = [decimal]468.8
$industry2019 = [decimal]412.1
$industry2022 = [decimal]574.1
$industry2023 = [decimal]526.8
'FY | Revenue | Operating income | Net income | D&A | Cash capex | WC investment | SBC | Net acquisitions | EBIT margin %'
$margins = for ($i=0; $i -lt $year.Count; $i++) {
    [decimal]100 * $operatingIncome[$i] / $revenue[$i]
}
for ($i=0; $i -lt $year.Count; $i++) {
    $workingCapital = -([decimal]$receivables[$i] + $inventory[$i] + $prepaid[$i] + $payables[$i] + $accrued[$i])
    "$( $year[$i]) | $($revenue[$i]) | $($operatingIncome[$i]) | $($netIncome[$i]) | $($da[$i]) | $($capex[$i]) | $workingCapital | $($sbc[$i]) | $($acquisitions[$i]) | $([decimal]::Round($margins[$i],2))"
}
$margin2024 = [decimal]100 * $recoveryOperatingIncome2024 / $recoveryRevenue2024
"Mean peak-to-recovery annual margin FY19-FY21: $([decimal]::Round(($margins[1]+$margins[2]+$margins[3])/[decimal]3,2))%"
"Mean peak-to-recovery annual margin FY22-FY24: $([decimal]::Round(($margins[4]+$margins[5]+$margin2024)/[decimal]3,2))%"
"Industry annual changes: $([decimal]::Round([decimal]100*($industry2019/$industry2018-1),2))%, $([decimal]::Round([decimal]100*($industry2023/$industry2022-1),2))%"
