
$ErrorActionPreference = 'Stop'
$working = $PSScriptRoot
if ([Math]::Round([decimal]100 / ([decimal]1.1 * [decimal]1.1),4) -ne [decimal]82.6446) { throw 'Decimal check' }
$minimumPrecision = [decimal]0.000000001
$stages = @(Import-Csv (Join-Path $working '03-refute-valuation.csv'))
$latest = @($stages | Where-Object Revision -eq 5)
$expected = @{A=[decimal]7.70;B=[decimal]7.54;C=[decimal]2.31;D=[decimal]0.00}
$names = @{A='Repeat Consolidation'; B='Focused Integration'; C='Network Erosion'; D='Creditor Restructuring'}
$probSum = [decimal]0
$weighted = [decimal]0
$weightedRaw = [decimal]0
$serialized = foreach ($case in $latest) {
    $id = $case.ID
    $p = [decimal]$case.Probability
    $display = [Math]::Round([decimal]$case.Value,2,[MidpointRounding]::AwayFromZero)
    if ($case.Name -ne $names[$id] -or $display -ne $expected[$id] -or $p % [decimal]0.05) { throw "Outcome row $id" }
    $probSum += $p
    $weighted += $p*$display
    $weightedRaw += $p*[decimal]$case.Value
    [pscustomobject]@{name=$case.Name;probability=$p;fair_value=$display}
}
if ($latest.Count -ne 4 -or [Math]::Abs($probSum-1) -gt $minimumPrecision) { throw 'Bad probability or row count' }
$body = ($serialized | ConvertTo-Json -Depth 2)
$parsed = ConvertFrom-Json -InputObject $body
if ($parsed.Count -ne $latest.Count) { throw 'Invalid JSON' }
foreach ($i in 0..3) {
    $row = $parsed[$i]
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $row.name -cne $latest[$i].Name -or [decimal]$row.probability -ne [decimal]$latest[$i].Probability -or
        [decimal]$row.fair_value -ne $expected[$latest[$i].ID]) { throw "Bad JSON row $i" }
}

$history = Import-Csv (Join-Path $working '02-model-valuation.csv')
$g = [decimal]0.0325
$r = [decimal]0.097
$shares = [decimal]1.146958653
$excess = [decimal]0.356
foreach ($case in $latest | Where-Object ID -ne 'D') {
    $id = $case.ID
    $schedule = @(Import-Csv (Join-Path $working "03-refute-schedule-$id.csv"))
    $model = Import-Csv (Join-Path $working "02-model-schedule-$id.csv")
    $discount = [decimal]1
    $cashPV = [decimal]0
    foreach ($row in $schedule) {
        $assets = [decimal]$row.Cash+[decimal]$row.WC+[decimal]$row.Plant+[decimal]$row.AcqCapital+[decimal]$row.Other
        $funding = [decimal]$row.Debt+[decimal]$row.PreferredCapital+[decimal]$row.ResidualEquity
        $cash = [decimal]$row.NetIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WCInvest-
            [decimal]$row.OtherInvest+[decimal]$row.NewDebt
        $discount *= 1+$r
        $cashPV += $cash/$discount
        if (@(($assets-$funding),($cash-[decimal]$row.OwnerCF),($discount-[decimal]$row.Discount)).Where({[Math]::Abs($_) -gt $minimumPrecision})) {
            throw "Schedule failed $id period $($row.Period)"
        }
        if ([Math]::Abs([decimal]$row.Revenue-[decimal]$model[([int]$row.Period-1)].Revenue) -gt $minimumPrecision) {
            throw "Unexpected revenue change $id"
        }
    }
    $actualInvest = $g*[decimal]$case.Year11NOPAT/[decimal]$case.R
    $totalTerminal = [decimal]$case.Gordon+[decimal]$case.FixedCorrection+[decimal]$case.DebtCorrection+[decimal]$case.CarryCorrection
    $perShare = ($cashPV+$totalTerminal/$discount+$excess-[decimal]$case.ClaimCost)/$shares
    $original = $stages | Where-Object { $_.ID -eq $id -and $_.Revision -eq 0 }
    $prior = $history | Where-Object ID -eq $id
    if (@(($actualInvest-[decimal]$case.Year11Invest),($perShare-[decimal]$case.Value),
        ([decimal]$original.Raw-[decimal]$prior.Raw)).Where({[Math]::Abs($_) -gt $minimumPrecision})) { throw "Valuation failed $id" }
}
'30 annual balance and cash-flow checks plus all rate, terminal investment, and valuation ties passed.'
"Probability sum = $probSum; weighted from posted rows = $weighted; exact inputs = $weightedRaw"
$body



