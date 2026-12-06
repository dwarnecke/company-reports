$ErrorActionPreference = 'Stop'

# USD millions. Inputs are in statement order. FY2025-FY2023 come from
# Information Statement pp. F-5 and F-8 and Notes 5 and 19. The interim
# columns come from Q3 2026 Form 10-Q pp. 4 and 7 and Notes 4, 5 and 17.
$inputs = [ordered]@{
    'FY2025' = @{
        Sales=17404d; ProductSales=9985d; ProductCost=7550d; ServiceSales=7419d; ServiceCost=3791d
        RD=677d; CustomerRD=1074d; SGA=1670d; Pretax=3349d; Tax=627d; Net=2722d; ParentNet=2687d
        Depreciation=275d; Amortization=137d; SBC=83d; Capex=504d; Acquisitions=0d; CFO=3705d
        AR=-118d; Inventory=-390d; ContractAssets=-149d; OtherAssets=-31d
        AP=196d; ContractLiabilities=268d; OtherLiabilities=581d
        SegmentProfit=4085d; AcquisitionAmortization=52d; Separation=269d; SeparationSGA=146d
        Environmental=389d; Brand=0d; UnusualRevenue=312d; UnusualOperatingCost=61d; IncrementalInvestments=1d
    }
    'FY2024' = @{
        Sales=15445d; ProductSales=8135d; ProductCost=6441d; ServiceSales=7310d; ServiceCost=3502d
        RD=567d; CustomerRD=1105d; SGA=1426d; Pretax=3368d; Tax=519d; Net=2849d; ParentNet=2817d
        Depreciation=246d; Amortization=100d; SBC=74d; Capex=488d; Acquisitions=2130d; CFO=2538d
        AR=-254d; Inventory=-557d; ContractAssets=-141d; OtherAssets=-160d
        AP=282d; ContractLiabilities=-75d; OtherLiabilities=438d
        SegmentProfit=3708d; AcquisitionAmortization=34d; Separation=0d; SeparationSGA=0d
        Environmental=235d; Brand=0d; UnusualRevenue=372d; UnusualOperatingCost=0d; IncrementalInvestments=15d
    }
    'FY2023' = @{
        Sales=13790d; ProductSales=7098d; ProductCost=5361d; ServiceSales=6692d; ServiceCost=3146d
        RD=506d; CustomerRD=1145d; SGA=1213d; Pretax=3471d; Tax=557d; Net=2914d; ParentNet=2886d
        Depreciation=226d; Amortization=76d; SBC=73d; Capex=387d; Acquisitions=0d; CFO=2984d
        AR=-193d; Inventory=-508d; ContractAssets=59d; OtherAssets=0d
        AP=524d; ContractLiabilities=-157d; OtherLiabilities=108d
        SegmentProfit=3775d; AcquisitionAmortization=17d; Separation=0d; SeparationSGA=0d
        Environmental=204d; Brand=0d; UnusualRevenue=0d; UnusualOperatingCost=0d; IncrementalInvestments=0d
    }
    '9M2026' = @{
        Sales=13518d; ProductSales=7723d; ProductCost=5805d; ServiceSales=5795d; ServiceCost=2787d
        RD=586d; CustomerRD=913d; SGA=1757d; Pretax=2079d; Tax=444d; Net=1635d; ParentNet=1606d
        Depreciation=214d; Amortization=141d; SBC=89d; Capex=428d; Acquisitions=0d; CFO=1014d
        AR=-231d; Inventory=-323d; ContractAssets=-95d; OtherAssets=-185d
        AP=23d; ContractLiabilities=14d; OtherLiabilities=-143d
        SegmentProfit=3251d; AcquisitionAmortization=72d; Separation=540d; SeparationSGA=413d
        Environmental=61d; Brand=54d; UnusualRevenue=0d; UnusualOperatingCost=0d; IncrementalInvestments=5d
    }
    '9M2025' = @{
        Sales=12896d; ProductSales=7191d; ProductCost=5422d; ServiceSales=5705d; ServiceCost=2730d
        RD=520d; CustomerRD=830d; SGA=1189d; Pretax=2674d; Tax=382d; Net=2292d; ParentNet=2265d
        Depreciation=204d; Amortization=99d; SBC=62d; Capex=372d; Acquisitions=0d; CFO=1864d
        AR=-390d; Inventory=-262d; ContractAssets=-76d; OtherAssets=78d
        AP=-57d; ContractLiabilities=4d; OtherLiabilities=59d
        SegmentProfit=3257d; AcquisitionAmortization=37d; Separation=160d; SeparationSGA=71d
        Environmental=363d; Brand=0d; UnusualRevenue=0d; UnusualOperatingCost=0d; IncrementalInvestments=1d
    }
}

