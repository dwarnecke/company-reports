$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Compare-stage diagnostics. USD millions except per-share values.
# The prior stage is dot-sourced because it is the corrected model that this
# stage must compare against; all new outside inputs are stated below.
$null = . '.\04-refute-recompute.ps1'

# Decimal/tool integrity check.
[decimal]$Known = [decimal]1 + [decimal]2
if ($Known -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }

# Analyst consensus displayed on Humana's investor-relations estimate page,
# dated 2026-11-09. The page does not identify the aggregator. Annual
# calendar-year estimates; published EPS is not used in the comparison because
# the stage requires rebasing onto the run's constant diluted share count.
$Consensus = [ordered]@{
    FY2026Revenue = [decimal]162186.50
    FY2027Revenue = [decimal]169292.29
    FY2028Revenue = [decimal]179537.36
    FY2026NetIncome = [decimal]1109.33
    FY2027NetIncome = [decimal]2113.06
    FY2028NetIncome = [decimal]3775.09
    PublishedFY2026EPS = [decimal]9.31
    PublishedFY2027EPS = [decimal]17.25
    PublishedFY2028EPS = [decimal]31.86
    Q42026Revenue = [decimal]41119.13
    Q12027Revenue = [decimal]41661.97
    Q22027Revenue = [decimal]42556.23
    Q32027Revenue = [decimal]42661.95
    Q42026NetIncome = [decimal]-937.27
    Q12027NetIncome = [decimal]1513.67
    Q22027NetIncome = [decimal]1116.00
    Q32027NetIncome = [decimal]140.67
}

# Period 1 is 2026-11-10 through 2027-11-09: 52 days of 2026 and 313 of 2027.
# Period 2 is 2027-11-10 through 2028-11-09: 52 days of 2027 and 314 of leap-year 2028.
function Rebase-Annual([decimal]$prior,[int]$priorDays,[int]$priorYearDays,[decimal]$current,[int]$currentDays,[int]$currentYearDays) {
    $prior * $priorDays / $priorYearDays + $current * $currentDays / $currentYearDays
}

# For P1, preserve the strong Humana seasonality by using available quarterly
# consensus and deriving Q4 2027 as FY2027 less Q1-Q3. P1 contains 52/92 of
# Q4 2026, all of Q1-Q3 2027, and 40/92 of Q4 2027.
[decimal]$ConsensusQ42027Revenue = $Consensus.FY2027Revenue-$Consensus.Q12027Revenue-$Consensus.Q22027Revenue-$Consensus.Q32027Revenue
[decimal]$ConsensusQ42027NI = $Consensus.FY2027NetIncome-$Consensus.Q12027NetIncome-$Consensus.Q22027NetIncome-$Consensus.Q32027NetIncome
[decimal]$ConsensusP1Revenue = $Consensus.Q42026Revenue*52/92 + $Consensus.Q12027Revenue+$Consensus.Q22027Revenue+$Consensus.Q32027Revenue + $ConsensusQ42027Revenue*40/92
[decimal]$ConsensusP1NI = $Consensus.Q42026NetIncome*52/92 + $Consensus.Q12027NetIncome+$Consensus.Q22027NetIncome+$Consensus.Q32027NetIncome + $ConsensusQ42027NI*40/92
# No 2028 quarterly consensus is available, so P2 uses day-weighted FY2027/28.
[decimal]$ConsensusP2Revenue = Rebase-Annual $Consensus.FY2027Revenue 52 365 $Consensus.FY2028Revenue 314 366
[decimal]$ConsensusP2NI = Rebase-Annual $Consensus.FY2027NetIncome 52 365 $Consensus.FY2028NetIncome 314 366

