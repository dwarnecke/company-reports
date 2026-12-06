# Compare-stage consensus rebasing, model comparison, gap decomposition, and method bridge.
# Valuation date 2026-11-15; USD millions except EPS and per-share values.
$ErrorActionPreference = 'Stop'
function D([string]$x) { [decimal]$x }
$test = (([decimal]100 + [decimal]20) / [decimal]2)
if ($test -ne 60) { throw 'Decimal arithmetic test failed.' }

# Run constants left by the Refute stage.
$valuationDate = [datetime]'2026-11-15'
$shares = D '328.498879'
$excessAssets = D '91.329'
$r = D '0.0956'
$probabilities = [ordered]@{ O1 = D '0.28'; O2 = D '0.40'; O3 = D '0.21'; O4 = D '0.09'; O5 = D '0.02' }
$probabilityTotal = D '0'
foreach ($p in $probabilities.Values) { $probabilityTotal += $p }
$probabilityDelta = $probabilityTotal - (D '1')
if ($probabilityDelta -gt (D '0.000000001') -or $probabilityDelta -lt (D '-0.000000001')) { throw 'Probability total failed.' }
$correctedValues = [ordered]@{
    O1 = D '19.633052934829742671015157558'
    O2 = D '17.271776280905358557843687753'
    O3 = D '15.346591691663300577275021921'
    O4 = D '6.3346820898492524733523270568'
    O5 = D '0'
}

# QDD Research report dated 2026-11-13. Revenue is USD millions and EPS is normalized.
$consensusRevenue = [ordered]@{ FY2026 = D '6558'; FY2027 = D '7138'; FY2028 = D '7774' }
$consensusEPS = [ordered]@{ FY2026 = D '1.60'; FY2027 = D '1.82'; FY2028 = D '2.12' }

# Filing facts needed to isolate the remaining 2026 quarter on the same adjusted basis.
$actual9MRevenue = D '4783.999'
$actual9MAdjustedNI = D '377.7'
$q4Fraction = (D '46') / (D '92')
$fy27P1Fraction = (D '319') / (D '365')
$fy27P2Fraction = (D '46') / (D '365')
$fy28P2Fraction = (D '320') / (D '366')

$consensusNI = [ordered]@{
    FY2026 = $consensusEPS.FY2026 * $shares
    FY2027 = $consensusEPS.FY2027 * $shares
    FY2028 = $consensusEPS.FY2028 * $shares
}
$impliedQ4Revenue = $consensusRevenue.FY2026 - $actual9MRevenue
$impliedQ4AdjustedNI = $consensusNI.FY2026 - $actual9MAdjustedNI
$consensusP1Revenue = $impliedQ4Revenue * $q4Fraction + $consensusRevenue.FY2027 * $fy27P1Fraction
$consensusP1NI = $impliedQ4AdjustedNI * $q4Fraction + $consensusNI.FY2027 * $fy27P1Fraction
$consensusP2Revenue = $consensusRevenue.FY2027 * $fy27P2Fraction + $consensusRevenue.FY2028 * $fy28P2Fraction
$consensusP2NI = $consensusNI.FY2027 * $fy27P2Fraction + $consensusNI.FY2028 * $fy28P2Fraction

# Explicit schedules are unchanged from the Model stage for O1-O4. Refute corrected O5 P1 tax.
$modelRows = @{}
foreach ($id in @('O1','O2','O3','O4')) {
    $modelRows[$id] = Import-Csv -LiteralPath (Join-Path $PSScriptRoot ("03-model-{0}-schedule.csv" -f $id.ToLower()))
}
$modelRows['O5'] = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-model-o5-schedule.csv')

function Get-ModelPoint([int]$period) {
    $weightedRevenue = D '0'
    $weightedNI = D '0'
    foreach ($id in $probabilities.Keys) {
        $row = $modelRows[$id] | Where-Object { [int]$_.Period -eq $period }
        $rev = D $row.Revenue
        $ni = D $row.NetIncome
        if ($id -eq 'O5' -and $period -eq 1) { $ni = D '65.17738599999999999999999999' }
        $weightedRevenue += $probabilities[$id] * $rev
        $weightedNI += $probabilities[$id] * $ni
    }
    [pscustomobject]@{ Revenue = $weightedRevenue; NetIncome = $weightedNI; EPS = $weightedNI / $shares }
}