[decimal]$discountFactor = 1
for ($year = 1; $year -le 2; $year++) { $discountFactor *= (1d + 0.10d) }
if ((121d / $discountFactor) -ne 100d) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal check: 121 discounted at 10% for two periods = 100.'

$ttm = @{}
foreach ($line in $inputs['FY2025'].Keys) {
    $ttm[$line] = $inputs['FY2025'][$line] + $inputs['9M2026'][$line] - $inputs['9M2025'][$line]
}
$periods = [ordered]@{ TTM=$ttm }
foreach ($period in $inputs.Keys) { $periods[$period] = $inputs[$period] }

foreach ($period in $periods.Keys) {
    $p = $periods[$period]
    $operatingSubtotal = $p.Sales - $p.ProductCost - $p.ServiceCost - $p.RD - $p.SGA
    $coreChange = $p.AR + $p.Inventory + $p.ContractAssets + $p.AP + $p.ContractLiabilities
    $broadChange = $coreChange + $p.OtherAssets + $p.OtherLiabilities
    $settlement = $p.UnusualRevenue + $p.UnusualOperatingCost

    [pscustomobject][ordered]@{
        Period = $period
        NetSales = $p.Sales
        OperatingSubtotal = $operatingSubtotal
        OperatingSubtotalBeforeIdentifiedSettlementsAndSeparationSGA = $operatingSubtotal + $settlement + $p.SeparationSGA
        PretaxIncome = $p.Pretax
        NetIncome = $p.Net
        NetIncomeAttributable = $p.ParentNet
        Depreciation = $p.Depreciation
        Amortization = $p.Amortization
        DA = $p.Depreciation + $p.Amortization
        Capex = $p.Capex
        CoreWorkingCapitalInvestment = -$coreChange
        BroadWorkingCapitalInvestment = -$broadChange
        StockCompensation = $p.SBC
        CashAcquisitions = $p.Acquisitions
        NetInvestingAdditions = $p.IncrementalInvestments
        CompanyFundedRD = $p.RD
        CustomerSponsoredRD = $p.CustomerRD
        CashFromOperations = $p.CFO
        CashFromOperationsLessCapex = $p.CFO - $p.Capex
        OperatingMarginPercent = [decimal]::Round(100d * $operatingSubtotal / $p.Sales, 2)
        ProductGrossMarginPercent = [decimal]::Round(100d * ($p.ProductSales - $p.ProductCost) / $p.ProductSales, 2)
        ServiceGrossMarginPercent = [decimal]::Round(100d * ($p.ServiceSales - $p.ServiceCost) / $p.ServiceSales, 2)
        EffectiveTaxRatePercent = [decimal]::Round(100d * $p.Tax / $p.Pretax, 2)
        SegmentProfit = $p.SegmentProfit
        AcquisitionAmortization = $p.AcquisitionAmortization
        SeparationExpenses = $p.Separation
        SeparationSGA = $p.SeparationSGA
        EnvironmentalExpenses = $p.Environmental
        TrademarkLicense = $p.Brand
        IdentifiedContractOrSettlementRevenueReduction = $p.UnusualRevenue
        IdentifiedContractOrSettlementTotalOperatingCharge = $settlement
        NetSalesBeforeIdentifiedContractOrSettlementReduction = $p.Sales + $p.UnusualRevenue
    } | Format-List
}
