Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# CHTR compare-stage calculations.
# Monetary values are USD millions except per-share values.
# The refute-stage implementation is imported to preserve its corrected outcome
# schedules; all comparison calculations below are independently stated.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Test-Close([decimal]$A, [decimal]$B, [decimal]$Tolerance, [string]$Label) {
    if ([math]::Abs([double]($A-$B)) -gt [double]$Tolerance) {
        throw "$Label failed: $A versus $B"
    }
}

function F2([decimal]$x) { [math]::Round([double]$x,2) }
function F1([decimal]$x) { [math]::Round([double]$x,1) }

# Required calculation-tool smoke test.
[decimal]$smoke = [decimal]1 / 4 + [decimal]2 / 4
Test-Close $smoke 0.75 0 'decimal smoke test'

# Simply Wall St / S&P Global Market Intelligence consensus, retrieved
# November 14, 2026. FY2026 is first stripped of reported 9M2026 so that only
# the 47 unelapsed days of Q4 enter period 1.
[decimal]$ConsensusFY2026Revenue = 58486
[decimal]$ConsensusFY2026NetIncome = 2274
[decimal]$ConsensusFY2027Revenue = 64610
[decimal]$ConsensusFY2027NetIncome = 5474
[decimal]$ConsensusFY2028Revenue = 64013
[decimal]$ConsensusFY2028NetIncome = 5756
[decimal]$Actual9M2026Revenue = 42045
[decimal]$Actual9M2026NetIncome = 58
[decimal]$Q4Days = 92
[decimal]$Q4RemainingDays = 47
[decimal]$Days2027 = 365
[decimal]$Days2027AfterQ4 = 318
[decimal]$Days2027End = 47
[decimal]$Days2028 = 366
[decimal]$Days2028ThroughNov14 = 319
[decimal]$ConsensusShareCount = $CommonDilutedSharesExPreferred

[decimal]$ConsensusQ42026Revenue = $ConsensusFY2026Revenue - $Actual9M2026Revenue
[decimal]$ConsensusQ42026NetIncome = $ConsensusFY2026NetIncome - $Actual9M2026NetIncome
[decimal]$ConsensusP1Revenue = ($Q4RemainingDays/$Q4Days)*$ConsensusQ42026Revenue + ($Days2027AfterQ4/$Days2027)*$ConsensusFY2027Revenue
[decimal]$ConsensusP1NetIncome = ($Q4RemainingDays/$Q4Days)*$ConsensusQ42026NetIncome + ($Days2027AfterQ4/$Days2027)*$ConsensusFY2027NetIncome
[decimal]$ConsensusP2Revenue = ($Days2027End/$Days2027)*$ConsensusFY2027Revenue + ($Days2028ThroughNov14/$Days2028)*$ConsensusFY2028Revenue
[decimal]$ConsensusP2NetIncome = ($Days2027End/$Days2027)*$ConsensusFY2027NetIncome + ($Days2028ThroughNov14/$Days2028)*$ConsensusFY2028NetIncome
[decimal]$ConsensusP1EPS = $ConsensusP1NetIncome/$ConsensusShareCount
[decimal]$ConsensusP2EPS = $ConsensusP2NetIncome/$ConsensusShareCount

# Corrected probability-weighted model and highest-probability O2 series.
$O2 = ($Results | Where-Object ID -eq 'O2').Corrected
$WeightedModel = @()
for ($p=0; $p -lt 2; $p++) {
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    [decimal]$eps = 0
    foreach ($result in $Results) {
        $run = $result.Corrected
        $revenue += $result.Probability*$run.Rows[$p].Revenue
        $netIncome += $result.Probability*$run.Rows[$p].NetIncomeCommon
        $eps += $result.Probability*($run.Rows[$p].NetIncomeCommon/$run.ShareCount)
    }
    $WeightedModel += [pscustomobject]@{Period=$p+1;Revenue=$revenue;NetIncome=$netIncome;EPS=$eps}
}

$Consensus = @(
    [pscustomobject]@{Period=1;Revenue=$ConsensusP1Revenue;NetIncome=$ConsensusP1NetIncome;EPS=$ConsensusP1EPS},
    [pscustomobject]@{Period=2;Revenue=$ConsensusP2Revenue;NetIncome=$ConsensusP2NetIncome;EPS=$ConsensusP2EPS}
)