function Get-OutcomePoint([string]$id,[int]$period) {
    $row = $modelRows[$id] | Where-Object { [int]$_.Period -eq $period }
    $ni = D $row.NetIncome
    if ($id -eq 'O5' -and $period -eq 1) { $ni = D '65.17738599999999999999999999' }
    [pscustomobject]@{ Revenue = D $row.Revenue; NetIncome = $ni; EPS = $ni / $shares }
}

$weightedP1 = Get-ModelPoint 1
$weightedP2 = Get-ModelPoint 2
$o2P1 = Get-OutcomePoint 'O2' 1
$o2P2 = Get-OutcomePoint 'O2' 2

$consensusTable = @(
    [pscustomobject]@{ Period='P1 ending 2027-11-15'; Series='Consensus, re-based'; Revenue=$consensusP1Revenue; NetIncome=$consensusP1NI; EPS=$consensusP1NI/$shares }
    [pscustomobject]@{ Period='P1 ending 2027-11-15'; Series='Probability-weighted model'; Revenue=$weightedP1.Revenue; NetIncome=$weightedP1.NetIncome; EPS=$weightedP1.EPS }
    [pscustomobject]@{ Period='P1 ending 2027-11-15'; Series='O2 Diversified conversion'; Revenue=$o2P1.Revenue; NetIncome=$o2P1.NetIncome; EPS=$o2P1.EPS }
    [pscustomobject]@{ Period='P2 ending 2028-11-15'; Series='Consensus, re-based'; Revenue=$consensusP2Revenue; NetIncome=$consensusP2NI; EPS=$consensusP2NI/$shares }
    [pscustomobject]@{ Period='P2 ending 2028-11-15'; Series='Probability-weighted model'; Revenue=$weightedP2.Revenue; NetIncome=$weightedP2.NetIncome; EPS=$weightedP2.EPS }
    [pscustomobject]@{ Period='P2 ending 2028-11-15'; Series='O2 Diversified conversion'; Revenue=$o2P2.Revenue; NetIncome=$o2P2.NetIncome; EPS=$o2P2.EPS }
)

# Supported basis estimate: company adjusted EPS excludes all intangible amortization and SBC.
# The model expenses both. Apply the model's 24% tax rate to the filing schedule and modeled SBC.
$amortP1 = (D '37.183') * $q4Fraction + (D '148.092') * $fy27P1Fraction
$amortP2 = (D '148.092') * $fy27P2Fraction + (D '146.870') * $fy28P2Fraction
$o2SBCP1 = D (($modelRows.O2 | Where-Object { [int]$_.Period -eq 1 }).SBC)
$o2SBCP2 = D (($modelRows.O2 | Where-Object { [int]$_.Period -eq 2 }).SBC)
$taxRate = D '0.24'

function Gap-Row([string]$period,[decimal]$cRevenue,[decimal]$cNI,[pscustomobject]$o2,[decimal]$amort,[decimal]$sbc) {
    $gap = $cNI - $o2.NetIncome
    $basisAmort = $amort * (1 - $taxRate)
    $basisSBC = $sbc * (1 - $taxRate)
    $basis = $basisAmort + $basisSBC
    $netMargin = $o2.NetIncome / $o2.Revenue
    $scale = ($cRevenue - $o2.Revenue) * $netMargin
    $margin = $gap - $basis - $scale
    [pscustomobject]@{
        Period=$period
        NetIncomeGap=$gap
        Basis=$basis
        BasisAmortization=$basisAmort
        BasisSBC=$basisSBC
        Scale=$scale
        Margin=$margin
        Check=$basis+$scale+$margin-$gap
    }
}
$gaps = @(
    Gap-Row 'P1 ending 2027-11-15' $consensusP1Revenue $consensusP1NI $o2P1 $amortP1 $o2SBCP1
    Gap-Row 'P2 ending 2028-11-15' $consensusP2Revenue $consensusP2NI $o2P2 $amortP2 $o2SBCP2
)

