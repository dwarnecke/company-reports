[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# MarketScreener annual and quarterly consensus, accessed 2026-12-16, USD billion.
$ConsensusSales = [decimal[]]@(41.815,53.729,66.405)
$ConsensusNetIncome = [decimal[]]@(1.860,2.617,3.629)
$ConsensusQ4Sales = [decimal[]]@(11.964,15.667)
$ConsensusQ4NI = [decimal[]]@(0.5046,0.8810)
$q4NextSales = $ConsensusSales[2]*$ConsensusQ4Sales[1]/$ConsensusSales[1]
$q4NextNI = $ConsensusNetIncome[2]*$ConsensusQ4NI[1]/$ConsensusNetIncome[1]
$ConsensusQ4Sales += $q4NextSales
$ConsensusQ4NI += $q4NextNI
$bdrTarget = [decimal]115
$bdrRatio = [decimal]120
$ptaxSell = [decimal]5.7691
$walmartFY26OperatingIncome = [decimal]29.825
$walmartFY26EffectiveTax = [decimal]0.244
$walmartFY26AverageAssets = [decimal]272.746
$walmartFY26AveragePayables = [decimal]60.864
$walmartFY26AverageAccruals = [decimal]30.266
$shares = [decimal]0.050696914
$discount = [decimal]0.0946
$growth = [decimal]0.035
$excess = [decimal]5.7151151398888369220701014953
$reporting = [ordered]@{
    A = @{Name='Marketplace compounds'; P=[decimal]0.50; Before=[decimal]2529.67; P5=[decimal]75; P10=[decimal]125}
    B = @{Name='Deposit-funded scale'; P=[decimal]0.20; Before=[decimal]3047.09; P5=[decimal]89; P10=[decimal]158}
    C = @{Name='Marketplace fragments'; P=[decimal]0.15; Before=[decimal]1202.20; P5=[decimal]63; P10=[decimal]87}
    D = @{Name='Credit retrenches'; P=[decimal]0.10; Before=[decimal]2267.78; P5=[decimal]68; P10=[decimal]108}
    E = @{Name='Funding crisis'; P=[decimal]0.05; Before=[decimal]0}
}
$q4DayFraction = [decimal]15/92
$invariant = [System.Globalization.CultureInfo]::InvariantCulture

function Assert-Precision([decimal]$actual,[decimal]$expected,[decimal]$tol,[string]$label) {
    if ([Math]::Abs($actual-$expected) -gt $tol) { throw "$label failed against $expected (calculated $actual)." }
}

Assert-Precision (([decimal]100*[decimal]1.1)*[decimal]1.1) 121 ([decimal]0.000000001) 'Known compound case'
$values = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv'))
$debtStage = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-debt-only-values.csv'))
$term = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv'))
$valueTable = foreach ($id in $reporting.Keys) {
    $outcome = $reporting[$id]
    $shareValue = [decimal]0
    $afterDebt = [decimal]0
    if ($id -ne 'E') {
        $result = $values | Where-Object {$_.ID -eq $id}
        $t = $term | Where-Object {$_.ID -eq $id}
        foreach ($period in @(5,10)) {
            $revenueGap = [decimal]$result."P${period}Sales"/[decimal]$outcome["P$period"]-1
            if ([Math]::Abs($revenueGap) -gt [decimal]0.25) { throw "$id P$period misses the research envelope." }
        }
        $publish = [decimal]$result.TailAdjusted
        $factor = [decimal]1
        for ($year=0;$year -lt 10;$year++) { $factor *= 1+$discount }
        $independentValue = ([decimal]$t.PVExplicit+[decimal]$t.TerminalValue/$factor+$excess)/$shares
        Assert-Precision $publish $independentValue ([decimal]0.000000001) "$id corrected valuation"
        Assert-Precision ([decimal]$t.TerminalInvestment) ($growth/[decimal]$t.R*[decimal]$t.NOPAT) ([decimal]0.000000001) "$id terminal investment"
        $debtResult = $debtStage | Where-Object {$_.ID -eq $id}
        Assert-Precision ([Math]::Round([decimal]$debtResult.RebuiltOriginal,2)) $outcome.Before 0 "$id reported original valuation"
        $afterDebt = [Math]::Round([decimal]$debtResult.TailAdjusted,2)
        $shareValue = [Math]::Round($publish,2)
    }
    $step = if ($outcome.P -lt [decimal]0.1) {[decimal]0.01} else {[decimal]0.05}
    Assert-Precision ($outcome.P % $step) 0 ([decimal]0.000000001) "$id probability increment"
    [pscustomobject]@{ID=$id; Name=$outcome.Name; Probability=$outcome.P; Old=$outcome.Before; AfterDebt=$afterDebt; New=$shareValue}
}

$priorWeighted = [decimal]0
$debtWeighted = [decimal]0
$newWeighted = [decimal]0
$probTotal = [decimal]0
foreach ($case in $valueTable) {
    $priorWeighted += $case.Old*$case.Probability
    $debtWeighted += $case.AfterDebt*$case.Probability
    $newWeighted += $case.New*$case.Probability
    $probTotal += $case.Probability
}
Assert-Precision $probTotal 1 ([decimal]0.000000001) 'Displayed probability sum'
$oldRounded = [Math]::Round($priorWeighted,2)
$debtRounded = [Math]::Round($debtWeighted,2)
$newRounded = [Math]::Round($newWeighted,2)

$jsonLines = foreach ($case in $valueTable) {
    $encodedName = ConvertTo-Json -InputObject $case.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $encodedName,
        $case.Probability.ToString('0.00',$invariant),$case.New.ToString('0.00',$invariant)
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$items = ConvertFrom-Json -InputObject $json
if ($items.Count -ne $valueTable.Count) { throw 'JSON outcome count differs from the printed table.' }
$jsonWeighted = [decimal]0
for ($i=0;$i -lt $items.Count;$i++) {
    $j = $items[$i]
    $row = $valueTable[$i]
    if (($j.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $j.name -ne $row.Name) {
        throw 'JSON shape or name differs from the printed table.'
    }
    Assert-Precision ([decimal]$j.probability) $row.Probability 0 'JSON probability'
    Assert-Precision ([decimal]$j.fair_value) $row.New 0 'JSON per-share value'
    $jsonWeighted += [decimal]$j.probability*[decimal]$j.fair_value
}
Assert-Precision ([Math]::Round($jsonWeighted,2)) $newRounded 0 'JSON weighted result'

$valueTable | Format-Table -AutoSize
"Prior weighted from printed outcomes $oldRounded. Final weighted from printed outcomes $newRounded. Signed published difference $($newRounded-$oldRounded)."
"After terminal interest correction $debtRounded. Interest correction difference $($debtRounded-$oldRounded). Ad recalibration difference $($newRounded-$debtRounded)."
"BTG target translated to USD per common share at valuation-date PTAX $($bdrTarget*$bdrRatio/$ptaxSell)."
$walmartComparison = $walmartFY26OperatingIncome*(1-$walmartFY26EffectiveTax)/
    ($walmartFY26AverageAssets-$walmartFY26AveragePayables-$walmartFY26AverageAccruals)
"Walmart FY26 after-tax operating return, simplified net-assets comparison: $walmartComparison."
foreach ($id in @('A','B','C','D')) {
    $annualPath = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv"))
    if ($annualPath.Count -ne 10) { throw "$id has the wrong annual forecast count." }
    $incrementalMargin = ([decimal]$annualPath[9].EBIT-[decimal]$annualPath[4].EBIT)/
        ([decimal]$annualPath[9].Revenue-[decimal]$annualPath[4].Revenue)
    $ownerTotal = [decimal]0
    foreach ($period in $annualPath[0..3]) { $ownerTotal += [decimal]$period.Owner }
    "$id P5-P10 incremental EBIT margin $incrementalMargin. P1-P4 undiscounted owner cash $ownerTotal."
}
$outcomeA = $values | Where-Object {$_.ID -eq 'A'}
$survival = [decimal]0.95
$forecastDiagnostics = for ($t=0;$t -lt 2;$t++) {
    $p = $t+1
    $sales = $ConsensusSales[$t+1]+$q4DayFraction*($ConsensusQ4Sales[$t]-$ConsensusQ4Sales[$t+1])
    $net = $ConsensusNetIncome[$t+1]+$q4DayFraction*($ConsensusQ4NI[$t]-$ConsensusQ4NI[$t+1])
    $modelRevenue = [decimal]$outcomeA."P${p}Sales"
    $modelNI = [decimal]$outcomeA."P${p}NI"
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($result in $values) {
        $weight = $reporting[$result.ID].P
        $weightedSales += $weight*[decimal]$result."P${p}Sales"
        $weightedNI += $weight*[decimal]$result."P${p}NI"
    }
    $scale = ($sales-$modelRevenue)*$modelNI/$modelRevenue
    [pscustomobject]@{
        Period=$p; ConsensusSales=$sales; ConsensusNI=$net; ConsensusEPS=$net/$shares
        CaseASales=$modelRevenue; CaseANI=$modelNI; CaseAEPS=$modelNI/$shares
        ContinuingSales=$weightedSales/$survival; ContinuingNI=$weightedNI/$survival
        ContinuingEPS=$weightedNI/$survival/$shares
        NIgap=$net-$modelNI; Scale=$scale; BasisAndMargin=$net-$modelNI-$scale
    }
}
$forecastDiagnostics | Format-List
$json
