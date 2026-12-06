Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse the independently reconstructed, refute-corrected schedules.
. "$PSScriptRoot\04-refute-recompute.ps1" *> $null

function Dec([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function R2([decimal]$x) { [math]::Round($x, 2, [MidpointRounding]::AwayFromZero) }
function R3([decimal]$x) { [math]::Round($x, 3, [MidpointRounding]::AwayFromZero) }

$smoke = (Dec '1.25') + (Dec '2.75')
if ($smoke -ne (Dec '4.00')) { throw 'Decimal smoke test failed.' }

# S&P Global analyst estimates displayed by Simply Wall St on 2026-11-09 07:59 UTC.
# USD millions. The source labels net income as "Earnings" and normalizes source data.
$consensus = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue = Dec '60836'; NetIncome = Dec '6166' }
    FY2027 = [pscustomobject]@{ Revenue = Dec '64925'; NetIncome = Dec '6329' }
    FY2028 = [pscustomobject]@{ Revenue = Dec '64367'; NetIncome = Dec '5925' }
}

# Model timing: period 1 has 52 days of calendar 2026 and 313 of 2027;
# period 2 has 52 days of 2027 and 313 of 2028.
$stub = (Dec '52') / (Dec '365')
$next = (Dec '313') / (Dec '365')

function Rebase([decimal]$a, [decimal]$b) { $a * $stub + $b * $next }

$consP1Revenue = Rebase $consensus.FY2026.Revenue $consensus.FY2027.Revenue
$consP1Income  = Rebase $consensus.FY2026.NetIncome $consensus.FY2027.NetIncome
$consP2Revenue = Rebase $consensus.FY2027.Revenue $consensus.FY2028.Revenue
$consP2Income  = Rebase $consensus.FY2027.NetIncome $consensus.FY2028.NetIncome

$oldProbability = [ordered]@{ O1=Dec '0.24'; O2=Dec '0.49'; O3=Dec '0.22'; O4=Dec '0.05' }
$newProbability = [ordered]@{ O1=Dec '0.24'; O2=Dec '0.47'; O3=Dec '0.24'; O4=Dec '0.05' }

function WeightedModelPeriod([int]$index, [hashtable]$probability) {
    [decimal]$revenue=Dec '0'; [decimal]$income=Dec '0'; [decimal]$eps=Dec '0'
    foreach($id in @('O1','O2','O3','O4')) {
        $p=$probability[$id]; $row=$CorrectedAudit[$id].Rows[$index]
        $revenue += $p*$row.Revenue
        $income += $p*$row.NetIncome
        $eps += $p*($row.NetIncome/$CorrectedAudit[$id].Shares)
    }
    [pscustomobject]@{ Revenue=$revenue; NetIncome=$income; EPS=$eps }
}

$weightedP1 = WeightedModelPeriod 0 $newProbability
$weightedP2 = WeightedModelPeriod 1 $newProbability
$o2P1 = $CorrectedAudit.O2.Rows[0]
$o2P2 = $CorrectedAudit.O2.Rows[1]
$o2Shares = $CorrectedAudit.O2.Shares

$consP1Eps = $consP1Income/$o2Shares
$consP2Eps = $consP2Income/$o2Shares

function GapParts([decimal]$consRevenue,[decimal]$consIncome,$modelRow) {
    [decimal]$gap=$consIncome-$modelRow.NetIncome
    [decimal]$modelMargin=$modelRow.NetIncome/$modelRow.Revenue
    [decimal]$scale=($consRevenue-$modelRow.Revenue)*$modelMargin
    [decimal]$basisPlusMargin=$gap-$scale
    [pscustomobject]@{Gap=$gap;Scale=$scale;BasisPlusMargin=$basisPlusMargin;ModelMargin=$modelMargin}
}

$gapP1=GapParts $consP1Revenue $consP1Income $o2P1
$gapP2=GapParts $consP2Revenue $consP2Income $o2P2

