$ErrorActionPreference = 'Stop'
$creditLimit = [decimal]3.75
$eligibleCashExample = [decimal]0.193
$localLinesExample = [decimal]0.641
$sbcShare = [decimal]0.0195
$forwardSavingsCap = [decimal]0.20
$cycleLow = (Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-stage3-C.csv'))[2]

$unadjustedEbitda = [decimal]$cycleLow.EBIT + [decimal]$cycleLow.DA
$sbc = [decimal]$cycleLow.Revenue * $sbcShare
$illustrativeLow = ([decimal]$cycleLow.Debt - $eligibleCashExample) / $creditLimit
$illustrativeHigh = ([decimal]$cycleLow.Debt + $localLinesExample - $eligibleCashExample) / $creditLimit
$beforeSavings = $unadjustedEbitda + $sbc
$withSavingsCap = $beforeSavings*(1+$forwardSavingsCap)
'P3 proxy EBITDA {0:F3}; estimated SBC {1:F3}; EBITDA with eligible savings cap fully available {2:F3}; illustrative minimum EBITDA interval {3:F3}–{4:F3}' -f $unadjustedEbitda,$sbc,$withSavingsCap,$illustrativeLow,$illustrativeHigh