$ComparisonRows = @()
foreach ($period in 1..2) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNI = 0
    for ($i=0; $i -lt $Cases.Count; $i++) {
        $row = $ProFormaRebuilt[$i].Rows[$period-1]
        $weightedRevenue += $Cases[$i].P * $row.Rev
        $weightedNI += $Cases[$i].P * $row.NI
    }
    $o2 = $ProFormaRebuilt[1].Rows[$period-1]
    [decimal]$consensusRevenue = if ($period -eq 1) { $ConsensusP1Revenue } else { $ConsensusP2Revenue }
    [decimal]$consensusNI = if ($period -eq 1) { $ConsensusP1NI } else { $ConsensusP2NI }
    $ComparisonRows += [pscustomobject]@{Period="P$period";Series='Consensus rebased';Revenue=$consensusRevenue;NI=$consensusNI;EPS=$consensusNI/$Shares}
    $ComparisonRows += [pscustomobject]@{Period="P$period";Series='Probability-weighted model';Revenue=$weightedRevenue;NI=$weightedNI;EPS=$weightedNI/$Shares}
    $ComparisonRows += [pscustomobject]@{Period="P$period";Series='O2 Pricing recovery';Revenue=$o2.Rev;NI=$o2.NI;EPS=$o2.NI/$Shares}
}

$GapRows = @()
foreach ($period in 1..2) {
    $o2 = $ProFormaRebuilt[1].Rows[$period-1]
    [decimal]$consensusRevenue = if ($period -eq 1) { $ConsensusP1Revenue } else { $ConsensusP2Revenue }
    [decimal]$consensusNI = if ($period -eq 1) { $ConsensusP1NI } else { $ConsensusP2NI }
    [decimal]$gap = $consensusNI - $o2.NI
    [decimal]$o2NetMargin = $o2.NI / $o2.Rev
    [decimal]$scale = ($consensusRevenue - $o2.Rev) * $o2NetMargin
    # FactSet supplies no analyst adjustment bridge. Central basis is therefore
    # zero, with any hidden basis difference necessarily left in the residual.
    [decimal]$basis = 0
    [decimal]$margin = $gap - $basis - $scale
    $GapRows += [pscustomobject]@{Period="P$period";Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin;Check=$basis+$scale+$margin-$gap;O2NetMargin=$o2NetMargin}
}

function Final-Value([object]$rebuilt,[decimal]$gentivaPV,[decimal]$shares) {
    [decimal]$unfloored = $rebuilt.Unfloored + $gentivaPV
    [decimal]$value = if ($unfloored -gt 0) { $unfloored } else { 0 }
    $value / $shares
}

function Weighted-Value([object[]]$results,[decimal]$gentivaPV,[decimal]$shares) {
    [decimal]$total = 0
    for ($i=0; $i -lt $Cases.Count; $i++) {
        $total += $Cases[$i].P * (Final-Value $results[$i] $gentivaPV $shares)
    }
    $total
}

# MCH outside-method diagnostic 1: change only the discount rate from the
# policy's 9.29% equity hurdle to MCH's 8.5% WACC.
[decimal]$MCHRate = [decimal]0.085
$MCHRateResults = @($Cases | ForEach-Object { Rebuild $_ $ProFormaL $ProFormaIC $MCHRate })
[decimal]$MCHGentivaPV = $GentivaNet / (DF $MCHRate 1)
[decimal]$MCHRateWeighted = Weighted-Value $MCHRateResults $MCHGentivaPV $Shares
$MCHRateRows = @()
for ($i=0; $i -lt $Cases.Count; $i++) {
    [decimal]$newPS = Final-Value $MCHRateResults[$i] $MCHGentivaPV $Shares
    $MCHRateRows += [pscustomobject]@{ID=$Cases[$i].ID;PerShare=$newPS;Effect=$newPS-$Corrected[$i].NewPS}
}

# MCH outside-method diagnostic 2: change only the explicit horizon from ten
# years to five, retaining this model's outcome-specific perpetual growth and
# period-5 operating/reinvestment ratios.
function Five-Year-Value($case,$full,[decimal]$rate,[decimal]$financingShare,[decimal]$gentivaPV,[decimal]$shares) {
    [decimal]$explicitPV = 0
    foreach ($row in $full.Rows | Where-Object { $_.P -le 5 }) {
        $explicitPV += $row.OCF / (DF $rate $row.P)
    }
    [decimal]$terminalPV = 0
    if ($case.event -eq 0) {
        $last = $full.Rows[4]
        [decimal]$tr = $last.Rev * (1 + $case.g)
        [decimal]$ti = $last.Ins * (1 + $case.g)
        [decimal]$tc = $last.CW * (1 + $case.g)
        [decimal]$toi = $ti*$case.im[4] + $tc*$case.cm[4] + $tr*$case.corp[4]
        [decimal]$tpretax = $toi - $last.Debt*$case.ir[4]
        [decimal]$tni = $tpretax - (Tax $tpretax $case.lossTax) - $tr*$EquityLossRate
        [decimal]$tda = $tr*$case.da[4]
        [decimal]$tcap = $tr*$case.cap[4]
        [decimal]$tnwc = $tr*$case.nwc[4]
        [decimal]$twc = $tnwc - $last.NWC
        [decimal]$tother = ($ti-$last.Ins)*$case.reg + $tc*$case.cwr[4]
        [decimal]$tnet = $tcap-$tda+$twc+$tother
        [decimal]$tborrow = $financingShare*$tnet
        [decimal]$tocf = $tni+$tda-$tcap-$twc-$tother+$tborrow
        $terminalPV = ($tocf/($rate-$case.g))/(DF $rate 5)
    }
    [decimal]$unfloored = $explicitPV+$terminalPV+$Excess+$gentivaPV
    [decimal]$value = if ($unfloored -gt 0) { $unfloored } else { 0 }
    $value/$shares
}

