# Presentation calculations for the final MRNA report.
# Uses the reviewed outcome schedules without changing any operating assumption.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$auditOutput = . .\06-review-audit.ps1
$baseR = $reviewR

function Pct([decimal]$x) { '{0:N4}' -f [double]($x * 100) }
function Num([decimal]$x) { '{0:N6}' -f [double]$x }

Write-Output 'BRIDGE|ID|ExplicitPV|TerminalPV|Equity|PerShare'
foreach ($case in $rcases) {
    $reviewR = $baseR
    $v = ReviewValue $case Final
    if ($case.Default) {
        $remaining = $reviewExcess
        foreach ($row in $v.Rows) { $remaining += $row.OwnerCash }
        $grossEstate = $remaining + [decimal]0.30 * $v.Rows[-1].IC
        $unfloored = $grossEstate - [decimal]3600
        Write-Output ("BRIDGE|{0}|0|0|0|0|Unfloored={1}|GrossEstate={2}" -f $case.ID,(Num $unfloored),(Num $grossEstate))
    } else {
        Write-Output ("BRIDGE|{0}|{1}|{2}|{3}|{4}" -f $case.ID,(Num $v.ExplicitPV),(Num $v.Terminal.PV),(Num $v.Equity),(Num $v.PerShare))
    }
}

Write-Output 'RATE|ID|Minus100bp|Base|Plus100bp'
foreach ($case in $rcases) {
    $reviewR = [decimal]0.0839
    $low = ReviewValue $case Final
    $reviewR = $baseR
    $base = ReviewValue $case Final
    $reviewR = [decimal]0.1039
    $high = ReviewValue $case Final
    Write-Output ("RATE|{0}|{1}|{2}|{3}" -f $case.ID,(Num $low.PerShare),(Num $base.PerShare),(Num $high.PerShare))
}
$reviewR = $baseR

Write-Output 'KEY|ID|Period|Revenue|OwnerCashMargin|OwnerCash|PV'
foreach ($case in $rcases) {
    $v = ReviewValue $case Final
    foreach ($t in @(1,5,10)) {
        if ($t -le $case.N) {
            $row = $v.Rows[$t-1]
            Write-Output ("KEY|{0}|P{1}|{2}|{3}|{4}|{5}" -f $case.ID,$t,(Num $row.Revenue),(Pct ($row.OwnerCash/$row.Revenue)),(Num $row.OwnerCash),(Num $row.PV))
        }
    }
    if ($case.Default) {
        $row = $v.Rows[-1]
        Write-Output ("KEY|{0}|P4-resolution|{1}|{2}|{3}|0" -f $case.ID,(Num $row.Revenue),(Pct ($row.OwnerCash/$row.Revenue)),(Num $row.OwnerCash))
    } else {
        $term = $v.Terminal
        Write-Output ("KEY|{0}|Terminal|{1}|{2}|{3}|{4}" -f $case.ID,(Num $term.Revenue),(Pct ($term.OwnerCash/$term.Revenue)),(Num $term.OwnerCash),(Num $term.PV))
    }
}

Write-Output 'TERMINAL|ID|Growth|ReinvestmentRate|ROC'
foreach ($case in ($rcases | Where-Object { -not $_.Default })) {
    $v = ReviewValue $case Final
    $term = $v.Terminal
    $nopat = $term.ROC * $v.Rows[-1].IC
    $reinvestmentRate = if ($nopat -ne 0) { $term.NetInvestment / $nopat } else { [decimal]0 }
    Write-Output ("TERMINAL|{0}|{1}|{2}|{3}" -f $case.ID,(Pct $case.G),(Pct $reinvestmentRate),(Pct $term.ROC))
}

$reviewR = $baseR
