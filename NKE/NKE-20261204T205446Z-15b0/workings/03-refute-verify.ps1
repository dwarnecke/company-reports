$ErrorActionPreference = 'Stop'
$root=$PSScriptRoot
$model=Join-Path $root '03-refute-recompute.ps1'
$old=& $model -Through 0 -PassThru
$mix=& $model -Through 1 -PassThru
$final=& $model -Through 2 -PassThru

function Require-Near([decimal]$left,[decimal]$right,[string]$message) {
    if ([decimal]::Round($left-$right,6) -ne [decimal]0) { throw "$message ($left vs $right)" }
}

# Read the inherited answers only after independently building all three states.
$inherited=Import-Csv (Join-Path $root '02-model-summary.csv')
$inheritedAnnual=Import-Csv (Join-Path $root '02-model-annual.csv')
$inheritedTerminal=Import-Csv (Join-Path $root '02-model-terminal.csv')
$changes = @(
    for ($i=0;$i -lt $old.Summary.Count;$i++) {
        $a=$old.Summary[$i]
        $b=$mix.Summary[$i]
        $c=$final.Summary[$i]
        Require-Near $a.PerShare $inherited[$i].PerShare "$($a.ID) inherited value"
        if ($a.PerShare -ne $b.PerShare) {
            [pscustomobject]@{ Finding='F1'; ID=$a.ID; ProbabilityBefore=$a.Probability; ProbabilityAfter=$b.Probability; Old=$a.PerShare; New=$b.PerShare }
        }
        if ($b.PerShare -ne $c.PerShare) {
            [pscustomobject]@{ Finding='F2'; ID=$b.ID; ProbabilityBefore=$b.Probability; ProbabilityAfter=$c.Probability; Old=$b.PerShare; New=$c.PerShare }
        }
    }
)
for ($i=0;$i -lt $old.Detail.Count;$i++) {
    $a=$old.Detail[$i]
    $b=$inheritedAnnual[$i]
    Require-Near $a.Revenue $b.Revenue "$($a.ID) P$($a.Period) inherited revenue"
    Require-Near $a.NI $b.NICommon "$($a.ID) P$($a.Period) inherited income"
    Require-Near $a.CF $b.OwnerCF "$($a.ID) P$($a.Period) inherited owner cash"
    Require-Near $a.Assets $b.Assets "$($a.ID) P$($a.Period) inherited total assets"
}
for ($i=0;$i -lt 4;$i++) {
    $a=$old.Summary[$i]
    $b=$inheritedTerminal[$i]
    Require-Near $a.Invest11 ([decimal]$b.G/[decimal]$b.R*[decimal]$b.NOPAT) "$($a.ID) original terminal investment"
    $c=$final.Summary[$i]
    Require-Near $c.Invest11 ([decimal]0.03/$c.R*$c.NOPAT11) "$($c.ID) corrected terminal investment"
    if ([math]::Abs($c.P5Gap) -gt [decimal]0.25 -or [math]::Abs($c.P10Gap) -gt [decimal]0.25) { throw "$($c.ID) size requires adjudication" }
}
foreach ($state in @($old,$mix,$final)) {
    if ($state.Detail.Count -ne 40 -or $state.Segments.Count -ne 280) { throw 'Schedule count mismatch' }
    foreach ($year in $state.Detail) {
        Require-Near $year.Balance 0 "$($year.ID) P$($year.Period) balance"
        Require-Near ($year.NI+$year.DA-$year.Capex-$year.DeltaWC+$year.NewDebt) $year.CF "$($year.ID) owner cash"
        $regionRevenue=[decimal]0
        $regionEbit=[decimal]0
        foreach ($segment in $state.Segments | Where-Object { $_.ID -eq $year.ID -and $_.Period -eq $year.Period }) {
            $regionRevenue += $segment.Sales
            $regionEbit += $segment.Operating
        }
        Require-Near $regionRevenue $year.Revenue "$($year.ID) P$($year.Period) regional revenue"
        Require-Near $regionEbit $year.EBIT "$($year.ID) P$($year.Period) regional EBIT"
    }
}
$lower=& $model -Through 2 -PassThru -RateChange ([decimal](-0.01))
$upper=& $model -Through 2 -PassThru -RateChange ([decimal]0.01)
$unlevered=& $model -Through 2 -PassThru -NoNewBorrowing
$held=& $model -Through 2 -PassThru -HoldRatios
$sensitivity = @(
    for ($i=0;$i -lt $final.Summary.Count;$i++) {
        [pscustomobject]@{
            ID=$final.Summary[$i].ID; Minus100=$lower.Summary[$i].PerShare; Plus100=$upper.Summary[$i].PerShare
            NoNewBorrowing=$unlevered.Summary[$i].PerShare; HoldP8=$held.Summary[$i].PerShare
        }
    }
)

