Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary inputs are RMB millions. TTM means the twelve months ended
# September 30, 2026. Inputs are transcribed from TME's 2025 Form 20-F,
# Q3 2025/Q3 2026 earnings exhibits, and H1 2025/H1 2026 interim reports.

# Audited fiscal-year inputs
$fy = @{
    Revenue        = @([decimal]27752, [decimal]28401, [decimal]32902)
    OnlineMusic    = @([decimal]17325, [decimal]21742, [decimal]26726)
    Social         = @([decimal]10427, [decimal]6659,  [decimal]6176)
    GrossProfit    = @([decimal]9795,  [decimal]12025, [decimal]14535)
    OperatingCosts = @([decimal]5018,  [decimal]4676,  [decimal]4857)
    IfrsOpProfit   = @([decimal]6059,  [decimal]8710,  [decimal]13364)
    NetAttrib      = @([decimal]4920,  [decimal]6644,  [decimal]11056)
    DA             = @([decimal]1004,  [decimal]978,   [decimal]1375)
    Capex          = @([decimal]1164,  [decimal]1032,  [decimal]1188)
    SBCExpense     = @([decimal]670,   [decimal]596,   [decimal]669)
    CFO            = @([decimal]7337,  [decimal]10275, [decimal]10231)
    Acquisitions   = @([decimal]9,     [decimal]34,    [decimal]1056)
    BoughtIntang   = @([decimal]456,   [decimal]713,   [decimal]883)
    Investments    = @([decimal]25,    [decimal]256,   [decimal]3124)
}

# Working-capital cash-flow components: AR, inventories, other operating
# assets, AP, and other operating liabilities. Positive result is a cash use.
$wcInvestment = @(
    -([decimal]-204 + [decimal]7 + [decimal]85 + [decimal]52 + [decimal]846),
    -([decimal]-539 + [decimal]-15 + [decimal]72 + [decimal]1845 + [decimal]193),
    -([decimal]-355 + [decimal]-17 + [decimal]-416 + [decimal]-783 + [decimal]538)
)

# Nine-month income/cash-flow inputs: 9M25 then 9M26.
$nineMonth = @{
    Revenue        = @([decimal]24261, [decimal]25769)
    OnlineMusic    = @([decimal]19627, [decimal]21801)
    Social         = @([decimal]4634,  [decimal]3968)
    GrossProfit    = @([decimal]10673, [decimal]11318)
    OperatingCosts = @([decimal]3610,  [decimal]4038)
    IfrsOpProfit   = @([decimal]10524, [decimal]8402)
    NetAttrib      = @([decimal]8853,  [decimal]6716)
    CFO            = @([decimal]7840,  [decimal]10396)
    DA             = @([decimal]1025,  [decimal]1273)
    SBCExpense     = @([decimal]519,   [decimal]552)
    NonIfrsAttrib  = @([decimal]7103,  [decimal]7409)
    AcqAmortAdjust = @([decimal]291,   [decimal]471)
}
$fy25NonIfrsAttrib = [decimal]9588
$fy25AcqAmortAdjust = [decimal]386

# Cash-capex estimate inputs. H1 cash purchases exclude ROU assets. Q3 is
# inferred from PP&E + ROU + intangible roll-forwards and therefore may include
# non-cash lease additions or disposals.
$h1CashCapex = @([decimal]558, [decimal]432)
$juneOperatingAssets = @([decimal]4320, [decimal]7757)
$septemberOperatingAssets = @([decimal]4302, [decimal]7491)
$h1DA = @([decimal]667, [decimal]757)
$nineMonthBoughtIntang = @([decimal]641, [decimal]357)

# September operating working-capital proxy: inventory + AR + prepayments and
# other current assets, less AP + other payables + deferred revenue.
$sep25OperatingAssets = [decimal]57 + [decimal]3682 + [decimal]3843
$sep25OperatingLiabilities = [decimal]6619 + [decimal]3269 + [decimal]3408
$sep26OperatingAssets = [decimal]96 + [decimal]3659 + [decimal]4132
$sep26OperatingLiabilities = [decimal]7098 + [decimal]4232 + [decimal]4844

# September 30, 2026 liquidity and debt inputs.
$cashAndDeposits = [decimal]51492
$currentBorrowings = [decimal]5855
$noncurrentBorrowings = [decimal]5878
$notesPayable = [decimal]10034
$currentLeaseLiabilities = [decimal]123
$noncurrentLeaseLiabilities = [decimal]206

function Get-Ttm([decimal]$fullYear, [decimal]$nineMonthsPrior, [decimal]$nineMonthsCurrent) {
    return $fullYear - $nineMonthsPrior + $nineMonthsCurrent
}

