# Caterpillar model-stage period-1 comparison calculations
# Units: USD millions except percentages.

$ErrorActionPreference = 'Stop'
function D([string]$value) { return [decimal]$value }
function P([decimal]$value) { return ('{0:N2}%' -f ($value * (D '100'))) }

$selfTest = (D '100') / (D '4')
if ($selfTest -ne (D '25')) { throw 'Decimal arithmetic self-test failed.' }
"Decimal self-test: 100 / 4 = $selfTest"

# Latest-quarter annualized run rates. Q3 capex and D&A are derived as 9M26
# less 6M26; adjusted operating profit removes restructuring, then the separately
# disclosed $128 million IEEPA recovery is removed as a one-off.
$q3Revenue = D '20682'
$q3ReportedOperatingProfit = D '4214'
$q3Restructuring = D '41'
$q3IeepaRecovery = D '128'
$q3NormalizedOperatingProfit = $q3ReportedOperatingProfit + $q3Restructuring - $q3IeepaRecovery
$q3Capex = (D '3226') - (D '2162')
$q3Da = (D '1826') - (D '1211')
$q3Pretax = D '4220'
$q3Tax = D '968'

# Management described 2026 growth as mid-to-high teens. The 17% midpoint is a
# transparent translation, not a company-provided point estimate.
$fy2025Revenue = D '67589'
$guidanceGrowthMidpoint = D '0.17'
$guidanceRevenue = $fy2025Revenue * ((D '1') + $guidanceGrowthMidpoint)
$lowMarginAt60 = D '0.15'
$lowMarginAt100 = D '0.21'
$guidanceLowEndMargin = $lowMarginAt60 + (($guidanceRevenue-(D '60000'))/(D '40000'))*($lowMarginAt100-$lowMarginAt60)

"`nLatest-quarter annualized, excluding identified one-offs"
"Revenue = 20,682 * 4 = $($q3Revenue*4)"
"Operating profit = (4,214 + 41 restructuring - 128 IEEPA recovery) * 4 = $($q3NormalizedOperatingProfit*4)"
"Operating margin = $(P ($q3NormalizedOperatingProfit/$q3Revenue))"
"Capex = (3,226 9M - 2,162 6M) * 4 = $($q3Capex*4)"
"D&A = (1,826 9M - 1,211 6M) * 4 = $($q3Da*4)"
"Tax rate = 968 / 4,220 = $(P ($q3Tax/$q3Pretax))"

"`n2026 guidance translation"
"Revenue midpoint = 67,589 * (1 + 17%) = $guidanceRevenue"
"Progressive-range low end interpolated at that revenue = $(P $guidanceLowEndMargin)"
"MP&E capex guidance = 3,300 (not comparable with total capex including leased equipment)"
"Tax guidance = 23.00%"

# Period-1 model outputs from 03-model-dcf.ps1, restated here only to calculate
# comparison deltas. The DCF script remains the controlling schedule.
$period1 = @(
    [pscustomobject]@{ID='O1'; Revenue=D '90064'; Margin=(D '16290')/(D '90064'); Capex=D '5769'; DA=D '2882'; TaxRate=D '0.23'},
    [pscustomobject]@{ID='O2'; Revenue=D '87035'; Margin=(D '15327')/(D '87035'); Capex=D '5438'; DA=D '2785'; TaxRate=D '0.23'},
    [pscustomobject]@{ID='O3'; Revenue=D '86531'; Margin=(D '15222')/(D '86531'); Capex=D '5483'; DA=D '2769'; TaxRate=D '0.23'},
    [pscustomobject]@{ID='O4'; Revenue=D '82114'; Margin=(D '12540')/(D '82114'); Capex=D '3791'; DA=D '2710'; TaxRate=D '0.23'},
    [pscustomobject]@{ID='O5'; Revenue=D '74345'; Margin=(D '6032')/(D '74345'); Capex=D '2278'; DA=D '2528'; TaxRate=D '0.23'}
)

"`nPeriod-1 comparison deltas"
"ID | Revenue vs guidance | Revenue vs run rate | Margin vs guidance low end | Margin vs normalized run rate | Capex vs total run rate | D&A vs run rate"
foreach ($x in $period1) {
    "$($x.ID) | $(P ($x.Revenue/$guidanceRevenue-(D '1'))) | $(P ($x.Revenue/($q3Revenue*4)-(D '1'))) | $(P ($x.Margin-$guidanceLowEndMargin)) | $(P ($x.Margin-$q3NormalizedOperatingProfit/$q3Revenue)) | $(P ($x.Capex/($q3Capex*4)-(D '1'))) | $(P ($x.DA/($q3Da*4)-(D '1')))"
}

# Period 1 is November 10, 2026 through November 9, 2027. These quarterly/stub
# revenue components are judgments that allocate the controlling P1 scenario
# totals without counting October 1-November 9, 2026 as a future receipt.
$period1Timing = @(
    [pscustomobject]@{ID='O1'; RemainderQ4_2026=D '11350'; Q1_2027=D '21500'; Q2_2027=D '22700'; Q3_2027=D '23500'; First40DaysQ4_2027=D '11014'},
    [pscustomobject]@{ID='O2'; RemainderQ4_2026=D '11350'; Q1_2027=D '21000'; Q2_2027=D '21700'; Q3_2027=D '22100'; First40DaysQ4_2027=D '10885'},
    [pscustomobject]@{ID='O3'; RemainderQ4_2026=D '11350'; Q1_2027=D '21000'; Q2_2027=D '21600'; Q3_2027=D '21800'; First40DaysQ4_2027=D '10781'},
    [pscustomobject]@{ID='O4'; RemainderQ4_2026=D '11350'; Q1_2027=D '20000'; Q2_2027=D '20300'; Q3_2027=D '21000'; First40DaysQ4_2027=D '9464'},
    [pscustomobject]@{ID='O5'; RemainderQ4_2026=D '10500'; Q1_2027=D '18500'; Q2_2027=D '18000'; Q3_2027=D '17000'; First40DaysQ4_2027=D '10345'}
)
"`nPeriod-1 timing build"
"ID | Remainder Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | First 40 days Q4 2027 | P1 total"
foreach ($x in $period1Timing) {
    $total=$x.RemainderQ4_2026+$x.Q1_2027+$x.Q2_2027+$x.Q3_2027+$x.First40DaysQ4_2027
    "$($x.ID) | $($x.RemainderQ4_2026) | $($x.Q1_2027) | $($x.Q2_2027) | $($x.Q3_2027) | $($x.First40DaysQ4_2027) | $total"
}
