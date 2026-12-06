$ErrorActionPreference = 'Stop'
$rows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$valuation = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
foreach ($case in ($rows | Group-Object ID)) {
    "### $($case.Name)"
    '| Year | EDA / S&A / IP | Sales | EBIT % | Interest / cash tax | NI | D&A / capex | WC / other | Net debt | Owner CF | IC / debt / equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $case.Group) {
        $other = [decimal]$row.OtherInvestment + [decimal]$row.CashInvestment
        '| {0} | {1:F2} / {2:F2} / {3:F2} | {4:F2} | {5:F1} | {6:F2} / {7:F2} | {8:F2} | {9:F2} / {10:F2} | {11:F2} / {12:F2} | {13:F2} | {14:F2} | {15:F2} / {16:F2} / {17:F2} |' -f
            $row.Year, [decimal]$row.EDA, [decimal]$row.SA, [decimal]$row.IP, [decimal]$row.Sales,
            ([decimal]$row.Margin * 100), [decimal]$row.Interest, [decimal]$row.CashTax,
            [decimal]$row.NI, [decimal]$row.DA, [decimal]$row.Capex, [decimal]$row.WCInvestment,
            $other, [decimal]$row.NetBorrowing, [decimal]$row.OwnerCash,
            [decimal]$row.NetOpAssets, [decimal]$row.Debt, [decimal]$row.Equity
    }
    ''
}
'### Valuation bridge'
'| ID | Margin | Last growth | NOPAT | NI | Net inv. | Net debt | Owner CF | TV | PV years | PV TV | Value |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($case in ($valuation | Where-Object { $_.ID -ne 'D' })) {
    '| {0} | {1:P2} | {2:P2} | {3:F3} | {4:F3} | {5:F3} | {6:F3} | {7:F3} | {8:F3} | {9:F3} | {10:F3} | {11:F2} |' -f
        $case.ID, [decimal]$case.Margin, [decimal]$case.Growth, [decimal]$case.TNOPAT, [decimal]$case.TNI,
        [decimal]$case.TInvest, [decimal]$case.TBorrow, [decimal]$case.TOwner, [decimal]$case.TVal,
        [decimal]$case.PVCash, [decimal]$case.PVTerminal, [decimal]$case.Value
}
'### Selected audit rows'
foreach ($row in ($rows | Where-Object { $_.Year -in 1, 3 })) {
    '{0} P{1} EDA software/hardware {2:F3}/{3:F3}, IP licences/royalties {4:F3}/{5:F3}, costs direct/R&D/sales/admin/SBC/transition {6:F3}/{7:F3}/{8:F3}/{9:F3}/{10:F3}/{11:F3}, book EBIT/NI {12:F3}/{13:F3}' -f
        $row.ID, $row.Year, [decimal]$row.Software, [decimal]$row.Hardware, [decimal]$row.IPLicense,
        [decimal]$row.Royalty, [decimal]$row.Direct, [decimal]$row.RD, [decimal]$row.Selling,
        [decimal]$row.Admin, [decimal]$row.SBC, [decimal]$row.Transition, [decimal]$row.BookEBIT,
        [decimal]$row.BookNIcashTax
}
