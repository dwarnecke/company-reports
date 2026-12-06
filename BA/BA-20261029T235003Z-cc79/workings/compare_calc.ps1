$ErrorActionPreference = 'Stop'

# Reuse the post-refute schedules while suppressing the refute report itself.
$null = . .\refute_calc.ps1

function Dec([object]$x) { return [decimal]$x }
function C2([decimal]$x) { return $x.ToString('0.00') }
function C3([decimal]$x) { return $x.ToString('0.000') }
function C6([decimal]$x) { return $x.ToString('0.000000') }

Write-Output ('KNOWN_TEST|100/4=' + (C6 ((Dec '100') / (Dec '4'))))
Write-Output ('PROBABILITY|sum=' + (C6 ($scenarios.I.Probability + $scenarios.C.Probability + $scenarios.D.Probability + $scenarios.R.Probability + (Dec '0.04'))))

# The reset path has no meaningful post-reset GAAP income statement. Compare the
# operating paths on their conditional 96% probability mass and show P1 including
# the pre-reset B path separately.
$operatingProbability = Dec '0.96'
$model = @{}
foreach ($periodIndex in @(0,1,2)) {
    $weightedRevenue = Dec '0'
    $weightedNi = Dec '0'
    $weightedOwner = Dec '0'
    foreach ($id in @('I','C','D','R')) {
        $p = $scenarios[$id].Probability
        $weightedRevenue += $p * $corrected[$id].Rows[$periodIndex].Revenue
        $weightedNi += $p * $corrected[$id].Rows[$periodIndex].CommonNi
        $weightedOwner += $p * $corrected[$id].Rows[$periodIndex].OwnerCash
    }
    $model[$periodIndex + 1] = @{
        Revenue = $weightedRevenue / $operatingProbability
        NI = $weightedNi / $operatingProbability
        EPS = ($weightedNi / $operatingProbability) / $auditShares
        Owner = $weightedOwner / $operatingProbability
    }
    Write-Output ('MODEL_PERIOD|P' + ($periodIndex + 1) + '|Revenue=' + (C3 $model[$periodIndex + 1].Revenue) + '|NI=' + (C3 $model[$periodIndex + 1].NI) + '|EPS=' + (C3 $model[$periodIndex + 1].EPS) + '|Owner=' + (C3 $model[$periodIndex + 1].Owner))
}

$p1AllNi = ($model[1].NI * $operatingProbability) + (Dec '0.04') * (Dec '-8933')
Write-Output ('MODEL_P1_ALL|NI=' + (C3 $p1AllNi) + '|EPS=' + (C3 ($p1AllNi / $auditShares)))

# Approximate matching twelve-month consensus windows from calendar-year annual
# estimates: P1 = 2/12 FY26 + 10/12 FY27; P2 = 2/12 FY27 + 10/12 FY28.
function Window([decimal]$first, [decimal]$second) {
    return $first * (Dec '2') / (Dec '12') + $second * (Dec '10') / (Dec '12')
}

$msRevenue = @((Dec '97085'), (Dec '110509'), (Dec '123235'))
$msNi = @((Dec '-669'), (Dec '3031'), (Dec '6304'))
$msEps = @((Dec '-0.9806'), (Dec '3.341'), (Dec '7.36'))
$sentiaRevenue = @((Dec '96840'), (Dec '109580'), (Dec '121330'))
$sentiaEps = @((Dec '-1.64'), (Dec '1.61'), (Dec '5.66'))

foreach ($period in @(1,2)) {
    $i = $period - 1
    $msR = Window $msRevenue[$i] $msRevenue[$i + 1]
    $msN = Window $msNi[$i] $msNi[$i + 1]
    $msE = Window $msEps[$i] $msEps[$i + 1]
    $sR = Window $sentiaRevenue[$i] $sentiaRevenue[$i + 1]
    $sE = Window $sentiaEps[$i] $sentiaEps[$i + 1]
    Write-Output ('CONSENSUS_WINDOW|P' + $period + '|MSRevenue=' + (C3 $msR) + '|MSNI=' + (C3 $msN) + '|MSEPS=' + (C3 $msE) + '|SentiaRevenue=' + (C3 $sR) + '|SentiaEPS=' + (C3 $sE))
    Write-Output ('CONSENSUS_GAP|P' + $period + '|MSNI=' + (C3 ($msN - $model[$period].NI)) + '|MSEPS=' + (C3 ($msE - $model[$period].EPS)) + '|SentiaEPS=' + (C3 ($sE - $model[$period].EPS)))
}

