$ErrorActionPreference = 'Stop'
$diluted = 503.825325D
$reportDate = [datetime]'2026-12-11'
$quarterEnd27 = [datetime]'2026-10-31'
$yearEnd27 = [datetime]'2027-07-31'
$yearEnd28 = [datetime]'2028-07-31'
$yearEnd29 = [datetime]'2029-07-31'
$p1End = $reportDate.AddYears(1)
$p2End = $reportDate.AddYears(2)
# MarketScreener, Dec 11 snapshot, Financials, annual Projected Income Statement.
$vendorSales = [decimal[]]@(41.5,170.5,401.6)
$vendorIncome = [decimal[]]@(-179.1,-12.91,162.2)
$actualQ1Revenue = 0D
$actualQ1Income = -57.970D
# The vendor's annual and quarterly forecast cohorts are internally different.
$q2 = @{Revenue=9.275D; Income=-26.1D}
$q3 = @{Revenue=9.5D; Income=-21.1D}
$q4 = @{Revenue=9.725D; Income=-21.1D}
$fy28Q1Revenue = 14.92D
$vendor2Sales = [decimal[]]@(51.3,188.9,389.5)
$vendor2Income = [decimal[]]@(-99.1,-27.8,72.8)
$researchSizes = @{A=@(102D,198D); B=@(21.25D,18D); C=@(187D,423D); D=@(119D,453D); E=@(102D,513D); G=@(95.2D,182.16D)}

function Test-Equal([decimal]$Actual,[decimal]$Expected,[string]$Name) {
    if ([Math]::Abs($Actual-$Expected) -gt 0.000000001D) { throw "Mismatch: $Name / $Actual / $Expected" }
}

function Rebase-Consensus([decimal[]]$Forecast,[decimal]$ActualQuarter,[int]$Period) {
    $year28 = [decimal]($yearEnd28-$yearEnd27).Days
    if ($Period -eq 1) {
        $remaining27 = [decimal]($yearEnd27-$reportDate).Days
        $allRemaining27 = [decimal]($yearEnd27-$quarterEnd27).Days
        $initial28 = [decimal]($p1End-$yearEnd27).Days
        return ($Forecast[0]-$ActualQuarter)*$remaining27/$allRemaining27+$Forecast[1]*$initial28/$year28
    }
    $remaining28 = [decimal]($yearEnd28-$p1End).Days
    $initial29 = [decimal]($p2End-$yearEnd28).Days
    return $Forecast[1]*$remaining28/$year28+$Forecast[2]*$initial29/[decimal]($yearEnd29-$yearEnd28).Days
}

Test-Equal (121D/1.1D/1.1D) 100D 'known recheck'
$original = @(& "$PSScriptRoot/02-model-dcf.ps1" -Mode Objects)
$replay = @(& "$PSScriptRoot/03-refute-recompute.ps1" -Mode Objects -Stage 0)
for ($i=0;$i -lt $original.Count;$i++) {
    $before = $original[$i]
    $checked = $replay[$i]
    Test-Equal $checked.Value $before.Value "$($before.Id) original equity value"
    Test-Equal $checked.Raw $before.Raw "$($before.Id) original raw value"
    if ($before.Id -eq 'F') { continue }
    Test-Equal $checked.PV $before.PV "$($before.Id) original owner PV"
    Test-Equal $checked.TV $before.PVTerminal "$($before.Id) original terminal PV"
    for ($p=0;$p -lt $before.Rows.Count;$p++) {
        Test-Equal $checked.Rows[$p].Flow $before.Rows[$p].Ocf "$($before.Id) P$($p+1) replay owner flow"
    }
}