$weightedValue = D '0'
foreach ($id in $probabilities.Keys) { $weightedValue += $probabilities[$id] * $correctedValues[$id] }

# Method bridge to MCH's disclosed 5-year/8.5%/19x-FCF DCF. Each computable row changes
# one convention only; O5 remains floored at zero.
$terminal = @{}
Import-Csv -LiteralPath (Join-Path $PSScriptRoot '04-refute-terminal-summary.csv') | ForEach-Object { $terminal[$_.ID] = $_ }

function Revalue-AtRate([decimal]$discountRate) {
    $weighted = D '0'
    foreach ($id in @('O1','O2','O3','O4')) {
        $df = D '1'
        $pv = D '0'
        foreach ($row in $modelRows[$id]) {
            $df *= (1 + $discountRate)
            $pv += (D $row.OwnerCash) / $df
        }
        $termOwner = D $terminal[$id].OwnerCash
        $g = if ($id -eq 'O4') { D '0.015' } else { D '0.025' }
        $pvTerminal = ($termOwner / ($discountRate - $g)) / $df
        $perShare = ($pv + $pvTerminal + $excessAssets) / $shares
        if ($perShare -lt 0) { $perShare = D '0' }
        $weighted += $probabilities[$id] * $perShare
    }
    $weighted
}

function Revalue-TerminalMultiple([decimal]$multiple) {
    $weighted = D '0'
    foreach ($id in @('O1','O2','O3','O4')) {
        $df = D '1'
        $pv = D '0'
        $lastOwner = D '0'
        foreach ($row in $modelRows[$id]) {
            $df *= (1 + $r)
            $lastOwner = D $row.OwnerCash
            $pv += $lastOwner / $df
        }
        $pvTerminal = ($lastOwner * $multiple) / $df
        $perShare = ($pv + $pvTerminal + $excessAssets) / $shares
        if ($perShare -lt 0) { $perShare = D '0' }
        $weighted += $probabilities[$id] * $perShare
    }
    $weighted
}

function Revalue-TerminalCapitalizationGrowth([decimal]$growthRate) {
    $weighted = D '0'
    foreach ($id in @('O1','O2','O3','O4')) {
        $df = D '1'
        $pv = D '0'
        foreach ($row in $modelRows[$id]) {
            $df *= (1 + $r)
            $pv += (D $row.OwnerCash) / $df
        }
        # Hold the model's terminal policy-owner-cash amount fixed to isolate only
        # the Gordon capitalization-growth convention.
        $termOwner = D $terminal[$id].OwnerCash
        $pvTerminal = ($termOwner / ($r - $growthRate)) / $df
        $perShare = ($pv + $pvTerminal + $excessAssets) / $shares
        if ($perShare -lt 0) { $perShare = D '0' }
        $weighted += $probabilities[$id] * $perShare
    }
    $weighted
}

