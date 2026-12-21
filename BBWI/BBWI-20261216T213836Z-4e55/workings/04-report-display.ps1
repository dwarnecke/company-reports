$ErrorActionPreference = 'Stop'
# Figures come from the final outcome table as printed. Dollar rounding is for the report only.
$outcomes = @(
    @{Name='Core Renewal'; Probability=[decimal]0.50; Value=[decimal]34.63}
    @{Name='Wholesale Breakout'; Probability=[decimal]0.15; Value=[decimal]53.95}
    @{Name='Franchise Erosion'; Probability=[decimal]0.30; Value=[decimal]8.50}
    @{Name='Credit Restructuring'; Probability=[decimal]0.05; Value=[decimal]0.00}
)
$close = [decimal]14.77
$session = '2026-12-16'
function ReportValue([decimal]$value) {
    if ([math]::Abs($value) -lt 5) { return [math]::Round($value, 2, [MidpointRounding]::AwayFromZero) }
    [math]::Round($value, 0, [MidpointRounding]::AwayFromZero)
}
if ((ReportValue ([decimal]8.50)) -ne 9) { throw 'Report rounding check failed.' }
$weighted = [decimal]0
$p = [decimal]0
foreach ($o in $outcomes) {
    $weighted += $o.Probability * $o.Value
    $p += $o.Probability
    '{0} | {1:P0} | {2}' -f $o.Name,$o.Probability,(ReportValue $o.Value)
}
if ($p -ne 1 -or $weighted -ne [decimal]27.9575) { throw 'Final table reconciliation failed.' }
'Weighted fair value: {0}. Regular session {1} close for display: {2}.' -f (ReportValue $weighted),$session,(ReportValue $close)