$final = @(& "$PSScriptRoot/03-refute-recompute.ps1" -Mode Objects)
$changes = @(& "$PSScriptRoot/03-refute-recompute.ps1" -Mode Changes)
$base = $final | Where-Object Id -eq 'A'
$preDefault = $final | Where-Object Id -eq 'B'
$sensitivity = @(& "$PSScriptRoot/03-refute-recompute.ps1" -Mode Sensitivity)
$allProb = 0D
$weightedPrinted = 0D
$weightedRaw = 0D
$jsonRows = foreach ($case in $final) {
    $allProb += $case.Probability
    if ($case.Probability -ge 0.1D -and $case.Probability%0.05D -ne 0D) { throw 'Invalid probability increment' }
    if ($case.Probability -lt 0.1D -and $case.Probability%0.01D -ne 0D) { throw 'Invalid low-probability increment' }
    if (!$case.Id -or !$case.Name -or $case.Value -lt 0) { throw 'Invalid outcome' }
    $weightedRaw += $case.Probability*$case.Value
    $roundedValue = [Math]::Round($case.Value,2,[MidpointRounding]::AwayFromZero)
    $weightedPrinted += $case.Probability*$roundedValue
    $lastLedgerValue = ($changes | Where-Object { $_.Stage -eq 9 -and $_.Id -eq $case.Id }).Value
    Test-Equal $case.Value $lastLedgerValue "$($case.Id) final versus change ledger"
    $cashPv = 0D
    if ($case.Id -ne 'F') {
        foreach ($row in $case.Rows) {
            Test-Equal ($row.Assets-$row.Liabilities) $row.Equity "$($case.Id) P$($row.P) balance"
            Test-Equal ($row.Income+$row.Da-$row.Capex-$row.DeltaWC-$row.Other+$row.Borrow) $row.Flow "$($case.Id) P$($row.P) FCFE"
            $cashPv += $row.PV
        }
        Test-Equal $cashPv $case.PV "$($case.Id) annual PV total"
        Test-Equal $case.Reinvestment (0.025D/0.0955D*$case.Nopat) "$($case.Id) terminal reinvestment"
        $size = $researchSizes[$case.Id]
        if ([Math]::Abs($case.P5/$size[0]-1) -gt 0.25D -or [Math]::Abs($case.P10/$size[1]-1) -gt 0.25D) { throw "Size discrepancy $($case.Id)" }
        $rawAssets = $case.PV+$case.TV+$case.AroTail+$case.NOLTail+$case.Excess+$case.Jcu
        if ($case.Id -eq 'G') {
            $projectPv = 0D
            foreach ($row in $case.Alto.Rows) {
                $projectPv += $row.PV
                Test-Equal ($row.Fixed+$row.Wc) $row.Equity "G P$($row.P) venture balance"
            }
            Test-Equal $projectPv $case.Alto.Value 'G venture PV'
            $rawAssets += $projectPv
        }
        Test-Equal ($rawAssets/$diluted) $case.Value "$($case.Id) final valuation bridge"
    }
    Test-Equal (($sensitivity | Where-Object Id -eq $case.Id).NoBorrow) $case.Value "$($case.Id) zero borrowing"
    '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $case.Name,$case.Probability,$roundedValue
}
Test-Equal $allProb 1D 'probabilities'
Test-Equal ([Math]::Round($weightedRaw,2)) ([Math]::Round($weightedPrinted,2)) 'weighted value rounds from printed table'
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $final.Count) { throw 'JSON row count' }
for ($i=0;$i -lt $final.Count;$i++) {
    $item = $decoded[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'JSON keys' }
    if ($item.name -cne $final[$i].Name) { throw 'JSON outcome name' }
    Test-Equal ([decimal]$item.probability) $final[$i].Probability 'JSON probability'
    Test-Equal ([decimal]$item.fair_value) ([Math]::Round($final[$i].Value,2,[MidpointRounding]::AwayFromZero)) 'JSON value'
}
[System.IO.File]::WriteAllText("$PSScriptRoot/03-refute-checked-outcomes.json",$json,[System.Text.UTF8Encoding]::new($false))
'Probability {0:F12} | weighted unrounded {1:F12} | weighted from printed {2:F12}' -f $allProb,$weightedRaw,$weightedPrinted

$diagnostics = foreach ($p in 1..2) {
    $primaryRevenue = Rebase-Consensus $vendorSales $actualQ1Revenue $p
    $primaryIncome = Rebase-Consensus $vendorIncome $actualQ1Income $p
    $secondRevenue = Rebase-Consensus $vendor2Sales $actualQ1Revenue $p
    $secondIncome = Rebase-Consensus $vendor2Income $actualQ1Income $p
    $baseRow = $base.Rows[$p-1]
    $weightedRevenue = 0D
    $weightedIncome = 0D
    foreach ($case in $final) {
        $beforeRestructuring = $case
        if ($case.Id -eq 'F') { $beforeRestructuring = $preDefault }
        $weightedRevenue += $case.Probability*$beforeRestructuring.Rows[$p-1].Revenue
        $weightedIncome += $case.Probability*$beforeRestructuring.Rows[$p-1].Income
    }
    $scale = ($primaryRevenue-$baseRow.Revenue)*$baseRow.Income/$baseRow.Revenue
    $gap = $primaryIncome-$baseRow.Income
    [pscustomobject]@{P=$p; Source='MarketScreener'; Revenue=$primaryRevenue; Income=$primaryIncome; Eps=$primaryIncome/$diluted
        Gap=$gap; Scale=$scale; CombinedMarginAndBasis=$gap-$scale}
    [pscustomobject]@{P=$p; Source='Tenet cross-check'; Revenue=$secondRevenue; Income=$secondIncome; Eps=$secondIncome/$diluted}
    [pscustomobject]@{P=$p; Source='Weighted model'; Revenue=$weightedRevenue; Income=$weightedIncome; Eps=$weightedIncome/$diluted}
    [pscustomobject]@{P=$p; Source='Staged ISR'; Revenue=$baseRow.Revenue; Income=$baseRow.Income; Eps=$baseRow.Income/$diluted}
}
$stubFraction = [decimal]([datetime]'2027-01-31'-$reportDate).Days/92D
$stub28Fraction = 41D/274D
$quarterDiagnostic = $q2.Revenue*$stubFraction+$q3.Revenue+$q4.Revenue+$fy28Q1Revenue+($vendorSales[1]-$fy28Q1Revenue)*$stub28Fraction
'P1 sales with quarterly timing {0:F6}; FY27 quarterly sales sum {1:F6}; FY27 quarterly net income sum {2:F6}' -f $quarterDiagnostic,($q2.Revenue+$q3.Revenue+$q4.Revenue),($actualQ1Income+$q2.Income+$q3.Income+$q4.Income)
$diagnostics | Export-Csv "$PSScriptRoot/03-refute-consensus.csv" -NoTypeInformation
$diagnostics | Format-Table -AutoSize
