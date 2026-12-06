# Microsoft research-stage baseline. Monetary inputs are USD millions unless noted.
# Sources: Microsoft FY2026 Form 10-K and Q1 FY2027 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Fiscal-year income statement inputs.
[decimal]$fy26Revenue = 331839
[decimal]$fy25Revenue = 281724
[decimal]$fy24Revenue = 245122
[decimal]$fy26OperatingIncome = 155237
[decimal]$fy25OperatingIncome = 128528
[decimal]$fy24OperatingIncome = 109433
[decimal]$fy26NetIncome = 133749
[decimal]$fy25NetIncome = 101832
[decimal]$fy24NetIncome = 88136

# Quarter inputs used to bridge FY2026 to the twelve months ended September 30, 2026.
[decimal]$q1fy27Revenue = 92279
[decimal]$q1fy26Revenue = 77673
[decimal]$q1fy27OperatingIncome = 45915
[decimal]$q1fy26OperatingIncome = 37961
[decimal]$q1fy27NetIncome = 36629
[decimal]$q1fy26NetIncome = 27747
[decimal]$fy26ResearchAndDevelopment = 35562
[decimal]$fy25ResearchAndDevelopment = 32488
[decimal]$fy24ResearchAndDevelopment = 29510
[decimal]$q1fy27ResearchAndDevelopment = 9047
[decimal]$q1fy26ResearchAndDevelopment = 8146

# Reinvestment and cash-flow inputs.
[decimal]$fy26Depreciation = 34300
[decimal]$fy25Depreciation = 22000
[decimal]$fy24Depreciation = 15200
[decimal]$fy26Amortization = 4700
[decimal]$fy25Amortization = 6000
[decimal]$fy24Amortization = 4800
[decimal]$q1fy27Depreciation = 11100
[decimal]$q1fy26Depreciation = 7100
[decimal]$q1fy27Amortization = 1000
[decimal]$q1fy26Amortization = 1500
[decimal]$fy26Sbc = 12405
[decimal]$fy25Sbc = 11974
[decimal]$fy24Sbc = 10734
[decimal]$q1fy27Sbc = 3134
[decimal]$q1fy26Sbc = 2983
[decimal]$fy26CashCapex = 115948
[decimal]$fy25CashCapex = 64551
[decimal]$fy24CashCapex = 44477
[decimal]$q1fy27CashCapex = 39367
[decimal]$q1fy26CashCapex = 19394
[decimal]$fy26FinanceLeaseAdditions = 24608
[decimal]$fy25FinanceLeaseAdditions = 20511
[decimal]$fy24FinanceLeaseAdditions = 11633
[decimal]$q1fy27FinanceLeaseAdditions = 5192
[decimal]$q1fy26FinanceLeaseAdditions = 9147
[decimal]$fy26AcquisitionsAndIntangibles = 1743
[decimal]$fy25AcquisitionsAndIntangibles = 5978
[decimal]$fy24AcquisitionsAndIntangibles = 69132
[decimal]$q1fy27AcquisitionsAndIntangibles = 397
[decimal]$q1fy26AcquisitionsAndIntangibles = 578
[decimal]$fy26OtherInvestingUse = 19861
[decimal]$fy25OtherInvestingUse = -2317
[decimal]$fy24OtherInvestingUse = 1298
[decimal]$q1fy27OtherInvestingUse = 12949
[decimal]$q1fy26OtherInvestingUse = 6209
[decimal]$fy26OperatingCashFlow = 182935
[decimal]$fy25OperatingCashFlow = 136162
[decimal]$fy24OperatingCashFlow = 118548
[decimal]$q1fy27OperatingCashFlow = 58000
[decimal]$q1fy26OperatingCashFlow = 45057

# Working-capital cash-flow components: receivables, inventory, other current assets,
# accounts payable, unearned revenue, and other current liabilities. Positive totals
# are cash sources; investment is the negative of the total.
[decimal[]]$fy26NwcCashComponents = @(-12737, -461, -2627, 5268, 9361, 6847)
[decimal[]]$fy25NwcCashComponents = @(-10581, 309, -3044, 569, 5438, 5922)
[decimal[]]$fy24NwcCashComponents = @(-7191, 1284, -1648, 3545, 5348, 4867)
[decimal[]]$q1fy27NwcCashComponents = @(17104, -436, -1903, 525, -5942, -4528)
[decimal[]]$q1fy26NwcCashComponents = @(16490, -192, -1162, -614, -5418, -5507)

# OpenAI equity-method impact used only for a normalized-net-income bridge.
[decimal]$fy26OpenAiAfterTaxImpact = 4963
[decimal]$fy25OpenAiAfterTaxImpact = -3620
[decimal]$fy24OpenAiAfterTaxImpact = -1126
[decimal]$q1fy27OpenAiAfterTaxImpact = 207
[decimal]$q1fy26OpenAiAfterTaxImpact = -3086