[decimal]$FiveYearWeighted = 0
$FiveYearRows = @()
for ($i=0; $i -lt $Cases.Count; $i++) {
    [decimal]$ps = Five-Year-Value $Cases[$i] $ProFormaRebuilt[$i] $CorrectR $ProFormaL $GentivaPV $Shares
    $FiveYearWeighted += $Cases[$i].P*$ps
    $FiveYearRows += [pscustomobject]@{ID=$Cases[$i].ID;PerShare=$ps;Effect=$ps-$Corrected[$i].NewPS}
}

# MCH Gordon cross-check diagnostic 3: change only every going-concern outcome's
# terminal growth convention to 2.5%.
$CommonGrowthCases = @()
foreach ($case in $Cases) {
    $copy = $case | Select-Object *
    if ($copy.event -eq 0) { $copy.g = [decimal]0.025 }
    $CommonGrowthCases += $copy
}
$CommonGrowthResults = @($CommonGrowthCases | ForEach-Object { Rebuild $_ $ProFormaL $ProFormaIC $CorrectR })
[decimal]$CommonGrowthWeighted = Weighted-Value $CommonGrowthResults $GentivaPV $Shares

# MCH states only a rounded diluted count of 0.12bn; set exactly 120m for this
# diagnostic and change nothing else.
[decimal]$MCHShares = 120
[decimal]$MCHShareWeighted = 0
$MCHShareRows = @()
for ($i=0; $i -lt $Cases.Count; $i++) {
    [decimal]$unfloored = $Corrected[$i].FinalUnfloored
    [decimal]$value = if ($unfloored -gt 0) { $unfloored } else { 0 }
    [decimal]$newPS = $value/$MCHShares
    $MCHShareWeighted += $Cases[$i].P*$newPS
    $MCHShareRows += [pscustomobject]@{ID=$Cases[$i].ID;PerShare=$newPS;Effect=$newPS-$Corrected[$i].NewPS}
}

# Quantify the effect of MCH's erroneous $9.6bn net-cash bridge versus this
# model's $28m excess asset. This is a sensitivity only and is not adopted.
[decimal]$MCHNetCash = 9600
[decimal]$NetCashIncrement = $MCHNetCash-$Excess
[decimal]$NetCashWeightedEffect = 0
$NetCashRows = @()
for ($i=0; $i -lt $Cases.Count; $i++) {
    [decimal]$oldUnfloored = $Corrected[$i].FinalUnfloored
    [decimal]$newUnfloored = $oldUnfloored+$NetCashIncrement
    [decimal]$oldValue = if ($oldUnfloored -gt 0) { $oldUnfloored } else { 0 }
    [decimal]$newValue = if ($newUnfloored -gt 0) { $newUnfloored } else { 0 }
    [decimal]$effect = ($newValue-$oldValue)/$Shares
    $NetCashWeightedEffect += $Cases[$i].P*$effect
    $NetCashRows += [pscustomobject]@{ID=$Cases[$i].ID;Effect=$effect}
}

