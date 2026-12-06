# Compare-stage re-basing of ServiceNow consensus to the model's 2026-11-24
# annual periods. Monetary units are USD millions except EPS. All arithmetic is
# System.Decimal; the small check uses repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function N([decimal]$x) { '{0:N2}' -f [decimal]::Round($x,2) }

# Inputs: fixed security units and calendar weights.
[decimal]$shares = D '1043.011'
[decimal]$days2026 = D '37'
[decimal]$days2027 = D '328'
[decimal]$daysInYear = D '365'

# Filed nine-month 2026 actuals and S&P Global Market Intelligence consensus,
# as displayed by Simply Wall St on 2026-11-24.
[decimal]$actual9mRevenue2026 = D '11863'
[decimal]$actual9mNetIncome2026 = D '1044'
[decimal]$consRevenue2026 = D '16225'
[decimal]$consNetIncome2026 = D '1500'
[decimal]$consRevenue2027 = D '19260'
[decimal]$consNetIncome2027 = D '2255'
[decimal]$consRevenue2028 = D '22778'
[decimal]$consNetIncome2028 = D '3334'

# Corrected model P1/P2 schedules from 04-refute-audit.ps1. W5 recovery is
# zero and therefore has zero P1/P2 revenue and net income in the expectation.
$model = @(
 [pscustomobject]@{ID='W1';Prob=D '0.30';P1Rev=D '19244.765808219178082191780822';P2Rev=D '22866.372970958904109589041096';P1NI=D '2230.85284136';P2NI=D '3231.9937865350919686683017980'},
 [pscustomobject]@{ID='W2';Prob=D '0.45';P1Rev=D '18803.125041095890410958904110';P2Rev=D '21589.820181917808219178082192';P1NI=D '1846.8463515671232876712328772';P2NI=D '2509.4980802535530304316303048'},
 [pscustomobject]@{ID='W3';Prob=D '0.15';P1Rev=D '17777.985753424657534246575343';P2Rev=D '18644.367780821917808219178083';P1NI=D '882.4416672054794520547945207';P2NI=D '831.5943273273325848797351101'},
 [pscustomobject]@{ID='W4';Prob=D '0.07';P1Rev=D '16886.670465753424657534246576';P2Rev=D '16371.866823013698630136986302';P1NI=D '-1359.7656346575342465753424649';P2NI=D '-1847.4426747845925734025096573'},
 [pscustomobject]@{ID='W5';Prob=D '0.03';P1Rev=D '0';P2Rev=D '0';P1NI=D '0';P2NI=D '0'}
)

# Basis bridge: the model removes income earned on excess assets because those
# assets are added separately. This proxy annualizes Q3 2026 interest income and
# taxes it at the model rate; it is not an analyst forecast.
[decimal]$q3InterestIncome = D '69'
[decimal]$modelTaxRate = D '0.24'
[decimal]$basisProxy = $q3InterestIncome * (D '4') * ((D '1') - $modelTaxRate)

# Required repeated-multiplication check: 100 discounted twice by 10%.
[decimal]$check = D '100'
[decimal]$checkStep = (D '1') / (D '1.10')
$check *= $checkStep
$check *= $checkStep
Write-Output ('KNOWN two-period PV of 100 at 10% = {0}' -f (N $check))

[decimal]$q4Revenue2026 = $consRevenue2026 - $actual9mRevenue2026
[decimal]$q4NetIncome2026 = $consNetIncome2026 - $actual9mNetIncome2026
[decimal]$consP1Revenue = (($q4Revenue2026 * (D '4')) * $days2026 + $consRevenue2027 * $days2027) / $daysInYear
[decimal]$consP1NI = (($q4NetIncome2026 * (D '4')) * $days2026 + $consNetIncome2027 * $days2027) / $daysInYear
[decimal]$consP2Revenue = ($consRevenue2027 * $days2026 + $consRevenue2028 * $days2027) / $daysInYear
[decimal]$consP2NI = ($consNetIncome2027 * $days2026 + $consNetIncome2028 * $days2027) / $daysInYear

[decimal]$weightedP1Revenue = D '0'; [decimal]$weightedP2Revenue = D '0'
[decimal]$weightedP1NI = D '0'; [decimal]$weightedP2NI = D '0'
foreach ($c in $model) {
 $weightedP1Revenue += $c.Prob * $c.P1Rev
 $weightedP2Revenue += $c.Prob * $c.P2Rev
 $weightedP1NI += $c.Prob * $c.P1NI
 $weightedP2NI += $c.Prob * $c.P2NI
}
$w2 = $model | Where-Object ID -eq 'W2'

function Write-Series([string]$period,[string]$series,[decimal]$rev,[decimal]$ni) {
 Write-Output ('CONSENSUS {0} {1}: revenue={2}; net_income={3}; EPS={4}' -f $period,$series,(N $rev),(N $ni),(N ($ni/$shares)))
}
Write-Series 'P1 ending 2027-11-24' 'S&P consensus rebased' $consP1Revenue $consP1NI
Write-Series 'P1 ending 2027-11-24' 'Probability-weighted model' $weightedP1Revenue $weightedP1NI
Write-Series 'P1 ending 2027-11-24' 'W2 most-likely outcome' $w2.P1Rev $w2.P1NI
Write-Series 'P2 ending 2028-11-24' 'S&P consensus rebased' $consP2Revenue $consP2NI
Write-Series 'P2 ending 2028-11-24' 'Probability-weighted model' $weightedP2Revenue $weightedP2NI
Write-Series 'P2 ending 2028-11-24' 'W2 most-likely outcome' $w2.P2Rev $w2.P2NI

function Write-Gap([string]$period,[decimal]$consRev,[decimal]$consNI,[decimal]$modelRev,[decimal]$modelNI) {
 [decimal]$gap = $consNI - $modelNI
 [decimal]$scale = ($consRev - $modelRev) * ($modelNI / $modelRev)
 [decimal]$margin = $gap - $basisProxy - $scale
 [decimal]$checkGap = $basisProxy + $scale + $margin
 Write-Output ('GAP {0}: total={1}; basis={2}; scale={3}; margin={4}; add_check={5}' -f $period,(N $gap),(N $basisProxy),(N $scale),(N $margin),(N ($gap-$checkGap)))
}
Write-Gap 'P1' $consP1Revenue $consP1NI $w2.P1Rev $w2.P1NI
Write-Gap 'P2' $consP2Revenue $consP2NI $w2.P2Rev $w2.P2NI

