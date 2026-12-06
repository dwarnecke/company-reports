param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'

$rate = 0.0508d + 0.0462d
$growth = 0.035d
$shares = 3.543514042d
$leverage = 6.224d / 52.346d
$closingShare = 0.50d
$originalSchedule = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$newSchedule = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$newOutcomes = Import-Csv (Join-Path $PSScriptRoot '03-refute-outcomes.csv')
$newSensitivities = Import-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
$json = Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json
$tolerance = 0.000000001d
if (0.1d + 0.2d -ne 0.3d) { throw 'Decimal check failed.' }

function Assert-Close([decimal]$lhs, [decimal]$rhs, [string]$description) {
    if ([math]::Abs($lhs - $rhs) -gt $tolerance) { throw "Mismatch in $description." }
}

$seen = @{}
$printedWeight = 0d
$valuationRows = @()
$periods = @{}
foreach ($row in $newSchedule) { $periods["$($row.ID)/$($row.P)"] = $row }
foreach ($case in $newOutcomes | Where-Object ID -ne 'G') {
    $series = @($newSchedule | Where-Object ID -eq $case.ID)
    $discount = 1d
    $flowPV = 0d
    $openingDebt = 6.224d
    foreach ($row in $series) {
        $claim = 1d
        if ($row.ID -in @('F','H') -and [int]$row.P -gt 1) { $claim = $closingShare }
        if ($row.ID -in @('F','H') -and [int]$row.P -eq 2) { $openingDebt += 35d }
        $owner = ([decimal]$row.Common + [decimal]$row.DA - [decimal]$row.Capex -
            [decimal]$row.WCInvestment - [decimal]$row.OtherInvestment + [decimal]$row.Borrow) * $claim
        $assets = [decimal]$row.Cash + [decimal]$row.PPE + [decimal]$row.WC + [decimal]$row.OtherAsset
        Assert-Close $assets ([decimal]$row.Debt + [decimal]$row.Equity) "$($row.ID)/$($row.P) balance sheet"
        Assert-Close ([decimal]$row.Debt) ($openingDebt + [decimal]$row.Borrow) "$($row.ID)/$($row.P) financing"
        $openingDebt = [decimal]$row.Debt
        Assert-Close ([decimal]$row.Revenue) ([decimal]$row.Vehicle + [decimal]$row.Energy +
            [decimal]$row.OtherSales + [decimal]$row.NewSales) "$($row.ID)/$($row.P) sales"
        Assert-Close $owner ([decimal]$row.Owner) "$($row.ID)/$($row.P) cash flow"
        $discount *= 1d + $rate
        Assert-Close ($owner/$discount) ([decimal]$row.PV) "$($row.ID)/$($row.P) PV"
        $flowPV += $owner/$discount
    }
    $investment = $growth/[decimal]$case.R * [decimal]$case.NOPAT
    $termOwner = ([decimal]$case.TermNI - $investment * (1d-$leverage)) * $claim
    $termPV = $termOwner/($rate-$growth)/$discount
    Assert-Close $flowPV ([decimal]$case.Explicit) "$($case.ID) explicit PV"
    Assert-Close $termPV ([decimal]$case.TerminalPV) "$($case.ID) terminal PV"
    Assert-Close (($flowPV+$termPV+[decimal]$case.Excess)/$shares) ([decimal]$case.Value) "$($case.ID) per share"
    $valuationRows += [pscustomobject]@{ ID=$case.ID; Growth=[decimal]$case.EndingGrowth*100d;
        Margin=[decimal]$case.EndMargin*100d; Inv=$investment; TerminalOwner=$termOwner; Explicit=$flowPV; TerminalPV=$termPV }
}

foreach ($case in $newOutcomes) {
    $matching = $json | Where-Object name -eq $case.Name
    if (@($matching).Count -ne 1 -or $seen.ContainsKey($case.Name)) { throw 'Outcome names are not unique.' }
    $seen[$case.Name] = $true
    Assert-Close ([decimal]$matching.probability) ([decimal]$case.Prob) "$($case.ID) JSON probability"
    Assert-Close ([decimal]$matching.fair_value) ([decimal]::Round([decimal]$case.Value,2)) "$($case.ID) JSON price"
    $printedWeight += [decimal]$matching.probability * [decimal]$matching.fair_value
}

$priorMiles = [decimal](($originalSchedule | Where-Object { $_.ID -eq 'C' -and $_.Period -eq '9' }).PaidMiles)
$rideAsset = [decimal]$periods['C/9'].RidePPE
$valuationRows | Format-Table -AutoSize
Write-Output "C period 10 original fleet deduction: $($priorMiles * 0.39d); revised opening fleet carrying amount: $rideAsset"
Write-Output "Probability-weighted value from printed JSON prices: $printedWeight"

if ($WriteFiles) {
    $md = @('## Annual forecast amounts that changed', '',
        'Cells show revenue / EBIT / owner cash flow, in billions of U.S. dollars. F and H cash flow is to original Tesla holders.', '',
        '| Period | A | B | C | D | E | F | H |', '|---:|---:|---:|---:|---:|---:|---:|---:|')
    for ($period=1; $period -le 20; $period++) {
        $fields = foreach ($id in 'A','B','C','D','E','F','H') {
            $key = "$id/$period"
            if (-not $periods.ContainsKey($key)) { '—'; continue }
            $row = $periods[$key]
            '{0:F2} / {1:F2} / {2:F2}' -f [decimal]$row.Revenue,[decimal]$row.Ebit,[decimal]$row.Owner
        }
        $md += "| $period | " + ($fields -join ' | ') + ' |'
    }
    $md += @('', '## Capital schedules with revised asset economics', '',
        'Cells show depreciation / capex / net working-capital and other investment / net borrowing / closing operating capital.', '',
        '| Period | C | F | H |', '|---:|---:|---:|---:|')
    for ($period=1; $period -le 20; $period++) {
        $fields = foreach ($id in 'C','F','H') {
            $row = $periods["$id/$period"]
            $other = [decimal]$row.WCInvestment + [decimal]$row.OtherInvestment
            $capital = [decimal]$row.Debt + [decimal]$row.Equity
            '{0:F2} / {1:F2} / {2:F2} / {3:F2} / {4:F2}' -f [decimal]$row.DA,[decimal]$row.Capex,$other,[decimal]$row.Borrow,$capital
        }
        $md += "| $period | " + ($fields -join ' | ') + ' |'
    }
    $md | Set-Content (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
}
$newSensitivities | Format-Table ID,@{l='Minus';e={'{0:F2}' -f [decimal]$_.Minus}},
    @{l='Plus';e={'{0:F2}' -f [decimal]$_.Plus}},@{l='No borrowing';e={'{0:F2}' -f [decimal]$_.NoNewBorrow}},
    @{l='Frozen';e={'{0:F2}' -f [decimal]$_.Frozen}}
