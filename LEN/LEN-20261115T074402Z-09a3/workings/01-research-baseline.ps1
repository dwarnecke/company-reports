$ErrorActionPreference = 'Stop'

# Lennar (LEN) research-stage calculations. Currency inputs are USD millions
# unless a row explicitly states otherwise. Filing inputs are stated here so a
# later stage can change a number and rerun every derived result.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$x, [int]$digits = 3) { return $x.ToString("N$digits", [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$x, [int]$digits = 2) { return ($x * (D '100')).ToString("N$digits", [Globalization.CultureInfo]::InvariantCulture) + '%' }

# Required arithmetic self-test.
$test = ((D '10') + (D '2')) / (D '4')
if ($test -ne (D '3')) { throw "Decimal arithmetic self-test failed: $test" }
Write-Output "DECIMAL SELF-TEST: (10 + 2) / 4 = $(F $test 0) [PASS]"

# TTM bridge: FY2025 + nine months ended 2026-08-31 - nine months ended 2025-08-31.
$ttmInputs = [ordered]@{
    Revenue =                    @((D '34186.934'), (D '22605.467'), (D '24819.325'))
    NetIncomeAttributable =      @((D '2078.179'),  (D '818.031'),   (D '1587.942'))
    DepreciationAmortization =   @((D '134.310'),   (D '104.610'),   (D '99.326'))
    Capex =                      @((D '188.629'),   (D '40.829'),    (D '103.424'))
    ShareBasedCompensation =     @((D '163.494'),   (D '117.907'),   (D '138.363'))
}

# Signed cash-flow-statement working-capital changes. A negative sum is an
# investment. This definition includes receivables, inventory, deposits and
# pre-acquisition costs, other assets, loans held for sale, and accounts payable
# and other liabilities. It excludes non-cash valuation adjustments.
$wcComponents = [ordered]@{
    FY2025 = @((D '66.764'), (D '-150.921'), (D '-1549.664'), (D '-186.071'), (D '123.733'), (D '-690.751'))
    YTD2026 = @((D '333.172'), (D '-1738.751'), (D '-794.939'), (D '-103.469'), (D '392.267'), (D '-371.236'))
    YTD2025 = @((D '-10.286'), (D '-1314.933'), (D '-1248.390'), (D '-209.892'), (D '240.394'), (D '-978.048'))
}

function SumDecimal([decimal[]]$values) {
    [decimal]$s = D '0'
    foreach ($v in $values) { $s += $v }
    return $s
}

$wcFY2025 = -(SumDecimal $wcComponents.FY2025)
$wcYTD2026 = -(SumDecimal $wcComponents.YTD2026)
$wcYTD2025 = -(SumDecimal $wcComponents.YTD2025)
$wcTTM = $wcFY2025 + $wcYTD2026 - $wcYTD2025

Write-Output "`nTTM BRIDGE (USD millions)"
Write-Output "Line | FY2025 | YTD2026 | YTD2025 | TTM"
foreach ($name in $ttmInputs.Keys) {
    $v = $ttmInputs[$name]
    $ttm = $v[0] + $v[1] - $v[2]
    Write-Output "$name | $(F $v[0]) | $(F $v[1]) | $(F $v[2]) | $(F $ttm)"
}
Write-Output "WorkingCapitalInvestment | $(F $wcFY2025) | $(F $wcYTD2026) | $(F $wcYTD2025) | $(F $wcTTM)"

# Net borrowing is new debt less repayments for term loan, revolving facility,
# warehouse facilities, senior notes, notes payable and other borrowings. Land-
# bank VIE 'inventory not owned' liabilities are not classified as debt here.
$netBorrowFY2025 = (D '1710.000') + (D '-140.648') + (D '700.000') + (D '-500.000') + (D '-57.860')
$netBorrowYTD2026 = (D '650.000') + (D '-205.861') + (D '0') + (D '-400.000') + (D '-33.853')
$netBorrowYTD2025 = (D '1140.000') + (D '-67.111') + (D '700.000') + (D '-500.000') + (D '-48.659')
$netBorrowTTM = $netBorrowFY2025 + $netBorrowYTD2026 - $netBorrowYTD2025

# Other identified reinvestment is cash contributions to unconsolidated entities
# less capital distributions. A negative value is a net capital distribution.
$otherReinvestFY2025 = (D '253.713') - (D '281.536')
$otherReinvestYTD2026 = (D '87.871') - (D '182.632')
$otherReinvestYTD2025 = (D '203.010') - (D '235.593')
$otherReinvestTTM = $otherReinvestFY2025 + $otherReinvestYTD2026 - $otherReinvestYTD2025

$niTTM = $ttmInputs.NetIncomeAttributable[0] + $ttmInputs.NetIncomeAttributable[1] - $ttmInputs.NetIncomeAttributable[2]
$daTTM = $ttmInputs.DepreciationAmortization[0] + $ttmInputs.DepreciationAmortization[1] - $ttmInputs.DepreciationAmortization[2]
$capexTTM = $ttmInputs.Capex[0] + $ttmInputs.Capex[1] - $ttmInputs.Capex[2]
$ownerCashTTM = $niTTM + $daTTM - $capexTTM - $wcTTM - $otherReinvestTTM + $netBorrowTTM

