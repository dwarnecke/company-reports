# NVIDIA research-stage baseline calculations.
# All monetary inputs are USD millions except per-share data; shares are millions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { return [decimal]100 * $n / $d }
function Show-Pct([decimal]$n, [decimal]$d) { return ('{0:N2}%' -f (Pct $n $d)) }

# Known-value decimal test required before material calculations.
$known = ((D '10') + (D '5')) / (D '3')
if ($known -ne (D '5')) { throw 'Decimal arithmetic test failed.' }
"Known calculation: (10 + 5) / 3 = $known [PASS]"

# TTM = FY2026 + H1 FY2027 - H1 FY2026.
$ttmInputs = [ordered]@{
    Revenue       = @((D '215938'), (D '177837'), (D '90805'))
    NetIncome      = @((D '120067'), (D '118010'), (D '45197'))
    DandA          = @((D '2843'),   (D '2124'),   (D '1280'))
    CapexPurchases = @((D '6042'),   (D '4434'),   (D '3122'))
    CapexPrincipal = @((D '101'),    (D '92'),     (D '73'))
    NetBorrowing   = @((D '0'),      (D '24896'),  (D '0'))
    GrossProfit    = @((D '153463'), (D '133299'), (D '60521'))
    OperatingIncome = @((D '130387'), (D '117270'), (D '50078'))
    EquityGainsPreTax = @((D '8918'), (D '23707'), (D '2073'))
    InventoryProvisions = @((D '4000'), (D '1600'), (D '3200'))
    AcquisitionRelatedOther = @((D '527'), (D '469'), (D '263'))
}

# Working-capital investment is the negative of the cash-flow effect of listed
# operating asset/liability changes. Order: A/R, inventory, prepaid/other assets,
# A/P, accrued/current liabilities, other long-term liabilities.
$wcEffects = [ordered]@{
    FY2026  = @((D '-15399'), (D '-11324'), (D '577'), (D '3096'), (D '5257'), (D '1844'))
    H1FY2027 = @((D '-24590'), (D '-10204'), (D '-6480'), (D '4125'), (D '8015'), (D '1970'))
    H1FY2026 = @((D '-4743'),  (D '-4880'),  (D '946'), (D '2255'), (D '3075'), (D '979'))
}

$wcInvestment = [ordered]@{}
foreach ($period in $wcEffects.Keys) {
    [decimal]$cashEffect = 0
    foreach ($v in $wcEffects[$period]) { $cashEffect += $v }
    $wcInvestment[$period] = -$cashEffect
}
$ttmWc = $wcInvestment.FY2026 + $wcInvestment.H1FY2027 - $wcInvestment.H1FY2026

"`nTTM bridge (USD millions)"
"Line | FY2026 | H1 FY2027 | H1 FY2026 | TTM"
$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $a = $ttmInputs[$line][0]; $b = $ttmInputs[$line][1]; $c = $ttmInputs[$line][2]
    $ttm[$line] = $a + $b - $c
    "$line | $a | $b | $c | $($ttm[$line])"
}
$ttm.WorkingCapitalInvestment = $ttmWc
"WorkingCapitalInvestment | $($wcInvestment.FY2026) | $($wcInvestment.H1FY2027) | $($wcInvestment.H1FY2026) | $ttmWc"

# Five-year history.
$history = @(
    [ordered]@{ FY='2022'; Revenue=(D '26914'); Gross=(D '17475'); OpIncome=(D '10041'); NetIncome=(D '9752'); DandA=(D '1174'); Capex=(D '976');  WcInv=(D '3363');  SBC=(D '2004') },
    [ordered]@{ FY='2023'; Revenue=(D '26974'); Gross=(D '15356'); OpIncome=(D '4224');  NetIncome=(D '4368'); DandA=(D '1544'); Capex=(D '1833'); WcInv=(D '2207');  SBC=(D '2709') },
    [ordered]@{ FY='2024'; Revenue=(D '60922'); Gross=(D '44301'); OpIncome=(D '32972'); NetIncome=(D '29760'); DandA=(D '1508'); Capex=(D '1069'); WcInv=(D '3722');  SBC=(D '3549') },
    [ordered]@{ FY='2025'; Revenue=(D '130497'); Gross=(D '97858'); OpIncome=(D '81453'); NetIncome=(D '72880'); DandA=(D '1864'); Capex=(D '3236'); WcInv=(D '9383');  SBC=(D '4737') },
    [ordered]@{ FY='2026'; Revenue=(D '215938'); Gross=(D '153463'); OpIncome=(D '130387'); NetIncome=(D '120067'); DandA=(D '2843'); Capex=(D '6042'); WcInv=(D '15949'); SBC=(D '6386') }
)

"`nFive-year ratios"
"FY | Gross margin | Operating margin | Net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue"
foreach ($x in $history) {
    "$($x.FY) | $(Show-Pct $x.Gross $x.Revenue) | $(Show-Pct $x.OpIncome $x.Revenue) | $(Show-Pct $x.NetIncome $x.Revenue) | $(Show-Pct $x.Capex $x.Revenue) | $(Show-Pct $x.DandA $x.Revenue) | $(Show-Pct $x.WcInv $x.Revenue) | $(Show-Pct $x.SBC $x.Revenue)"
}

"`nTTM profitability"
"Gross margin: $(Show-Pct $ttm.GrossProfit $ttm.Revenue)"
"Operating margin: $(Show-Pct $ttm.OperatingIncome $ttm.Revenue)"
"Net margin: $(Show-Pct $ttm.NetIncome $ttm.Revenue)"

