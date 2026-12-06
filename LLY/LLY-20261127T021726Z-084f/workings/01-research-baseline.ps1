# Eli Lilly research-stage baseline calculations
# All monetary inputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known calculation check required by the run policy.
[decimal]$knownLeft = 2
[decimal]$knownRight = 3
if (($knownLeft + $knownRight) -ne [decimal]5) {
    throw 'Decimal arithmetic check failed.'
}

# Fiscal-year and nine-month inputs from Lilly's FY2025 10-K and Q3 2026 10-Q.
$fy = @{
    '2025' = @{
        Revenue = [decimal]65179; CostOfSales = [decimal]11052; RAndD = [decimal]13337
        MSA = [decimal]11094; AcquiredIPRDExpense = [decimal]2910; SpecialCharges = [decimal]484
        NetIncome = [decimal]20640; DAndA = [decimal]1997; SBC = [decimal]626
        Capex = [decimal]7841; OperatingAssetLiabilityChange = [decimal]-8093
        IPRDPurchases = [decimal]3008; AcquisitionCash = [decimal]661
    }
    '2024' = @{
        Revenue = [decimal]45043; CostOfSales = [decimal]8418; RAndD = [decimal]10991
        MSA = [decimal]8594; AcquiredIPRDExpense = [decimal]3280; SpecialCharges = [decimal]861
        NetIncome = [decimal]10590; DAndA = [decimal]1767; SBC = [decimal]646
        Capex = [decimal]5058; OperatingAssetLiabilityChange = [decimal]-5384
        IPRDPurchases = [decimal]3346; AcquisitionCash = [decimal]948
    }
    '2023' = @{
        Revenue = [decimal]34124; CostOfSales = [decimal]7082; RAndD = [decimal]9313
        MSA = [decimal]7404; AcquiredIPRDExpense = [decimal]3800; SpecialCharges = [decimal]68
        NetIncome = [decimal]5240; DAndA = [decimal]1527; SBC = [decimal]629
        Capex = [decimal]3448; OperatingAssetLiabilityChange = [decimal]-3055
        IPRDPurchases = [decimal]3944; AcquisitionCash = [decimal]1044
    }
}

$nineMonth2026 = @{
    Revenue = [decimal]67170; CostOfSales = [decimal]10778; RAndD = [decimal]11576
    MSA = [decimal]9489; AcquiredIPRDExpense = [decimal]7541; SpecialCharges = [decimal]1285
    NetIncome = [decimal]20942; DAndA = [decimal]1588; SBC = [decimal]562
    Capex = [decimal]8437; OperatingAssetLiabilityChange = [decimal]-1899
    IPRDPurchases = [decimal]7548; AcquisitionCash = [decimal]10692
}

$nineMonth2025 = @{
    Revenue = [decimal]45887; CostOfSales = [decimal]7680; RAndD = [decimal]9536
    MSA = [decimal]7963; AcquiredIPRDExpense = [decimal]2381; SpecialCharges = [decimal]400
    NetIncome = [decimal]14002; DAndA = [decimal]1411; SBC = [decimal]490
    Capex = [decimal]5294; OperatingAssetLiabilityChange = [decimal]-4419
    IPRDPurchases = [decimal]2584; AcquisitionCash = [decimal]549
}

# Latest diluted share proxy: Q3 2026 weighted-average diluted shares, millions.
[decimal]$dilutedShares = 893.439

# September 30, 2026 debt inputs.
[decimal]$debtCarryingAmount = 49503
[decimal]$cash = 4885
[decimal]$shortTermInvestments = 74
$grossPrincipalByMaturity = [ordered]@{
    '2027' = [decimal]2516
    '2028' = [decimal]4006
    '2029' = [decimal]4327
    '2030' = [decimal]2132
    '2031-2040' = [decimal]15832
    '2041-2050' = [decimal]4543
    '2051-2060' = [decimal]10030
    '2061-2070' = [decimal]6824
}

# Therapeutic-area revenue inputs from the FY2025 10-K disaggregation note.
# Each pair is U.S. plus outside-U.S. revenue; table totals may differ from
# consolidated revenue by $1 million because Lilly reports rounded values.
$therapeuticArea = [ordered]@{
    'Cardiometabolic health' = @{
        '2025' = @([decimal]33864,[decimal]14357)
        '2024' = @([decimal]21850,[decimal]7671)
        '2023' = @([decimal]14781,[decimal]4887)
    }
    'Oncology' = @{
        '2025' = @([decimal]5352,[decimal]4024)
        '2024' = @([decimal]5036,[decimal]3717)
        '2023' = @([decimal]3797,[decimal]2861)
    }
    'Immunology' = @{
        '2025' = @([decimal]2964,[decimal]2283)
        '2024' = @([decimal]2458,[decimal]1935)
        '2023' = @([decimal]2058,[decimal]1740)
    }
    'Neuroscience' = @{
        '2025' = @([decimal]997,[decimal]394)
        '2024' = @([decimal]780,[decimal]694)
        '2023' = @([decimal]696,[decimal]2183)
    }
    'Other' = @{
        '2025' = @([decimal]304,[decimal]639)
        '2024' = @([decimal]251,[decimal]652)
        '2023' = @([decimal]459,[decimal]663)
    }
}

function Get-OperatingIncome([hashtable]$period) {
    return $period.Revenue - $period.CostOfSales - $period.RAndD - $period.MSA - $period.AcquiredIPRDExpense - $period.SpecialCharges
}

function Get-OtherReinvestment([hashtable]$period) {
    return $period.IPRDPurchases + $period.AcquisitionCash
}