Write-Output "`nOWNER CASH BRIDGE, REPORTED/UNNORMALIZED TTM (USD millions)"
Write-Output "Net income attributable to Lennar: $(F $niTTM)"
Write-Output "+ D&A: $(F $daTTM)"
Write-Output "- capex: $(F $capexTTM)"
Write-Output "- working-capital investment: $(F $wcTTM)"
Write-Output "- other identified reinvestment (negative = distribution): $(F $otherReinvestTTM)"
Write-Output "+ net borrowing: $(F $netBorrowTTM)"
Write-Output "= owner cash flow: $(F $ownerCashTTM)"

# Five-year history. Home-sales gross margin uses home-sale revenue and cost,
# while all other ratios use consolidated revenue.
$history = @(
    [pscustomobject]@{FY=2021; Revenue=D '27130.676'; NetIncome=D '4430.111'; HomeGrossMargin=D '0.268'; DA=D '85.954'; Capex=D '65.172'; WC=D '1650.902'; SBC=D '134.621'},
    [pscustomobject]@{FY=2022; Revenue=D '33671.010'; NetIncome=D '4614.125'; HomeGrossMargin=D '0.275'; DA=D '87.075'; Capex=D '57.214'; WC=D '2321.356'; SBC=D '184.086'},
    [pscustomobject]@{FY=2023; Revenue=D '34233.366'; NetIncome=D '3938.511'; HomeGrossMargin=((D '32459.129')-(D '24900.470'))/(D '32459.129'); DA=D '110.164'; Capex=D '99.799'; WC=D '-571.536'; SBC=D '160.720'},
    [pscustomobject]@{FY=2024; Revenue=D '35441.452'; NetIncome=D '3932.533'; HomeGrossMargin=((D '33778.149')-(D '26255.353'))/(D '33778.149'); DA=D '115.528'; Capex=D '171.503'; WC=D '1997.379'; SBC=D '176.676'},
    [pscustomobject]@{FY=2025; Revenue=D '34186.934'; NetIncome=D '2078.179'; HomeGrossMargin=((D '32097.245')-(D '26423.605'))/(D '32097.245'); DA=D '134.310'; Capex=D '188.629'; WC=$wcFY2025; SBC=D '163.494'}
)

Write-Output "`nFIVE-YEAR HISTORY"
Write-Output "FY | Revenue | Net margin | Home-sale gross margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue"
foreach ($h in $history) {
    Write-Output "$($h.FY) | $(F $h.Revenue) | $(P ($h.NetIncome/$h.Revenue)) | $(P $h.HomeGrossMargin) | $(P ($h.Capex/$h.Revenue)) | $(P ($h.DA/$h.Revenue)) | $(P ($h.WC/$h.Revenue)) | $(P ($h.SBC/$h.Revenue))"
}

# FY2025 home unit economics.
$deliveries = D '82583'
$homeRevenue = D '32097.245'
$homeCost = D '26423.605'
$homeSGA = D '2678.337'
$homePretax = D '3015.252'
$grossProfit = $homeRevenue - $homeCost
Write-Output "`nFY2025 HOME UNIT ECONOMICS"
Write-Output "Deliveries: $(F $deliveries 0)"
Write-Output "Revenue/home: USD $(F (($homeRevenue*(D '1000000'))/$deliveries) 0)"
Write-Output "Cost/home: USD $(F (($homeCost*(D '1000000'))/$deliveries) 0)"
Write-Output "Gross profit/home: USD $(F (($grossProfit*(D '1000000'))/$deliveries) 0)"
Write-Output "Homebuilding SG&A/home: USD $(F (($homeSGA*(D '1000000'))/$deliveries) 0)"
Write-Output "Homebuilding pretax earnings/home (includes land/JV/other): USD $(F (($homePretax*(D '1000000'))/$deliveries) 0)"

# Five-year capital allocation, FY2021-FY2025. Repurchases/dividends use the
# cash-flow statements. Net debt borrowing uses only instruments classified as
# debt, excluding land-bank 'inventory not owned' liabilities.
$repurchases5Y = (D '1430.212') + (D '1039.309') + (D '1182.711') + (D '2256.464') + (D '1808.369')
$dividends5Y = (D '309.776') + (D '438.038') + (D '430.560') + (D '548.823') + (D '520.959')
$capex5Y = (D '65.172') + (D '57.214') + (D '99.799') + (D '171.503') + (D '188.629')
$jvReinvest5Y = ((D '408.183')-(D '362.181')) + ((D '447.401')-(D '398.423')) + ((D '201.042')-(D '99.643')) + ((D '425.562')-(D '231.096')) + ((D '253.713')-(D '281.536'))
$netDebt5Y = ((D '262.107')-(D '1159.851')-(D '195.212')+(D '13.973')) + ((D '409.067')-(D '575.000')-(D '48.079')) + ((D '28.712')-(D '1121.133')-(D '105.118')) + ((D '-232.848')-(D '553.865')-(D '43.524')) + $netBorrowFY2025
Write-Output "`nFY2021-FY2025 CAPITAL ALLOCATION (USD millions)"
Write-Output "Cash share repurchases: $(F $repurchases5Y)"
Write-Output "Cash dividends: $(F $dividends5Y)"
Write-Output "Capex: $(F $capex5Y)"
Write-Output "Net JV cash contributions less capital distributions: $(F $jvReinvest5Y)"
Write-Output "Net debt borrowing (negative = repayment): $(F $netDebt5Y)"
Write-Output "FY2025 Rausch cash acquisition: $(F (D '254.492'))"