function ValueAtRate($model, [string]$id, [decimal]$rate) {
    [decimal]$df=Dec '1'; [decimal]$pv=Dec '0'
    foreach($row in $model.Rows) {
        $df *= ((Dec '1')+$rate)
        $pv += $row.Receipt/$df
    }
    if($id -ne 'O4') {
        [decimal]$g=$OutcomeInputs[$id].TerminalGrowth
        [decimal]$tv=Dec '0'
        if($model.PreferredHeld) {
            [decimal]$operatingTerminalCash=$model.Terminal.OwnerCash+$CoxPreferredDividend
            $tv=$operatingTerminalCash/($rate-$g)-$CoxPreferredDividend/$rate
        } else {
            $tv=$model.Terminal.OwnerCash/($rate-$g)
        }
        $pv += $tv/$df
    }
    [decimal]$unfloored=$pv+$AuditExcess
    [decimal]$equity=if($unfloored -gt 0){$unfloored}else{Dec '0'}
    $equity/$model.Shares
}

[decimal]$oldWeightedValue=Dec '0'; [decimal]$newWeightedValue=Dec '0'; [decimal]$rateBridgeValue=Dec '0'
$rateBridgeRows=@()
foreach($id in @('O1','O2','O3','O4')) {
    [decimal]$oldValue=$CorrectedAudit[$id].PerShare
    [decimal]$newRateValue=ValueAtRate $CorrectedAudit[$id] $id (Dec '0.085')
    $oldWeightedValue += $oldProbability[$id]*$oldValue
    $newWeightedValue += $newProbability[$id]*$oldValue
    $rateBridgeValue += $newProbability[$id]*$newRateValue
    $rateBridgeRows += [pscustomobject]@{Outcome=$id;Base=R2 $oldValue;At8_5=R2 $newRateValue;Effect=R2 ($newRateValue-$oldValue)}
}

$consensusRows=@(
    [pscustomobject]@{Period='P1 2027-11-09';Series='Consensus, normalized';Revenue=R3 $consP1Revenue;NetIncome=R3 $consP1Income;EPS=R2 $consP1Eps},
    [pscustomobject]@{Period='P1 2027-11-09';Series='Model, probability-weighted';Revenue=R3 $weightedP1.Revenue;NetIncome=R3 $weightedP1.NetIncome;EPS=R2 $weightedP1.EPS},
    [pscustomobject]@{Period='P1 2027-11-09';Series='O2 Cash Harvest';Revenue=R3 $o2P1.Revenue;NetIncome=R3 $o2P1.NetIncome;EPS=R2 ($o2P1.NetIncome/$o2Shares)},
    [pscustomobject]@{Period='P2 2028-11-09';Series='Consensus, normalized';Revenue=R3 $consP2Revenue;NetIncome=R3 $consP2Income;EPS=R2 $consP2Eps},
    [pscustomobject]@{Period='P2 2028-11-09';Series='Model, probability-weighted';Revenue=R3 $weightedP2.Revenue;NetIncome=R3 $weightedP2.NetIncome;EPS=R2 $weightedP2.EPS},
    [pscustomobject]@{Period='P2 2028-11-09';Series='O2 Cash Harvest';Revenue=R3 $o2P2.Revenue;NetIncome=R3 $o2P2.NetIncome;EPS=R2 ($o2P2.NetIncome/$o2Shares)}
)

"SMOKE=$smoke STUB=$stub NEXT=$next PROB_SUM=$(($newProbability.Values | Measure-Object -Sum).Sum)"
"VALUE_REFUTE=$(R2 $oldWeightedValue) VALUE_AFTER_C2=$(R2 $newWeightedValue) C2_EFFECT=$(R2 ($newWeightedValue-$oldWeightedValue))"
"RATE_BRIDGE_START=$(R2 $newWeightedValue) RATE_8_5=$(R2 $rateBridgeValue) EFFECT=$(R2 ($rateBridgeValue-$newWeightedValue))"
$rateBridgeRows | Format-Table -AutoSize
$consensusRows | Format-Table -AutoSize
"GAP_P1 CONS_MINUS_O2=$(R3 $gapP1.Gap) SCALE=$(R3 $gapP1.Scale) BASIS_PLUS_MARGIN=$(R3 $gapP1.BasisPlusMargin) O2_MARGIN=$(R3 $gapP1.ModelMargin)"
"GAP_P2 CONS_MINUS_O2=$(R3 $gapP2.Gap) SCALE=$(R3 $gapP2.Scale) BASIS_PLUS_MARGIN=$(R3 $gapP2.BasisPlusMargin) O2_MARGIN=$(R3 $gapP2.ModelMargin)"
"FUNDAMENTALYTICS_210_GROSS_GAP=$(R2 ((Dec '210')-$newWeightedValue))"
