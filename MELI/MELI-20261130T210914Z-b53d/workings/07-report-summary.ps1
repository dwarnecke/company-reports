$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions. Rows are in the order of the 2025 annual segment note.
$segments = @(
    ('Brazil',15201d,11406d,2075d),
    ('Mexico',6475d,4664d,1171d),
    ('Argentina',5962d,3818d,2481d),
    ('Other Countries',1255d,889d,176d)
)
$consolidatedRevenue = 28893d
$unallocatedCosts = 2702d
$publishedOperatingIncome = 3201d
$financingDebt = 5907d
$investedCapital = 10207d
$outcomes = @(
    ('Integrated Scale',.55d,2533.63d),
    ('Credit Retrenchment',.15d,2188.93d),
    ('Marketplace Erosion',.15d,140.21d),
    ('Primary Banking',.10d,3149.38d),
    ('Funding Restructuring',.05d,0d)
)
$reviewFairValue = 2057.81d

if (121d/1.10d/1.10d -ne 100d) { throw 'Decimal check failed' }
$revenueTotal=0d
$directContribution=0d
foreach ($segment in $segments) {
    $name,$latest,$prior,$contribution = $segment
    $revenueTotal += $latest
    $directContribution += $contribution
    '{0}: revenue share {1:P1}, growth {2:P1}, margin {3:P1}' -f $name,($latest/$consolidatedRevenue),($latest/$prior-1d),($contribution/$latest)
}
if ($revenueTotal -ne $consolidatedRevenue -or $directContribution-$unallocatedCosts -ne $publishedOperatingIncome) {
    throw 'The segment data do not reconcile to consolidated results'
}
'Financing debt share {0:P1}' -f ($financingDebt/$investedCapital)

$weight = 0d
$weighted = 0d
foreach ($outcome in $outcomes) {
    $name,$probability,$value=$outcome
    $weight += $probability
    $weighted += $probability*$value
    '{0}: weight {1:F2}, printed per-share value {2}' -f $name,$probability,($(if ($value -lt 5d) {'{0:F2}' -f $value} else {'{0:N0}' -f $value}))
}
if ($weight -ne 1d -or [decimal]::Round($weighted,2) -ne $reviewFairValue) {
    throw 'The outcome data do not reconcile to the reviewed value'
}
'Weighted value from reviewed outcomes {0:F4}; report display {1:N0}' -f $weighted,$weighted
