# IonQ research-stage calculations. USD millions except per-share/share-count data.
# All filed inputs are at the top so later stages can revise and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Consolidated statements of operations
$fy2025 = @{
    Revenue = [decimal]130.016; OperatingIncome = [decimal]-633.715; NetIncome = [decimal]-512.121
    CostRevenue = [decimal]77.488; DA = [decimal]82.004; Capex = [decimal]16.417; SBCExpense = [decimal]312.032
}
$fy2024 = @{
    Revenue = [decimal]43.073; OperatingIncome = [decimal]-232.455; NetIncome = [decimal]-331.647
    CostRevenue = [decimal]20.597; DA = [decimal]18.654; Capex = [decimal]17.992; SBCExpense = [decimal]106.878
}
$fy2023 = @{
    Revenue = [decimal]22.042; OperatingIncome = [decimal]-157.754; NetIncome = [decimal]-157.771
    CostRevenue = [decimal]8.108; DA = [decimal]10.375; Capex = [decimal]13.703; SBCExpense = [decimal]69.743
}
$nineMonth2026 = @{
    Revenue = [decimal]318.549; OperatingIncome = [decimal]-1041.825; NetIncome = [decimal]-500.876
    CostRevenue = [decimal]245.168; DA = [decimal]216.858; Capex = [decimal]34.924; SBCExpense = [decimal]417.268
}
$nineMonth2025 = @{
    Revenue = [decimal]68.126; OperatingIncome = [decimal]-405.084; NetIncome = [decimal]-1265.394
    CostRevenue = [decimal]33.895; DA = [decimal]41.359; Capex = [decimal]7.628; SBCExpense = [decimal]205.366
}

# Cash-flow working-capital changes. Positive values are cash sources; negative values are cash uses.
$wc2025 = [decimal[]]@(-37.667, -72.171, -7.636, 7.382, 9.285, -8.474)
$wc2024 = [decimal[]]@(1.609, -15.200, -0.601, -0.411, -1.752, 3.161)
$wc2023 = [decimal[]]@(-8.175, -14.413, 2.188, 3.319, 2.604, 1.865)
$wcNineMonth2026 = [decimal[]]@(-18.469, -32.018, -141.537, 6.114, -47.398, 15.098, -7.801)
$wcNineMonth2025 = [decimal[]]@(-15.849, 0.000, -42.572, -17.413, 27.777, 0.268, -4.969)

# Other reinvestment disclosures. Cash acquisitions are stated as positive cash uses below.
$cashAcquisitions = @{
    FY2025 = [decimal]-0.523; FY2024 = [decimal]15.454; FY2023 = [decimal]0.000
    NineMonth2026 = [decimal]926.230; NineMonth2025 = [decimal]13.100
}
$acquisitionEquity = @{
    FY2025 = [decimal]2588.053; FY2024 = [decimal]0.000; FY2023 = [decimal]0.000
    NineMonth2026 = [decimal]1158.999; NineMonth2025 = [decimal]2405.998
}
$boughtIntangiblesEquity = @{
    FY2025 = [decimal]48.084; FY2024 = [decimal]0.000; FY2023 = [decimal]0.000
    NineMonth2026 = [decimal]14.760; NineMonth2025 = [decimal]0.000
}
$rdArrangementEquity = @{
    FY2025 = [decimal]68.691; FY2024 = [decimal]0.000; FY2023 = [decimal]0.000
    NineMonth2026 = [decimal]73.046; NineMonth2025 = [decimal]0.000
}
$capitalizedInternalSoftware = @{
    FY2025 = [decimal]7.000; FY2024 = [decimal]6.800; FY2023 = [decimal]8.000
}

# Stock-based compensation by function, used to recast FY2025 to the Q3 2026 segment measure.
$fy2025CostRevenue = [decimal]77.488
$fy2025ResearchDevelopment = [decimal]305.705
$fy2025SalesMarketing = [decimal]53.447
$fy2025GeneralAdministrative = [decimal]245.087
$fy2025SbcCostRevenue = [decimal]21.806
$fy2025SbcResearchDevelopment = [decimal]169.828
$fy2025SbcSalesMarketing = [decimal]23.899
$fy2025SbcGeneralAdministrative = [decimal]96.499

