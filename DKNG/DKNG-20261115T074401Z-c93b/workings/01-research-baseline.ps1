# DraftKings research-stage baseline calculations
# All monetary inputs are USD millions unless stated otherwise.
# Primary sources: DraftKings 2025 Form 10-K and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'n.m.' }
    return ('{0:N2}%' -f (($numerator / $denominator) * (D '100')))
}
function Money([decimal]$value) { return ('$' + ('{0:N3}' -f $value)) }

# Fiscal-year statements and non-GAAP reconciliation.
$annual = @(
    [pscustomobject]@{Year=2021; Revenue=D '1296.025'; OperatingIncome=D '-1561.617'; NetIncome=D '-1523.195'; AdjustedEBITDA=D '-676.133'; DA=D '121.138'; PPECapex=D '15.925'; Software=D '46.542'; Licenses=D '35.809'; SBC=D '683.293'; AR=D '-1.787'; Prepaids=D '-10.078'; AP=D '167.927'},
    [pscustomobject]@{Year=2022; Revenue=D '2240.461'; OperatingIncome=D '-1511.756'; NetIncome=D '-1377.987'; AdjustedEBITDA=D '-721.781'; DA=D '169.252'; PPECapex=D '32.402'; Software=D '64.030'; Licenses=D '7.213'; SBC=D '578.799'; AR=D '2.506'; Prepaids=D '-26.217'; AP=D '95.269'},
    [pscustomobject]@{Year=2023; Revenue=D '3665.393'; OperatingIncome=D '-789.225'; NetIncome=D '-802.142'; AdjustedEBITDA=D '-151.035'; DA=D '201.920'; PPECapex=D '20.902'; Software=D '80.378'; Licenses=D '12.105'; SBC=D '398.463'; AR=D '3.558'; Prepaids=D '2.451'; AP=D '103.593'},
    [pscustomobject]@{Year=2024; Revenue=D '4767.699'; OperatingIncome=D '-608.999'; NetIncome=D '-507.285'; AdjustedEBITDA=D '181.307'; DA=D '270.854'; PPECapex=D '10.176'; Software=D '95.698'; Licenses=D '14.983'; SBC=D '381.367'; AR=D '-10.116'; Prepaids=D '-26.266'; AP=D '-18.200'},
    [pscustomobject]@{Year=2025; Revenue=D '6054.525'; OperatingIncome=D '-15.817'; NetIncome=D '3.710'; AdjustedEBITDA=D '619.987'; DA=D '275.488'; PPECapex=D '15.352'; Software=D '131.154'; Licenses=D '7.956'; SBC=D '339.311'; AR=D '-57.695'; Prepaids=D '-16.423'; AP=D '132.182'}
)

# TTM bridge inputs: FY2025 + 9M2026 - 9M2025.
$fy = [ordered]@{
    Revenue=D '6054.525'; NetIncome=D '3.710'; DA=D '275.488'; PPECapex=D '15.352';
    Software=D '131.154'; Licenses=D '7.956'; SBC=D '339.311';
    AR=D '-57.695'; Prepaids=D '-16.423'; AP=D '132.182';
    DebtProceeds=D '588.116'; DebtRepayments=D '4.500'; Acquisitions=D '16.381'
}
$cytd = [ordered]@{
    Revenue=D '4418.374'; NetIncome=D '-515.260'; DA=D '229.383'; PPECapex=D '55.431';
    Software=D '113.460'; Licenses=D '2.068'; SBC=D '233.794';
    AR=D '13.797'; Prepaids=D '-18.092'; AP=D '127.675';
    DebtProceeds=D '687.819'; DebtRepayments=D '304.900'; Acquisitions=D '0'
}
$pytd = [ordered]@{
    Revenue=D '4065.332'; NetIncome=D '-132.716'; DA=D '201.486'; PPECapex=D '11.396';
    Software=D '93.432'; Licenses=D '4.343'; SBC=D '236.020';
    AR=D '-17.673'; Prepaids=D '-25.097'; AP=D '54.988';
    DebtProceeds=D '588.116'; DebtRepayments=D '3.000'; Acquisitions=D '0'
}

$ttm = [ordered]@{}
foreach ($key in $fy.Keys) { $ttm[$key] = $fy[$key] + $cytd[$key] - $pytd[$key] }

