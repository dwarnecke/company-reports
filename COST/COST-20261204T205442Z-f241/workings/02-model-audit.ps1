$ErrorActionPreference = 'Stop'
$expected = @{ A=@(435d,586d); B=@(458d,674d); C=@(347d,389d) }
$g = 0.035d
$actualCashTax = 2.839d
$pretax = 12.251d
$perClub = 0.09d
$historical = @(
    @{ Year=2023; Sales=237.710d; Capex=4.323d; Opens=23d }
    @{ Year=2024; Sales=249.625d; Capex=4.710d; Opens=29d }
    @{ Year=2025; Sales=269.912d; Capex=5.498d; Opens=24d }
    @{ Year=2026; Sales=297.247d; Capex=6.435d; Opens=25d }
)
if (1.05d*1.05d -ne 1.1025d) { throw 'Decimal check failed' }
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$segments = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
$balances = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-balance.csv')

foreach ($row in $annual) {
    [decimal]$s = 0d
    foreach ($part in $segments.Where({ $_.ID -eq $row.ID -and $_.Period -eq $row.Period })) { $s += [decimal]$part.Revenue }
    if ([math]::Abs($s-[decimal]$row.Revenue) -gt 0.00000001d) { throw 'Segment revenue did not reconcile' }
    $net = [decimal]$row.EBIT-[decimal]$row.Interest-[decimal]$row.Tax
    $cash = $net+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WorkingInvestment-
        [decimal]$row.OtherInvestment+[decimal]$row.Borrow
    if ([math]::Abs($cash-[decimal]$row.Owner) -gt 0.00000001d) { throw 'Owner cash flow did not reconcile' }
}

foreach ($row in $balances) {
    $assets = [decimal]$row.Cash+[decimal]$row.Card+[decimal]$row.AR+[decimal]$row.Inventory+
        [decimal]$row.OtherCA+[decimal]$row.PPE+[decimal]$row.OpROU+[decimal]$row.OtherLTA
    $claims = [decimal]$row.AP+[decimal]$row.Payroll+[decimal]$row.Rewards+[decimal]$row.Deferred+
        [decimal]$row.OtherCL+[decimal]$row.OpLease+[decimal]$row.OtherLTL+[decimal]$row.Debt+[decimal]$row.Equity
    if ([math]::Abs($assets-$claims) -gt 0.00000001d) { throw 'Balance sheet did not reconcile' }
}

$pathChecks = foreach ($id in @('A','B','C')) {
    $rows = $annual.Where({ $_.ID -eq $id })
    $p5 = [decimal]$rows[4].Revenue
    $p10 = [decimal]$rows[9].Revenue
    $last = $rows[$rows.Count-1]
    $gaps = @(($p5/$expected[$id][0]-1d), ($p10/$expected[$id][1]-1d))
    if ([math]::Abs($gaps[0]) -gt 0.25d -or [math]::Abs($gaps[1]) -gt 0.25d) { throw "Review $id size gap" }
    if ([math]::Abs([decimal]$last.Growth-$g) -gt 0.02d) { throw "Review $id terminal growth" }
    [pscustomobject]@{ ID=$id; P5=$p5; P5Gap=$gaps[0]; P10=$p10; P10Gap=$gaps[1]
        LastRevenue=[decimal]$last.Revenue; LastGrowth=[decimal]$last.Growth
        LastCapexRatio=[decimal]$last.Capex/[decimal]$last.Revenue
        LastDARatio=[decimal]$last.DA/[decimal]$last.Revenue
        LastWCRatio=[decimal]$last.WC/[decimal]$last.Revenue }
}
$pathChecks | Format-List
foreach ($year in $historical) {
    [pscustomobject]@{ FiscalYear=$year.Year
        NonOpeningCapexRatio=($year.Capex-$year.Opens*$perClub)/$year.Sales }
}
"FY26 cash tax ratio $($actualCashTax/$pretax)"
"Checked $($annual.Count) annual cash flows, geographic reconciliations and $($balances.Count) balance sheets"
