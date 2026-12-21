param([switch]$Initial)
$ErrorActionPreference = 'Stop'
$suffix = if ($Initial) { 'initial' } else { 'final' }
$schedules = Import-Csv "$PSScriptRoot/02-model-schedules-$suffix.csv"
$values = Import-Csv "$PSScriptRoot/02-model-values-$suffix.csv"
$sens = Import-Csv "$PSScriptRoot/02-model-sensitivities-$suffix.csv"
$ranges = Import-Csv "$PSScriptRoot/02-model-ranges-$suffix.csv"
$opening = Get-Content -Raw "$PSScriptRoot/02-model-opening-$suffix.json" | ConvertFrom-Json
function N($value) { return ('{0:0}' -f [decimal]$value) }
function Pc($value) { return ('{0:0.0}%' -f (100 * [decimal]$value)) }
function Nm($value) { return ('{0:0.00}' -f [decimal]$value) }
function Row($columns) { return '| ' + ($columns -join ' | ') + ' |' }
$results = foreach ($id in @('A','B','C')) {
    $rows = @($schedules | Where-Object ID -eq $id)
    $v = $values | Where-Object ID -eq $id
    $p1 = $rows[0]
    $last = $rows[-1]
    "### $id"
    ""
    "P1 stub, first three quarters, current holiday stub: $(N $p1.PriorHolidayStub), $(N $p1.FirstThreeQuarters), $(N $p1.CurrentHolidayStub)."
    ""
    "| P | Store | Direct | U.S. wholesale | International | Sales | Product | Buy/occup. | Selling | Marketing | G&A and closing | EBIT (% sales) | Interest | Tax | Net income |"
    "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($x in $rows) {
        Row @($x.P,(N $x.Stores),(N $x.Direct),(N $x.Wholesale),(N $x.Intl),(N $x.Revenue),(N $x.Product),
            (N $x.Buying),(N $x.Selling),(N $x.Marketing),(N ([decimal]$x.GA+[decimal]$x.Closing)),
            "$(N $x.EBIT) ($(Pc $x.Margin))",(N $x.Interest),(N $x.Tax),(N $x.NI))
    }
    ""
    "| P | D&A | Capex | Working-capital investment | Net investment | Net borrowing | Owner cash flow | PV |"
    "|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($x in $rows) {
        Row @($x.P,(N $x.DA),(N $x.Capex),(N $x.WCInvestment),(N $x.NetInvestment),(N $x.Borrowing),(N $x.OwnerCF),(N $x.PV))
    }
    ""
    "| P | Receivables + prepaids | Inventory | Payables + operating accruals | Operating WC | PP&E | Lease asset | Lease liability | Funded debt | Assets | Liabilities | Equity |"
    "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    if ($id -eq 'A') {
        Row @('0',319,981,1280,20,1103,996,1112,3405,(N $opening.Assets),(N $opening.Liab),(N $opening.Equity))
    }
    foreach ($x in $rows) {
        Row @($x.P,(N ([decimal]$x.AR+[decimal]$x.Prepaid)),(N $x.Inventory),(N ([decimal]$x.AP+[decimal]$x.Accrual)),
            (N $x.WC),(N $x.PPE),(N $x.LeaseROU),(N $x.OpLease),(N $x.Debt),(N $x.Assets),(N $x.Liabilities),(N $x.Equity))
    }
    ""
    "P1/P5/P10 period-end average store counts: $($p1.StoreCount), $($rows[4].StoreCount), $($last.StoreCount). " +
    "P1/P7/P10 store trips/store: $(N $p1.StoreTrips), $(N $rows[6].StoreTrips), $(N $last.StoreTrips). " +
    "P1/P7/P10 store basket: $(Nm $p1.StoreBasket), $(Nm $rows[6].StoreBasket), $(Nm $last.StoreBasket). " +
    "P10 annual sales change: $(Pc $last.Growth)."
    ""
    "P11 sales/EBIT/interest/NOPAT/NI/net investment/net borrowing/owner CF/TV: $(N $v.TRevenue), $(N $v.TEBIT), $(N $v.TInterest), $(N $v.TNOPAT), $(N $v.TNI), $(N $v.TNetInvestment), $(N $v.TBorrow), $(N $v.TCF), $(N $v.TV)."
    "PV of explicit cash flow/TV/excess/equity value per share: $(N $v.PVForecast), $(N $v.PVTerminal), $(N $v.Excess), $(Nm $v.Value)."
    "P8 to P10 incremental modeled growth renewal: $((@($rows[7..9] | ForEach-Object { N $_.SteadyStateGrowthCapex })) -join ', ')."
    ""
}
$tail = @()
$tail += "| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Hold period 7 ratios |"
$tail += "|---|---:|---:|---:|---:|"
foreach ($row in $sens) { $tail += Row @($row.ID,(Nm $row.Minus100bp),(Nm $row.Plus100bp),(Nm $row.NoNewBorrowing),(Nm $row.HoldP7)) }
$tail += ""
$tail += "| Assumption | Lower input | Higher input | Value at lower input | Value at higher input |"
$tail += "|---|---:|---:|---:|---:|"
foreach ($row in $ranges) { $tail += Row @($row.Key,$row.LowInput,$row.HighInput,(Nm $row.LowValue),(Nm $row.HighValue)) }
$results + $tail | Set-Content -Encoding utf8 "$PSScriptRoot/02-model-tables-$suffix.md"
$results + $tail

