$ErrorActionPreference = 'Stop'

# Load only the original disclosed driver arrays. Suppress the original model's
# calculations and independently restate the post-refute equations below.
$null = . .\model_calc.ps1

function RDec([object]$x) { return [decimal]$x }
function R2([decimal]$x) { return $x.ToString('0.00') }
function R3([decimal]$x) { return $x.ToString('0.000') }
function R6([decimal]$x) { return $x.ToString('0.000000') }

$reviewRate = RDec '0.0918'
$reviewGrowth = RDec '0.03'
$reviewShares = RDec '830.550'
$reviewExcess = (RDec '9498') + (RDec '11216') - (RDec '43') - (RDec '8000') - (RDec '87')

function Build-ReviewOutcome([hashtable]$s) {
    $price = RDec '1'
    $bds = $bds0
    $bgs = $bgs0
    $nwc = $openingNwc
    $ppe = $openingPpe
    $pvExplicit = RDec '0'
    $discount = RDec '1'
    $maxRollError = RDec '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $price *= (RDec '1.025')
        $bca = $bca0 * $s.Delivery[$i] / (RDec '100') * $price
        $bds *= ((RDec '1') + $s.BdsGrowth[$i])
        $bgs *= ((RDec '1') + $s.BgsGrowth[$i])
        $revenue = $bca + $bds + $bgs

        $opIncome = $bca * $s.BcaMargin[$i] + $bds * $s.BdsMargin[$i] + $bgs * $s.BgsMargin[$i] + $revenue * $s.CorpMargin[$i]
        $pretax = $opIncome - $s.Interest
        if ($pretax -gt 0) { $tax = $pretax * $s.TaxRate[$i] } else { $tax = RDec '0' }
        if ($opIncome -gt 0) { $nopat = $opIncome * ((RDec '1') - $s.TaxRate[$i]) } else { $nopat = $opIncome }
        if ($i -eq 0) { $preferred = RDec '333' } else { $preferred = RDec '0' }
        $commonNi = $pretax - $tax - $preferred
        $da = $revenue * $s.DaRatio[$i]
        $capex = $revenue * $s.CapexRatio[$i]

        if ($i -lt 7) {
            $wc = $s.WcEarly[$i]
        } else {
            if ($nopat -gt 0) {
                $netReinvestment = $nopat * $reviewGrowth / $s.TargetRonic
            } else {
                $netReinvestment = RDec '0'
            }
            $wc = $netReinvestment - $capex + $da
        }

        $ownerCash = $commonNi + $da - $capex - $wc
        $priorIc = $openingOperatingCash + $nwc + $ppe + $openingOtherOperating
        $nwc += $wc
        $ppe += $capex - $da
        $investedCapital = $openingOperatingCash + $nwc + $ppe + $openingOtherOperating
        $rollError = ($investedCapital - $priorIc) - ($capex - $da + $wc)
        if ($rollError -lt 0) { $rollAbs = -$rollError } else { $rollAbs = $rollError }
        if ($rollAbs -gt $maxRollError) { $maxRollError = $rollAbs }

        $discount *= ((RDec '1') + $reviewRate)
        $pv = $ownerCash / $discount
        $pvExplicit += $pv
        $rows += @{
            T = $i + 1; End = $periodEnds[$i]; Revenue = $revenue; OpIncome = $opIncome; Nopat = $nopat;
            CommonNi = $commonNi; DA = $da; Capex = $capex; WC = $wc; OwnerCash = $ownerCash;
            NWC = $nwc; PPE = $ppe; IC = $investedCapital; DF = $discount; PV = $pv
        }
    }

    $last = $rows[9]
    $terminal = $last.OwnerCash * ((RDec '1') + $reviewGrowth) / ($reviewRate - $reviewGrowth)
    $pvTerminal = $terminal / $last.DF
    $equity = $pvExplicit + $pvTerminal + $reviewExcess
    $unfloored = $equity / $reviewShares
    if ($unfloored -gt 0) { $reported = $unfloored } else { $reported = RDec '0' }
    return @{
        Rows = $rows; PVExplicit = $pvExplicit; Terminal = $terminal; PVTerminal = $pvTerminal;
        Equity = $equity; Unfloored = $unfloored; Reported = $reported; RollError = $maxRollError
    }
}

