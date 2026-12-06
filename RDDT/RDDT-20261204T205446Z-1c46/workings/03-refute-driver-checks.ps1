$ErrorActionPreference = 'Stop'

$research = @{
    A=@(5170d, 7830d); B=@(8140d, 16180d); C=@(2840d, 2520d); D=@(5050d, 8110d)
}
$freezeYears = @{ A=7; B=15; C=7; D=7 }
$historicalQ3 = @{
    Revenue=894.957d; Delivery=75.787d-.376d; RD=263.531d-88.922d
    Sales=209.391d-15.954d; Admin=84.662d-26.054d; SBC=131.306d
}
$historical = @{
    FY25Revenue=2202.506d; FiscalRevenue=2363.273d; PriorFiscalRevenue=1476.899d
    FY25Ebit=441.984d; FiscalEbit=676.214d; PriorFiscalEbit=210.156d
    FY25Income=529.721d; FiscalIncome=740.093d; PriorFiscalIncome=278.118d
    CFO=1204.733d; Capex=6.617d; SBC=385.772d; DA=16.879d; WCInvestment=174.029d
}
$ttmEbit = $historical.FY25Ebit + $historical.FiscalEbit - $historical.PriorFiscalEbit
[pscustomobject]@{
    TTMRevenue=$historical.FY25Revenue + $historical.FiscalRevenue - $historical.PriorFiscalRevenue
    TTMEbit=$ttmEbit
    TTMIncome=$historical.FY25Income + $historical.FiscalIncome - $historical.PriorFiscalIncome
    CFOAfterCapexAndSBC=$historical.CFO - $historical.Capex - $historical.SBC
    OwnerCashAtMatureTax=$ttmEbit*.75d + $historical.DA - $historical.Capex - $historical.WCInvestment
    IncrementalEbitMargin=($historical.FiscalEbit-$historical.PriorFiscalEbit)/($historical.FiscalRevenue-$historical.PriorFiscalRevenue)
    CashDeliveryRatio=$historicalQ3.Delivery/$historicalQ3.Revenue
    CashRDRatio=$historicalQ3.RD/$historicalQ3.Revenue
    CashSalesRatio=$historicalQ3.Sales/$historicalQ3.Revenue
    CashAdminRatio=$historicalQ3.Admin/$historicalQ3.Revenue
    SBCRatio=$historicalQ3.SBC/$historicalQ3.Revenue
} | Format-List

$all = Import-Csv (Join-Path $PSScriptRoot '03-refute-recomputed.csv')
$drivers = foreach ($id in 'A','B','C','D') {
    $rows = @($all | Where-Object ID -eq $id)
    $first = $rows[0]
    $frozen = $rows[$freezeYears[$id] - 1]
    $mature = $rows[$rows.Count - 1]
    foreach ($row in $rows) {
        $asset = [decimal]$row.Assets
        $liability = [decimal]$row.Liabilities
        $equity = [decimal]$row.Equity
        $net = [decimal]$row.Income
        $rev = [decimal]$row.AdsUS + [decimal]$row.AdsIntl + [decimal]$row.Other
        $op = $rev - [decimal]$row.Delivery - [decimal]$row.RD - [decimal]$row.Sales -
            [decimal]$row.Admin - [decimal]$row.SBC - [decimal]$row.DA
        if ([math]::Abs($asset-$liability-$equity) -gt .000000001d -or
            [math]::Abs($rev-[decimal]$row.Revenue) -gt .000000001d -or
            [math]::Abs($op-[decimal]$row.EBIT) -gt .000000001d -or
            [math]::Abs($op-[decimal]$row.FacilityFee-[decimal]$row.Tax-$net) -gt .000000001d -or
            [math]::Abs($net-[decimal]$row.NetInvestment-[decimal]$row.OwnerCash) -gt .000000001d) {
            throw "A schedule does not add up for $id P$($row.Period)"
        }
    }
    [pscustomobject]@{
        ID=$id
        P1Calendar=$first.CalendarRevenue
        P1EBIT=$first.EBIT
        P5Delta=[decimal]$rows[4].Revenue / $research[$id][0] - 1d
        P10Delta=[decimal]$rows[9].Revenue / $research[$id][1] - 1d
        AdsDecline=1d - [decimal]$rows[1].Ads/[decimal]$first.Ads
        IncrementalMargin=([decimal]$mature.EBIT-[decimal]$first.EBIT)/([decimal]$mature.Revenue-[decimal]$first.Revenue)
        PreFadeMargin=$frozen.Margin
        FinalMargin=$mature.Margin
        PreFadeCapex=[decimal]$frozen.Capex/[decimal]$frozen.Revenue
        PreFadeDA=[decimal]$frozen.DA/[decimal]$frozen.Revenue
        PreFadeWC=([decimal]$frozen.AR+[decimal]$frozen.OA+[decimal]$frozen.CashMin-[decimal]$frozen.AP-[decimal]$frozen.Accrual)/[decimal]$frozen.Revenue
        LastNetInvestment=$mature.NetInvestment
    }
}
$drivers | Export-Csv (Join-Path $PSScriptRoot '03-refute-driver-checks.csv') -NoTypeInformation
$drivers | Format-List