# Net-income gap decomposition. Outside consensus does not disclose whether
# forecast "earnings" incorporates the exchangeable common-unit NCI basis, so
# basis and pure margin cannot be separated. Scale is independently measurable;
# the residual is the exact amount that basis plus margin must explain.
$Gaps = @()
for ($p=0; $p -lt 2; $p++) {
    [decimal]$gap = $Consensus[$p].NetIncome - $O2.Rows[$p].NetIncomeCommon
    [decimal]$o2NetMargin = $O2.Rows[$p].NetIncomeCommon/$O2.Rows[$p].Revenue
    [decimal]$scale = ($Consensus[$p].Revenue-$O2.Rows[$p].Revenue)*$o2NetMargin
    [decimal]$basisPlusMargin = $gap-$scale
    $Gaps += [pscustomobject]@{Period=$p+1;Gap=$gap;Scale=$scale;BasisPlusMargin=$basisPlusMargin;O2NetMargin=$o2NetMargin}
}

# Two-year, net-income-only diagnostics. These are not model changes because no
# consensus P3-P10 or reinvestment/financing bridge is published.
[decimal]$df = 1
[decimal]$O2ConsensusNIPVEffect = 0
[decimal]$WeightedConsensusNIPVEffect = 0
for ($p=0; $p -lt 2; $p++) {
    $df *= 1+$R
    $O2ConsensusNIPVEffect += ($Consensus[$p].NetIncome-$O2.Rows[$p].NetIncomeCommon)/$df/$ConsensusShareCount
    $WeightedConsensusNIPVEffect += ($Consensus[$p].NetIncome-$WeightedModel[$p].NetIncome)/$df/$ConsensusShareCount
}

# QDD's displayed "net debt" is compared with filing-defined debt less cash.
[decimal]$QddNetDebt = 128192
[decimal]$FilingDebt = 108232
[decimal]$FilingCash = 573
[decimal]$FilingNetDebt = $FilingDebt-$FilingCash
[decimal]$QddExcess = $QddNetDebt-$FilingNetDebt
[decimal]$QddWeightedEffect = 0
$QddEffects = @()
foreach ($result in $Results) {
    $run=$result.Corrected
    [decimal]$newEquity = $run.EquityValue-$QddExcess
    if ($newEquity -lt 0) { $newEquity=0 }
    [decimal]$effect = $newEquity/$run.ShareCount-$run.PerShare
    $QddWeightedEffect += $result.Probability*$effect
    $QddEffects += [pscustomobject]@{ID=$result.ID;Effect=$effect}
}

# Alpha Spread convention bridge. The outside page states a five-year FCFF
# model, 7.72% WACC and a 2.3x EV/revenue exit multiple. These diagnostics hold
# each corrected outcome's cash-flow drivers and current conversion decision.
[decimal]$BaseR = $R
[decimal]$AlphaWacc = 0.0772
[decimal]$AlphaExitRevenueMultiple = 2.3
[decimal]$AlphaPublishedValue = 300.29
[decimal]$MorningstarPublishedValue = 280
[decimal]$BaseWeightedValue = 0
foreach ($result in $Results) { $BaseWeightedValue += $result.Probability*$result.Corrected.PerShare }

# Discount-rate-only change, with share/preferred convention fixed.
$R = $AlphaWacc
[decimal]$AlphaRateWeightedValue = 0
$AlphaRateRuns=@()
foreach ($result in $Results) {
    $baseRun=$result.Corrected
    if ($baseRun.DeductPreferred) {
        $alt=Invoke-RefuteOutcome $result.Corrected.Config $true $true $true $CommonDilutedSharesExPreferred
    } else {
        $alt=Invoke-RefuteOutcome $result.Corrected.Config $true $true $false $AsConvertedShares
    }
    $AlphaRateWeightedValue += $result.Probability*$alt.PerShare
    $AlphaRateRuns += [pscustomobject]@{Probability=$result.Probability;Run=$alt}
}
$R = $BaseR