function WorkingCapitalInvestment($period) {
    # Filing cash-flow signs: positive = source of cash. Investment is the opposite.
    # Customer-reserve receivables/cash and liabilities to users are deliberately excluded.
    return -($period.AR + $period.Prepaids + $period.AP)
}

$fyWCI = WorkingCapitalInvestment ([pscustomobject]$fy)
$cytdWCI = WorkingCapitalInvestment ([pscustomobject]$cytd)
$pytdWCI = WorkingCapitalInvestment ([pscustomobject]$pytd)
$ttmWCI = $fyWCI + $cytdWCI - $pytdWCI

Write-Output 'TTM baseline bridge (USD millions)'
Write-Output ('Line | FY2025 | 9M2026 | 9M2025 | TTM')
foreach ($key in @('Revenue','NetIncome','DA','PPECapex','Software','Licenses','SBC')) {
    Write-Output (('{0} | {1} | {2} | {3} | {4}') -f $key,(Money $fy[$key]),(Money $cytd[$key]),(Money $pytd[$key]),(Money $ttm[$key]))
}
Write-Output (('Core working-capital investment | {0} | {1} | {2} | {3}') -f (Money $fyWCI),(Money $cytdWCI),(Money $pytdWCI),(Money $ttmWCI))
$fyTotalCapex = $fy.PPECapex + $fy.Software + $fy.Licenses
$cytdTotalCapex = $cytd.PPECapex + $cytd.Software + $cytd.Licenses
$pytdTotalCapex = $pytd.PPECapex + $pytd.Software + $pytd.Licenses
$ttmTotalCapex = $fyTotalCapex + $cytdTotalCapex - $pytdTotalCapex
Write-Output (('Total capital investment (PPE + software + licenses) | {0} | {1} | {2} | {3}') -f (Money $fyTotalCapex),(Money $cytdTotalCapex),(Money $pytdTotalCapex),(Money $ttmTotalCapex))
$fyNetBorrow = $fy.DebtProceeds - $fy.DebtRepayments
$cytdNetBorrow = $cytd.DebtProceeds - $cytd.DebtRepayments
$pytdNetBorrow = $pytd.DebtProceeds - $pytd.DebtRepayments
$ttmNetBorrow = $fyNetBorrow + $cytdNetBorrow - $pytdNetBorrow
Write-Output (('Net borrowing | {0} | {1} | {2} | {3}') -f (Money $fyNetBorrow),(Money $cytdNetBorrow),(Money $pytdNetBorrow),(Money $ttmNetBorrow))
Write-Output (('Acquisition cash reinvestment | {0} | {1} | {2} | {3}') -f (Money $fy.Acquisitions),(Money $cytd.Acquisitions),(Money $pytd.Acquisitions),(Money $ttm.Acquisitions))
Write-Output ''

# Policy owner-cash-flow bridge. Net income is reported rather than normalized because
# the filings do not disclose item-by-item tax effects for the candidate one-offs below.
# Capitalized software and market-access licenses are identified reinvestment in addition
# to PPE capex; cash acquisitions are also counted as other identified reinvestment.
$ownerCashBeforeNetBorrowing = $ttm.NetIncome + $ttm.DA - $ttm.PPECapex - $ttmWCI - $ttm.Software - $ttm.Licenses - $ttm.Acquisitions
$reportedOwnerCash = $ownerCashBeforeNetBorrowing + $ttmNetBorrow
Write-Output 'TTM owner-cash-flow bridge (reported, unnormalized; USD millions)'
Write-Output (('Net income {0} + D&A {1} - PPE capex {2} - core WC investment {3} - capitalized software {4} - market-access licenses {5} - acquisitions {6} = pre-borrowing owner cash {7}; + net borrowing {8} = owner cash {9}.') -f
    (Money $ttm.NetIncome),(Money $ttm.DA),(Money $ttm.PPECapex),(Money $ttmWCI),(Money $ttm.Software),(Money $ttm.Licenses),(Money $ttm.Acquisitions),(Money $ownerCashBeforeNetBorrowing),(Money $ttmNetBorrow),(Money $reportedOwnerCash))
Write-Output 'SBC is not added back.'
Write-Output ''

