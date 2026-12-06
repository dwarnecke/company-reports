# Lennar model-stage period-1 timing and run-rate audit. $ millions unless noted.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$test = [decimal]1.2 + [decimal]3.4
if ($test -ne [decimal]4.6) { throw 'Decimal arithmetic self-test failed.' }

$valuationDate = [datetime]'2026-11-10'
$fiscalYearEnd = [datetime]'2026-11-30'
$daysRemaining = [decimal](($fiscalYearEnd - $valuationDate).Days)
$quarterDays = [decimal]91
$remainingFraction = $daysRemaining / $quarterDays

# Latest-quarter sourced inputs and derived annualized run rates.
$q3Revenue = [decimal]8046.119
$q3DA = [decimal]104.610 - [decimal]68.708
$q3Capex = [decimal]40.829 - [decimal]48.848
$q3Tax = [decimal]101.592
$q3Pretax = [decimal]387.079
$q3Gross = [decimal]0.158

# Q4 FY2026 guidance midpoints.
$q4Deliveries = ([decimal]22 + [decimal]23) / [decimal]2
$q4ASP = ([decimal]370 + [decimal]380) / [decimal]2
$q4HomeRevenue = $q4Deliveries * $q4ASP
$q4Gross = ([decimal]0.155 + [decimal]0.160) / [decimal]2
$q4FSEarnings = ([decimal]90 + [decimal]95) / [decimal]2

$p1 = @(
    [pscustomobject]@{ID='O1';Revenue=[decimal]31625.3;Gross=[decimal]0.165;Capex=[decimal]158.1;DA=[decimal]126.5;TaxRate=[decimal]0.25},
    [pscustomobject]@{ID='O2';Revenue=[decimal]30589.1;Gross=[decimal]0.158;Capex=[decimal]152.9;DA=[decimal]122.4;TaxRate=[decimal]0.25},
    [pscustomobject]@{ID='O3';Revenue=[decimal]26721.2;Gross=[decimal]0.145;Capex=[decimal]106.9;DA=[decimal]106.9;TaxRate=[decimal]0.25},
    [pscustomobject]@{ID='O4';Revenue=[decimal]27478.0;Gross=[decimal]0.140;Capex=[decimal]164.9;DA=[decimal]109.9;TaxRate=[decimal]0.25}
)

'P1 TIMING'
'days remaining in FY2026 Q4={0}; fraction={1:P4}; guided remaining home revenue=${2:N1}m; guided remaining deliveries={3:N3}k' -f $daysRemaining,$remainingFraction,($q4HomeRevenue*$remainingFraction),($q4Deliveries*$remainingFraction)
'RUN RATES'
'Revenue=${0:N1}; D&A=${1:N1}; capex=${2:N1}; gross={3:P2}; exact tax rate={4:P4}' -f ($q3Revenue*4),($q3DA*4),($q3Capex*4),$q3Gross,($q3Tax/$q3Pretax)
'GUIDANCE MIDPOINTS'
'Q4 home sales revenue=${0:N1}; gross={1:P2}; FS operating earnings=${2:N1}' -f $q4HomeRevenue,$q4Gross,$q4FSEarnings
'OUTCOME COMPARISONS'
'ID | Revenue | vs run rate | Gross | vs guidance | Capex | D&A | vs D&A run rate | Tax rate'
foreach ($x in $p1) {
    '{0} | {1:N1} | {2:P2} | {3:P2} | {4:P2} | {5:N1} | {6:N1} | {7:P2} | {8:P2}' -f $x.ID,$x.Revenue,($x.Revenue/($q3Revenue*4)-1),$x.Gross,($x.Gross/$q4Gross-1),$x.Capex,$x.DA,($x.DA/($q3DA*4)-1),$x.TaxRate
}
