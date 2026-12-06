# Shift4 Payments (FOUR) research-stage calculations
# All monetary inputs are USD millions except per-share data and where noted.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { if ($d -eq 0) { return 'n/a' }; return ('{0:N2}%' -f (($n / $d) * (D '100'))) }
function F([decimal]$n) { return ('{0:N3}' -f $n) }

# Required arithmetic smoke test: decimal division must retain the expected value.
$smoke = (D '7') / (D '2')
if ($smoke -ne (D '3.5')) { throw "Decimal arithmetic smoke test failed: $smoke" }
Write-Output "Decimal smoke test: 7 / 2 = $smoke (PASS)"

# TTM = FY 2025 + nine months ended September 30, 2026 - comparable 2025 YTD.
$ttm = [ordered]@{
    'Gross revenue'                         = @((D '4180'), (D '3735'), (D '2991'))
    'Net income (consolidated)'             = @((D '147'),  (D '76'),   (D '94'))
    'Net income attributable to Shift4'     = @((D '119'),  (D '75'),   (D '79'))
    'Net income attributable to common'     = @((D '79'),   (D '28'),   (D '54'))
    'Depreciation and amortization'         = @((D '432'),  (D '403'),  (D '298'))
    'Capital expenditures'                  = @((D '234'),  (D '203'),  (D '166'))
    'Operating working-capital investment'  = @((D '6'),    (D '40'),   (D '18'))
    'Equity-based compensation'             = @((D '82'),   (D '66'),   (D '57'))
    'Capitalized customer-acquisition costs'= @((D '61'),   (D '56'),   (D '41'))
    'Residual commission buyouts'           = @((D '27'),   (D '4'),    (D '20'))
    'Sponsor-bank deposits, net'             = @((D '16'),   (D '13'),   (D '27'))
    'Net borrowing'                          = @((D '1689'), (D '983'),  (D '1863'))
    'Preferred and redeemable-NCI dividends'= @((D '40'),   (D '47'),   (D '25'))
}

Write-Output "`nTTM bridge (FY + current YTD - prior YTD)"
Write-Output ('{0,-48} {1,12} {2,12} {3,12} {4,12}' -f 'Line','FY2025','9M2026','9M2025','TTM')
foreach ($name in $ttm.Keys) {
    $v = $ttm[$name]
    $result = $v[0] + $v[1] - $v[2]
    $check = ($v[0] - $v[2]) + $v[1]
    if ($result -ne $check) { throw "TTM recheck failed for $name" }
    Write-Output ('{0,-48} {1,12:N3} {2,12:N3} {3,12:N3} {4,12:N3}' -f $name,$v[0],$v[1],$v[2],$result)
}

# The owner-cash bridge is mechanical and deliberately unnormalized.  Other
# identified reinvestment consists of capitalized customer-acquisition costs,
# residual-commission buyouts and sponsor-bank deposits.  Acquisition cash
# spending is reported separately as capital allocation, not mixed into this
# operating bridge.  SBC remains an expense in common net income and is not
# added back.
$ownerCashUnnormalized = (D '53') + (D '537') - (D '271') - (D '28') - (D '76') - (D '11') - (D '2') + (D '809')
Write-Output ("Unnormalized TTM owner-cash bridge: 53 + 537 - 271 - 28 - 76 - 11 - 2 + 809 = {0:N3}" -f $ownerCashUnnormalized)

# TTM unusual items are calculated as Q4 2025 plus Q1-Q3 2026 from Shift4's
# quarterly non-GAAP reconciliation.  Amounts are pre-tax and signs here mean
# expense (+) or gain (-).  They are research inputs, not automatic add-backs.
$ttmUnusual = [ordered]@{
    'Acquisition, restructuring and integration expense' = @((D '82'))
    'Contingent-consideration remeasurement, net expense' = @((D '2'))
    'Gain on sale of subsidiary'                           = @((D '-19'))
    'Impairment expense'                                   = @((D '9'))
    'Debt-extinguishment expense'                          = @((D '0'))
    'Investment gain'                                      = @((D '-2'))
    'Tax-receivable-agreement expense'                     = @((D '7'))
    'Foreign-exchange and other expense, net'              = @((D '25'))
}
Write-Output "`nTTM unusual items (expense positive; gain negative)"
foreach ($name in $ttmUnusual.Keys) {
    Write-Output ('{0,-56} {1,10:N3}' -f $name,$ttmUnusual[$name][0])
}

