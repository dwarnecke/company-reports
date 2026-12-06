[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ZTS Compare stage. USD millions except per-share values. The script imports
# the corrected Refute schedule, rebases calendar-year consensus to the
# valuation-date periods, and decomposes the consensus/O2 net-income gaps.

$RefutePath = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$ExpectedRefuteHash = '2EBEF6189E587361AC992A25ABE669A22C2DA586CF27B565727FF9E9E4C926B3'
$ActualRefuteHash = (Get-FileHash -LiteralPath $RefutePath -Algorithm SHA256).Hash
if ($ActualRefuteHash -ne $ExpectedRefuteHash) {
    throw "Refute script changed: expected $ExpectedRefuteHash, found $ActualRefuteHash"
}
$RefuteOutput = . $RefutePath

# Primary-source inputs available at the comparison date.
[decimal]$ValuationQuarterDays = 92
[decimal]$FutureQuarterDays = 46 # 2026-11-16 through 2026-12-31
[decimal]$FutureQ4Fraction = $FutureQuarterDays / $ValuationQuarterDays
[decimal]$FY2026RevenueGuidanceMid = 9270
[decimal]$YTD2026Revenue = 7121
[decimal]$FY2026ReportedNIGuidanceMid = 2320
[decimal]$YTD2026ReportedNI = 1883
[decimal]$Q42026Revenue = $FY2026RevenueGuidanceMid - $YTD2026Revenue
[decimal]$Q42026ReportedNI = $FY2026ReportedNIGuidanceMid - $YTD2026ReportedNI

# Fiscal-alignment recast 2025 amounts used only to seasonally place consensus.
[decimal]$FY2025RecastRevenue = 9353
[decimal]$Q42025RecastRevenue = 2259
[decimal]$FY2025RecastReportedNI = 2583
[decimal]$Q42025RecastReportedNI = 534
[decimal]$Q4RevenueShare = $Q42025RecastRevenue / $FY2025RecastRevenue
[decimal]$Q4ReportedNIShare = $Q42025RecastReportedNI / $FY2025RecastReportedNI

# MarketScreener's projected income statement, displayed 2026-11-13 and
# retrieved 2026-11-15. The page labels the historical NI and EPS as filed GAAP
# and lists separate projected NI, so the comparison uses NI and derives EPS on
# this run's fixed share count. Separately published street-adjusted EPS is not
# inserted into the GAAP comparison.
[decimal]$FY2027ConsensusRevenue = 9338
[decimal]$FY2027ConsensusNI = 2411
[decimal]$FY2028ConsensusRevenue = 9660
[decimal]$FY2028ConsensusNI = 2536
[decimal]$FY2027DisplayedEPS = 6.037
[decimal]$FY2028DisplayedEPS = 6.568
[decimal]$FY2027ConsensusEPS = $FY2027ConsensusNI / $Shares
[decimal]$FY2028ConsensusEPS = $FY2028ConsensusNI / $Shares
[decimal]$FaircurveValue20261114 = 83.75

# Rebase to twelve months ending 2027-11-15 and 2028-11-15. The first period
# gets the unelapsed half of Q4 2026 and removes the final half of Q4 2027;
# the second replaces the final half of Q4 2028 with the final half of Q4 2027.
[decimal]$P1ConsensusRevenue = ($FutureQ4Fraction * $Q42026Revenue) +
    $FY2027ConsensusRevenue - ($FutureQ4Fraction * $FY2027ConsensusRevenue * $Q4RevenueShare)
[decimal]$P2ConsensusRevenue = $FY2028ConsensusRevenue +
    ($FutureQ4Fraction * $FY2027ConsensusRevenue * $Q4RevenueShare) -
    ($FutureQ4Fraction * $FY2028ConsensusRevenue * $Q4RevenueShare)
[decimal]$P1ConsensusNI = ($FutureQ4Fraction * $Q42026ReportedNI) +
    $FY2027ConsensusNI - ($FutureQ4Fraction * $FY2027ConsensusNI * $Q4ReportedNIShare)
[decimal]$P2ConsensusNI = $FY2028ConsensusNI +
    ($FutureQ4Fraction * $FY2027ConsensusNI * $Q4ReportedNIShare) -
    ($FutureQ4Fraction * $FY2028ConsensusNI * $Q4ReportedNIShare)

[decimal]$P1ConsensusEPS = $P1ConsensusNI / $Shares
[decimal]$P2ConsensusEPS = $P2ConsensusNI / $Shares

# Corrected Refute schedules: probability-weighted and highest-probability O2.
[decimal]$P1WeightedRevenue = 0
[decimal]$P1WeightedNI = 0
[decimal]$P2WeightedRevenue = 0
[decimal]$P2WeightedNI = 0
foreach ($x in $Final) {
    [decimal]$p = $x.Scenario.Probability
    $P1WeightedRevenue += $p * $x.Rows[0].Revenue
    $P1WeightedNI += $p * $x.Rows[0].NI
    $P2WeightedRevenue += $p * $x.Rows[1].Revenue
    $P2WeightedNI += $p * $x.Rows[1].NI
}
$O2 = $Final | Where-Object { $_.Scenario.ID -eq 'O2' }
if (@($O2).Count -ne 1) { throw 'O2 lookup failed.' }
[decimal]$P1O2Revenue = $O2.Rows[0].Revenue
[decimal]$P1O2NI = $O2.Rows[0].NI
[decimal]$P2O2Revenue = $O2.Rows[1].Revenue
[decimal]$P2O2NI = $O2.Rows[1].NI

# Gap convention: consensus minus O2. Both series are on a GAAP net-income,
# fixed-share basis; no identifiable accounting or share-count basis difference
# remains. The accessible street-adjusted EPS series is kept out of this split.
[decimal]$IdentifiableBasis = 0
[decimal]$P1O2NIMargin = $P1O2NI / $P1O2Revenue
[decimal]$P2O2NIMargin = $P2O2NI / $P2O2Revenue
[decimal]$P1Gap = $P1ConsensusNI - $P1O2NI
[decimal]$P2Gap = $P2ConsensusNI - $P2O2NI
[decimal]$P1Scale = ($P1ConsensusRevenue - $P1O2Revenue) * $P1O2NIMargin
[decimal]$P2Scale = ($P2ConsensusRevenue - $P2O2Revenue) * $P2O2NIMargin
[decimal]$P1Margin = $P1Gap - $IdentifiableBasis - $P1Scale
[decimal]$P2Margin = $P2Gap - $IdentifiableBasis - $P2Scale

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal self-test failed.' }
if ([math]::Abs(($P1Gap - ($IdentifiableBasis + $P1Scale + $P1Margin))) -gt [decimal]0.000000001) {
    throw 'Period-1 gap does not add.'
}
if ([math]::Abs(($P2Gap - ($IdentifiableBasis + $P2Scale + $P2Margin))) -gt [decimal]0.000000001) {
    throw 'Period-2 gap does not add.'
}

function N([decimal]$x,[int]$d=2) { return $x.ToString("N$d") }
function Pc([decimal]$x,[int]$d=2) { return ($x*100).ToString("N$d")+'%' }

Write-Output "DECIMAL_TEST=2+3=$([decimal]2+[decimal]3)"
Write-Output "REFUTE_HASH=$ActualRefuteHash"
Write-Output "PERIOD_REBASE|FutureQ4=$(Pc $FutureQ4Fraction 4)|RevenueSeasonality=$(Pc $Q4RevenueShare 4)|ReportedNISeasonality=$(Pc $Q4ReportedNIShare 4)"
Write-Output "Q4_2026_GUIDANCE_RESIDUAL|Revenue=$(N $Q42026Revenue 3)|ReportedNI=$(N $Q42026ReportedNI 3)|FutureRevenue=$(N ($FutureQ4Fraction*$Q42026Revenue) 3)|FutureReportedNI=$(N ($FutureQ4Fraction*$Q42026ReportedNI) 3)"
Write-Output "CALENDAR_CONSENSUS_REBASED_TO_RUN_SHARES"
Write-Output "Year|Revenue|Derived EPS on run shares|GAAP NI|Q4-revenue|Q4-reported-NI"
Write-Output "2027|$(N $FY2027ConsensusRevenue 3)|$(N $FY2027ConsensusEPS 3)|$(N $FY2027ConsensusNI 3)|$(N ($FY2027ConsensusRevenue*$Q4RevenueShare) 3)|$(N ($FY2027ConsensusNI*$Q4ReportedNIShare) 3)"
Write-Output "2028|$(N $FY2028ConsensusRevenue 3)|$(N $FY2028ConsensusEPS 3)|$(N $FY2028ConsensusNI 3)|$(N ($FY2028ConsensusRevenue*$Q4RevenueShare) 3)|$(N ($FY2028ConsensusNI*$Q4ReportedNIShare) 3)"
Write-Output "OUTSIDE_EPS_INCONSISTENCY|2027Displayed=$(N $FY2027DisplayedEPS 3)|2027Derived=$(N $FY2027ConsensusEPS 6)|Difference=$(N ($FY2027DisplayedEPS-$FY2027ConsensusEPS) 6)|2028Displayed=$(N $FY2028DisplayedEPS 3)|2028Derived=$(N $FY2028ConsensusEPS 6)|Difference=$(N ($FY2028DisplayedEPS-$FY2028ConsensusEPS) 6)"
Write-Output "CONSENSUS_TABLE"
Write-Output "Period|Series|Revenue|Net income|EPS"
Write-Output "P1|Consensus-GAAP-rebased|$(N $P1ConsensusRevenue 3)|$(N $P1ConsensusNI 3)|$(N $P1ConsensusEPS 4)"
Write-Output "P1|Probability-weighted model|$(N $P1WeightedRevenue 3)|$(N $P1WeightedNI 3)|$(N ($P1WeightedNI/$Shares) 4)"
Write-Output "P1|O2 Portfolio Defense|$(N $P1O2Revenue 3)|$(N $P1O2NI 3)|$(N ($P1O2NI/$Shares) 4)"
Write-Output "P2|Consensus-GAAP-rebased|$(N $P2ConsensusRevenue 3)|$(N $P2ConsensusNI 3)|$(N $P2ConsensusEPS 4)"
Write-Output "P2|Probability-weighted model|$(N $P2WeightedRevenue 3)|$(N $P2WeightedNI 3)|$(N ($P2WeightedNI/$Shares) 4)"
Write-Output "P2|O2 Portfolio Defense|$(N $P2O2Revenue 3)|$(N $P2O2NI 3)|$(N ($P2O2NI/$Shares) 4)"
Write-Output "GAP_TABLE_CONSENSUS_MINUS_O2"
Write-Output "Period|Gap|Identifiable basis|Scale|Margin residual|Check"
Write-Output "P1|$(N $P1Gap 3)|$(N $IdentifiableBasis 3)|$(N $P1Scale 3)|$(N $P1Margin 3)|$(N ($IdentifiableBasis+$P1Scale+$P1Margin) 3)"
Write-Output "P2|$(N $P2Gap 3)|$(N $IdentifiableBasis 3)|$(N $P2Scale 3)|$(N $P2Margin 3)|$(N ($IdentifiableBasis+$P2Scale+$P2Margin) 3)"
Write-Output "MOAT_DIAGNOSTIC_REVERSE_R2"
Write-Output "ID|Capped value|Uncapped value|Effect"
for ($i=0; $i -lt $Final.Count; $i++) {
    Write-Output "$($Final[$i].Scenario.ID)|$(N $Final[$i].PerShare 6)|$(N $Stable[$i].PerShare 6)|$(N ($Stable[$i].PerShare-$Final[$i].PerShare) 6)"
}
Write-Output "Weighted|$(N $wFinal 6)|$(N $wStable 6)|$(N ($wStable-$wFinal) 6)"
Write-Output "OUTSIDE_VALUE_DIAGNOSTIC|Faircurve=$(N $FaircurveValue20261114 2)|CorrectedWeighted=$(N $wFinal 6)|Difference=$(N ($FaircurveValue20261114-$wFinal) 6)"