# Segment reconciliation. The filing's performance measure is pretax earnings.
$segments = @(
    [pscustomobject]@{Name='East'; R25=D '6970.209'; R24=D '8254.602'; E25=D '703.831'; E24=D '1599.920'},
    [pscustomobject]@{Name='Central'; R25=D '7756.137'; R24=D '7875.356'; E25=D '668.055'; E24=D '1082.838'},
    [pscustomobject]@{Name='South Central'; R25=D '5604.429'; R24=D '4787.125'; E25=D '493.114'; E24=D '753.722'},
    [pscustomobject]@{Name='West'; R25=D '11909.080'; R24=D '12955.853'; E25=D '1116.257'; E24=D '1857.870'},
    [pscustomobject]@{Name='Homebuilding Other'; R25=D '26.825'; R24=D '33.490'; E25=D '33.995'; E24=D '47.902'},
    [pscustomobject]@{Name='Financial Services'; R25=D '1198.197'; R24=D '1109.263'; E25=D '612.466'; E24=D '577.184'},
    [pscustomobject]@{Name='Multifamily'; R25=D '680.627'; R24=D '411.537'; E25=D '-75.455'; E24=D '42.635'},
    [pscustomobject]@{Name='Lennar Other'; R25=D '41.430'; R24=D '14.226'; E25=D '-19.099'; E24=D '-47.967'},
    [pscustomobject]@{Name='Corporate/unallocated'; R25=D '0'; R24=D '0'; E25=D '-719.301'; E24=D '-729.196'}
)
[decimal]$sumR25=D '0'; [decimal]$sumR24=D '0'; [decimal]$sumE25=D '0'; [decimal]$sumE24=D '0'
foreach ($s in $segments) { $sumR25 += $s.R25; $sumR24 += $s.R24; $sumE25 += $s.E25; $sumE24 += $s.E24 }
Write-Output "`nSEGMENT RECONCILIATION (USD millions)"
Write-Output "Revenue FY2025/FY2024: $(F $sumR25) / $(F $sumR24)"
Write-Output "Pretax earnings FY2025/FY2024: $(F $sumE25) / $(F $sumE24)"

# Cash and debt at 2026-08-31; the October debt issuances are shown separately.
$cash = D '1426.451'
$restrictedCash = D '72.439'
$minimumOperatingCash = D '1000.000' # judgment, not a sourced fact
$excessCash = $cash - $minimumOperatingCash
$reportedDebt = (D '4297.251') + (D '1584.448')
$octoberNewDebtPrincipal = (D '300') + (D '300') + (D '40')
$proFormaDebt = $reportedDebt + $octoberNewDebtPrincipal
Write-Output "`nLIQUIDITY AND DEBT (USD millions)"
Write-Output "Unrestricted cash: $(F $cash)"
Write-Output "Restricted cash excluded: $(F $restrictedCash)"
Write-Output "Minimum operating cash judgment: $(F $minimumOperatingCash)"
Write-Output "Excess cash at 2026-08-31: $(F $excessCash)"
Write-Output "Reported debt at 2026-08-31: $(F $reportedDebt)"
Write-Output "October 2026 new debt principal: $(F $octoberNewDebtPrincipal)"
Write-Output "Pro forma debt before any use/repayment: $(F $proFormaDebt)"

# Market scale estimates: fiscal deliveries divided by calendar-year Census new
# single-family homes sold. The time and definition mismatch makes these estimates.
$census2025NewHomesSold = D '679000'
$lennarShare = $deliveries / $census2025NewHomesSold
$dhiShare = (D '84863') / $census2025NewHomesSold
$pulteShare = (D '29572') / $census2025NewHomesSold
$nvrShare = (D '21915') / $census2025NewHomesSold
Write-Output "`nAPPROXIMATE 2025 U.S. NEW-HOME SALES SHARES"
Write-Output "Lennar: $(P $lennarShare 2)"
Write-Output "D.R. Horton: $(P $dhiShare 2)"
Write-Output "PulteGroup: $(P $pulteShare 2)"
Write-Output "NVR: $(P $nvrShare 2)"

# Per-share reference for later valuation stages.
$classA = D '207876222'
$classB = D '30024017'
$economicShares = $classA + $classB
Write-Output "`nSHARES AT 2026-08-31"
Write-Output "Class A: $(F $classA 0)"
Write-Output "Class B: $(F $classB 0)"
Write-Output "Total economic shares: $(F $economicShares 0)"
Write-Output "Reported/unnormalized TTM owner cash per economic share: USD $(F (($ownerCashTTM*(D '1000000'))/$economicShares) 2)"
