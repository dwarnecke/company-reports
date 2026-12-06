# Presentation-only calculations for the AAPL final report.
# Inputs are copied from the completed Review and Model records.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$smoke = [decimal]1 / 10 + [decimal]2 / 10
if ($smoke -ne [decimal]0.3) { throw 'Decimal arithmetic smoke test failed.' }

$rows = @(
    [pscustomobject]@{Name='Ecosystem renewal'; Probability=[decimal]0.23; Value=[decimal]185.65; P1Revenue=[decimal]520.1955; P1OwnerCash=[decimal]126.308908169; TerminalRevenue=[decimal]932.6; TerminalOwnerCash=[decimal]228.987},
    [pscustomobject]@{Name='Durable incumbency'; Probability=[decimal]0.45; Value=[decimal]130.53; P1Revenue=[decimal]510.879555; P1OwnerCash=[decimal]120.996358292; TerminalRevenue=[decimal]747.1; TerminalOwnerCash=[decimal]157.364},
    [pscustomobject]@{Name='Regulated platform'; Probability=[decimal]0.16; Value=[decimal]85.69; P1Revenue=[decimal]506.70772; P1OwnerCash=[decimal]121.931746204; TerminalRevenue=[decimal]612.4; TerminalOwnerCash=[decimal]92.737},
    [pscustomobject]@{Name='Compute squeeze'; Probability=[decimal]0.09; Value=[decimal]80.78; P1Revenue=[decimal]509.755875; P1OwnerCash=[decimal]116.625672736; TerminalRevenue=[decimal]692.6; TerminalOwnerCash=[decimal]91.202},
    [pscustomobject]@{Name='Interface loss'; Probability=[decimal]0.065; Value=[decimal]32.88; P1Revenue=[decimal]506.70772; P1OwnerCash=[decimal]114.686970645; TerminalRevenue=[decimal]398.4; TerminalOwnerCash=[decimal]17.262},
    [pscustomobject]@{Name='Solvency failure'; Probability=[decimal]0.005; Value=[decimal]0; P1Revenue=[decimal]0; P1OwnerCash=[decimal]0; TerminalRevenue=[decimal]0; TerminalOwnerCash=[decimal]0}
)

[decimal]$weighted = 0
foreach ($row in $rows) {
    $weighted += $row.Probability * $row.Value
    if ($row.P1Revenue -gt 0) {
        [decimal]$p1Margin = $row.P1OwnerCash / $row.P1Revenue
        [decimal]$terminalMargin = $row.TerminalOwnerCash / $row.TerminalRevenue
        Write-Output ('MARGIN {0} p1={1:P4} terminal={2:P4}' -f $row.Name,$p1Margin,$terminalMargin)
    }
}
Write-Output ('WEIGHTED cent_table={0:N8} rounded_whole={1:N0}' -f $weighted,$weighted)