Write-Output ('KNOWN_TEST|100/4=' + (R6 ((RDec '100') / (RDec '4'))))
Write-Output ('EXCESS|9498+11216-43-8000-87=' + (R3 $reviewExcess))

$review = @{}
foreach ($id in @('I','C','D','R')) {
    $review[$id] = Build-ReviewOutcome $scenarios[$id]
    $x = $review[$id]
    Write-Output ('VALUE|' + $id + '|PVExplicit=' + (R6 $x.PVExplicit) + '|Terminal=' + (R6 $x.Terminal) + '|PVTerminal=' + (R6 $x.PVTerminal) + '|Excess=' + (R6 $reviewExcess) + '|Equity=' + (R6 $x.Equity) + '|Unfloored=' + (R6 $x.Unfloored) + '|Reported=' + (R6 $x.Reported) + '|RollError=' + (R6 $x.RollError))
    for ($i = 7; $i -lt 10; $i++) {
        $z = $x.Rows[$i]
        Write-Output ('TOUCHED_SCHEDULE|' + $id + '|P' + ($i + 1) + '|End=' + $z.End + '|Revenue=' + (R3 $z.Revenue) + '|NOPAT=' + (R3 $z.Nopat) + '|CommonNI=' + (R3 $z.CommonNi) + '|DA=' + (R3 $z.DA) + '|Capex=' + (R3 $z.Capex) + '|WC=' + (R3 $z.WC) + '|Owner=' + (R3 $z.OwnerCash) + '|PV=' + (R3 $z.PV))
    }
}

# Reset path: two end-period owner funding flows, no common recovery and no
# separate excess-assets receipt because those assets remain in the estate.
$bFlows = @((RDec '-5500'), (RDec '-7000'), (RDec '0'), (RDec '0'), (RDec '0'), (RDec '0'), (RDec '0'), (RDec '0'), (RDec '0'), (RDec '0'))
$bDf = RDec '1'
$bPv = RDec '0'
foreach ($flow in $bFlows) {
    $bDf *= ((RDec '1') + $reviewRate)
    $bPv += $flow / $bDf
}
$bUnfloored = $bPv / $reviewShares
Write-Output ('VALUE|B|PVExplicit=' + (R6 $bPv) + '|Terminal=0.000000|PVTerminal=0.000000|Excess=0.000000|Equity=' + (R6 $bPv) + '|Unfloored=' + (R6 $bUnfloored) + '|Reported=0.000000')

$probability = $scenarios.I.Probability + $scenarios.C.Probability + $scenarios.D.Probability + $scenarios.R.Probability + (RDec '0.04')
$weightedUnrounded = $scenarios.I.Probability * $review.I.Reported + $scenarios.C.Probability * $review.C.Reported + $scenarios.D.Probability * $review.D.Reported + $scenarios.R.Probability * $review.R.Reported
$weightedFromRounded = (RDec '0.30') * (RDec '114.99') + (RDec '0.39') * (RDec '76.11') + (RDec '0.09') * (RDec '49.11')
Write-Output ('FINAL_CHECK|Probability=' + (R6 $probability) + '|WeightedUnrounded=' + (R6 $weightedUnrounded) + '|WeightedUnrounded2dp=' + (R2 $weightedUnrounded) + '|WeightedTable=' + (R6 $weightedFromRounded) + '|WeightedTable2dp=' + (R2 $weightedFromRounded))

# Reproduce the recorded before/after table effects from Model to Refute.
$before = @{I = RDec '120.42'; C = RDec '82.32'; D = RDec '56.23'; R = RDec '0'; B = RDec '0'}
$after = @{I = $review.I.Reported; C = $review.C.Reported; D = $review.D.Reported; R = $review.R.Reported; B = RDec '0'}
foreach ($id in @('I','C','D','R','B')) {
    Write-Output ('CHANGE|' + $id + '|Before=' + (R2 $before[$id]) + '|After=' + (R2 $after[$id]) + '|Delta=' + (R2 ($after[$id] - $before[$id])))
}