$atEightPointFive = Revalue-AtRate (D '0.085')
$atNinePointThree = Revalue-AtRate (D '0.093')
$atNineteenMultiple = Revalue-TerminalMultiple (D '19')
$atThreeGrowth = Revalue-TerminalCapitalizationGrowth (D '0.03')
$at335Shares = $weightedValue * $shares / (D '335')
$bridge = @(
    [pscustomobject]@{ OutsideMethod='MCH DCF'; Convention='Discount rate: 9.56% to 8.50%'; RebasedValue=$atEightPointFive; PerShareEffect=$atEightPointFive-$weightedValue; NotRecomputable='' }
    [pscustomobject]@{ OutsideMethod='MCH DCF'; Convention='Terminal: Gordon to 19x P10 policy owner cash, horizon held at 10 years'; RebasedValue=$atNineteenMultiple; PerShareEffect=$atNineteenMultiple-$weightedValue; NotRecomputable='MCH uses enterprise FCF, so this isolates capitalization convention rather than reproducing its value.' }
    [pscustomobject]@{ OutsideMethod='MCH DCF'; Convention='Diluted shares: 328.498879m to stale 335m'; RebasedValue=$at335Shares; PerShareEffect=$at335Shares-$weightedValue; NotRecomputable='' }
    [pscustomobject]@{ OutsideMethod='MCH DCF'; Convention='Explicit horizon: 10 years to 5 years'; RebasedValue=''; PerShareEffect=''; NotRecomputable='Not separable: MCH simultaneously substitutes a 19x year-5 FCF terminal; this model is not at steady state in year 5.' }
    [pscustomobject]@{ OutsideMethod='MCH DCF'; Convention='Cash-flow basis and net-debt bridge'; RebasedValue=''; PerShareEffect=''; NotRecomputable='MCH omits this policy bridge including other reinvestment and net borrowing; its published annual line items are rounded to $0B/$1B.' }
    [pscustomobject]@{ OutsideMethod='ValueInvesting.io 5Y DCF'; Convention='Discount rate: 9.56% to 9.30%'; RebasedValue=$atNinePointThree; PerShareEffect=$atNinePointThree-$weightedValue; NotRecomputable='' }
    [pscustomobject]@{ OutsideMethod='ValueInvesting.io 5Y DCF'; Convention='Terminal capitalization growth: outcome rates of 2.5%/1.5% to 3.0%, terminal cash held fixed'; RebasedValue=$atThreeGrowth; PerShareEffect=$atThreeGrowth-$weightedValue; NotRecomputable='This isolates the capitalization convention; the outside forecast cash flows, shares, and debt bridge are not disclosed.' }
    [pscustomobject]@{ OutsideMethod='ValueInvesting.io 5Y DCF'; Convention='Explicit horizon and forecast cash flows'; RebasedValue=''; PerShareEffect=''; NotRecomputable='The page gives a fair value, WACC, growth rate and five-year label but not annual cash flows, shares or debt.' }
    [pscustomobject]@{ OutsideMethod='Simply Wall St DCF'; Convention='Future-cash-flow DCF'; RebasedValue=''; PerShareEffect=''; NotRecomputable='The accessible page gives a dynamic fair value but no observation date, rate, horizon, cash-flow schedule, shares or debt; cached values were inconsistent.' }
)

$consensusTable | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '05-compare-consensus.csv')
$gaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '05-compare-gaps.csv')
$bridge | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '05-compare-bridge.csv')

"ValuationDate=$($valuationDate.ToString('yyyy-MM-dd'))"
"DecimalTest=$test"
"ProbabilityTotal=$probabilityTotal"
"ConsensusImpliedQ4Revenue=$impliedQ4Revenue"
"ConsensusImpliedQ4AdjustedNI=$impliedQ4AdjustedNI"
"ConsensusP1Revenue=$consensusP1Revenue ConsensusP1NI=$consensusP1NI"
"ConsensusP2Revenue=$consensusP2Revenue ConsensusP2NI=$consensusP2NI"
"ModelWeightedP1Revenue=$($weightedP1.Revenue) ModelWeightedP1NI=$($weightedP1.NetIncome)"
"ModelWeightedP2Revenue=$($weightedP2.Revenue) ModelWeightedP2NI=$($weightedP2.NetIncome)"
"O2P1Revenue=$($o2P1.Revenue) O2P1NI=$($o2P1.NetIncome)"
"O2P2Revenue=$($o2P2.Revenue) O2P2NI=$($o2P2.NetIncome)"
foreach ($gap in $gaps) { "Gap $($gap.Period): total=$($gap.NetIncomeGap) basis=$($gap.Basis) scale=$($gap.Scale) margin=$($gap.Margin) check=$($gap.Check)" }
"WeightedValue=$weightedValue"
"BridgeRate850=$atEightPointFive Effect=$($atEightPointFive-$weightedValue)"
"BridgeRate930=$atNinePointThree Effect=$($atNinePointThree-$weightedValue)"
"BridgeTerminal19x=$atNineteenMultiple Effect=$($atNineteenMultiple-$weightedValue)"
"BridgeGrowth300=$atThreeGrowth Effect=$($atThreeGrowth-$weightedValue)"
"BridgeShares335=$at335Shares Effect=$($at335Shares-$weightedValue)"