# Calendar-year rebasing runs in the opposite direction: ten months of the
# earlier model period plus two months of the next model period.
function CalendarWindow([decimal]$first, [decimal]$second) {
    return $first * (Dec '10') / (Dec '12') + $second * (Dec '2') / (Dec '12')
}
$cy27Revenue = CalendarWindow $model[1].Revenue $model[2].Revenue
$cy27Ni = CalendarWindow $model[1].NI $model[2].NI
$cy28Revenue = CalendarWindow $model[2].Revenue $model[3].Revenue
$cy28Ni = CalendarWindow $model[2].NI $model[3].NI
Write-Output ('MODEL_CALENDAR|FY2027|Revenue=' + (C3 $cy27Revenue) + '|NI=' + (C3 $cy27Ni) + '|EPS=' + (C3 ($cy27Ni / $auditShares)))
Write-Output ('MODEL_CALENDAR|FY2028|Revenue=' + (C3 $cy28Revenue) + '|NI=' + (C3 $cy28Ni) + '|EPS=' + (C3 ($cy28Ni / $auditShares)))

# One-convention-at-a-time diagnostics for outside methods.
$morningstarRate = Dec '0.086'
$weightedAtModelRate = Dec '0'
$weightedAtMorningstarRate = Dec '0'
$weightedAtAardvarkShares = Dec '0'
$weightedAtFpiShares = Dec '0'
$aardvarkShares = Dec '792.7'
$fpiShares = Dec '830.0'
foreach ($id in @('I','C','D','R')) {
    $p = $scenarios[$id].Probability
    $atModel = Value-AtRate $corrected[$id].Rows $auditRate $correctExcess
    $atMorningstar = Value-AtRate $corrected[$id].Rows $morningstarRate $correctExcess
    $atAardvarkShares = $corrected[$id].Equity / $aardvarkShares
    if ($atAardvarkShares -lt 0) { $atAardvarkShares = Dec '0' }
    $atFpiShares = $corrected[$id].Equity / $fpiShares
    if ($atFpiShares -lt 0) { $atFpiShares = Dec '0' }
    $weightedAtModelRate += $p * $atModel
    $weightedAtMorningstarRate += $p * $atMorningstar
    $weightedAtAardvarkShares += $p * $atAardvarkShares
    $weightedAtFpiShares += $p * $atFpiShares
    Write-Output ('RATE_860|'+$id+'|Model='+(C3 $atModel)+'|At8.60='+(C3 $atMorningstar)+'|Delta='+(C3 ($atMorningstar-$atModel)))
}
Write-Output ('BRIDGE_WEIGHTED|Model=' + (C3 $weightedAtModelRate) + '|At8.60=' + (C3 $weightedAtMorningstarRate) + '|RateDelta=' + (C3 ($weightedAtMorningstarRate - $weightedAtModelRate)) + '|At792.7Shares=' + (C3 $weightedAtAardvarkShares) + '|ShareDelta=' + (C3 ($weightedAtAardvarkShares - $weightedAtModelRate)) + '|At830Shares=' + (C3 $weightedAtFpiShares) + '|FpiShareDelta=' + (C3 ($weightedAtFpiShares - $weightedAtModelRate)))

# Outside-value gaps are reported as diagnostics, never applied to the DCF.
Write-Output ('OUTSIDE_GAP|Morningstar242=' + (C2 ((Dec '242') - $weightedAtModelRate)) + '|FPI139.83=' + (C2 ((Dec '139.83') - $weightedAtModelRate)) + '|Aardvark245=' + (C2 ((Dec '245') - $weightedAtModelRate)))

# Known ULA guarantee-only bound if the full $750m were paid at P1. Additional
# support is explicitly unquantified in the filing and is not included here.
$ulaDf = (Dec '1') + $auditRate
$ulaPerShare = (Dec '750') / $ulaDf / $auditShares
Write-Output ('ULA_BOUND|PV=' + (C3 ((Dec '750') / $ulaDf)) + '|PerShare=' + (C3 $ulaPerShare))