# Quantify MCH's 2% capex-intensity disagreement on this model's full schedules.
$HighCapexCases = @()
foreach ($case in $Cases) {
    $copy = $case | Select-Object *
    $copy.cap = [decimal[]](1..10 | ForEach-Object { [decimal]0.02 })
    $HighCapexCases += $copy
}
$HighCapexResults = @($HighCapexCases | ForEach-Object { Rebuild $_ $ProFormaL $ProFormaIC $CorrectR })
[decimal]$HighCapexWeighted = Weighted-Value $HighCapexResults $GentivaPV $Shares
$HighCapexRows = @()
for ($i=0; $i -lt $Cases.Count; $i++) {
    [decimal]$newPS = Final-Value $HighCapexResults[$i] $GentivaPV $Shares
    $HighCapexRows += [pscustomobject]@{ID=$Cases[$i].ID;PerShare=$newPS;Effect=$newPS-$Corrected[$i].NewPS}
}

"KNOWN TEST: $Known"
"CONSENSUS INPUTS"
[pscustomobject]$Consensus | Format-List
"CONSENSUS AND MODEL (USD millions; EPS on 121.83725m shares)"
$ComparisonRows | ForEach-Object { [pscustomobject]@{Period=$_.Period;Series=$_.Series;Revenue=[math]::Round([double]$_.Revenue,2);NetIncome=[math]::Round([double]$_.NI,2);EPS=[math]::Round([double]$_.EPS,2)} } | Format-Table -AutoSize
"GAP DECOMPOSITION: CONSENSUS MINUS O2"
$GapRows | ForEach-Object { [pscustomobject]@{Period=$_.Period;Gap=[math]::Round([double]$_.Gap,2);Basis=[math]::Round([double]$_.Basis,2);Scale=[math]::Round([double]$_.Scale,2);Margin=[math]::Round([double]$_.Margin,2);Check=[math]::Round([double]$_.Check,8);O2NetMargin=[math]::Round([double]$_.O2NetMargin,6)} } | Format-Table -AutoSize
"OUTSIDE-METHOD BRIDGES"
[pscustomobject]@{
    CorrectedWeighted=[math]::Round([double]$correctedWeighted,2)
    MCHRateWeighted=[math]::Round([double]$MCHRateWeighted,2)
    MCHRateEffect=[math]::Round([double]($MCHRateWeighted-$correctedWeighted),2)
    FiveYearWeighted=[math]::Round([double]$FiveYearWeighted,2)
    FiveYearEffect=[math]::Round([double]($FiveYearWeighted-$correctedWeighted),2)
    CommonGrowthWeighted=[math]::Round([double]$CommonGrowthWeighted,2)
    CommonGrowthEffect=[math]::Round([double]($CommonGrowthWeighted-$correctedWeighted),2)
    MCHShareWeighted=[math]::Round([double]$MCHShareWeighted,2)
    MCHShareEffect=[math]::Round([double]($MCHShareWeighted-$correctedWeighted),2)
} | Format-List
"MCH 8.5% RATE BY OUTCOME"
$MCHRateRows | ForEach-Object { [pscustomobject]@{ID=$_.ID;PerShare=[math]::Round([double]$_.PerShare,2);Effect=[math]::Round([double]$_.Effect,2)} } | Format-Table -AutoSize
"FIVE-YEAR HORIZON BY OUTCOME"
$FiveYearRows | ForEach-Object { [pscustomobject]@{ID=$_.ID;PerShare=[math]::Round([double]$_.PerShare,2);Effect=[math]::Round([double]$_.Effect,2)} } | Format-Table -AutoSize
"MCH 120M SHARE COUNT BY OUTCOME"
$MCHShareRows | ForEach-Object { [pscustomobject]@{ID=$_.ID;PerShare=[math]::Round([double]$_.PerShare,2);Effect=[math]::Round([double]$_.Effect,2)} } | Format-Table -AutoSize
"MCH NET-CASH ERROR SENSITIVITY"
$NetCashRows | ForEach-Object { [pscustomobject]@{ID=$_.ID;Effect=[math]::Round([double]$_.Effect,2)} } | Format-Table -AutoSize
"Net-cash weighted effect: $([math]::Round([double]$NetCashWeightedEffect,2))"
"MCH 2% CAPEX SENSITIVITY"
$HighCapexRows | ForEach-Object { [pscustomobject]@{ID=$_.ID;PerShare=[math]::Round([double]$_.PerShare,2);Effect=[math]::Round([double]$_.Effect,2)} } | Format-Table -AutoSize
"2% capex weighted effect: $([math]::Round([double]($HighCapexWeighted-$correctedWeighted),2))"