function Get-TtmValue([string]$field) {
    return $fy['2025'][$field] + $nineMonth2026[$field] - $nineMonth2025[$field]
}

$ttm = @{}
foreach ($field in @('Revenue','CostOfSales','RAndD','MSA','AcquiredIPRDExpense','SpecialCharges','NetIncome','DAndA','SBC','Capex','OperatingAssetLiabilityChange','IPRDPurchases','AcquisitionCash')) {
    $ttm[$field] = Get-TtmValue $field
}

$ttmOperatingIncome = Get-OperatingIncome $ttm
$ttmWorkingCapitalInvestment = -$ttm.OperatingAssetLiabilityChange
$ttmOtherReinvestment = Get-OtherReinvestment $ttm
[decimal]$grossPrincipal = 0
foreach ($amount in $grossPrincipalByMaturity.Values) { $grossPrincipal += $amount }

Write-Output 'Decimal check: 2 + 3 = 5 (passed)'
Write-Output ''
Write-Output 'Baseline (USD millions except per-share data)'
Write-Output ('{0,-34}{1,14}{2,14}{3,14}{4,14}' -f 'Line','TTM','FY2025','FY2024','FY2023')
foreach ($line in @('Revenue','Operating income','Net income','D&A','Capex','Working-capital investment','SBC','Other reinvestment')) {
    switch ($line) {
        'Revenue' { $values = @($ttm.Revenue,$fy['2025'].Revenue,$fy['2024'].Revenue,$fy['2023'].Revenue) }
        'Operating income' { $values = @($ttmOperatingIncome,(Get-OperatingIncome $fy['2025']),(Get-OperatingIncome $fy['2024']),(Get-OperatingIncome $fy['2023'])) }
        'Net income' { $values = @($ttm.NetIncome,$fy['2025'].NetIncome,$fy['2024'].NetIncome,$fy['2023'].NetIncome) }
        'D&A' { $values = @($ttm.DAndA,$fy['2025'].DAndA,$fy['2024'].DAndA,$fy['2023'].DAndA) }
        'Capex' { $values = @($ttm.Capex,$fy['2025'].Capex,$fy['2024'].Capex,$fy['2023'].Capex) }
        'Working-capital investment' { $values = @($ttmWorkingCapitalInvestment,-$fy['2025'].OperatingAssetLiabilityChange,-$fy['2024'].OperatingAssetLiabilityChange,-$fy['2023'].OperatingAssetLiabilityChange) }
        'SBC' { $values = @($ttm.SBC,$fy['2025'].SBC,$fy['2024'].SBC,$fy['2023'].SBC) }
        'Other reinvestment' { $values = @($ttmOtherReinvestment,(Get-OtherReinvestment $fy['2025']),(Get-OtherReinvestment $fy['2024']),(Get-OtherReinvestment $fy['2023'])) }
    }
    Write-Output ('{0,-34}{1,14:N0}{2,14:N0}{3,14:N0}{4,14:N0}' -f $line,$values[0],$values[1],$values[2],$values[3])
}

Write-Output ''
Write-Output ('TTM acquired IPR&D expense:        {0:N0}' -f $ttm.AcquiredIPRDExpense)
Write-Output ('TTM special charges:               {0:N0}' -f $ttm.SpecialCharges)
Write-Output ('TTM diluted EPS proxy:             {0:N2}' -f ($ttm.NetIncome / $dilutedShares))
Write-Output ('TTM operating margin:              {0:P1}' -f ($ttmOperatingIncome / $ttm.Revenue))
Write-Output ('TTM Mounjaro + Zepbound revenue:   {0:N0}' -f ([decimal]22965 + [decimal]13542 + [decimal]29328 + [decimal]14440 - [decimal]15556 - [decimal]9281))
Write-Output ('TTM Mounjaro + Zepbound share:     {0:P1}' -f (([decimal]22965 + [decimal]13542 + [decimal]29328 + [decimal]14440 - [decimal]15556 - [decimal]9281) / $ttm.Revenue))
Write-Output ''
Write-Output ('Debt carrying amount at 2026-09-30: {0:N0}' -f $debtCarryingAmount)
Write-Output ('Cash + short-term investments:      {0:N0}' -f ($cash + $shortTermInvestments))
Write-Output ('Net debt before other investments:  {0:N0}' -f ($debtCarryingAmount - $cash - $shortTermInvestments))
Write-Output ('Gross scheduled principal:          {0:N0}' -f $grossPrincipal)
Write-Output ('Unamortized discounts/adjustments:   {0:N0}' -f ($grossPrincipal - $debtCarryingAmount))
foreach ($entry in $grossPrincipalByMaturity.GetEnumerator()) {
    Write-Output ('  {0,-10}{1,10:N0}' -f $entry.Key,$entry.Value)
}

Write-Output ''
Write-Output 'Therapeutic-area revenue (U.S. + outside U.S.; USD millions)'
Write-Output ('{0,-28}{1,12}{2,12}{3,12}{4,14}' -f 'Area','FY2025','FY2024','FY2023','FY2025 share')
foreach ($area in $therapeuticArea.GetEnumerator()) {
    [decimal]$area2025 = $area.Value['2025'][0] + $area.Value['2025'][1]
    [decimal]$area2024 = $area.Value['2024'][0] + $area.Value['2024'][1]
    [decimal]$area2023 = $area.Value['2023'][0] + $area.Value['2023'][1]
    Write-Output ('{0,-28}{1,12:N0}{2,12:N0}{3,12:N0}{4,14:P1}' -f $area.Key,$area2025,$area2024,$area2023,($area2025 / $fy['2025'].Revenue))
}
