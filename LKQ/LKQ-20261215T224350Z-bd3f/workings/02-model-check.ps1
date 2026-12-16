$ErrorActionPreference = 'Stop'
$research = [ordered]@{
    A = @(15200,16920); B = @(13600,14970); C = @(14050,15070); D = @(13350,14880)
    E = @(16010,18460); F = @(15200,16920); H = @(8170,9240)
}
$date = [datetime]'2026-12-15'
$tolerance = [decimal]0.0001
$rows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$sens = Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$total = [decimal]0
$cases = foreach ($id in $research.Keys) {
    $schedule = @($rows | Where-Object ID -eq $id)
    if ($schedule.Count -ne 10) { throw "$id must have ten forecast years." }
    foreach ($x in $schedule) {
        $periodEnd = $date.AddYears([int]$x.Period).ToString('yyyy-MM-dd')
        if ($x.Date -ne $periodEnd) { throw "Incorrect date for $id period $($x.Period)." }
        $asset = [decimal]$x.WC+[decimal]$x.FixedCapital+[decimal]$x.ROU+[decimal]$x.OperatingCash+[decimal]$x.OtherLT
        $claims = [decimal]$x.GrossDebt+[decimal]$x.Pension+[decimal]$x.Equity
        $ownerCash = [decimal]$x.NetIncome+[decimal]$x.DA-[decimal]$x.Capex-[decimal]$x.WCInvestment-
            [decimal]$x.OtherReinvestment+[decimal]$x.NetBorrowing
        if ([math]::Abs($asset-$claims) -gt $tolerance -or [math]::Abs($ownerCash-[decimal]$x.OwnerCF) -gt $tolerance) {
            throw "Schedule failed reconciliation for $id period $($x.Period)."
        }
    }
    $p5 = [decimal]$schedule[4].Revenue
    $p9 = [decimal]$schedule[8].Revenue
    $p10 = [decimal]$schedule[9].Revenue
    $gap5 = $p5/[decimal]$research[$id][0]-1
    $gap10 = $p10/[decimal]$research[$id][1]-1
    if ([math]::Abs($gap5) -gt [decimal]0.25 -or [math]::Abs($gap10) -gt [decimal]0.25) { throw "$id needs a new revenue reconciliation." }
    [pscustomobject]@{
        ID=$id; P5=('{0:F2}' -f $p5); P10=('{0:F2}' -f $p10); Gap5=('{0:P2}' -f $gap5); Gap10=('{0:P2}' -f $gap10);
        EndGrowth=('{0:P2}' -f ($p10/$p9-1)); P10Capex=('{0:P2}' -f ([decimal]$schedule[9].Capex/$p10));
        P10Other=('{0:F1}' -f [decimal]$schedule[9].OtherReinvestment);
        P10Investment=('{0:F1}' -f [decimal]$schedule[9].NetInvestment)
    }
}
$cases | Format-Table -AutoSize
$probabilities = @{}
foreach ($x in $values) {
    $probabilities[$x.ID] = [decimal]$x.P
    $total += [decimal]$x.P*[decimal]$x.Value
}
foreach ($key in @('LowRate','HighRate','NoNewBorrowing','HeldRatios')) {
    $sensitivityValue = [decimal]0
    foreach ($x in $sens) { $sensitivityValue += [decimal]$x.$key*$probabilities[$x.ID] }
    '{0} {1:F4}' -f $key,$sensitivityValue
}
'Verified {0} operating years and weighted value {1:F4}.' -f $rows.Count,$total
