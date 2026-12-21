$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-inputs.ps1')
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv')
$changes = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-changes.csv')

# MarketScreener, Projected Income Statement, accessed Dec 20 2026, Dec 18 close.
# USD billions. Q4 2028 estimated from full fiscal year less published Q1-Q3.
$cons = @{
    Revenue=@{ FY27=23.354; FY28=25.960; Q426=5.442; Q427=6.128; Q128=6.191; Q228=6.389; Q328=6.602 }
    NetIncome=@{ FY27=1.943; FY28=2.227; Q426=0.3605; Q427=0.5098; Q128=0.502; Q228=0.529; Q328=0.513 }
}
$quarterFraction = ([datetime]'2026-12-31' - $valuationDate).Days / 92
function Get-Consensus([int]$period, $amounts) {
    if ($period -eq 1) { return $amounts.FY27 + $quarterFraction * ($amounts.Q426 - $amounts.Q427) }
    $lastQuarter = $amounts.FY28 - $amounts.Q128 - $amounts.Q228 - $amounts.Q328
    $amounts.FY28 + $quarterFraction * ($amounts.Q427 - $lastQuarter)
}
$diagnostic = foreach ($period in 1..2) {
    $revenue = Get-Consensus $period $cons.Revenue
    $netIncome = Get-Consensus $period $cons.NetIncome
    [pscustomobject]@{Period=$period; Series='Consensus, rebased'; Revenue=$revenue; NI=$netIncome; EPS=1000*$netIncome/$shares}
    $weightedRevenue, $weightedNI = 0.0, 0.0
    foreach ($case in $values) {
        # Estate is realized in P3. Use the operating stress case as A6 interim proxy for this comparison.
        $proxy = if ($case.Id -eq 'A6') {'A5'} else {$case.Id}
        $forecast = $annual | Where-Object { $_.Scenario -eq $proxy -and [int]$_.Period -eq $period }
        $weightedRevenue += [double]$forecast.Revenue * [double]$case.Probability
        $weightedNI += [double]$forecast.NetIncome * [double]$case.Probability
    }
    [pscustomobject]@{Period=$period; Series='Weighted model'; Revenue=$weightedRevenue; NI=$weightedNI; EPS=1000*$weightedNI/$shares}
    $central = $annual | Where-Object { $_.Scenario -eq 'A1' -and [int]$_.Period -eq $period }
    [pscustomobject]@{Period=$period; Series='A1'; Revenue=[double]$central.Revenue; NI=[double]$central.NetIncome; EPS=1000 * [double]$central.NetIncome/$shares}
}
$diagnostic | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8

# Transparent size-only comparison of the external DCF. Do not use this in the model.
$externalBasics = 77.87
$externalGrowth = @(394.08,606.53)
'External 5Y and 10Y after share-count rebasing: {0:F2}, {1:F2}' -f ($externalGrowth[0]*$externalBasics/$shares),($externalGrowth[1]*$externalBasics/$shares)
$firstCentral = $annual | Where-Object { $_.Scenario -eq 'A1' -and $_.Period -eq '1' }
$q4DayShare = 12/92.0
$fy27DayShare = 353/365.0
$q4Forecast = $q4.Advisory+$q4.Sales+$q4.Trails+$q4.ICA+$q4.DCA+$q4.Sponsor+
    $q4.IndependentFee+$q4.Service+$q4.Transactions+$q4.NetInterestOther
