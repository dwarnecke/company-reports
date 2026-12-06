[CmdletBinding()]
param([switch]$Export)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions, billions of shares and USD per share. Vendor figures are diagnostics.
$shares = .798d
$start = [datetime]'2026-12-04'
$fy26 = [datetime]'2026-10-25'
$fy27 = [datetime]'2027-10-31'
$fy28 = [datetime]'2028-10-29'
$fy29 = [datetime]'2029-10-28'
$q1fy27 = [datetime]'2027-01-31'
$q1fy28 = [datetime]'2028-01-30'
# MarketScreener, Projected Income Statement, annual FY27 and FY28 and first-quarter rows.
# Tenet, December 3 analyst consensus, FY29. Only used for the P2 FY29 stub.
$street = @{
    FY27=@(47.998d,15.198d); FY28=@(58.151d,19.327d); FY29=@(65.0d,21.6d)
    Q1FY27=@(11.125d,3.462d); Q1FY28=@(13.533d,4.583d)
}
$sourceFolder = $PSScriptRoot
$v = @(Import-Csv -LiteralPath (Join-Path $sourceFolder '03-refute-values.csv'))
$f = @(Import-Csv -LiteralPath (Join-Path $sourceFolder '03-refute-schedules.csv'))
$t = @(Import-Csv -LiteralPath (Join-Path $sourceFolder '03-refute-terminal.csv'))
$s = @(Import-Csv -LiteralPath (Join-Path $sourceFolder '03-refute-sensitivities.csv'))
$partial27 = [decimal]($start-$fy26).Days/($q1fy27-$fy26).Days
$partial28 = [decimal]($start.AddYears(1)-$fy27).Days/($q1fy28-$fy27).Days
$partial29 = [decimal]($start.AddYears(2)-$fy28).Days/($fy29-$fy28).Days
if ([math]::Round(121d/(1.1d*1.1d),8) -ne 100d -or ($start.AddYears(2)-$fy28).Days -ne 36) {
    throw 'Known arithmetic or date splice failed.'
}

$indices = @{ Revenue=0; NetIncome=1 }
$diagnostic = for ($period=1; $period -le 2; $period++) {
    $rows = @($f | Where-Object { [int]$_.Year -eq $period })
    $a = $rows | Where-Object { $_.Id -eq 'A' }
    $amounts = @{}
    foreach ($metric in $indices.Keys) {
        $measure = $indices[$metric]
        [decimal]$weighted = 0
        [decimal]$weight = 0
        foreach ($row in $rows) {
            $p = [decimal]($v | Where-Object { $_.Id -eq $row.Id }).Probability
            $weighted += $p*[decimal]$row.$metric
            $weight += $p
        }
        if ($weight -ne .99d) { throw 'Probability of scheduled outcomes should be 0.99.' }
        if ($period -eq 1) {
            $rebased = $street.FY27[$measure]-$partial27*$street.Q1FY27[$measure]+$partial28*$street.Q1FY28[$measure]
        } else {
            $rebased = $street.FY28[$measure]-$partial28*$street.Q1FY28[$measure]+$partial29*$street.FY29[$measure]
        }
        $amounts[$metric] = @{ Street=$rebased; Weighted=$weighted; Conditional=$weighted/$weight; A=[decimal]$a.$metric }
    }
    $delta = $amounts.NetIncome.Street-$amounts.NetIncome.A
    $scale = ($amounts.Revenue.Street-$amounts.Revenue.A)*$amounts.NetIncome.A/$amounts.Revenue.A
    foreach ($series in 'Street','Weighted','Conditional','A') {
        $income = $amounts.NetIncome[$series]
        [pscustomobject]@{
            Period=$period; Series=$series; Revenue=$amounts.Revenue[$series]; NetIncome=$income; EPS=$income/$shares
            Gap=$delta; Scale=$scale; BasisAndMargin=$delta-$scale
        }
    }
}

[decimal]$sumP = 0
[decimal]$sumValue = 0
[decimal]$sumOriginal = 0
[decimal]$sumGuide = 0
$jsonLines = @()
$known = @('name','probability','fair_value')
$culture = [Globalization.CultureInfo]::InvariantCulture
foreach ($row in $v) {
    $p = [decimal]$row.Probability
    $cent = [math]::Round([decimal]$row.Corrected,2)
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name) -or
        [string]::IsNullOrWhiteSpace($row.Corrected) -or $p -lt 0d -or
        ($p -ge .10d -and $p % .05d -ne 0d) -or $p % .01d -ne 0d) {
        throw "Invalid outcome $($row.Id)."
    }
    $sumP += $p
    $sumValue += $p*$cent
    $sumOriginal += $p*[decimal]$row.Published
    $sumGuide += $p*[math]::Round([decimal]$row.Guide,2)
    $escapedName = ConvertTo-Json -InputObject $row.Name -Compress
    $jsonLines += '  {"name": '+$escapedName+', "probability": '+$p.ToString('0.00',$culture)+', "fair_value": '+$cent.ToString('0.00',$culture)+'}'
}
$nl = [Environment]::NewLine
$json = '['+$nl+($jsonLines -join (','+$nl))+$nl+']'
$validated = (ConvertFrom-Json -InputObject $json)
if ([math]::Abs($sumP-1d) -gt .000000001d -or $validated.Count -ne $v.Count -or
    (@($v.Id | Sort-Object -Unique)).Count -ne $v.Count -or $f.Count -ne 70) { throw 'Final outcome, schedule or probability count failed.' }
