$ErrorActionPreference = 'Stop'

# Report-only formatting calculations from the final Review schedules.
# No operating assumptions, outcomes, probabilities, or values are changed.
$null = . .\06-review-recompute.ps1

function F1([decimal]$x) { $x.ToString('0.0') }
function F2([decimal]$x) { $x.ToString('0.00') }
function P1([decimal]$x) { ($x * [decimal]100).ToString('0.0') + '%' }

'KEY-YEAR DISPLAY INPUTS'
'Outcome|Metric|Period 1|Period 5|Period 10|Terminal'
foreach ($result in $reviewResults) {
    $r1 = $result.Rows[0]
    $r5 = $result.Rows[4]
    $r10 = $result.Rows[9]
    '{0}|Revenue|{1}|{2}|{3}|{4}' -f $result.Outcome.Id,(F1 $r1.Revenue),(F1 $r5.Revenue),(F1 $r10.Revenue),(F1 $result.TerminalRevenue)
    '{0}|Owner-cash margin|{1}|{2}|{3}|{4}' -f $result.Outcome.Id,(P1 ($r1.OwnerCash/$r1.Revenue)),(P1 ($r5.OwnerCash/$r5.Revenue)),(P1 ($r10.OwnerCash/$r10.Revenue)),(P1 ($result.TerminalOwnerCash/$result.TerminalRevenue))
    '{0}|Owner cash|{1}|{2}|{3}|{4}' -f $result.Outcome.Id,(F1 $r1.OwnerCash),(F1 $r5.OwnerCash),(F1 $r10.OwnerCash),(F1 $result.TerminalOwnerCash)
    '{0}|Present value|{1}|{2}|{3}|{4}' -f $result.Outcome.Id,(F1 $r1.PVCash),(F1 $r5.PVCash),(F1 $r10.PVCash),(F1 $result.PVTerminal)
}
''
'TERMINAL REINVESTMENT RATE'
'Outcome|Total net investment|NOPAT|Rate'
foreach ($result in $reviewResults) {
    '{0}|{1}|{2}|{3}' -f $result.Outcome.Id,(F1 $result.TerminalNetInvestment),(F1 $result.TerminalNOPAT),(P1 ($result.TerminalNetInvestment/$result.TerminalNOPAT))
}
''
'WEIGHTED CHECK'
"Exact schedules: $($weightedExact.ToString('0.000000'))"
"Displayed table: $($weightedDisplayed.ToString('0.000000'))"
