$ErrorActionPreference = 'Stop'

# Report-stage presentation check. All source cash flows and constants come from
# the final reviewed schedules in 06-review-final-check.ps1. USD millions.
$reviewOutput = . .\06-review-final-check.ps1

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic control failed' }

Write-Output 'Outcome|Period|Revenue|OwnerCash|OwnerCashMargin|PresentValue'
foreach ($id in @('O1','O2','O3','O4')) {
  foreach ($period in @(1,5,10)) {
    $row = $review[$id].Rows[$period-1]
    [decimal]$factor = 1
    1..$period | ForEach-Object { $factor *= (1 + $r) }
    [decimal]$pv = $row.OwnerCash / $factor
    Write-Output ('{0}|P{1}|{2:N6}|{3:N6}|{4:P6}|{5:N6}' -f $id,$period,$row.Revenue,$row.OwnerCash,($row.OwnerCash/$row.Revenue),$pv)
  }
  Write-Output ('{0}|Terminal|{1:N6}|{2:N6}|{3:P6}|{4:N6}' -f $id,$review[$id].TerminalRevenue,$review[$id].TerminalOwnerCash,($review[$id].TerminalOwnerCash/$review[$id].TerminalRevenue),$review[$id].PVTerminal)
}

$distressRow = $review.O5.Rows[0]
[decimal]$distressPV = $distressRow.OwnerCash / (1 + $r)
Write-Output ('O5|P1|{0:N6}|{1:N6}|{2:P6}|{3:N6}' -f $distressRow.Revenue,$distressRow.OwnerCash,($distressRow.OwnerCash/$distressRow.Revenue),$distressPV)