# Latest shares and disclosed potential shares, in millions of IONQ common-equivalent shares.
$commonOutstandingNov10 = [decimal]462.881896
$prefundedWarrants = [decimal]29.500000
$optionsSep30 = [decimal]2.783889
$rsusSep30 = [decimal]18.515487
$expectedPsusSep30 = [decimal]8.358879
$customerWarrantSep30 = [decimal]0.543152
$elisityConvertedAwards = [decimal]1.197477
$elisityMaximumEarnout = [decimal]4.265934
$skyloomMaximumContingentShares = [decimal]1.052286
$elisityRetentionPoolDollars = [decimal]100.000
$elisityParentStockPrice = [decimal]35.1609
$otherSharesIssuedSep30ToNov10 = [decimal]1.201343
$seriesAHighStrikeWarrants = [decimal]36.042530
$seriesBHighStrikeWarrants = [decimal]43.010800
$seriesCHighStrikeWarrants = [decimal]100.000000

# Items that make GAAP net income a poor proxy for operating economics.
$fy2025WarrantGain = [decimal]66.710
$nineMonth2026WarrantGain = [decimal]304.669
$nineMonth2025WarrantGain = [decimal]-882.930
$fy2025IncomeTaxBenefit = [decimal]44.572
$nineMonth2026IncomeTaxBenefit = [decimal]154.151
$nineMonth2025IncomeTaxBenefit = [decimal]19.695