# Ordinary operating working capital is the negative of cash-flow-statement changes
# in AR + prepaid/other operating assets + inventory + AP + accrued liabilities +
# deferred revenue. It excludes capitalized customer-acquisition costs, contingent
# consideration payments, leases and settlement flows, which are separately visible.
$wcComponents = [ordered]@{
    '2025' = @((D '5'), (D '-5'), (D '0'),   (D '4'),  (D '-4'), (D '-6'))
    '9M26' = @((D '-13'),(D '-2'),(D '0'),   (D '-35'),(D '10'), (D '0'))
    '9M25' = @((D '-7'), (D '1'), (D '0'),   (D '0'),  (D '-12'),(D '0'))
    '2024' = @((D '-75'),(D '-2'),(D '0'),   (D '25'), (D '42'), (D '-15'))
    '2023' = @((D '-52.7'),(D '-6.8'),(D '7.2'),(D '14.7'),(D '2.0'),(D '-7.5'))
    '2022' = @((D '4.1'),(D '-1.5'),(D '2.8'),(D '37.3'),(D '8.1'),(D '-2.2'))
    '2021' = @((D '-120.7'),(D '-0.7'),(D '1.8'),(D '56.5'),(D '5.1'),(D '0.7'))
}
Write-Output "`nOperating working-capital calculation"
Write-Output ('{0,-8} {1,10} {2,12}' -f 'Period','Cash effect','Investment')
$wcInvestment = @{}
foreach ($period in $wcComponents.Keys) {
    [decimal]$cashEffect = 0
    foreach ($component in $wcComponents[$period]) { $cashEffect += $component }
    $investment = -$cashEffect
    $wcInvestment[$period] = $investment
    Write-Output ('{0,-8} {1,10:N3} {2,12:N3}' -f $period,$cashEffect,$investment)
}
$wcTtm = $wcInvestment['2025'] + $wcInvestment['9M26'] - $wcInvestment['9M25']
Write-Output ("TTM operating working-capital investment recheck = {0:N3}" -f $wcTtm)

# Five-year history. Cash D&A includes amounts presented in cost of sales; capex is
# equipment for lease + capitalized software + PP&E. Gross-revenue margins are
# comparable GAAP ratios but are depressed by card-network pass-through fees.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=(D '1367.5'); GRLNF=(D '529.0'); Volume=(D '46.6633'); OpIncome=(D '-49.2'); CommonNI=(D '-48.2'); DA=(D '104.4'); Capex=(D '75.1'); WC=(D '57.3'); SBC=(D '40.8')},
    [pscustomobject]@{Year=2022; Revenue=(D '1993.6'); GRLNF=(D '727.5'); Volume=(D '71.5877'); OpIncome=(D '94.7'); CommonNI=(D '75.1'); DA=(D '149.1'); Capex=(D '104.5'); WC=(D '-48.6'); SBC=(D '49.6')},
    [pscustomobject]@{Year=2023; Revenue=(D '2564.8'); GRLNF=(D '940.4'); Volume=(D '109.034'); OpIncome=(D '114.8'); CommonNI=(D '86.2'); DA=(D '214.6'); Capex=(D '136.0'); WC=(D '43.1'); SBC=(D '57.4')},
    [pscustomobject]@{Year=2024; Revenue=(D '3331'); GRLNF=(D '1355'); Volume=(D '165'); OpIncome=(D '247'); CommonNI=(D '230'); DA=(D '297'); Capex=(D '173'); WC=(D '25'); SBC=(D '65')},
    [pscustomobject]@{Year=2025; Revenue=(D '4180'); GRLNF=(D '1981'); Volume=(D '209'); OpIncome=(D '351'); CommonNI=(D '79'); DA=(D '432'); Capex=(D '234'); WC=(D '6'); SBC=(D '82')}
)
Write-Output "`nFive-year history and ratios"
Write-Output ('{0,4} {1,10} {2,10} {3,9} {4,9} {5,10} {6,10} {7,9} {8,9} {9,12}' -f 'Year','Revenue','GRLNF','Op mar','Net mar','Capex/rev','D&A/rev','WC/rev','SBC/rev','GRLNF/vol')
foreach ($h in $history) {
    # Volume input is USD billions and GRLNF is USD millions. The quotient /10 is bps.
    $yieldBps = ($h.GRLNF / $h.Volume) / (D '0.1')
    Write-Output ('{0,4} {1,10:N1} {2,10:N1} {3,9} {4,9} {5,10} {6,10} {7,9} {8,9} {9,12:N2}' -f $h.Year,$h.Revenue,$h.GRLNF,(Pct $h.OpIncome $h.Revenue),(Pct $h.CommonNI $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.WC $h.Revenue),(Pct $h.SBC $h.Revenue),$yieldBps)
}