# Company-selected adjusted-EBITDA adjustments. Positive values are expenses added
# back; negative values are gains/income deducted. These are not automatically accepted
# as non-recurring economic items.
$oneOffFY = [ordered]@{ Transaction=D '13.213'; Litigation=D '0'; Advocacy=D '2.000'; Warrant=D '-4.747'; Other=D '-33.203' }
$oneOffCYTD = [ordered]@{ Transaction=D '0'; Litigation=D '0'; Advocacy=D '59.063'; Warrant=D '0'; Other=D '-77.831' }
$oneOffPYTD = [ordered]@{ Transaction=D '6.860'; Litigation=D '0'; Advocacy=D '0'; Warrant=D '-0.877'; Other=D '-42.626' }
Write-Output 'TTM company-selected one-off/non-operating adjustments (USD millions; + expense, - income)'
$ttmOneOffTotal = D '0'
foreach ($key in $oneOffFY.Keys) {
    $amount = $oneOffFY[$key] + $oneOffCYTD[$key] - $oneOffPYTD[$key]
    $ttmOneOffTotal += $amount
    Write-Output (('{0}: {1} + {2} - {3} = {4}') -f $key,(Money $oneOffFY[$key]),(Money $oneOffCYTD[$key]),(Money $oneOffPYTD[$key]),(Money $amount))
}
Write-Output (('Net pre-tax adjustment: {0}.') -f (Money $ttmOneOffTotal))
$amortFY = D '149.300'; $amortCYTD = D '112.700'; $amortPYTD = D '113.000'
$amortTTM = $amortFY + $amortCYTD - $amortPYTD
Write-Output (('Acquired-intangible amortization (not classified as a one-off): {0} + {1} - {2} = {3}.') -f (Money $amortFY),(Money $amortCYTD),(Money $amortPYTD),(Money $amortTTM))
Write-Output ''

Write-Output 'Five-year history and ratios (USD millions)'
Write-Output 'Year | Revenue | Operating margin | Net margin | Adj EBITDA margin | D&A % rev | PPE capex % rev | Capitalized software + licenses % rev | Core WC investment % rev | SBC % rev'
foreach ($a in $annual) {
    $wci = -($a.AR + $a.Prepaids + $a.AP)
    $otherReinvestment = $a.Software + $a.Licenses
    Write-Output (('{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9}') -f $a.Year,(Money $a.Revenue),(Pct $a.OperatingIncome $a.Revenue),(Pct $a.NetIncome $a.Revenue),(Pct $a.AdjustedEBITDA $a.Revenue),(Pct $a.DA $a.Revenue),(Pct $a.PPECapex $a.Revenue),(Pct $otherReinvestment $a.Revenue),(Pct $wci $a.Revenue),(Pct $a.SBC $a.Revenue))
}
Write-Output (('TTM | {0} | n/a | {1} | n/a | {2} | {3} | {4} | {5} | {6}') -f (Money $ttm.Revenue),(Pct $ttm.NetIncome $ttm.Revenue),(Pct $ttm.DA $ttm.Revenue),(Pct $ttm.PPECapex $ttm.Revenue),(Pct ($ttm.Software + $ttm.Licenses) $ttm.Revenue),(Pct $ttmWCI $ttm.Revenue),(Pct $ttm.SBC $ttm.Revenue))
Write-Output ''

# Product-revenue TTM bridge.
$product = [ordered]@{
    Sports = @((D '3827.091'),(D '2770.062'),(D '2475.948'))
    iGaming = @((D '1804.613'),(D '1384.153'),(D '1304.431'))
    Other = @((D '422.821'),(D '264.159'),(D '284.953'))
}
Write-Output 'TTM product revenue bridge (USD millions)'
foreach ($key in $product.Keys) {
    $v = $product[$key]
    $result = $v[0] + $v[1] - $v[2]
    Write-Output (('{0}: {1} + {2} - {3} = {4} ({5} of TTM revenue)') -f $key,(Money $v[0]),(Money $v[1]),(Money $v[2]),(Money $result),(Pct $result $ttm.Revenue))
}
Write-Output ''

