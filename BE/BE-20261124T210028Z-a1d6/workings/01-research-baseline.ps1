# Bloom Energy research-stage baseline
# Units: USD millions except shares, ratios, and per-share amounts.
# Positive working-capital investment is a use of cash; a negative value is a cash release.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known calculation check required by the common policy.
[decimal]$check = [decimal]10 + [decimal]5 - [decimal]3
if ($check -ne [decimal]12) { throw "Decimal arithmetic check failed." }

# Fiscal-year inputs from Bloom Energy 2025, 2024, and 2023 Forms 10-K.
$fy = @{
    '2025' = @{
        Revenue = [decimal]2023.994; OperatingIncome = [decimal]72.802
        NetIncome = [decimal]-87.140; CommonNetIncome = [decimal]-88.434
        DA = [decimal]50.566; Capex = [decimal]56.759; SBC = [decimal]145.015
        RAndDExpense = [decimal]185.993; AffiliateInvestment = [decimal]36.491
        CashFromOperations = [decimal]113.949
        WC = @{
            AccountsReceivable = [decimal]-35.525; ContractAssets = [decimal]-96.024
            Inventory = [decimal]-119.212; DeferredCost = [decimal]27.172
            PrepaidsAndOtherCurrent = [decimal]-3.601; AccountsPayable = [decimal]110.911
            Warranty = [decimal]3.454; AccruedAndOtherCurrentLiabilities = [decimal]80.337
            DeferredRevenueAndCustomerDeposits = [decimal]-142.605
        }
    }
    '2024' = @{
        Revenue = [decimal]1473.856; OperatingIncome = [decimal]22.909
        NetIncome = [decimal]-27.203; CommonNetIncome = [decimal]-29.227
        DA = [decimal]53.048; Capex = [decimal]58.852; SBC = [decimal]82.995
        RAndDExpense = [decimal]148.629; AffiliateInvestment = [decimal]0
        CashFromOperations = [decimal]91.998
        WC = @{
            AccountsReceivable = [decimal]7.133; ContractAssets = [decimal]-103.796
            Inventory = [decimal]-44.527; DeferredCost = [decimal]-13.070
            PrepaidsAndOtherCurrent = [decimal]3.790; AccountsPayable = [decimal]-36.629
            Warranty = [decimal]-2.767; AccruedAndOtherCurrentLiabilities = [decimal]8.662
            DeferredRevenueAndCustomerDeposits = [decimal]139.868
        }
    }
    '2023' = @{
        Revenue = [decimal]1333.470; OperatingIncome = [decimal]-208.907
        NetIncome = [decimal]-307.937; CommonNetIncome = [decimal]-302.116
        DA = [decimal]62.609; Capex = [decimal]83.739; SBC = [decimal]87.095
        RAndDExpense = [decimal]155.865; AffiliateInvestment = [decimal]0
        CashFromOperations = [decimal]-372.531
        WC = @{
            AccountsReceivable = [decimal]-89.888; ContractAssets = [decimal]5.361
            Inventory = [decimal]-231.689; DeferredCost = [decimal]1.655
            PrepaidsAndOtherCurrent = [decimal]-5.754; AccountsPayable = [decimal]-29.080
            Warranty = [decimal]1.994; AccruedAndOtherCurrentLiabilities = [decimal]-13.785
            DeferredRevenueAndCustomerDeposits = [decimal]-42.635
        }
    }
}

# Nine-month inputs from the Form 10-Q for the period ended September 30, 2026.
$nineMonth2026 = @{
    Revenue = [decimal]3052.256; OperatingIncome = [decimal]479.876
    NetIncome = [decimal]521.523; CommonNetIncome = [decimal]517.214
    DA = [decimal]40.830; Capex = [decimal]231.310; SBC = [decimal]173.515
    RAndDExpense = [decimal]179.868; AffiliateInvestment = [decimal]26.577
    CashFromOperations = [decimal]272.895
    WC = @{
        AccountsReceivable = [decimal]-264.825; ContractAssets = [decimal]-618.002
        Inventory = [decimal]-285.458; DeferredCost = [decimal]-82.697
        PrepaidsAndOtherCurrent = [decimal]-128.439; AccountsPayable = [decimal]285.086
        Warranty = [decimal]50.254; AccruedAndOtherCurrentLiabilities = [decimal]248.149
        DeferredRevenueAndCustomerDeposits = [decimal]610.565
    }
}
$nineMonth2025 = @{
    Revenue = [decimal]1246.311; OperatingIncome = [decimal]-14.727
    NetIncome = [decimal]-88.566; CommonNetIncome = [decimal]-89.526
    DA = [decimal]37.382; Capex = [decimal]33.805; SBC = [decimal]100.532
    RAndDExpense = [decimal]130.104; AffiliateInvestment = [decimal]24.570
    CashFromOperations = [decimal]-304.124
    WC = @{
        AccountsReceivable = [decimal]-75.681; ContractAssets = [decimal]-113.722
        Inventory = [decimal]-179.162; DeferredCost = [decimal]34.409
        PrepaidsAndOtherCurrent = [decimal]1.461; AccountsPayable = [decimal]76.175
        Warranty = [decimal]-1.877; AccruedAndOtherCurrentLiabilities = [decimal]27.723
        DeferredRevenueAndCustomerDeposits = [decimal]-198.100
    }
}

