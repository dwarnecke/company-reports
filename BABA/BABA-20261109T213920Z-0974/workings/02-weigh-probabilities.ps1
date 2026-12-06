# Alibaba Group Holding Limited (BABA) weigh-stage calculations
# Units are RMB millions unless stated. Outcome ranges are research-stage
# assumptions, not DCF schedules or fair values.

$ErrorActionPreference = 'Stop'

function D([string]$s) { return [decimal]::Parse($s, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n,[decimal]$d) { return $n / $d * (D '100') }

# Required known-value test.
$known = (D '7.5') + (D '2.5')
if ($known -ne (D '10.0')) { throw 'Decimal arithmetic sanity check failed' }
"Known decimal test: 7.5 + 2.5 = $known (expected 10.0)"

# Research-stage baseline from 01-research-baseline.ps1.
$ttmRevenue = D '1044971'
$ttmCommonNI = D '73325'
$ttmDALike = D '51899'
$ttmCapex = D '155065'
$ttmWCInvestment = D '15775'
$ttmNetBorrowing = D '46750'
$ttmPreBorrowOwnerCash = $ttmCommonNI + $ttmDALike - $ttmCapex - $ttmWCInvestment
$ttmPolicyOwnerCash = $ttmPreBorrowOwnerCash + $ttmNetBorrowing

"`nTTM owner-cash starting point"
'Pre-borrowing owner cash                         {0,15:N0}' -f $ttmPreBorrowOwnerCash
'Pre-borrowing owner-cash margin                  {0,14:N4}%' -f (Pct $ttmPreBorrowOwnerCash $ttmRevenue)
'Policy owner cash after net borrowing            {0,15:N0}' -f $ttmPolicyOwnerCash
'Policy owner-cash margin                         {0,14:N4}%' -f (Pct $ttmPolicyOwnerCash $ttmRevenue)
'TTM capex/revenue                                {0,14:N4}%' -f (Pct $ttmCapex $ttmRevenue)

# Comparable crude annual bridges. They use the same filing-defined D&A-like
# amount and exclude net borrowing and separately identified other reinvestment.
$history = @(
    [pscustomobject]@{FY=2022; Revenue=(D '853062'); NI=(D '61959'); DA=(D '48065'); Capex=(D '53309'); WCInv=(D '18150'); Other=(D '18228')},
    [pscustomobject]@{FY=2023; Revenue=(D '868687'); NI=(D '72509'); DA=(D '46938'); Capex=(D '34330'); WCInv=(D '-13482'); Other=(D '0')},
    [pscustomobject]@{FY=2024; Revenue=(D '941168'); NI=(D '79741'); DA=(D '44504'); Capex=(D '32087'); WCInv=(D '13749'); Other=(D '0')},
    [pscustomobject]@{FY=2025; Revenue=(D '996347'); NI=(D '129470'); DA=(D '42459'); Capex=(D '85972'); WCInv=(D '23988'); Other=(D '0')},
    [pscustomobject]@{FY=2026; Revenue=(D '1023670'); NI=(D '105904'); DA=(D '47118'); Capex=(D '126063'); WCInv=(D '22547'); Other=(D '0')}
)
"`nCrude historical pre-borrowing owner-cash margins"
foreach ($h in $history) {
    $oc = $h.NI + $h.DA - $h.Capex - $h.WCInv - $h.Other
    '{0}: owner cash {1,12:N0}; margin {2,8:N2}%' -f $h.FY,$oc,(Pct $oc $h.Revenue)
}

# Evidence checks used to size the candidate paths.
$aiPlan = D '380000'
$aiSpentThroughJune = D '190000'
$juneCloudRevenue = D '48437'
$juneCloudEBITA = D '5628'
$placementShares = D '710000000'
$postPlacementIssued = D '19901959514'
"`nEvidence ratios"
'AI plan spent through June                       {0,14:N2}%' -f (Pct $aiSpentThroughJune $aiPlan)
'June cloud adjusted-EBITA margin                 {0,14:N2}%' -f (Pct $juneCloudEBITA $juneCloudRevenue)
'August placement / post-placement shares         {0,14:N2}%' -f (Pct $placementShares $postPlacementIssued)

# Unconditional subjective probabilities chosen from the primary evidence.
$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='AI Flywheel'; Probability=(D '0.20'); Growth13='8% to 12%'; Growth46='8% to 12%'; Growth710='6% to 9%'; P13Pre='-4% to 1%'; P13Policy='-2% to 2%'; P46='5% to 8%'; P710='9% to 12%'},
    [pscustomobject]@{ID='O2'; Name='Cloud Utility'; Probability=(D '0.37'); Growth13='5% to 8%'; Growth46='5% to 8%'; Growth710='3% to 6%'; P13Pre='-3% to 1%'; P13Policy='-1% to 2%'; P46='3% to 6%'; P710='5% to 8%'},
    [pscustomobject]@{ID='O3'; Name='Commerce Retrenchment'; Probability=(D '0.24'); Growth13='-1% to 3%'; Growth46='1% to 4%'; Growth710='2% to 5%'; P13Pre='-2% to 3%'; P13Policy='0% to 4%'; P46='6% to 9%'; P710='7% to 10%'},
    [pscustomobject]@{ID='O4'; Name='Capital Spiral'; Probability=(D '0.17'); Growth13='2% to 6%'; Growth46='1% to 5%'; Growth710='0% to 4%'; P13Pre='-6% to -2%'; P13Policy='-4% to 0%'; P46='-4% to 1%'; P710='0% to 4%'},
    [pscustomobject]@{ID='O5'; Name='Claim Failure'; Probability=(D '0.02'); Growth13='not determinative'; Growth46='not determinative'; Growth710='not determinative'; P13Pre='not determinative'; P13Policy='<=0% distributable'; P46='<=0% distributable'; P710='<=0% distributable'}
)

$probabilitySum = D '0'
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) {
    throw "Probabilities sum to $probabilitySum, not 1"
}

"`nOutcome probability and owner-cash-margin assumptions"
'ID  Name                    Prob.   P1-3 pre-borrow  P1-3 policy  P4-6 policy  P7-10 policy'
foreach ($o in $outcomes) {
    '{0,-3} {1,-23} {2,6:N2}%  {3,-16} {4,-12} {5,-12} {6,-15}' -f $o.ID,$o.Name,($o.Probability*(D '100')),$o.P13Pre,$o.P13Policy,$o.P46,$o.P710
}
'Probability sum                                  {0,14:N12}' -f $probabilitySum

"`nRevenue-growth assumptions (CAGR within each period block)"
'ID  P1-3           P4-6           P7-10'
foreach ($o in $outcomes) {
    '{0,-3} {1,-14} {2,-14} {3,-18}' -f $o.ID,$o.Growth13,$o.Growth46,$o.Growth710
}

# Named 12-month periods start at the valuation date, not fiscal year-ends.
$valuationDate = [datetime]'2026-11-09'
"`nPeriod end dates"
1..10 | ForEach-Object { 'P{0,-2} {1:yyyy-MM-dd}' -f $_,$valuationDate.AddYears($_) }
"All probability and baseline checks passed."