# September 30, 2026 balance-sheet inputs.
[decimal]$cashAndShortInvestments = 64509
[decimal]$seniorDebtBookValue = 35481
[decimal]$financeLeaseLiability = 70973
[decimal]$operatingLeaseLiability = 27477
[decimal]$dilutedSharesMillions = 7446
[decimal]$basicSpotSharesMillions = 7426.194552

# CMA UK cloud-market value conversion. The source value is GBP billions and the
# Bank of England market rate is USD per GBP for November 25, 2026.
[decimal]$cmaCloudMarketGbpBillions = 10.5
[decimal]$gbpUsd = 1.3062

function Get-Ttm {
    param([decimal]$FiscalYear, [decimal]$CurrentQuarter, [decimal]$PriorYearQuarter)
    return $FiscalYear + $CurrentQuarter - $PriorYearQuarter
}

function Get-Sum {
    param([decimal[]]$Values)
    [decimal]$total = 0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Get-Percent {
    param([decimal]$Numerator, [decimal]$Denominator)
    return ($Numerator / $Denominator) * 100
}

# Known-calculation control.
[decimal]$control = [decimal]1.25 + [decimal]0.75
if ($control -ne [decimal]2.00) { throw 'Decimal arithmetic control failed.' }
Write-Output ('Control 1.25 + 0.75 = {0:N2}' -f $control)

[decimal]$ttmRevenue = Get-Ttm $fy26Revenue $q1fy27Revenue $q1fy26Revenue
[decimal]$ttmOperatingIncome = Get-Ttm $fy26OperatingIncome $q1fy27OperatingIncome $q1fy26OperatingIncome
[decimal]$ttmNetIncome = Get-Ttm $fy26NetIncome $q1fy27NetIncome $q1fy26NetIncome
[decimal]$ttmResearchAndDevelopment = Get-Ttm $fy26ResearchAndDevelopment $q1fy27ResearchAndDevelopment $q1fy26ResearchAndDevelopment
[decimal]$ttmDepreciation = Get-Ttm $fy26Depreciation $q1fy27Depreciation $q1fy26Depreciation
[decimal]$ttmAmortization = Get-Ttm $fy26Amortization $q1fy27Amortization $q1fy26Amortization
[decimal]$ttmDa = $ttmDepreciation + $ttmAmortization
[decimal]$ttmSbc = Get-Ttm $fy26Sbc $q1fy27Sbc $q1fy26Sbc
[decimal]$ttmCashCapex = Get-Ttm $fy26CashCapex $q1fy27CashCapex $q1fy26CashCapex
[decimal]$ttmFinanceLeaseAdditions = Get-Ttm $fy26FinanceLeaseAdditions $q1fy27FinanceLeaseAdditions $q1fy26FinanceLeaseAdditions
[decimal]$ttmInfrastructureAdditions = $ttmCashCapex + $ttmFinanceLeaseAdditions
[decimal]$ttmAcquisitionsAndIntangibles = Get-Ttm $fy26AcquisitionsAndIntangibles $q1fy27AcquisitionsAndIntangibles $q1fy26AcquisitionsAndIntangibles
[decimal]$ttmOtherInvestingUse = Get-Ttm $fy26OtherInvestingUse $q1fy27OtherInvestingUse $q1fy26OtherInvestingUse
[decimal]$ttmOperatingCashFlow = Get-Ttm $fy26OperatingCashFlow $q1fy27OperatingCashFlow $q1fy26OperatingCashFlow

[decimal]$fy26NwcInvestment = -(Get-Sum $fy26NwcCashComponents)
[decimal]$fy25NwcInvestment = -(Get-Sum $fy25NwcCashComponents)
[decimal]$fy24NwcInvestment = -(Get-Sum $fy24NwcCashComponents)
[decimal]$q1fy27NwcInvestment = -(Get-Sum $q1fy27NwcCashComponents)
[decimal]$q1fy26NwcInvestment = -(Get-Sum $q1fy26NwcCashComponents)
[decimal]$ttmNwcInvestment = Get-Ttm $fy26NwcInvestment $q1fy27NwcInvestment $q1fy26NwcInvestment

[decimal]$fy26NormalizedNetIncome = $fy26NetIncome - $fy26OpenAiAfterTaxImpact
[decimal]$fy25NormalizedNetIncome = $fy25NetIncome - $fy25OpenAiAfterTaxImpact
[decimal]$fy24NormalizedNetIncome = $fy24NetIncome - $fy24OpenAiAfterTaxImpact
[decimal]$ttmOpenAiAfterTaxImpact = Get-Ttm $fy26OpenAiAfterTaxImpact $q1fy27OpenAiAfterTaxImpact $q1fy26OpenAiAfterTaxImpact
[decimal]$ttmNormalizedNetIncome = $ttmNetIncome - $ttmOpenAiAfterTaxImpact

[decimal]$netCashBeforeLeases = $cashAndShortInvestments - $seniorDebtBookValue
[decimal]$netDebtIncludingFinanceLeases = $seniorDebtBookValue + $financeLeaseLiability - $cashAndShortInvestments
[decimal]$netDebtIncludingAllLeases = $seniorDebtBookValue + $financeLeaseLiability + $operatingLeaseLiability - $cashAndShortInvestments
[decimal]$cmaCloudMarketUsdBillions = $cmaCloudMarketGbpBillions * $gbpUsd

Write-Output ''
Write-Output 'Baseline (USD millions)'
Write-Output ('Revenue: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmRevenue, $fy26Revenue, $fy25Revenue, $fy24Revenue)
Write-Output ('Operating income: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmOperatingIncome, $fy26OperatingIncome, $fy25OperatingIncome, $fy24OperatingIncome)
Write-Output ('Net income: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmNetIncome, $fy26NetIncome, $fy25NetIncome, $fy24NetIncome)
Write-Output ('R&D expense: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmResearchAndDevelopment, $fy26ResearchAndDevelopment, $fy25ResearchAndDevelopment, $fy24ResearchAndDevelopment)
Write-Output ('D&A: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmDa, ($fy26Depreciation + $fy26Amortization), ($fy25Depreciation + $fy25Amortization), ($fy24Depreciation + $fy24Amortization))
Write-Output ('Cash capex: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmCashCapex, $fy26CashCapex, $fy25CashCapex, $fy24CashCapex)
Write-Output ('Finance-lease additions: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmFinanceLeaseAdditions, $fy26FinanceLeaseAdditions, $fy25FinanceLeaseAdditions, $fy24FinanceLeaseAdditions)
Write-Output ('Total infrastructure additions: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmInfrastructureAdditions, ($fy26CashCapex + $fy26FinanceLeaseAdditions), ($fy25CashCapex + $fy25FinanceLeaseAdditions), ($fy24CashCapex + $fy24FinanceLeaseAdditions))
Write-Output ('Working-capital investment: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmNwcInvestment, $fy26NwcInvestment, $fy25NwcInvestment, $fy24NwcInvestment)
Write-Output ('SBC: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmSbc, $fy26Sbc, $fy25Sbc, $fy24Sbc)
Write-Output ('Acquisitions/intangibles: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmAcquisitionsAndIntangibles, $fy26AcquisitionsAndIntangibles, $fy25AcquisitionsAndIntangibles, $fy24AcquisitionsAndIntangibles)
Write-Output ('Other component/investing use: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmOtherInvestingUse, $fy26OtherInvestingUse, $fy25OtherInvestingUse, $fy24OtherInvestingUse)
Write-Output ('OpenAI-normalized net income: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f $ttmNormalizedNetIncome, $fy26NormalizedNetIncome, $fy25NormalizedNetIncome, $fy24NormalizedNetIncome)

Write-Output ''
Write-Output 'Checks and valuation inputs'
Write-Output ('Operating margin: TTM {0:N2}%; FY26 {1:N2}%; FY25 {2:N2}%; FY24 {3:N2}%' -f (Get-Percent $ttmOperatingIncome $ttmRevenue), (Get-Percent $fy26OperatingIncome $fy26Revenue), (Get-Percent $fy25OperatingIncome $fy25Revenue), (Get-Percent $fy24OperatingIncome $fy24Revenue))
Write-Output ('Cash capex / revenue: TTM {0:N2}%; FY26 {1:N2}%; FY25 {2:N2}%; FY24 {3:N2}%' -f (Get-Percent $ttmCashCapex $ttmRevenue), (Get-Percent $fy26CashCapex $fy26Revenue), (Get-Percent $fy25CashCapex $fy25Revenue), (Get-Percent $fy24CashCapex $fy24Revenue))
Write-Output ('CFO less cash capex: TTM {0:N0}; FY26 {1:N0}; FY25 {2:N0}; FY24 {3:N0}' -f ($ttmOperatingCashFlow - $ttmCashCapex), ($fy26OperatingCashFlow - $fy26CashCapex), ($fy25OperatingCashFlow - $fy25CashCapex), ($fy24OperatingCashFlow - $fy24CashCapex))
Write-Output ('Net cash before leases {0:N0}; net debt incl. finance leases {1:N0}; net debt incl. all leases {2:N0}' -f $netCashBeforeLeases, $netDebtIncludingFinanceLeases, $netDebtIncludingAllLeases)
Write-Output ('Diluted quarter-average shares {0:N3}m; spot basic shares {1:N6}m' -f $dilutedSharesMillions, $basicSpotSharesMillions)
Write-Output ('CMA UK cloud market: GBP {0:N1}bn x {1:N4} USD/GBP = USD {2:N4}bn' -f $cmaCloudMarketGbpBillions, $gbpUsd, $cmaCloudMarketUsdBillions)