function Get-P5GordonValue($Run,[decimal]$Rate) {
    if ($Run.Config.RestructureYear -gt 0) { return [decimal]0 }
    $cfg=$Run.Config
    $p5=$Run.Rows[4]
    [decimal]$tr=$p5.Revenue*(1+$cfg.G)
    # P5 ends in 2031, an odd-year advertising trough. Use the cycle average
    # in the P5 terminal rather than capitalizing that trough forever.
    [decimal]$halfCycle=($AdvertisingCycleDifference/2)*($p5.StageAdvertisingRevenue/$Base.AdvertisingRevenue)*(1+$cfg.G)
    $tr += $halfCycle
    [decimal]$tebitda=$tr*$cfg.Margin[4]
    [decimal]$tsbc=$tr*$cfg.SbcRatio[4]
    [decimal]$tda=$tr*$cfg.DaRatio[4]
    [decimal]$tebit=$tebitda-$tsbc-$tda
    [decimal]$tinterest=$p5.Debt*$cfg.InterestRate[4]
    [decimal]$totherExpense=$tr*$cfg.OtherExpenseRatio[4]
    [decimal]$tpretax=$tebit-$tinterest-$totherExpense
    [decimal]$ttax=if($tpretax -gt 0){$tpretax*$cfg.TaxRate[4]}else{0}
    [decimal]$preferred=if($Run.DeductPreferred){$PreferredAnnualDividend}else{0}
    [decimal]$tni=$tpretax-$ttax-$preferred
    [decimal]$tcapex=$tr*$cfg.CapexRatio[4]
    [decimal]$twc=$tr*$cfg.WcRatio[4]
    [decimal]$totherReinvest=$tr*$cfg.OtherReinvestRatio[4]
    [decimal]$tnetInvestment=$tcapex-$tda+$twc+$totherReinvest
    [decimal]$tocf=$tni+$tda-$tcapex-$twc-$totherReinvest+$L*$tnetInvestment
    [decimal]$tv=if($Run.DeductPreferred){($tocf+$preferred)/($Rate-$cfg.G)-$preferred/$Rate}else{$tocf/($Rate-$cfg.G)}
    [decimal]$pvExplicit=0
    0..4 | ForEach-Object { $pvExplicit += $Run.Rows[$_].PV }
    [decimal]$equity=$pvExplicit+$tv/$p5.DiscountFactor+$ExcessAssets
    if($equity -lt 0){$equity=0}
    return $equity/$Run.ShareCount
}

function Get-P5ExitMultipleValue($Run) {
    if ($Run.Config.RestructureYear -gt 0) { return [decimal]0 }
    $p5=$Run.Rows[4]
    [decimal]$preferredClaim=if($Run.DeductPreferred){6000}else{0}
    [decimal]$terminalEquity=$AlphaExitRevenueMultiple*$p5.Revenue-$p5.Debt-$preferredClaim
    [decimal]$pvExplicit=0
    0..4 | ForEach-Object { $pvExplicit += $Run.Rows[$_].PV }
    [decimal]$equity=$pvExplicit+$terminalEquity/$p5.DiscountFactor+$ExcessAssets
    if($equity -lt 0){$equity=0}
    return $equity/$Run.ShareCount
}

[decimal]$P5GordonWeightedValue=0
[decimal]$P5ExitWeightedValue=0
foreach($result in $Results){
    $P5GordonWeightedValue += $result.Probability*(Get-P5GordonValue $result.Corrected $BaseR)
    $P5ExitWeightedValue += $result.Probability*(Get-P5ExitMultipleValue $result.Corrected)
}
[decimal]$AlphaP5GordonWeightedValue=0
[decimal]$AlphaP5ExitWeightedValue=0
foreach($rateRun in $AlphaRateRuns){
    $AlphaP5GordonWeightedValue += $rateRun.Probability*(Get-P5GordonValue $rateRun.Run $AlphaWacc)
    $AlphaP5ExitWeightedValue += $rateRun.Probability*(Get-P5ExitMultipleValue $rateRun.Run)
}

# Control checks.
Test-Close $BaseWeightedValue 373.20 0.01 'refute weighted value'
Test-Close ($Q4RemainingDays+$Days2027AfterQ4) 365 0 'period 1 day count'
Test-Close ($Days2027End+$Days2028ThroughNov14) 366 0 'period 2 day count'
foreach($gapRow in $Gaps){
    [decimal]$gapLeft = $gapRow.Gap
    [decimal]$gapRight = $gapRow.Scale+$gapRow.BasisPlusMargin
    Test-Close -A $gapLeft -B $gapRight -Tolerance 0.000001 -Label "P$($gapRow.Period) gap bridge"
}