# 2025 per-payer-month proxy. MUP is an average monthly count, not a cohort.
$mupMillions = D '4.0'
$mupMonths = $mupMillions * (D '12')
$gamingTaxes = D '2110.590'
$otherDirectCost = D '1189.909'
$adjSalesMarketing = D '1338.553'
$adjProductTech = D '370.260'
$adjGandA = D '425.226'
$sportsHandle = D '53553.697'
$rev2025 = D '6054.525'
Write-Output '2025 approximate unit economics per average MUP-month (USD; mix proxy, not cohort economics)'
Write-Output (('Revenue {0}; sportsbook handle {1}; gaming taxes {2}; other direct cost {3}; contribution before operating expense {4}; adjusted S&M {5}; adjusted P&T {6}; adjusted G&A {7}; adjusted EBITDA {8}') -f
    (Money ($rev2025 / $mupMonths)),(Money ($sportsHandle / $mupMonths)),(Money ($gamingTaxes / $mupMonths)),(Money ($otherDirectCost / $mupMonths)),(Money (($rev2025-$gamingTaxes-$otherDirectCost)/$mupMonths)),(Money ($adjSalesMarketing/$mupMonths)),(Money ($adjProductTech/$mupMonths)),(Money ($adjGandA/$mupMonths)),(Money ((D '619.987')/$mupMonths)))
$avgAssets = ((D '4283.725') + (D '4530.784')) / (D '2')
Write-Output (('2025 GAAP ROA proxy: net income {0} / average assets {1} = {2}') -f (Money (D '3.710')),(Money $avgAssets),(Pct (D '3.710') $avgAssets))
$usRevenue2025 = D '5895.465'
$gamingTax9M2026 = D '1609.036'
Write-Output (('2025 U.S. revenue concentration: {0} / {1} = {2}.') -f (Money $usRevenue2025),(Money $rev2025),(Pct $usRevenue2025 $rev2025))
Write-Output (('Gaming taxes as a share of revenue: 2025 {0} / {1} = {2}; 9M2026 {3} / {4} = {5}.') -f (Money $gamingTaxes),(Money $rev2025),(Pct $gamingTaxes $rev2025),(Money $gamingTax9M2026),(Money $cytd.Revenue),(Pct $gamingTax9M2026 $cytd.Revenue))
Write-Output ''

# Balance sheet and diluted-share support.
$cash = D '1100.921'
$minimumOperatingCash = D '750.000'
$excessCash = $cash - $minimumOperatingCash
$restrictedCash = D '11.402'
$userCash = D '557.020'
$equityMethodInvestments = D '46.572'
$coverShares = D '498.291090'
$optionsAndRSUs = D '47.087'
$grossDilutedShares = $coverShares + $optionsAndRSUs
Write-Output 'Balance sheet and share count'
Write-Output (('Unrestricted company cash {0} - minimum operating cash judgment {1} = excess cash {2}; excluded restricted cash {3} and cash reserved for users {4}.') -f (Money $cash),(Money $minimumOperatingCash),(Money $excessCash),(Money $restrictedCash),(Money $userCash))
Write-Output (('Equity-method investments: {0} book value (not treated as liquid excess cash).') -f (Money $equityMethodInvestments))
Write-Output (('Gross diluted Class A count: {0}m cover-page shares + {1}m options/RSUs = {2}m. Convertible-note shares excluded because notes remain debt; contingent acquisition shares excluded because conditions were unmet.') -f $coverShares,$optionsAndRSUs,$grossDilutedShares)
Write-Output ''

$convertiblePrincipal = D '945.000'
$termB1 = D '591.000'
$termB2 = D '700.000'
$grossDebt = $convertiblePrincipal + $termB1 + $termB2
Write-Output 'Debt principal maturities (USD millions)'
Write-Output (('2026 Q4 3.250; 2027 13.000; 2028 958.000; 2029 13.000; 2030 13.000; thereafter 1,235.750; total {0}.') -f (Money $grossDebt))
Write-Output (('Components: convertible notes {0}; Term B-1 {1}; Term B-2 {2}.') -f (Money $convertiblePrincipal),(Money $termB1),(Money $termB2))
Write-Output ''

$buybackCash = (D '571.500') + (D '48.100') + (D '154.218')
$buybackShares = (D '16.000') + (D '1.100') + (D '5.542')
Write-Output 'Capital allocation cross-check'
Write-Output (('Cash buybacks through 2026-09-30: {0}; shares repurchased approximately {1}m.') -f (Money $buybackCash),$buybackShares)
