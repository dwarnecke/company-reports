[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$tolerance = [decimal]0.000000001
$expected = @(
    @{Name='Bundle Recovery'; Probability=[decimal]0.25; Value=[decimal]724.05},
    @{Name='Footprint Stabilization'; Probability=[decimal]0.50; Value=[decimal]392.54},
    @{Name='Access Displacement'; Probability=[decimal]0.20; Value=[decimal]0.00},
    @{Name='Balance-Sheet Restructuring'; Probability=[decimal]0.05; Value=[decimal]0.00}
)
$ledger = @(
    @([decimal]726.05, [decimal]724.25, [decimal]724.06, [decimal]724.05),
    @([decimal]394.59, [decimal]392.74, [decimal]392.55, [decimal]392.54),
    @([decimal]0.00, [decimal]0.00, [decimal]0.00, [decimal]0.00)
)

if ([decimal]0.25 * [decimal]8 -ne 2) { throw 'Decimal arithmetic check failed' }
$json = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
if ($json.Count -ne $expected.Count) { throw 'Outcome count mismatch' }
$totalP = [decimal]0
$weighted = [decimal]0
for ($i=0; $i -lt $json.Count; $i++) {
    $item = $json[$i]
    $reference = $expected[$i]
    $p = [decimal]$item.probability
    $v = [decimal]$item.fair_value
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $item.name -ne $reference.Name -or $p -ne $reference.Probability -or $v -ne $reference.Value) { throw 'Report and JSON mismatch' }
    $allowedStep = [decimal]0.05
    if ($p -lt [decimal]0.10) { $allowedStep = [decimal]0.01 }
    if (($p % $allowedStep) -ne 0) { throw 'Invalid probability step' }
    $totalP += $p
    $weighted += $p * $v
    if ($i -lt $ledger.Count -and $ledger[$i][-1] -ne $v) { throw 'Change log and table mismatch' }
}
if ([math]::Abs($totalP - 1) -gt $tolerance -or [math]::Round($weighted,2) -ne [decimal]377.28) { throw 'Invalid weighted value' }

foreach ($id in 'A','B','C') {
    $rows = Import-Csv (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
    if ($rows.Count -ne 10) { throw 'Wrong period count' }
    foreach ($row in $rows) {
        $investment = [decimal]$row.Capex - [decimal]$row.DA + [decimal]$row.WCChange + [decimal]$row.OtherInvestment
        $ownerCash = [decimal]$row.CommonNI - $investment + [decimal]$row.NetBorrowing
        $debt = [decimal]$row.OpeningDebt + [decimal]$row.NetBorrowing
        $funding = [decimal]$row.Debt + [decimal]7.853 + [decimal]$row.CommonBook
        if ([math]::Abs($investment - [decimal]$row.NetInvestment) -gt $tolerance -or
            [math]::Abs($ownerCash - [decimal]$row.OwnerCash) -gt $tolerance -or
            [math]::Abs($debt - [decimal]$row.Debt) -gt $tolerance -or
            [math]::Abs($funding - [decimal]$row.Assets) -gt $tolerance) { throw "Cash or capital check failed in $id period $($row.Period)" }
    }
}
'Verified 30 cash and financing rows, four outcomes, ledger endpoints, and precise probability sum {0:F2}. Weighted printed value {1:F4}, rounded {1:F2}.' -f $totalP,$weighted