# Global Blue FY2025 unit-economics indicators.  These are revenue per
# transaction, not contribution margins, because direct cost by transaction is
# not disclosed.
$tfsRevenueEur = D '384.5'
$tfsTransactions = D '41'
$paymentsRevenueEur = D '93.178'
$paymentsTransactions = D '43'
Write-Output "`nGlobal Blue disclosed unit-revenue indicators"
Write-Output ("TFS revenue EUR {0:N3}m / {1:N3}m transactions = EUR {2:N3} per transaction" -f $tfsRevenueEur,$tfsTransactions,($tfsRevenueEur/$tfsTransactions))
Write-Output ("Payments revenue EUR {0:N3}m / {1:N3}m transactions = EUR {2:N3} per transaction" -f $paymentsRevenueEur,$paymentsTransactions,($paymentsRevenueEur/$paymentsTransactions))

# September 2026 acquired-asset intensity.
$goodwill = D '2739'
$intangibles = D '2764'
$totalAssets = D '9470'
Write-Output ("Goodwill + intangibles: {0:N3}; share of assets: {1}" -f ($goodwill+$intangibles),(Pct ($goodwill+$intangibles) $totalAssets))

# Capital structure at September/October 2026.
$debtPrincipal = D '5539'
$cash = D '1242'
$minimumOperatingCash = D '500'
$excessCash = $cash - $minimumOperatingCash
$netDebtAfterExcess = $debtPrincipal - $excessCash
$coverShares = D '74.943944'
$unvestedAwards = D '2.897424'
$fullyDilutedCommon = $coverShares + $unvestedAwards
$preferredShares = D '10.253296'
$preferredMinConversion = $preferredShares * (D '0.9780')
$preferredMaxConversion = $preferredShares * (D '1.2224')
Write-Output "`nCapital structure checks"
Write-Output ("Cash {0:N3} - minimum operating cash {1:N3} = excess cash {2:N3}" -f $cash,$minimumOperatingCash,$excessCash)
Write-Output ("Debt principal {0:N3} - excess cash {1:N3} = net debt after excess cash {2:N3}" -f $debtPrincipal,$excessCash,$netDebtAfterExcess)
Write-Output ("Cover shares {0:N6} + unvested awards {1:N6} = fully diluted common {2:N6}" -f $coverShares,$unvestedAwards,$fullyDilutedCommon)
Write-Output ("Preferred conversion range: {0:N6} to {1:N6} common shares (do not combine with subtracting preferred claim)" -f $preferredMinConversion,$preferredMaxConversion)

# Repeated-addition discount-factor test required by policy (illustrative only; no DCF here).
$factor = D '1'
$rate = D '0.10'
1..5 | ForEach-Object { $factor = $factor * ((D '1') + $rate) }
Write-Output ("Repeated-decimal factor check: 1.10^5 = {0}" -f $factor)
