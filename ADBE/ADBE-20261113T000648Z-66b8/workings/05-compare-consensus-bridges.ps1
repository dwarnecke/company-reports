# Adobe compare-stage calculations.
# All monetary values are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$text) { [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$value) { $value.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function FP([decimal]$value) { ((D '100') * $value).ToString('N2', [Globalization.CultureInfo]::InvariantCulture) + '%' }

$decimalTest = (D '1.25') + (D '2.75')
if ($decimalTest -ne (D '4.00')) { throw 'Decimal arithmetic test failed.' }

# Load the independently re-entered and corrected refute-stage schedules.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$baseRate = $r
$baseResults = $results
$baseWeighted = $fullyCorrectedWeighted

# Consensus inputs. QDD publishes adjusted/non-GAAP fiscal EPS; that basis is
# established by its FY2026 estimate matching Adobe's non-GAAP guidance.
$qddFy27Revenue = D '29030'
$qddFy27AdjustedEps = D '27.56'
$qddFy28Revenue = D '31145'
$qddFy28AdjustedEps = D '30.34'
$q4GuidanceRevenue = ((D '6800') + (D '6850')) / (D '2')
$q4GuidanceAdjustedEps = ((D '6.30') + (D '6.35')) / (D '2')
$remainingQ4Fraction = (D '15') / (D '91')
$fy27InPeriod1Fraction = (D '350') / (D '365')
$fy27InPeriod2Fraction = (D '15') / (D '365')
$fy28InPeriod2Fraction = (D '350') / (D '365')

$consensus = @(
    [pscustomobject]@{
        Period = 'P1'; EndDate = '2027-11-12'
        Revenue = $q4GuidanceRevenue * $remainingQ4Fraction + $qddFy27Revenue * $fy27InPeriod1Fraction
        AdjustedNi = $shares * ($q4GuidanceAdjustedEps * $remainingQ4Fraction + $qddFy27AdjustedEps * $fy27InPeriod1Fraction)
    },
    [pscustomobject]@{
        Period = 'P2'; EndDate = '2028-11-12'
        Revenue = $qddFy27Revenue * $fy27InPeriod2Fraction + $qddFy28Revenue * $fy28InPeriod2Fraction
        AdjustedNi = $shares * ($qddFy27AdjustedEps * $fy27InPeriod2Fraction + $qddFy28AdjustedEps * $fy28InPeriod2Fraction)
    }
)
foreach ($c in $consensus) {
    $c | Add-Member -NotePropertyName AdjustedEps -NotePropertyValue ($c.AdjustedNi / $shares)
}

# Corrected model P1/P2: restore the after-tax income earned on operating cash.
$modelComparisons = @()
for ($i = 0; $i -lt 2; $i++) {
    [decimal]$weightedRevenue = D '0'
    [decimal]$weightedNi = D '0'
    foreach ($z in $baseResults) {
        $periodNi = $z.Rows[$i].Ni + $operatingCashInterest * ((D '1') - $taxRates[$i])
        $weightedRevenue += $z.P * $z.Rows[$i].Rev
        $weightedNi += $z.P * $periodNi
    }
    $w2 = $baseResults | Where-Object ID -eq 'W2'
    $w2Ni = $w2.Rows[$i].Ni + $operatingCashInterest * ((D '1') - $taxRates[$i])
    $modelComparisons += [pscustomobject]@{
        Period = "P$($i + 1)"
        WeightedRevenue = $weightedRevenue
        WeightedNi = $weightedNi
        WeightedEps = $weightedNi / $shares
        W2Revenue = $w2.Rows[$i].Rev
        W2Ni = $w2Ni
        W2Eps = $w2Ni / $shares
    }
}

