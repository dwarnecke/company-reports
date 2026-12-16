param([switch]$Print)
$ErrorActionPreference = 'Stop'
$caseNames = [ordered]@{ A='Core Renewals'; B='Platform Expansion'; C='Scratch Displacement'; D='Lotto Displacement'; F='Texas Sunset' }
$lines = [System.Collections.Generic.List[string]]::new()
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($id in $caseNames.Keys) {
    $data = Import-Csv (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
    $case = $values | Where-Object { $_.ID -eq $id }
    $lines.Add("### $id | $($caseNames[$id])")
    $lines.Add('')
    $lines.Add('| Year | Gross fees by activity | Net revenue | Direct / overhead / SBC | Ordinary D&A / fee amort. | EBIT / margin | Interest / tax / minority | Common NI |')
    $lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $data) {
        $parts = @('Lotto','Scratch','ItalyDigital','FM','Digital','Products') | ForEach-Object { '{0:F0}' -f [decimal]$x.$_ }
        $costs = @('Direct','Overhead','SBC') | ForEach-Object { '{0:F0}' -f [decimal]$x.$_ }
        $charges = @('Interest','Tax','NciNI') | ForEach-Object { '{0:F0}' -f [decimal]$x.$_ }
        $lines.Add(('| {0} | {1} | {2:F0} | {3} | {4:F0} / {5:F0} | {6:F0} / {7:P1} | {8} | {9:F0} |' -f (2026+[int]$x.P),($parts -join ' / '),[decimal]$x.Rev,($costs -join ' / '),[decimal]$x.OrdinaryDA,[decimal]$x.Amort,[decimal]$x.EBIT,[decimal]$x.Margin,($charges -join ' / '),[decimal]$x.NI))
    }
    $lines.Add('')
    $lines.Add('| Year | Common D&A / capex / WC investment / fees | Net borrowing | Owner cash / PV | Closing WC / fixed / rights | Net operating assets | Debt / common equity |')
    $lines.Add('|---|---:|---:|---:|---:|---:|---:|')
    foreach ($x in $data) {
        $flow = @('DA','Cap','WCInvest','Fees') | ForEach-Object { '{0:F0}' -f [decimal]$x.$_ }
        $bs = @('EndWC','Fixed','Rights') | ForEach-Object { '{0:F0}' -f [decimal]$x.$_ }
        $lines.Add(('| {0} | {1} | {2:F0} | {3:F0} / {4:F0} | {5} | {6:F0} | {7:F0} / {8:F0} |' -f (2026+[int]$x.P),($flow -join ' / '),[decimal]$x.Borrow,[decimal]$x.OCF,[decimal]$x.PV,($bs -join ' / '),[decimal]$x.BSNetAssets,[decimal]$x.Debt,[decimal]$x.BSEquity))
    }
    $lines.Add('')
    $growth = [decimal]$data[-1].Rev/[decimal]$data[-2].Rev-1
    $lines.Add(('P5 {0:F0}, P10 {1:F0}, P10 growth {2:P2}; terminal rev {3:F0}, EBIT {4:F0}, NI {5:F0}, NOPAT {6:F0}, reinvestment {7:F0}, cash flow {8:F0}; TV {9:F0}; PV interim {10:F0}, PV TV {11:F0}; per-share {12:F2}.' -f [decimal]$data[4].Rev,[decimal]$data[9].Rev,$growth,[decimal]$case.TermRev,[decimal]$case.TermEbit,[decimal]$case.TermNI,[decimal]$case.NOPAT,[decimal]$case.Reinvest,[decimal]$case.TermOCF,[decimal]$case.TV,[decimal]$case.PV,[decimal]$case.PVTV,[decimal]$case.Value))
    $lines.Add('')
}
$dest = Join-Path $PSScriptRoot '02-model-schedules.md'
$lines | Set-Content -LiteralPath $dest -Encoding utf8
if ($Print) { Get-Content -LiteralPath $dest }
