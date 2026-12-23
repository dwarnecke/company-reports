$ErrorActionPreference = 'Stop'

# Twilio FY2025 10-K and September 2026 10-Q. USD thousands, except shares.
# Input order for each row: FY25, FY24, FY23, 9M26, 9M25.
$reported = [ordered]@{
    'Revenue' = @(5067220, 4458036, 4153945, 4465532, 3701290)
    'Gross profit' = @(2478734, 2278212, 2043930, 2170640, 1816384)
    'Operating income (loss)' = @(157802, -53708, -876541, 340842, 101019)
    'Net income (loss)' = @(33834, -109403, -1015441, 1318505, 79688)
    'D&A' = @(195444, 205984, 284413, 91414, 147901)
    'Long-lived / intangible asset purchases, cash' = @(5848, 6978, 11310, 12168, 4402)
    'Capitalized software, cash' = @(51969, 51808, 39925, 47968, 37964)
    'SBC, cash flow statement' = @(600407, 616607, 675857, 432339, 446693)
    'Acquisition outlays, net' = @(61496, 0, 5770, 685, 0)
    'Divestiture receipts, net' = @(0, 0, 38194, 0, 0)
    'Restructuring expense' = @(15030, 13273, 165733, 0, 0)
    'Separately reported long-lived asset impairment' = @(1849, 0, 320504, 0, 0)
    'Prepaid network service impairment' = @(0, 0, 0, 32771, 0)
    'Loss on net assets divested, in G&A' = @(0, 0, 32277, 0, 0)
    'Equity method investment impairment' = @(80629, 0, 0, 0, 0)
    'Strategic investment impairment' = @(0, 8220, 46154, 0, 0)
    'Share of equity method investee losses' = @(101217, 108481, 121897, 77058, 72199)
    'U.S. tax valuation allowance release, income benefit' = @(0, 0, 0, 937077, 0)
    'Cash from operations' = @(1003244, 716241, 414752, 914755, 731689)
    'Cash paid for interest' = @(37578, 37904, 38389, 37516, 37571)
}

# Signed cash flow movements: AR, prepaids/other current assets, AP,
# accrued/other current liabilities, deferred revenue/customer deposits.
$workingCapital = @(
    @(-55067, 10552, -14973, 102652, 2038),
    @(-61160, -153470, -20256, 87434, 11181),
    @(-85093, -56283, 12370, -51816, 5371),
    @(-133381, 93142, -24720, 33929, -1631),
    @(-30942, 77596, -59798, 3939, 3484)
)

$dilution = @{ BasicCover = 154734032; QuarterlyEquivalentShares = 7367844; RSUsAndPSUs = 10370158; Options = 695754 }
$noteFacePerTranche = 500000
$couponRates = @(0.03625, 0.03875)
$cash = 1061531
$marketable = 1829940
$currentLiabilities = 891498
$operatingLeases = @(26583, 36811)

# FY22 through FY25, equity, cash, marketable securities, Syniverse carrying amount.
$capitalInputs = [ordered]@{
    'FY22' = @(10559042, 651752, 3503317, 699911)
    'FY23' = @(9732552, 655931, 3356064, 593582)
    'FY24' = @(7952966, 421297, 1963102, 485835)
    'FY25' = @(7821546, 682335, 1788007, 301642)
}
$actualShares = @(185975709, 181945771, 152610697, 152411346, 154749685)
$cashBuybacks = @(668751, 2334400, 868939, 448296)
$grossSharesBought = @(11292516, 36848645, 8048649, 3100000)

function Get-TrailingTotal($amounts) {
    return $amounts[0] + $amounts[3] - $amounts[4]
}

function Format-Millions($amount) {
    return '{0:N2}' -f ($amount / 1000)
}

$reported['Working-capital investment, cash use'] = foreach ($period in $workingCapital) {
    -($period | Measure-Object -Sum).Sum
}
$reported['Total cash capex, including software'] = for ($i = 0; $i -lt 5; $i++) {
    $reported['Long-lived / intangible asset purchases, cash'][$i] + $reported['Capitalized software, cash'][$i]
}
$reported['Operating cash flow less cash capex'] = for ($i = 0; $i -lt 5; $i++) {
    $reported['Cash from operations'][$i] - $reported['Total cash capex, including software'][$i]
}

'| Line | TTM to Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($line in $reported.Keys) {
    $amounts = $reported[$line]
    '| {0} | {1} | {2} | {3} | {4} |' -f $line, (Format-Millions (Get-TrailingTotal $amounts)), (Format-Millions $amounts[0]), (Format-Millions $amounts[1]), (Format-Millions $amounts[2])
}

$operatingIncome = Get-TrailingTotal $reported['Operating income (loss)']
$cashInterest = Get-TrailingTotal $reported['Cash paid for interest']
$netIncome = Get-TrailingTotal $reported['Net income (loss)']
$trailingRevenue = Get-TrailingTotal $reported['Revenue']
$coupon = $noteFacePerTranche * ($couponRates | Measure-Object -Sum).Sum
$liquidity = $cash + $marketable
$grossDebt = 2 * $noteFacePerTranche
''
'Diluted shares estimate: {0:N0}' -f ($dilution.BasicCover + $dilution.QuarterlyEquivalentShares)
'Gross outstanding award count plus cover shares: {0:N0}' -f ($dilution.BasicCover + $dilution.RSUsAndPSUs + $dilution.Options)
'Liquid assets USDm: {0}' -f (Format-Millions $liquidity)
'Net liquid assets after note face USDm: {0}' -f (Format-Millions ($liquidity - $grossDebt))
'Liquid assets over current liabilities: {0:N2}x' -f ($liquidity / $currentLiabilities)
'Liquid assets over note principal: {0:N2}x' -f ($liquidity / $grossDebt)
'Operating lease liabilities USDm: {0}' -f (Format-Millions ($operatingLeases | Measure-Object -Sum).Sum)
'Annual contractual coupon USDm: {0}' -f (Format-Millions $coupon)
'TTM EBIT over cash interest: {0:N2}x' -f ($operatingIncome / $cashInterest)
'FY25 EBIT over cash interest: {0:N2}x' -f ($reported['Operating income (loss)'][0] / $reported['Cash paid for interest'][0])
'TTM EBIT margin: {0:P2}' -f ($operatingIncome / $trailingRevenue)
'TTM net income less discrete tax release only USDm: {0}' -f (Format-Millions ($netIncome - $reported['U.S. tax valuation allowance release, income benefit'][3]))

$capital = foreach ($year in $capitalInputs.Keys) {
    $balance = $capitalInputs[$year]
    $balance[0] + $grossDebt - $balance[1] - $balance[2] - $balance[3]
}
for ($i = 1; $i -lt 4; $i++) {
    $averageCapital = ($capital[$i - 1] + $capital[$i]) / 2
    'FY{0} average capital USDm / pretax return: {1} / {2:P2}' -f (22 + $i), (Format-Millions $averageCapital), ($reported['Operating income (loss)'][3 - $i] / $averageCapital)
}
'Cash buybacks USDm: {0}' -f (Format-Millions ($cashBuybacks | Measure-Object -Sum).Sum)
'Gross shares bought, last figure rounded: {0:N0}' -f ($grossSharesBought | Measure-Object -Sum).Sum
'Net shares retired over the same interval: {0:N0} ({1:P2})' -f ($actualShares[0] - $actualShares[-1]), (1 - $actualShares[-1] / $actualShares[0])