# Adobe's FY2026 guidance midpoint supplies the only primary future bridge
# between GAAP and adjusted EPS. It is used as a proxy, not as FY2027/28 fact.
$fy26GaapEpsMid = ((D '18.12') + (D '18.17')) / (D '2')
$fy26AdjustedEpsMid = ((D '24.45') + (D '24.50')) / (D '2')
$fy26BasisEps = $fy26AdjustedEpsMid - $fy26GaapEpsMid
$q4GaapEpsMid = ((D '4.65') + (D '4.70')) / (D '2')
$q4AdjustedEpsMid = ((D '6.30') + (D '6.35')) / (D '2')
$q4BasisEps = $q4AdjustedEpsMid - $q4GaapEpsMid

$gaps = @()
for ($i = 0; $i -lt 2; $i++) {
    $c = $consensus[$i]
    $m = $modelComparisons[$i]
    $basisEps = if ($i -eq 0) {
        $q4BasisEps * $remainingQ4Fraction + $fy26BasisEps * $fy27InPeriod1Fraction
    } else {
        $fy26BasisEps * ($fy27InPeriod2Fraction + $fy28InPeriod2Fraction)
    }
    $basis = $basisEps * $shares
    $gap = $c.AdjustedNi - $m.W2Ni
    $w2NetMargin = $m.W2Ni / $m.W2Revenue
    $scale = ($c.Revenue - $m.W2Revenue) * $w2NetMargin
    $margin = $gap - $basis - $scale
    if ([math]::Abs([double](($basis + $scale + $margin) - $gap)) -gt .000001) { throw 'Gap bridge failed.' }
    $gaps += [pscustomobject]@{
        Period = $c.Period; Gap = $gap; Basis = $basis; Scale = $scale; Margin = $margin
        BasisEps = $basisEps; W2NetMargin = $w2NetMargin
    }
}

function Get-OperatingCashInterestPerShare([decimal]$rate) {
    [decimal]$pv = D '0'
    [decimal]$df = D '1'
    for ($i = 0; $i -lt 10; $i++) {
        $df /= (D '1') + $rate
        $pv += $operatingCashInterest * ((D '1') - $taxRates[$i]) * $df
    }
    $pv += ($operatingCashInterest * ((D '1') - $taxRates[9]) / $rate) * $df
    return $pv / $shares
}

function Get-ValuesAtRate([decimal]$rate) {
    $savedRate = $r
    $r = $rate
    $cashInterestPerShare = Get-OperatingCashInterestPerShare $rate
    $values = @()
    [decimal]$weighted = D '0'
    foreach ($o in $outcomes) {
        $z = Recompute $o $false
        $value = $z.Correct + $cashInterestPerShare
        $values += [pscustomobject]@{ID=$z.ID; P=$z.P; Value=$value}
        $weighted += $z.P * $value
    }
    $r = $savedRate
    return [pscustomobject]@{Rate=$rate; Values=$values; Weighted=$weighted}
}

$stoxaRateBridge = Get-ValuesAtRate (D '.0980')
$mchRateBridge = Get-ValuesAtRate (D '.0900')

# Change only terminal cash reinvestment so terminal cash-flow RONIC is 25%,
# Stoxa's base convention, while preserving each explicit schedule and outcome g.
$terminalRonicTarget = D '.25'
$terminalRonicValues = @()
[decimal]$terminalRonicWeighted = D '0'
foreach ($z in $baseResults) {
    $o = $outcomes | Where-Object ID -eq $z.ID
    if ($o.G -eq (D '0')) {
        $newValue = $z.FullyCorrected
    } else {
        $last = $z.Rows[9]
        $tRevenue = $last.Rev * ((D '1') + $o.G)
        $tEbit = $tRevenue * $o.Margin[9]
        $tNopat = $tEbit * ((D '1') - $taxRates[9])
        $tNetInvestment = $o.G * $tNopat / $terminalRonicTarget
        $tNetBorrowing = $L * $tNetInvestment
        $afterTaxInterestRate = $interestRates[9] * ((D '1') - $taxRates[9])
        $growingCashBeforeInterest = $tNopat - $tNetInvestment + $tNetBorrowing
        $growingComponent = $growingCashBeforeInterest - $afterTaxInterestRate * ($tNetBorrowing / $o.G)
        $constantComponent = -$afterTaxInterestRate * ($last.Debt - ($tNetBorrowing / $o.G))
        $terminalValue = $growingComponent / ($baseRate - $o.G) + $constantComponent / $baseRate
        $equityValue = $z.Pv + $terminalValue * $last.Df + $excessAssets + $operatingCashInterestEquityValue
        $newValue = $equityValue / $shares
    }
    $terminalRonicValues += [pscustomobject]@{ID=$z.ID; P=$z.P; Value=$newValue}
    $terminalRonicWeighted += $z.P * $newValue
}