Write-Output 'INPUTS'
Write-Output ("Consensus|FY2026|Revenue={0}|NI={1}|FY2027|Revenue={2}|NI={3}|FY2028|Revenue={4}|NI={5}" -f $ConsensusFY2026Revenue,$ConsensusFY2026NetIncome,$ConsensusFY2027Revenue,$ConsensusFY2027NetIncome,$ConsensusFY2028Revenue,$ConsensusFY2028NetIncome)
Write-Output ("Rebase|Q42026Revenue={0}|Q42026NI={1}|Shares={2}|P1Days=47/92+318/365|P2Days=47/365+319/366" -f $ConsensusQ42026Revenue,$ConsensusQ42026NetIncome,$ConsensusShareCount)

Write-Output 'CONSENSUS'
for($p=0;$p -lt 2;$p++){
    Write-Output ("C|P{0}|Revenue={1}|NI={2}|EPS={3}" -f ($p+1),(F1 $Consensus[$p].Revenue),(F1 $Consensus[$p].NetIncome),(F2 $Consensus[$p].EPS))
    Write-Output ("W|P{0}|Revenue={1}|NI={2}|EPS={3}" -f ($p+1),(F1 $WeightedModel[$p].Revenue),(F1 $WeightedModel[$p].NetIncome),(F2 $WeightedModel[$p].EPS))
    Write-Output ("O2|P{0}|Revenue={1}|NI={2}|EPS={3}" -f ($p+1),(F1 $O2.Rows[$p].Revenue),(F1 $O2.Rows[$p].NetIncomeCommon),(F2 ($O2.Rows[$p].NetIncomeCommon/$O2.ShareCount)))
}

Write-Output 'GAPS'
foreach($gapRow in $Gaps){
    Write-Output ("G|P{0}|Gap={1}|Scale={2}|BasisPlusMargin={3}|O2NetMarginPct={4}" -f $gapRow.Period,(F1 $gapRow.Gap),(F1 $gapRow.Scale),(F1 $gapRow.BasisPlusMargin),(F2 (100*$gapRow.O2NetMargin)))
}
Write-Output ("NIDiagnostic|O2TwoYearPerShare={0}|WeightedPathTwoYearPerShare={1}" -f (F2 $O2ConsensusNIPVEffect),(F2 $WeightedConsensusNIPVEffect))

Write-Output 'QDD'
Write-Output ("Debt|QDDNetDebt={0}|FilingDebt={1}|FilingCash={2}|FilingNetDebt={3}|Difference={4}" -f $QddNetDebt,$FilingDebt,$FilingCash,$FilingNetDebt,$QddExcess)
foreach($effectRow in $QddEffects){
    [decimal]$qddEffectValue=$effectRow.Effect
    Write-Output ("QDDEffect|{0}|{1}" -f $effectRow.ID,(F2 $qddEffectValue))
}
Write-Output ("QDDEffect|Weighted|{0}" -f (F2 $QddWeightedEffect))

Write-Output 'BRIDGE'
Write-Output ("OutsideHeadline|Alpha={0}|AlphaMinusBase={1}|Morningstar={2}|MorningstarMinusBase={3}" -f $AlphaPublishedValue,(F2 ($AlphaPublishedValue-$BaseWeightedValue)),$MorningstarPublishedValue,(F2 ($MorningstarPublishedValue-$BaseWeightedValue)))
Write-Output ("Alpha|Base={0}|RateOnlyValue={1}|RateOnlyEffect={2}|P5GordonValue={3}|HorizonEffect={4}|P5ExitValue={5}|ExitSequentialEffect={6}|ExitTotalEffect={7}" -f (F2 $BaseWeightedValue),(F2 $AlphaRateWeightedValue),(F2 ($AlphaRateWeightedValue-$BaseWeightedValue)),(F2 $P5GordonWeightedValue),(F2 ($P5GordonWeightedValue-$BaseWeightedValue)),(F2 $P5ExitWeightedValue),(F2 ($P5ExitWeightedValue-$P5GordonWeightedValue)),(F2 ($P5ExitWeightedValue-$BaseWeightedValue)))
Write-Output ("AlphaSequential|Base={0}|Rate={1}|P5Gordon={2}|HorizonAfterRateEffect={3}|P5Exit={4}|ExitAfterHorizonEffect={5}|TotalEffect={6}" -f (F2 $BaseWeightedValue),(F2 $AlphaRateWeightedValue),(F2 $AlphaP5GordonWeightedValue),(F2 ($AlphaP5GordonWeightedValue-$AlphaRateWeightedValue)),(F2 $AlphaP5ExitWeightedValue),(F2 ($AlphaP5ExitWeightedValue-$AlphaP5GordonWeightedValue)),(F2 ($AlphaP5ExitWeightedValue-$BaseWeightedValue)))
