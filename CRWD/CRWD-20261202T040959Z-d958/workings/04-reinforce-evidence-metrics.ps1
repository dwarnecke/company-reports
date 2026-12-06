$ErrorActionPreference = 'Stop'

# USD millions. CRWD FY23 and the H1 comparisons come from the FY23 10-K
# and July 2026 10-Q. The TTM commission observation comes from research.
$crwdPeriods = @(
    @{ Period='FY21'; Revenue=874.438d; Subscription=804.670d; SubscriptionCost=185.212d; Sbc=149.675d; Sales=401.316d; SalesSbc=50.557d; Rd=214.670d; RdSbc=40.274d },
    @{ Period='FY22'; Revenue=1451.594d; Subscription=1359.537d; SubscriptionCost=321.904d; Sbc=309.952d; Sales=616.546d; SalesSbc=89.634d; Rd=371.283d; RdSbc=102.027d; CommissionCash=234.3d },
    @{ Period='FY23'; Revenue=2241.236d; Subscription=2111.660d; SubscriptionCost=511.684d; Sbc=526.504d; Sales=904.409d; SalesSbc=151.919d; Rd=608.364d; RdSbc=174.711d; CommissionCash=298.7d },
    @{ Period='H1 FY26'; Revenue=2272.386d; Sbc=527.292d; Sales=885.791d; SalesSbc=136.569d; Rd=673.459d; RdSbc=215.748d },
    @{ Period='H1 FY27'; Revenue=2856.526d; Sbc=674.617d; Sales=998.647d; SalesSbc=160.636d; Rd=852.526d; RdSbc=277.153d }
)
$serviceNowPeriods = @(
    @{ Period='CY24'; Revenue=10984d; Sbc=1746d },
    @{ Period='CY25'; Revenue=13278d; Sbc=1955d }
)
$trailingCommission = 797.509d / 5745.320d

if ((121d / (1.1d * 1.1d)) -ne 100d) { throw 'Discount check failed.' }

$reportedRatios = foreach ($period in $crwdPeriods) {
    $subMargin = if ($period.ContainsKey('Subscription')) { 1d - $period.SubscriptionCost / $period.Subscription }
    $commissionRatio = if ($period.ContainsKey('CommissionCash')) { $period.CommissionCash / $period.Revenue }
    [pscustomobject][ordered]@{
        Period=$period.Period; Revenue=$period.Revenue; SbcRatio=$period.Sbc/$period.Revenue
        SalesRatio=$period.Sales/$period.Revenue; SalesExSbc=($period.Sales-$period.SalesSbc)/$period.Revenue
        RdRatio=$period.Rd/$period.Revenue; RdExSbc=($period.Rd-$period.RdSbc)/$period.Revenue
        SubMargin=$subMargin; CommissionCashRatio=$commissionRatio
    }
}
'CROWDSTRIKE'
$reportedRatios | ConvertTo-Csv -NoTypeInformation
'ServiceNow SBC ratios, chronological'
$serviceNowPeriods | ForEach-Object { $_.Sbc / $_.Revenue }
'TTM CrowdStrike commission cash ratio'
$trailingCommission