$stoxaShares = D '389'
$stoxaShareCountWeighted = $baseWeighted * $shares / $stoxaShares

Write-Output "Decimal test: 1.25 + 2.75 = $(F2 $decimalTest) [PASS]"
Write-Output "Base corrected weighted value: $(F2 $baseWeighted)"
Write-Output "FY2026 adjusted-to-GAAP EPS basis midpoint: $(F2 $fy26BasisEps); Q4 basis: $(F2 $q4BasisEps)"
Write-Output ''
Write-Output 'CONSENSUS AND MODEL (USD millions except EPS)'
for ($i = 0; $i -lt 2; $i++) {
    $c = $consensus[$i]; $m = $modelComparisons[$i]
    Write-Output "$($c.Period) $($c.EndDate) QDD adjusted: revenue $(F2 $c.Revenue), NI $(F2 $c.AdjustedNi), EPS $(F2 $c.AdjustedEps)"
    Write-Output "$($c.Period) probability-weighted GAAP: revenue $(F2 $m.WeightedRevenue), NI $(F2 $m.WeightedNi), EPS $(F2 $m.WeightedEps)"
    Write-Output "$($c.Period) W2 GAAP: revenue $(F2 $m.W2Revenue), NI $(F2 $m.W2Ni), EPS $(F2 $m.W2Eps)"
}
Write-Output ''
Write-Output 'GAP BRIDGES (consensus adjusted NI less W2 GAAP NI)'
foreach ($g in $gaps) {
    Write-Output "$($g.Period): gap $(F2 $g.Gap) = basis $(F2 $g.Basis) + scale $(F2 $g.Scale) + margin $(F2 $g.Margin); W2 margin $(FP $g.W2NetMargin); basis EPS $(F2 $g.BasisEps)"
}
Write-Output ''
Write-Output 'OUTSIDE-METHOD ONE-CONVENTION BRIDGES'
foreach ($bridge in @($stoxaRateBridge, $mchRateBridge)) {
    Write-Output "Rate $(FP $bridge.Rate): weighted $(F2 $bridge.Weighted), effect $(F2 ($bridge.Weighted-$baseWeighted))"
    foreach ($v in $bridge.Values) {
        $base = $baseResults | Where-Object ID -eq $v.ID
        Write-Output "  $($v.ID): $(F2 $v.Value), effect $(F2 ($v.Value-$base.FullyCorrected))"
    }
}
Write-Output "Terminal RONIC 25%: weighted $(F2 $terminalRonicWeighted), effect $(F2 ($terminalRonicWeighted-$baseWeighted))"
foreach ($v in $terminalRonicValues) {
    $base = $baseResults | Where-Object ID -eq $v.ID
    Write-Output "  $($v.ID): $(F2 $v.Value), effect $(F2 ($v.Value-$base.FullyCorrected))"
}
Write-Output "Share count 389.0: weighted $(F2 $stoxaShareCountWeighted), effect $(F2 ($stoxaShareCountWeighted-$baseWeighted))"
Write-Output "Explicit horizon 10 years (same as Stoxa): effect 0.00"

