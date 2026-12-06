# One-at-a-time checks around the research sizing and disclosed debt-cost bounds.
# Keep P1 contract capacity fixed in the build-scale check.
. (Join-Path $PSScriptRoot '02-model-dcf.ps1') | Out-Null
$checks = @(
    @{Name='Commissioned scale after P1'; Key='Scale'; Low=[decimal]'.93'; High=[decimal]'1.06'},
    @{Name='Refinancing spread after P2'; Key='Spread'; Low=[decimal]'-.006'; High=[decimal]'.010'},
    @{Name='Period-5 exposed compute receipts'; Key='Trough'; Low=[decimal]'.86'; High=[decimal]'1.12'}
)
$results = foreach ($check in $checks) {
    $weighted = foreach ($end in @($check.Low,$check.High)) {
        $originalCases = $cases
        $cases = [ordered]@{}
        foreach ($id in $originalCases.Keys) {
            $c = $originalCases[$id].Clone()
            if ($check.Key -eq 'Scale') {
                $c.AverageMW = @(0; $c.AverageMW[1..9] | ForEach-Object { [decimal]$_ * $end })
                $c.Host = @($c.Host[0]; $c.Host[1..9] | ForEach-Object { [decimal]$_ * $end })
            } elseif ($check.Key -eq 'Spread') {
                $c.DebtRate = @($c.DebtRate[0..1]; $c.DebtRate[2..9] | ForEach-Object { [decimal]$_ + $end })
            } else {
                $c.Bill = @($c.Bill.Clone())
                $c.Bill[4] = [decimal]$c.Bill[4] * $end
            }
            $cases[$id] = $c
        }
        try { (Value-All $initialEvidenceInputs $r).Weighted }
        finally { $cases = $originalCases }
    }
    [pscustomobject]@{Assumption=$check.Name; Lower=$check.Low; Upper=$check.High; WeightedLow=$weighted[0]; WeightedHigh=$weighted[1]; Swing=[math]::Abs($weighted[1]-$weighted[0])}
}
$results | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-extra-ranges.csv')
$results | Format-Table -AutoSize