$pTotal=[decimal]0
$lines=@(
    foreach ($result in $final.Summary) {
        if (-not $result.ID -or -not $result.Name -or $null -eq $result.PerShare) { throw 'Incomplete outcome' }
        $pTotal += $result.Probability
        if ($result.Probability -ge [decimal]0.10 -and $result.Probability%[decimal]0.05 -ne 0) { throw 'Invalid broad probability step' }
        if ($result.Probability%[decimal]0.01 -ne 0) { throw 'Invalid probability precision' }
        '  {"name": "'+$result.Name+'", "probability": '+$result.Probability.ToString('0.00',[cultureinfo]::InvariantCulture)+', "fair_value": '+$result.PerShare.ToString('0.00',[cultureinfo]::InvariantCulture)+'}'
    }
)
if ([math]::Abs($pTotal-[decimal]1) -gt [decimal]0.000000001) { throw 'Probability sum mismatch' }
$json='['+[Environment]::NewLine+($lines -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$decoded=ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $final.Summary.Count) { throw 'JSON outcome count mismatch' }
$recomputed=[decimal]0
for ($i=0;$i -lt $decoded.Count;$i++) {
    $a=$decoded[$i]
    $b=$final.Summary[$i]
    if ((@($a.PSObject.Properties.Name) -join ',') -ne 'name,probability,fair_value' -or $a.name -ne $b.Name -or [decimal]$a.probability -ne $b.Probability -or [decimal]$a.fair_value -ne [decimal]::Round($b.PerShare,2)) { throw 'Outcome JSON mismatch' }
    $recomputed += [decimal]$a.probability*[decimal]$a.fair_value
}
Require-Near ([decimal]::Round($recomputed,2)) $final.WeightedPrinted 'Printed weighted value'
$changes | Export-Csv (Join-Path $root '03-refute-change-log.csv') -NoTypeInformation
$sensitivity | Export-Csv (Join-Path $root '03-refute-sensitivities.csv') -NoTypeInformation
$final.Detail | Export-Csv (Join-Path $root '03-refute-corrected-annual.csv') -NoTypeInformation
$final.Segments | Export-Csv (Join-Path $root '03-refute-corrected-segments.csv') -NoTypeInformation
$final.Summary | Export-Csv (Join-Path $root '03-refute-corrected-values.csv') -NoTypeInformation

$diagnostics = foreach ($a in $final.Summary | Where-Object ID -ne E) {
    $rows=@($final.Detail|Where-Object ID -eq $a.ID)
    [pscustomobject]@{
        ID=$a.ID; MarginP1=$rows[0].Margin; MarginP5=$rows[4].Margin; MarginP8=$rows[7].Margin
        MarginP10=$rows[9].Margin; Growth10=$rows[9].Growth; IncrementalMargin10=$rows[9].IncrementalMargin
        WC10=$rows[9].WC; Investment10=$rows[9].NetInvestment; Invest11=$a.Invest11; CF11=$a.CF11
    }
}
$diagnostics | Format-Table -AutoSize
$changes | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
'F1 aggregate: {0}; F2 aggregate: {1}; from printed: {2}' -f ($mix.Weighted-$old.Weighted),($final.Weighted-$mix.Weighted),$final.WeightedPrinted
$json