'A1 fiscal FY27 equivalent revenue: {0:F3}; increase above annualized Q4 rev: {1:P2}' -f `
    (([double]$firstCentral.Revenue-$q4Forecast*$q4DayShare)/$fy27DayShare),
    (([double]$firstCentral.Revenue-$q4Forecast*$q4DayShare)/$fy27DayShare/(4*$q4Forecast)-1)

$output = [System.Collections.Generic.List[string]]::new()
foreach ($case in ($values | Where-Object {$_.Old -ne $_.Value})) {
    $output.Add('')
    $output.Add(('### {0} {1}' -f $case.Id,$case.Name))
    $output.Add('')
    $output.Add('| P | Revenue | EBIT | Net income | Capex | D&A | Delta WC | Other investment | Net borrowing | Owner cash | End debt | End equity |')
    $output.Add('|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
    $lines = $annual | Where-Object Scenario -eq $case.Id
    foreach ($line in $lines) {
        $da = [double]$line.Depreciation + [double]$line.IntangibleAmortization
        $other = [double]$line.LoansOriginated - [double]$line.LoanAmortization + [double]$line.Acquisitions
        $output.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f
            $line.Period,[double]$line.Revenue,[double]$line.EBIT,[double]$line.NetIncome,[double]$line.Capex,$da,
            [double]$line.WorkingInvestment,$other,[double]$line.NetBorrowing,[double]$line.FCFE,[double]$line.Debt,[double]$line.Equity))
    }
    $first = $lines[0]; $second = $lines[1]
    'P1 {0}: revenue {1:F3} net income {2:F3} core {3:F3} P1 AUA {4:F3}, P2 AUA movement {5:P2}, sales movement {6:P2}, margins {7:P2} then {8:P2}; ICA {9:F3}, P1 bank cash {10:F3}' -f
        $case.Id,[double]$first.Revenue,[double]$first.NetIncome,[double]$first.CoreGA,[double]$first.AUA,
        ([double]$second.AUA/[double]$first.AUA-1),([double]$second.Revenue/[double]$first.Revenue-1),
        [double]$first.Margin,[double]$second.Margin,[double]$first.ICA,[double]$first.BankCash
}
$output.Add('')
$output.Add('| ID | P11 Revenue | EBIT | NOPAT | Interest | Net income | Net investment | Borrowing | Owner cash | PV P1-10 | PV terminal |')
$output.Add('|:--|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|')
foreach ($line in $terminal) {
    $output.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} |' -f
        $line.Scenario,[double]$line.Revenue,[double]$line.EBIT,[double]$line.NOPAT,[double]$line.Interest,[double]$line.NetIncome,
        [double]$line.Investment,[double]$line.Borrowed,[double]$line.FCFE,[double]$line.PVExplicit,[double]$line.PVTerminal))
}
$output.Add('')
$output.Add('| Period | Series | Revenue | Net income | EPS |')
$output.Add('|--:|:--|--:|--:|--:|')
foreach ($row in $diagnostic) {
    $output.Add(('| {0} | {1} | {2:F3} | {3:F3} | {4:F2} |' -f $row.Period,$row.Series,$row.Revenue,$row.NI,$row.EPS))
}
$output.Add('')
$output.Add('| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Peak ratios |')
$output.Add('|:--|--:|--:|--:|--:|')
foreach ($row in $values) {
    $output.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} |' -f $row.Id,[decimal]$row.Minus100,[decimal]$row.Plus100,[decimal]$row.NoBorrow,[decimal]$row.Peak))
}
$output.Add('')
$output.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$output.Add('|:--|:--|:--|:--|')
foreach ($row in $changes) {
    $output.Add(('| {0} | {1} | {2:F2} -> {2:F2} | {3:F2} -> {4:F2} |' -f
        $row.Finding,$row.Id,[decimal]$row.Probability,[decimal]$row.Before,[decimal]$row.After))
}

$output.Add('')
$output.Add('| ID | Name | Probability | Per-share value |')
$output.Add('|:--|:--|--:|--:|')
$sum = 0d
foreach ($row in $values) {
    $output.Add(('| {0} | {1} | {2:F2} | {3:F2} |' -f $row.Id,$row.Name,[decimal]$row.Probability,[decimal]$row.Value))
    $sum += [decimal]$row.Probability*[decimal]$row.Value
}
$output.Add('')
$output.Add(('**Weighted fair value (USD per share) {0:F2}**' -f $sum))

$culture = [System.Globalization.CultureInfo]::InvariantCulture
$entries = foreach ($row in $values) {
    '  {"name": "' + $row.Name + '", "probability": ' + ([decimal]$row.Probability).ToString('F2',$culture) +
        ', "fair_value": ' + ([decimal]$row.Value).ToString('F2',$culture) + '}'
}
$json = '['+[Environment]::NewLine+($entries -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$decoded = ConvertFrom-Json -InputObject $json
$prob = 0d
$jsonValue = 0d
foreach ($row in $decoded) {
    $prob += [decimal]$row.probability
    $jsonValue += [decimal]$row.probability*[decimal]$row.fair_value
    $expect = $values | Where-Object Name -eq $row.name
    if ([decimal]$expect.Value -ne [decimal]$row.fair_value) { throw "JSON scenario mismatch: $($row.name)." }
    $lastChange = $changes | Where-Object Id -eq $expect.Id | Select-Object -Last 1
    if ($lastChange -and [decimal]$lastChange.After -ne [decimal]$row.fair_value) { throw "Change log mismatch: $($row.name)." }
}
if ($prob -ne 1d -or $sum -ne $jsonValue) { throw 'Printed totals disagree.' }
$output.Add('')
$output.Add('~~~json')
$output.Add($json)
$output.Add('~~~')
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
$output