[decimal]$jsonTotal = 0
for ($i=0; $i -lt $validated.Count; $i++) {
    $item = $validated[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne ($known -join ',') -or
        $item.name -cne $v[$i].Name -or [decimal]$item.probability -ne [decimal]$v[$i].Probability -or
        [decimal]$item.fair_value -ne [math]::Round([decimal]$v[$i].Corrected,2)) { throw 'Final JSON equality failed.' }
    $jsonTotal += [decimal]$item.probability*[decimal]$item.fair_value
}
if ($jsonTotal -ne $sumValue) { throw 'Weighted value from final JSON failed.' }

$output = [Collections.Generic.List[string]]::new()
$output.Add('| ID | P | Revenue | EBIT | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Borrowing | Owner cash | PV | Operating capital | Debt | Operating equity |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $f) {
    $columns = 'Revenue','EBIT','Interest','Tax','NetIncome','DandA','Capex','WCI','OtherInvestment','NetBorrow','Owner','PV','InvestedCapital','Debt','Equity'
    $figures = foreach ($column in $columns) { ([decimal]$row.$column).ToString('0.00',$culture) }
    $output.Add('| '+(@($row.Id,$row.Year)+$figures -join ' | ')+' |')
}
$output.Add('')
$output.Add('| ID | P11 sales | NOPAT | R | Net reinvestment | Borrowing | Owner cash | TV | PV, TV | PV, annual cash |')
$output.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $t) {
    $columns = 'Revenue','NOPAT','R','NetInvestment','NetBorrow','Owner','TerminalValue','PVTerminal','PVAnnual'
    $figures = foreach ($column in $columns) {
        $format = '0.00'
        if ($column -eq 'R') { $format='0.00%' }
        ([decimal]$row.$column).ToString($format,$culture)
    }
    $output.Add('| '+(@($row.Id)+$figures -join ' | ')+' |')
}

$outcomes = [Collections.Generic.List[string]]::new()
$outcomes.Add('| ID | Name | Probability | Per-share value |')
$outcomes.Add('|---|---|---:|---:|')
foreach ($row in $v) {
    $outcomes.Add(('| {0} | {1} | {2:0.00} | {3:0.00} |' -f $row.Id,$row.Name,[decimal]$row.Probability,[decimal]$row.Corrected))
}
$outcomes.Add('')
$outcomes.Add(('Weighted fair value **${0:0.00}**' -f $sumValue))
$outcomes.Add('')
$outcomes.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$outcomes.Add('|---|---|---|---|')
foreach ($stage in @(@('F1','Published','Guide'),@('F2','Guide','Corrected'))) {
    $prior = $stage[1]
    $after = $stage[2]
    foreach ($row in $v) {
        $from = [math]::Round([decimal]$row.$prior,2)
        $to = [math]::Round([decimal]$row.$after,2)
        $p = [decimal]$row.Probability
        if ($from -ne $to) { $outcomes.Add(('| {0} | {1} | {2:0.00} -> {2:0.00} | {3:0.00} -> {4:0.00} |' -f $stage[0],$row.Id,$p,$from,$to)) }
    }
}
$outcomes.Add('')
$outcomes.Add('```json')
$outcomes.Add($json)
$outcomes.Add('```')

$diagnostic | Format-Table Period,Series,@{L='Revenue';E={'{0:F3}' -f $_.Revenue}},@{L='NI';E={'{0:F3}' -f $_.NetIncome}},@{L='EPS';E={'{0:F3}' -f $_.EPS}},@{L='Gap';E={'{0:F3}' -f $_.Gap}},@{L='Scale';E={'{0:F3}' -f $_.Scale}},@{L='Basis+margin';E={'{0:F3}' -f $_.BasisAndMargin}}
foreach ($row in $s) {
    '| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} |' -f $row.Id,[decimal]$row.Minus100,[decimal]$row.Plus100,[decimal]$row.NoBorrow,[decimal]$row.Prefade
}
'Cent-weighted steps {0:F4} / {1:F4} / {2:F4}. Changes {3:F4} / {4:F4}.' -f $sumOriginal,$sumGuide,$sumValue,($sumGuide-$sumOriginal),($sumValue-$sumGuide)
$outcomes
if ($Export) {
    $diagnostic | Export-Csv -LiteralPath (Join-Path $sourceFolder '03-refute-consensus.csv') -NoTypeInformation
    $output | Set-Content -LiteralPath (Join-Path $sourceFolder '03-refute-corrected-schedules.md') -Encoding UTF8
    $outcomes | Set-Content -LiteralPath (Join-Path $sourceFolder '03-refute-final-tables.md') -Encoding UTF8
}


