$ErrorActionPreference = 'Stop'

# META Stage 02 (Weigh) arithmetic.
# All monetary amounts are USD millions. Percentages are decimals.
# Valuation date: 2026-11-14.

function Pct([decimal]$x) { '{0:N2}%' -f ($x * 100) }

# Known-answer test required by the analytical policy.
$known = [decimal]100 / [decimal]4
if ($known -ne [decimal]25) { throw 'Known-answer decimal test failed.' }
Write-Output ("Known-answer test: 100 / 4 = {0}" -f $known)

# Latest reported and guided inputs.
$ttmRevenue = [decimal]241605
$ttmNetIncome = [decimal]75249
$ttmDA = [decimal]24920
$ttmCapex = [decimal]104438
$ttmWorkingCapitalInvestment = [decimal]-3773
$ttmOtherReinvestment = [decimal]5270
$ttmNetBorrowing = [decimal]51293

$ttmPreFinancingOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWorkingCapitalInvestment - $ttmOtherReinvestment
$ttmAfterBorrowingOwnerCash = $ttmPreFinancingOwnerCash + $ttmNetBorrowing

Write-Output ''
Write-Output 'TTM owner-cash bridge:'
Write-Output ("Revenue {0:N0}; NI {1:N0}; D&A {2:N0}; capex {3:N0}; WC investment {4:N0}; other reinvestment {5:N0}; net borrowing {6:N0}" -f $ttmRevenue,$ttmNetIncome,$ttmDA,$ttmCapex,$ttmWorkingCapitalInvestment,$ttmOtherReinvestment,$ttmNetBorrowing)
Write-Output ("Pre-financing owner cash {0:N0} ({1}); after net borrowing {2:N0} ({3})" -f $ttmPreFinancingOwnerCash,(Pct ($ttmPreFinancingOwnerCash/$ttmRevenue)),$ttmAfterBorrowingOwnerCash,(Pct ($ttmAfterBorrowingOwnerCash/$ttmRevenue)))

# 2026 implied revenue and capex intensity from Q3 2026 guidance.
$revenue9M = [decimal]181712
$q4RevenueLow = [decimal]73000
$q4RevenueHigh = [decimal]76000
$fyRevenueLow = $revenue9M + $q4RevenueLow
$fyRevenueHigh = $revenue9M + $q4RevenueHigh
$fyCapexLow = [decimal]135000
$fyCapexHigh = [decimal]145000
$capexIntensityLow = $fyCapexLow / $fyRevenueHigh
$capexIntensityHigh = $fyCapexHigh / $fyRevenueLow

Write-Output ''
Write-Output '2026 guidance-derived range:'
Write-Output ("FY revenue {0:N0}-{1:N0}; capex {2:N0}-{3:N0}; capex/revenue {4}-{5}" -f $fyRevenueLow,$fyRevenueHigh,$fyCapexLow,$fyCapexHigh,(Pct $capexIntensityLow),(Pct $capexIntensityHigh))

# Representative mature-period bridges for the five causal outcomes. These are
# stated judgments for the later Model stage, not values derived from market data.
$outcomes = @(
    [pscustomobject]@{Id='O1'; Name='AI Platform';       Probability=[decimal]'0.18'; NI=[decimal]'0.30'; DA=[decimal]'0.13'; Capex=[decimal]'0.18'; WC=[decimal]'0.01'; Other=[decimal]'0.02'; NetBorrowing=[decimal]'0.00'},
    [pscustomobject]@{Id='O2'; Name='Ad Flywheel';       Probability=[decimal]'0.42'; NI=[decimal]'0.28'; DA=[decimal]'0.12'; Capex=[decimal]'0.22'; WC=[decimal]'0.01'; Other=[decimal]'0.01'; NetBorrowing=[decimal]'0.00'},
    [pscustomobject]@{Id='O3'; Name='Compute Treadmill'; Probability=[decimal]'0.27'; NI=[decimal]'0.22'; DA=[decimal]'0.14'; Capex=[decimal]'0.29'; WC=[decimal]'0.01'; Other=[decimal]'0.01'; NetBorrowing=[decimal]'0.02'},
    [pscustomobject]@{Id='O4'; Name='Platform Contraction';Probability=[decimal]'0.11';NI=[decimal]'0.07'; DA=[decimal]'0.14'; Capex=[decimal]'0.25'; WC=[decimal]'0.00'; Other=[decimal]'0.01'; NetBorrowing=[decimal]'0.04'},
    [pscustomobject]@{Id='O5'; Name='Funding Rupture';    Probability=[decimal]'0.02'; NI=[decimal]'-0.10';DA=[decimal]'0.16'; Capex=[decimal]'0.18'; WC=[decimal]'0.00'; Other=[decimal]'0.00'; NetBorrowing=[decimal]'-0.03'}
)

$probabilitySum = [decimal]0
Write-Output ''
Write-Output 'Outcome bridge checks:'
foreach ($o in $outcomes) {
    $preFinancing = $o.NI + $o.DA - $o.Capex - $o.WC - $o.Other
    $afterBorrowing = $preFinancing + $o.NetBorrowing
    $probabilitySum += $o.Probability
    Write-Output ("{0} {1}: P={2}; NI {3} + D&A {4} - capex {5} - WC {6} - other {7} = pre-financing {8}; + net borrowing {9} = owner cash {10}" -f $o.Id,$o.Name,(Pct $o.Probability),(Pct $o.NI),(Pct $o.DA),(Pct $o.Capex),(Pct $o.WC),(Pct $o.Other),(Pct $preFinancing),(Pct $o.NetBorrowing),(Pct $afterBorrowing))
}

if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities sum to $probabilitySum, not 1." }
Write-Output ("Probability checksum: {0} ({1})" -f $probabilitySum,(Pct $probabilitySum))
