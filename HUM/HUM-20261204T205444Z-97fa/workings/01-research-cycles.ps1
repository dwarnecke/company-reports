# Historical reported operating income and revenue in consistent units within each series.
$recent = @(
    [pscustomobject]@{ Period='2022'; Operating=3800; Revenue=92870 }
    [pscustomobject]@{ Period='2023'; Operating=4013; Revenue=106374 }
    [pscustomobject]@{ Period='2024'; Operating=2562; Revenue=117761 }
    [pscustomobject]@{ Period='2025'; Operating=2704; Revenue=129664 }
    [pscustomobject]@{ Period='TTM Sep-26'; Operating=2381; Revenue=154185 }
)
$early = @(
    [pscustomobject]@{ Period='2000'; Operating=142605; Expenses=10453345 }
    [pscustomobject]@{ Period='2001'; Operating=208382; Expenses=9986504 }
    [pscustomobject]@{ Period='2002'; Operating=227186; Expenses=11033995 }
    [pscustomobject]@{ Period='2003'; Operating=362083; Expenses=11864228 }
)
$earlyFederalPeak = [decimal]'42.0'
$earlyFederalTrough = [decimal]'33.8'
$earlyMembersPeak = [decimal]'6.3'
$earlyMembersTrough = [decimal]'4.7'

$recentSum = [decimal]0
foreach ($year in $recent) {
    $margin = [decimal]$year.Operating / [decimal]$year.Revenue
    if ($year.Period -ne 'TTM Sep-26') { $recentSum += $margin }
    '{0}: operating margin {1:P2}' -f $year.Period, $margin
}
'2022-25 simple annual average: {0:P2}' -f ($recentSum / [decimal]4)
$earlySum = [decimal]0
foreach ($year in $early) {
    $margin = [decimal]$year.Operating / ([decimal]$year.Operating + [decimal]$year.Expenses)
    $earlySum += $margin
    '{0}: operating margin {1:P2}' -f $year.Period, $margin
}
'2000-03 simple annual average: {0:P2}' -f ($earlySum / [decimal]4)
'Early contraction in federal outlays: {0:P1}; contraction in membership: {1:P1}' -f (($earlyFederalTrough / $earlyFederalPeak) - [decimal]1), (($earlyMembersTrough / $earlyMembersPeak) - [decimal]1)
