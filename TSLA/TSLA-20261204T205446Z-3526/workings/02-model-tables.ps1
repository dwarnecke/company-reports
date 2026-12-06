param([switch]$Show)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$schedules = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-valuations.csv')
$sensitivities = Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$ranges = Import-Csv (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')

function Show-Decimal {
    param([decimal]$Number, [int]$Places = 1)
    return $Number.ToString("F$Places", [cultureinfo]::InvariantCulture)
}
function Show-Sequence {
    param([decimal[]]$Numbers, [int]$Places = 1)
    return (@(foreach ($number in $Numbers) { Show-Decimal $number $Places }) -join '/')
}

$anchor = @{
    A = 132.4,184.2
    B = 83.75,85.375
    C = 135.5,244.0
    D = 120.15,162.6
    E = 129.5,243.4
    F = 226.7,439.2
}
[decimal]$weighted = 0
$qa = foreach ($id in @('A','B','C','D','E','F')) {
    $caseSchedule = @($schedules | Where-Object ID -eq $id)
    $last = $caseSchedule[-1]
    if ($caseSchedule.Count -ne $CaseData[$id].Horizon) { throw "Schedule length mismatch for $id." }
    if ([math]::Abs([decimal]$last.Growth - $Growth) -gt [decimal]0.0205) { throw "Terminal pace gap for $id." }
    [decimal]$checkP5 = [decimal]$caseSchedule[4].Revenue / [decimal]$anchor[$id][0] - 1
    [decimal]$checkP10 = [decimal]$caseSchedule[9].Revenue / [decimal]$anchor[$id][1] - 1
    if ([math]::Abs($checkP5) -gt [decimal]0.25 -or [math]::Abs($checkP10) -gt [decimal]0.25) {
        throw "Revenue deviates from the research anchor for $id."
    }
    foreach ($line in $caseSchedule) {
        $assets = [decimal]$line.Cash + [decimal]$line.PPE + [decimal]$line.WorkingCapital + [decimal]$line.OtherAssets
        if ([math]::Abs($assets - [decimal]$line.Debt - [decimal]$line.BookOperatingEquity) -gt [decimal]0.000000001) {
            throw "Unbalanced published schedule for $id period $($line.Period)."
        }
    }
    $val = $values | Where-Object ID -eq $id
    $weighted += [decimal]$val.Value * [decimal]$val.Probability
    [pscustomobject]@{
        ID=$id; P5=(Show-Decimal $caseSchedule[4].Revenue 2); P5Gap=(Show-Decimal ($checkP5 * 100) 2)
        P10=(Show-Decimal $caseSchedule[9].Revenue 2); P10Gap=(Show-Decimal ($checkP10 * 100) 2)
        LastGrowth=(Show-Decimal ([decimal]$last.Growth * 100) 2); LastMargin=(Show-Decimal ([decimal]$last.Margin * 100) 2)
        LastNetInvestment=(Show-Decimal $last.NetInvestment 2)
        TerminalInvestment=(Show-Decimal $val.TerminalInvestment 2)
    }
}
$qa | Format-Table -AutoSize

$markdown = [System.Collections.Generic.List[string]]::new()
$markdown.Add('# Annual operating schedules')
$markdown.Add('')
$markdown.Add('USD billions except margin. V/E/S/X are vehicle, energy, existing services/leases/software/credits and additional business revenue. B/T/N denotes interest, cash tax and noncontrolling income. WC and Other are signed investment. Owner cash flow and present value reflect the existing TSLA claim. Operating balance is cash, PP&E, net working capital and other net operating assets. Financing is debt and operating book equity.')
$markdown.Add('')
foreach ($id in @('A','B','C','D','E','F')) {
    $markdown.Add("## $id")
    $markdown.Add('')
    $markdown.Add('| P | V/E/S/X => Revenue | R&D/SG&A | EBIT (margin %) | B/T/N => cash NI | D&A/capex/WC/other | Borrow/owner/PV | Cash/PP&E/WC/other assets | Debt/equity |')
    $markdown.Add('|---:|---|---|---|---|---|---|---|---|')
    foreach ($r in ($schedules | Where-Object ID -eq $id)) {
        $extraBusiness = [decimal]$r.Ride + [decimal]$r.BotsRevenue + [decimal]$r.Space
        $mix = Show-Sequence @($r.Vehicle,$r.Energy,$r.ExistingOther,$extraBusiness)
        $overhead = Show-Sequence @($r.RD,$r.SGA)
        $pretax = Show-Sequence @($r.Interest,$r.CashTax,$r.NCI)
        $reinvest = Show-Sequence @($r.DA,$r.Capex,$r.WCInvestment,$r.OtherInvestment)
        $owners = Show-Sequence @($r.Borrow,$r.CurrentOwner,$r.PV)
        $assetBalances = Show-Sequence @($r.Cash,$r.PPE,$r.WorkingCapital,$r.OtherAssets)
        $liabilityBalances = Show-Sequence @($r.Debt,$r.BookOperatingEquity)
        $line = '| {0} | {1} = {2} | {3} | {4} ({5}) | {6} = {7} | {8} | {9} | {10} | {11} |' -f $r.Period,
            $mix,(Show-Decimal $r.Revenue),$overhead,(Show-Decimal $r.EBIT),(Show-Decimal ([decimal]$r.Margin * 100)),
            $pretax,(Show-Decimal $r.NetCash),$reinvest,$owners,$assetBalances,$liabilityBalances
        $markdown.Add($line)
    }
    $markdown.Add('')
}
$markdown.Add('## Case value reconciliation')
$markdown.Add('')
$markdown.Add('| ID | Explicit cash flows PV | Terminal PV | Excess assets PV | Unfloored/share | Floored/share |')
$markdown.Add('|---|---:|---:|---:|---:|---:|')
foreach ($r in $values) {
    $cells = @($r.Explicit,$r.TerminalPV,$r.Excess,$r.Unfloored,$r.Value) | ForEach-Object { Show-Decimal $_ 2 }
    $markdown.Add("| $($r.ID) | $($cells -join ' | ') |")
}
$markdown.Add('')
$markdown.Add('Weighted value per share ' + (Show-Decimal $weighted 2))
$markdown.Add('')
$markdown.Add('## Sensitivities')
$markdown.Add('')
$markdown.Add('| ID | Discount minus 100 bp | Discount plus 100 bp | No new borrowing | Freeze ratios |')
$markdown.Add('|---|---:|---:|---:|---:|')
foreach ($r in $sensitivities) {
    $cells = @($r.Minus100,$r.Plus100,$r.NoNewDebt,$r.NoFade) | ForEach-Object { Show-Decimal $_ 2 }
    $markdown.Add("| $($r.ID) | $($cells -join ' | ') |")
}
$markdown.Add('')
$markdown.Add('## Range tests')
$markdown.Add('')
$markdown.Add('| Assumption | Input base | Low | High | Weighted at low | Weighted at high |')
$markdown.Add('|---|---:|---:|---:|---:|---:|')
foreach ($r in $ranges) {
    $markdown.Add("| $($r.Assumption) | $($r.Base) | $($r.Low) | $($r.High) | $(Show-Decimal $r.WeightedAtLow 2) | $(Show-Decimal $r.WeightedAtHigh 2) |")
}
$markdown | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
if ($Show) { $markdown }