# Required arithmetic smoke test before model calculations.
$knownCheck = [decimal]2 + [decimal]3
if ($knownCheck -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Known check: 2 + 3 = $knownCheck"

$ttm = @{}
foreach ($line in @('Revenue','OnlineMusic','Social','GrossProfit','OperatingCosts','IfrsOpProfit','NetAttrib','CFO','DA','SBCExpense')) {
    $ttm[$line] = Get-Ttm $fy[$line][2] $nineMonth[$line][0] $nineMonth[$line][1]
}
$ttm['CoreOperatingIncome'] = $ttm['GrossProfit'] - $ttm['OperatingCosts']
$ttm['NonIfrsAttrib'] = Get-Ttm $fy25NonIfrsAttrib $nineMonth['NonIfrsAttrib'][0] $nineMonth['NonIfrsAttrib'][1]
$ttm['AcqAmortAdjust'] = Get-Ttm $fy25AcqAmortAdjust $nineMonth['AcqAmortAdjust'][0] $nineMonth['AcqAmortAdjust'][1]
$ttmGrossMarginPct = ([decimal]100 * $ttm['GrossProfit']) / $ttm['Revenue']
$ttmCoreOperatingMarginPct = ([decimal]100 * $ttm['CoreOperatingIncome']) / $ttm['Revenue']

$q3ImpliedCapex25 = $septemberOperatingAssets[0] - $juneOperatingAssets[0] + ($nineMonth['DA'][0] - $h1DA[0])
$q3ImpliedCapex26 = $septemberOperatingAssets[1] - $juneOperatingAssets[1] + ($nineMonth['DA'][1] - $h1DA[1])
$nineMonthCapex25 = $h1CashCapex[0] + $q3ImpliedCapex25
$nineMonthCapex26 = $h1CashCapex[1] + $q3ImpliedCapex26
$ttmCapexEstimate = Get-Ttm $fy['Capex'][2] $nineMonthCapex25 $nineMonthCapex26
$ttmBoughtIntangEstimate = Get-Ttm $fy['BoughtIntang'][2] $nineMonthBoughtIntang[0] $nineMonthBoughtIntang[1]

$sep25Nwc = $sep25OperatingAssets - $sep25OperatingLiabilities
$sep26Nwc = $sep26OperatingAssets - $sep26OperatingLiabilities
$ttmWcInvestmentProxy = $sep26Nwc - $sep25Nwc

$debtExLeases = $currentBorrowings + $noncurrentBorrowings + $notesPayable
$leaseLiabilities = $currentLeaseLiabilities + $noncurrentLeaseLiabilities
$netCashExLeases = $cashAndDeposits - $debtExLeases

Write-Output "TTM revenue: $($ttm['Revenue'])"
Write-Output "TTM online-music revenue: $($ttm['OnlineMusic'])"
Write-Output "TTM social-entertainment revenue: $($ttm['Social'])"
Write-Output "TTM IFRS operating profit: $($ttm['IfrsOpProfit'])"
Write-Output "TTM core operating income (gross profit less S&M and G&A): $($ttm['CoreOperatingIncome'])"
Write-Output ('TTM gross margin: {0:N2}%' -f $ttmGrossMarginPct)
Write-Output ('TTM core operating margin: {0:N2}%' -f $ttmCoreOperatingMarginPct)
Write-Output "TTM net profit attributable: $($ttm['NetAttrib'])"
Write-Output "TTM non-IFRS net profit attributable: $($ttm['NonIfrsAttrib'])"
Write-Output "TTM acquisition-amortization adjustment: $($ttm['AcqAmortAdjust'])"
Write-Output "TTM D&A: $($ttm['DA'])"
Write-Output "TTM SBC expense proxy: $($ttm['SBCExpense'])"
Write-Output "TTM CFO: $($ttm['CFO'])"
Write-Output "9M25/9M26 capex estimates: $nineMonthCapex25 / $nineMonthCapex26"
Write-Output "TTM capex estimate: $ttmCapexEstimate"
Write-Output "TTM bought-intangibles estimate: $ttmBoughtIntangEstimate"
Write-Output "Sep-25/Sep-26 operating NWC proxy: $sep25Nwc / $sep26Nwc"
Write-Output "TTM working-capital investment proxy: $ttmWcInvestmentProxy"
Write-Output "Sep-26 debt excluding leases: $debtExLeases"
Write-Output "Sep-26 lease liabilities: $leaseLiabilities"
Write-Output "Sep-26 net cash excluding leases: $netCashExLeases"

Write-Output 'Fiscal-year core operating income and working-capital investment:'
for ($i = 0; $i -lt 3; $i++) {
    $year = 2023 + $i
    $coreOperatingIncome = $fy['GrossProfit'][$i] - $fy['OperatingCosts'][$i]
    Write-Output "$year core operating income=$coreOperatingIncome; WC investment=$($wcInvestment[$i])"
}