function Get-WCCashContribution([hashtable]$period) {
    [decimal]$sum = 0
    foreach ($value in $period.WC.Values) { $sum += [decimal]$value }
    return $sum
}

function Get-WCInvestment([hashtable]$period) {
    return -(Get-WCCashContribution $period)
}

function Get-TTM([string]$line) {
    return [decimal]$fy['2025'][$line] + [decimal]$nineMonth2026[$line] - [decimal]$nineMonth2025[$line]
}

[decimal]$ttmWCCashContribution = (Get-WCCashContribution $fy['2025']) +
    (Get-WCCashContribution $nineMonth2026) - (Get-WCCashContribution $nineMonth2025)
[decimal]$ttmWCInvestment = -$ttmWCCashContribution

$lines = 'Revenue','OperatingIncome','NetIncome','CommonNetIncome','DA','Capex','SBC','RAndDExpense','AffiliateInvestment','CashFromOperations'
Write-Output "Decimal arithmetic check: $check"
Write-Output ""
Write-Output "Baseline (USD millions)"
Write-Output ("{0,-28}{1,14}{2,14}{3,14}{4,14}" -f 'Line','TTM 9/2026','FY2025','FY2024','FY2023')
foreach ($line in $lines) {
    Write-Output ("{0,-28}{1,14:N3}{2,14:N3}{3,14:N3}{4,14:N3}" -f $line,
        (Get-TTM $line), [decimal]$fy['2025'][$line], [decimal]$fy['2024'][$line], [decimal]$fy['2023'][$line])
}
Write-Output ("{0,-28}{1,14:N3}{2,14:N3}{3,14:N3}{4,14:N3}" -f 'WorkingCapitalInvestment',
    $ttmWCInvestment, (Get-WCInvestment $fy['2025']), (Get-WCInvestment $fy['2024']), (Get-WCInvestment $fy['2023']))

[decimal]$ttmRevenue = Get-TTM 'Revenue'
[decimal]$ttmOperatingIncome = Get-TTM 'OperatingIncome'
[decimal]$ttmSBC = Get-TTM 'SBC'
[decimal]$underlyingNineMonthProductGrossProfit = [decimal]972.204 - [decimal]37.200
[decimal]$underlyingNineMonthProductMargin = $underlyingNineMonthProductGrossProfit / [decimal]2662.371

Write-Output ""
Write-Output "Derived checks"
Write-Output ("TTM operating margin: {0:P2}" -f ($ttmOperatingIncome / $ttmRevenue))
Write-Output ("TTM SBC / revenue: {0:P2}" -f ($ttmSBC / $ttmRevenue))
Write-Output ("TTM SBC / operating income: {0:P2}" -f ($ttmSBC / $ttmOperatingIncome))
Write-Output ("9M26 product gross margin excluding disclosed tariff recovery: {0:P2}" -f $underlyingNineMonthProductMargin)

# Debt and liquidity at September 30, 2026.
[decimal]$recoursePrincipal = [decimal]2500.000 + [decimal]22.771
[decimal]$nonRecoursePrincipal = [decimal]2.950
[decimal]$totalPrincipal = $recoursePrincipal + $nonRecoursePrincipal
[decimal]$cash = [decimal]2486.702
[decimal]$restrictedCash = [decimal]21.444
[decimal]$failedSaleLeasebackFinancing = [decimal]185.000
Write-Output ""
Write-Output "Debt and liquidity at 2026-09-30 (USD millions)"
Write-Output ("Recourse debt principal: {0:N3}" -f $recoursePrincipal)
Write-Output ("Non-recourse debt principal: {0:N3}" -f $nonRecoursePrincipal)
Write-Output ("Total debt principal: {0:N3}" -f $totalPrincipal)
Write-Output ("Unrestricted cash: {0:N3}" -f $cash)
Write-Output ("Restricted cash (excluded from net debt): {0:N3}" -f $restrictedCash)
Write-Output ("Debt principal less unrestricted cash: {0:N3}" -f ($totalPrincipal - $cash))
Write-Output ("Failed-sale/leaseback financing obligations (additional): {0:N3}" -f $failedSaleLeasebackFinancing)
