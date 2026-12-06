$ErrorActionPreference = 'Stop'

# Howmet FY2025 Form 10-K, income statement and balance sheets, USD millions.
$peerEbit = [decimal]2046
$taxProxy = [decimal]0.21
$peer2025Capital = [decimal]5353 + 191 + 2859 - 742
$peer2024Capital = [decimal]4554 + 6 + 3309 - 564
$peerReturn = $peerEbit * (1 - $taxProxy) / (($peer2025Capital + $peer2024Capital) / 2)

$markdown = [System.Collections.Generic.List[string]]::new()
$markdown.Add('# Forecast schedules')
$markdown.Add('')
$markdown.Add('USD billions, except margins and per-share amounts. Amounts are rounded only for presentation. Balance-sheet residuals use unrounded amounts.')
$summary = Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$totalWeighted = [decimal]0
foreach ($case in $summary) { $totalWeighted += [decimal]$case.Prob * [decimal]$case.PerShare }
$markdown.Add('')
$markdown.Add(('Weighted per share {0:N2}; Howmet operating return proxy {1:P2}.' -f $totalWeighted,$peerReturn))
$valueRows = [System.Collections.Generic.List[string]]::new()
$valueRows.Add('| ID | R | Reinvestment/NOPAT | T revenue | T EBIT | T NOPAT | T NI | T reinvestment | T borrowing | T owner CF | TV at P10 | PV periods | PV TV | PV remaining legacy | Base $/share |')
$valueRows.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')

foreach ($case in $summary) {
    $id = $case.ID
    $annual = Import-Csv (Join-Path $PSScriptRoot "02-model-outcome-$id.csv")
    $segmentRows = Import-Csv (Join-Path $PSScriptRoot "02-model-segments-$id.csv")
    $markdown.Add('')
    $markdown.Add("## $id")
    $markdown.Add('')
    $markdown.Add('| P | Sales (ES/E&PS/CS) | EBIT / margin | Interest/tax/NCI | Common NI | D&A/capex | WC use/other cash | Net debt issued | Owner CF/PV | Op. assets/liabilities | Debt/common book equity |')
    $markdown.Add('|---:|---|---|---|---:|---|---|---:|---|---|---|')
    foreach ($row in $annual) {
        $segment = @($segmentRows | Where-Object Year -eq $row.P)
        if ($segment.Count -ne 3) { throw "Missing segment in $id P$($row.P)" }
        $total = [decimal]$segment[0].Revenue + [decimal]$segment[1].Revenue + [decimal]$segment[2].Revenue
        if ([Math]::Abs($total - [decimal]$row.Revenue) -gt [decimal]0.00000001) { throw "Sales reconciliation failed in $id" }
        if ([Math]::Abs([decimal]$row.Balance) -gt [decimal]0.00000001) { throw "Balance test failed in $id" }
        $cashOther = [decimal]$row.OtherInvestment + [decimal]$row.LegacyCash
        $markdown.Add(('| {0} | {1:N2} ({2:N2}/{3:N2}/{4:N2}) | {5:N2}/{6:P1} | {7:N2}/{8:N2}/{9:N2} | {10:N2} | {11:N2}/{12:N2} | {13:N2}/{14:N2} | {15:N2} | {16:N2}/{17:N2} | {18:N2}/{19:N2} | {20:N2}/{21:N2} |' -f $row.P,[decimal]$row.Revenue,[decimal]$segment[0].Revenue,[decimal]$segment[1].Revenue,[decimal]$segment[2].Revenue,[decimal]$row.EBIT,[decimal]$row.Margin,[decimal]$row.Interest,[decimal]$row.Tax,[decimal]$row.NCIincome,[decimal]$row.NI,[decimal]$row.DA,[decimal]$row.Capex,[decimal]$row.WCuse,$cashOther,[decimal]$row.NewDebt,[decimal]$row.OCF,[decimal]$row.PV,[decimal]$row.OpAssets,[decimal]$row.OpLiabs,[decimal]$row.Debt,[decimal]$row.Equity))
    }
    $first = $annual[0]
    $fifth = $annual[4]
    $last = $annual[9]
    $sizeAnchors = @{ A=@(19.5,30); B=@(17.5,25); C=@(21.5,36); D=@(16.5,23) }
    $earlyAdjustedEbit = [decimal]$first.EBIT + [decimal]$first.SBC + [decimal]$first.AcquiredAmort + [decimal]$first.License
    $markdown.Add('')
    $markdown.Add(('P1 adjusted EBIT proxy {0:N2}; P5/P10 size differences {1:P1}/{2:P1}; P10 growth {3:P1}, capex/sales {4:P1}, D&A/sales {5:P1}, core WC/sales {6:P1}.' -f $earlyAdjustedEbit,([decimal]$fifth.Revenue/[decimal]$sizeAnchors[$id][0]-1),([decimal]$last.Revenue/[decimal]$sizeAnchors[$id][1]-1),[decimal]$last.Growth,([decimal]$last.Capex/[decimal]$last.Revenue),([decimal]$last.DA/[decimal]$last.Revenue),([decimal]$last.OWC/[decimal]$last.Revenue)))
    $valueRows.Add(('| {0} | {1:P1} | {2:P1} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N3} | {14:N2} |' -f $id,[decimal]$case.R,[decimal]$case.Fraction,[decimal]$case.TerminalRev,[decimal]$case.TerminalEbit,[decimal]$case.TerminalNOPAT,[decimal]$case.TerminalNI,[decimal]$case.TerminalInvest,[decimal]$case.TerminalBorrow,[decimal]$case.TerminalOCF,[decimal]$case.TV,[decimal]$case.PV,[decimal]$case.PVTerminal,[decimal]$case.LegacyTailPV,[decimal]$case.PerShare))
}
$markdown.Add('')
$markdown.Add('## Terminal values')
$markdown.Add('')
$markdown.AddRange($valueRows)
$markdown | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')
$markdown