# Current segment economics (segment operating income excludes unallocated items).
$segments = @(
    [ordered]@{ Period='FY2026'; Segment='Compute & Networking'; Revenue=(D '193479'); OpIncome=(D '130141') },
    [ordered]@{ Period='FY2026'; Segment='Graphics'; Revenue=(D '22459'); OpIncome=(D '9156') },
    [ordered]@{ Period='H1 FY2027'; Segment='Compute & Networking'; Revenue=(D '162850'); OpIncome=(D '116031') },
    [ordered]@{ Period='H1 FY2027'; Segment='Graphics'; Revenue=(D '14987'); OpIncome=(D '6840') }
)
"`nSegment economics"
"Period | Segment | Revenue | Segment operating income | Segment operating margin"
foreach ($s in $segments) {
    "$($s.Period) | $($s.Segment) | $($s.Revenue) | $($s.OpIncome) | $(Show-Pct $s.OpIncome $s.Revenue)"
}

# Approximate FY2026 consolidated operating ROIC. Operating capital is defined
# consistently at both year ends as operating current assets less non-interest-
# bearing current liabilities, plus net PP&E, goodwill, intangibles, and operating
# lease assets net of lease liabilities. This is not segment ROIC; R&D is expensed.
$opCapital2025 = ((D '23065') + (D '10080') + (D '3771') - (D '6310') - (D '11737')) + (D '6283') + (D '5188') + (D '807') + ((D '1793') - (D '1519'))
$opCapital2026 = ((D '38466') + (D '21403') + (D '3180') - (D '9812') - (D '21352')) + (D '10383') + (D '20832') + (D '3306') + ((D '2867') - (D '2572'))
$avgOpCapital = ($opCapital2025 + $opCapital2026) / (D '2')
$fy26TaxRate = (D '21383') / (D '141450')
$fy26Nopat = (D '130387') * ((D '1') - $fy26TaxRate)
"`nFY2026 approximate consolidated operating ROIC"
"Operating capital: FY2025 $opCapital2025; FY2026 $opCapital2026; average $avgOpCapital"
"NOPAT: operating income 130387 * (1 - effective tax rate $(Show-Pct (D '21383') (D '141450'))) = $('{0:N3}' -f $fy26Nopat)"
"Approximate ROIC: $(Show-Pct $fy26Nopat $avgOpCapital)"
"Caution: R&D is expensed; the tax rate includes non-operating items; segment assets are not disclosed."

# Owner-cash-flow bridge. SBC is not added back. Capex includes purchases plus
# principal paid for financed property/intangibles. Groq is separately identified
# other reinvestment; equity purchases are not deducted because the investment
# assets are identified for separate valuation (count once).
$ttmCapexCash = $ttm.CapexPurchases + $ttm.CapexPrincipal
$ownerCashBeforeOther = $ttm.NetIncome + $ttm.DandA - $ttmCapexCash - $ttm.WorkingCapitalInvestment + $ttm.NetBorrowing
$groqCash = (D '13000') + (D '2944')
$ownerCashAfterGroq = $ownerCashBeforeOther - $groqCash
"`nUnnormalized owner-cash-flow diagnostic (USD millions)"
"Net income $($ttm.NetIncome) + D&A $($ttm.DandA) - cash capex $ttmCapexCash - WC investment $($ttm.WorkingCapitalInvestment) + net borrowing $($ttm.NetBorrowing) = $ownerCashBeforeOther before other reinvestment"
"Less identified Groq cash reinvestment $groqCash = $ownerCashAfterGroq"
"Warning: this is not normalized; TTM net income includes $($ttm.EquityGainsPreTax) of pre-tax equity gains, whose item-specific tax is not disclosed."

# Excess assets and diluted share-count diagnostic.
$cash = D '22443'; $marketableDebt = D '34143'; $minimumCash = D '20000'; $foreignTaxUnquantified = D '1700'
$usableExcessCashDebt = $cash + $marketableDebt - $minimumCash - $foreignTaxUnquantified
$publicEquity = (D '42783') + (D '4957')
$nonmarketEquity = D '51157'
$restrictedPublicEquity = D '36934'
$spotCommon = D '24147'; $quarterDilution = D '95'; $spotDiluted = $spotCommon + $quarterDilution
"`nExcess assets and shares"
"Usable excess cash/debt securities: $cash + $marketableDebt - $minimumCash minimum cash - $foreignTaxUnquantified foreign-tax reserve = $usableExcessCashDebt"
"Public equity securities: $publicEquity (of which $restrictedPublicEquity disclosed subject to lockups)"
"Nonmarketable/equity-method securities: $nonmarketEquity"
"Derived spot diluted shares: $spotCommon common outstanding + $quarterDilution Q2 dilutive effect = $spotDiluted"

# Recheck invariants.
if ($ttm.Revenue -ne (D '302970')) { throw 'Revenue TTM recheck failed.' }
if ($ttm.NetIncome -ne (D '192880')) { throw 'Net income TTM recheck failed.' }
if ($ttmWc -ne (D '40745')) { throw 'Working-capital TTM recheck failed.' }
if ($ownerCashBeforeOther -ne (D '173244')) { throw 'Owner cash flow recheck failed.' }
"`nRechecks: revenue, net income, working capital, and owner-cash-flow arithmetic [PASS]"