function Get-Sum([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Get-Ttm([decimal]$FullYear, [decimal]$CurrentNineMonth, [decimal]$PriorNineMonth) {
    return $FullYear + $CurrentNineMonth - $PriorNineMonth
}

function Assert-DecimalEqual([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual $Actual, expected $Expected" }
}

# Small known calculation check, required before relying on the calculation set.
Assert-DecimalEqual -Actual ([decimal]2 + [decimal]2) -Expected ([decimal]4) -Label 'Known decimal addition test'

$ttm = @{}
foreach ($line in @('Revenue', 'CostRevenue', 'OperatingIncome', 'NetIncome', 'DA', 'Capex', 'SBCExpense')) {
    $ttm[$line] = Get-Ttm $fy2025[$line] $nineMonth2026[$line] $nineMonth2025[$line]
}

$wcInvestment2025 = -(Get-Sum $wc2025)
$wcInvestment2024 = -(Get-Sum $wc2024)
$wcInvestment2023 = -(Get-Sum $wc2023)
$wcInvestmentNineMonth2026 = -(Get-Sum $wcNineMonth2026)
$wcInvestmentNineMonth2025 = -(Get-Sum $wcNineMonth2025)
$wcInvestmentTtm = Get-Ttm $wcInvestment2025 $wcInvestmentNineMonth2026 $wcInvestmentNineMonth2025

$cashAcquisitionsTtm = Get-Ttm $cashAcquisitions.FY2025 $cashAcquisitions.NineMonth2026 $cashAcquisitions.NineMonth2025
$acquisitionEquityTtm = Get-Ttm $acquisitionEquity.FY2025 $acquisitionEquity.NineMonth2026 $acquisitionEquity.NineMonth2025
$boughtIntangiblesEquityTtm = Get-Ttm $boughtIntangiblesEquity.FY2025 $boughtIntangiblesEquity.NineMonth2026 $boughtIntangiblesEquity.NineMonth2025
$rdArrangementEquityTtm = Get-Ttm $rdArrangementEquity.FY2025 $rdArrangementEquity.NineMonth2026 $rdArrangementEquity.NineMonth2025

$fy2025IonQSegmentOperatingIncome = $fy2025.Revenue - ($fy2025CostRevenue - $fy2025SbcCostRevenue) -
    ($fy2025ResearchDevelopment - $fy2025SbcResearchDevelopment) - $fy2025.DA
$fy2025UnallocatedOperatingIncome = -(($fy2025SalesMarketing - $fy2025SbcSalesMarketing) +
    ($fy2025GeneralAdministrative - $fy2025SbcGeneralAdministrative) + $fy2025.SBCExpense)

$minimumCommonEquivalent = $commonOutstandingNov10 + $prefundedWarrants
$elisityContractualRetentionPoolShares = $elisityRetentionPoolDollars / $elisityParentStockPrice
$approxNonHighStrikePotential = $minimumCommonEquivalent + $optionsSep30 + $rsusSep30 + $expectedPsusSep30 +
    $customerWarrantSep30 + $elisityConvertedAwards + $elisityMaximumEarnout + $skyloomMaximumContingentShares -
    $otherSharesIssuedSep30ToNov10 + $elisityContractualRetentionPoolShares
$allDisclosedPotential = $approxNonHighStrikePotential + $seriesAHighStrikeWarrants +
    $seriesBHighStrikeWarrants + $seriesCHighStrikeWarrants
$ttmGrossProfit = $ttm.Revenue - $ttm.CostRevenue
$ttmGrossMargin = $ttmGrossProfit / $ttm.Revenue
$ttmWarrantGain = Get-Ttm $fy2025WarrantGain $nineMonth2026WarrantGain $nineMonth2025WarrantGain
$ttmIncomeTaxBenefit = Get-Ttm $fy2025IncomeTaxBenefit $nineMonth2026IncomeTaxBenefit $nineMonth2025IncomeTaxBenefit
$ttmNetBeforeWarrantAndTaxBenefits = $ttm.NetIncome - $ttmWarrantGain - $ttmIncomeTaxBenefit

Assert-DecimalEqual -Actual ($fy2025IonQSegmentOperatingIncome + $fy2025UnallocatedOperatingIncome) -Expected $fy2025.OperatingIncome -Label 'FY2025 segment recast reconciliation'

Write-Output 'Known decimal test: PASS (2 + 2 = 4)'
Write-Output ''
Write-Output 'Baseline (USD millions; working-capital investment and reinvestment cash uses shown positive)'
[pscustomobject]@{
    Period = 'TTM Sep. 30, 2026'; Revenue = $ttm.Revenue; OperatingIncome = $ttm.OperatingIncome
    NetIncome = $ttm.NetIncome; DA = $ttm.DA; Capex = $ttm.Capex; WorkingCapitalInvestment = $wcInvestmentTtm
    SBCExpense = $ttm.SBCExpense; CashAcquisitions = $cashAcquisitionsTtm; AcquisitionEquity = $acquisitionEquityTtm
    BoughtIntangiblesEquity = $boughtIntangiblesEquityTtm; RDArrangementEquity = $rdArrangementEquityTtm
    CapitalizedInternalSoftware = 'Not separately disclosed for 9M26'
}
[pscustomobject]@{
    Period = 'FY2025'; Revenue = $fy2025.Revenue; OperatingIncome = $fy2025.OperatingIncome
    NetIncome = $fy2025.NetIncome; DA = $fy2025.DA; Capex = $fy2025.Capex; WorkingCapitalInvestment = $wcInvestment2025
    SBCExpense = $fy2025.SBCExpense; CashAcquisitions = $cashAcquisitions.FY2025; AcquisitionEquity = $acquisitionEquity.FY2025
    BoughtIntangiblesEquity = $boughtIntangiblesEquity.FY2025; RDArrangementEquity = $rdArrangementEquity.FY2025
    CapitalizedInternalSoftware = $capitalizedInternalSoftware.FY2025
}
[pscustomobject]@{
    Period = 'FY2024'; Revenue = $fy2024.Revenue; OperatingIncome = $fy2024.OperatingIncome
    NetIncome = $fy2024.NetIncome; DA = $fy2024.DA; Capex = $fy2024.Capex; WorkingCapitalInvestment = $wcInvestment2024
    SBCExpense = $fy2024.SBCExpense; CashAcquisitions = $cashAcquisitions.FY2024; AcquisitionEquity = $acquisitionEquity.FY2024
    BoughtIntangiblesEquity = $boughtIntangiblesEquity.FY2024; RDArrangementEquity = $rdArrangementEquity.FY2024
    CapitalizedInternalSoftware = $capitalizedInternalSoftware.FY2024
}
[pscustomobject]@{
    Period = 'FY2023'; Revenue = $fy2023.Revenue; OperatingIncome = $fy2023.OperatingIncome
    NetIncome = $fy2023.NetIncome; DA = $fy2023.DA; Capex = $fy2023.Capex; WorkingCapitalInvestment = $wcInvestment2023
    SBCExpense = $fy2023.SBCExpense; CashAcquisitions = $cashAcquisitions.FY2023; AcquisitionEquity = $acquisitionEquity.FY2023
    BoughtIntangiblesEquity = $boughtIntangiblesEquity.FY2023; RDArrangementEquity = $rdArrangementEquity.FY2023
    CapitalizedInternalSoftware = $capitalizedInternalSoftware.FY2023
} | Format-Table -AutoSize

Write-Output ''
Write-Output 'FY2025 segment-measure recast (USD millions)'
[pscustomobject]@{ Line = 'IonQ Platform segment operating income'; Amount = $fy2025IonQSegmentOperatingIncome }
[pscustomobject]@{ Line = 'Unallocated operating income/(loss)'; Amount = $fy2025UnallocatedOperatingIncome }
[pscustomobject]@{ Line = 'Consolidated operating income/(loss)'; Amount = $fy2025IonQSegmentOperatingIncome + $fy2025UnallocatedOperatingIncome } | Format-Table -AutoSize

Write-Output ''
Write-Output 'Gross economics'
[pscustomobject]@{ Period = 'TTM Sep. 30, 2026'; GrossProfit = $ttmGrossProfit; GrossMargin = $ttmGrossMargin }
[pscustomobject]@{ Period = 'FY2025'; GrossProfit = $fy2025.Revenue - $fy2025.CostRevenue; GrossMargin = ($fy2025.Revenue - $fy2025.CostRevenue) / $fy2025.Revenue }
[pscustomobject]@{ Period = 'FY2024'; GrossProfit = $fy2024.Revenue - $fy2024.CostRevenue; GrossMargin = ($fy2024.Revenue - $fy2024.CostRevenue) / $fy2024.Revenue }
[pscustomobject]@{ Period = 'FY2023'; GrossProfit = $fy2023.Revenue - $fy2023.CostRevenue; GrossMargin = ($fy2023.Revenue - $fy2023.CostRevenue) / $fy2023.Revenue } | Format-Table -AutoSize

Write-Output ''
Write-Output 'TTM net-income distortion (USD millions; not a full normalized-earnings measure)'
[pscustomobject]@{ Line = 'GAAP net income'; Amount = $ttm.NetIncome }
[pscustomobject]@{ Line = 'Less: warrant fair-value gain'; Amount = -$ttmWarrantGain }
[pscustomobject]@{ Line = 'Less: income-tax benefit'; Amount = -$ttmIncomeTaxBenefit }
[pscustomobject]@{ Line = 'Net before those two benefits'; Amount = $ttmNetBeforeWarrantAndTaxBenefits } | Format-Table -AutoSize

Write-Output ''
Write-Output 'Share-count bridge (millions of IONQ common-equivalent shares)'
[pscustomobject]@{ Line = 'Common shares outstanding at Nov. 10, 2026'; Shares = $commonOutstandingNov10 }
[pscustomobject]@{ Line = 'Minimum incl. near-zero-exercise prefunded warrants'; Shares = $minimumCommonEquivalent }
[pscustomobject]@{ Line = 'Contractual Elisity retention pool, not confirmed granted'; Shares = $elisityContractualRetentionPoolShares }
[pscustomobject]@{ Line = 'Approx. disclosed non-high-strike potential'; Shares = $approxNonHighStrikePotential }
[pscustomobject]@{ Line = 'Approx. all disclosed potential incl. high-strike A/B/C'; Shares = $allDisclosedPotential } | Format-Table -AutoSize
