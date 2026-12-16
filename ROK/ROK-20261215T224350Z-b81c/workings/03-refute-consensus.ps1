[CmdletBinding()]
param([switch]$WriteTables)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# MarketScreener, Projected Income Statement, observed Dec 15 2026, USD millions.
[decimal[]]$fySales = @(9567,10120,10688)
[decimal[]]$fyIncome = @(1588,1761,1934)
[decimal[]]$q1Sales = @(2180,2333)
[decimal[]]$q1Income = @(315.9,366.1)
[decimal[]]$fyEPS = @(14.42,16.07,17.61)
[decimal]$shares = [decimal]109.758673 + [decimal]0.5
[decimal]$stub = [decimal]76 / 92
# Krause Fund, published appraisal dated Nov 23, 2026. Equity as of September 30.
[decimal]$krauseEquity = 27658
[decimal]$krauseAwards = 205 + 182
[decimal]$krauseCostEquity = 0.1017
[decimal]$krauseBaseShares = 109.758673

function AnnualToDaily([decimal]$annualRate) {
    [decimal]$low = 1
    [decimal]$high = 1 + $annualRate
    for ($round=0; $round -lt 64; $round++) {
        [decimal]$center = ($low + $high) / 2
        [decimal]$annualFactor = 1
        for ($day=1; $day -le 365; $day++) { $annualFactor *= $center }
        if ($annualFactor -gt 1+$annualRate) { $high=$center } else { $low=$center }
    }
    ($low+$high)/2
}
[decimal]$krauseDaily = AnnualToDaily $krauseCostEquity
[decimal]$krauseFactor = 1
for ($day=1; $day -le 76; $day++) { $krauseFactor *= $krauseDaily }
'Krause Sept base {0:F4}, December date only {1:F4}, December and replace awards bridge with model dilution convention {2:F4}' -f
    ($krauseEquity/$krauseBaseShares), ($krauseEquity/$krauseBaseShares*$krauseFactor),
    (($krauseEquity+$krauseAwards)/$shares*$krauseFactor)

$inputs = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$caseRows=@{}
foreach ($id in @('A','B','C')) {
    $caseRows[$id] = @(Import-Csv (Join-Path $PSScriptRoot ('03-refute-schedule-'+$id+'.csv')))
}
# The vendor has FY29 annual estimates but publishes quarterly projections only through FY28.
# The P2 FY29 Q1 stub keeps FY28 Q1's share of the annual amount, metric by metric.
[decimal]$q129Sales = $q1Sales[1] * $fySales[2] / $fySales[1]
[decimal]$q129Income = $q1Income[1] * $fyIncome[2] / $fyIncome[1]
'FY29 Q1 proxy sales {0:F4}, profit {1:F4}' -f $q129Sales,$q129Income
'Vendor published fiscal FY27/FY28/FY29 EPS: {0:F2}, {1:F2}, {2:F2}' -f $fyEPS[0],$fyEPS[1],$fyEPS[2]
[decimal[]]$calendarSales = @(($fySales[0]+$stub*($q1Sales[1]-$q1Sales[0])),
    ($fySales[1]+$stub*($q129Sales-$q1Sales[1])))
[decimal[]]$calendarIncome = @(($fyIncome[0]+$stub*($q1Income[1]-$q1Income[0])),
    ($fyIncome[1]+$stub*($q129Income-$q1Income[1])))
$gaps = [System.Collections.Generic.List[object]]::new()
$consensus = foreach ($i in 0..1) {
    $mode = $caseRows.A[$i]
    [decimal]$weightedSales=0
    [decimal]$weightedIncome=0
    foreach ($item in $inputs) {
        if ($item.ID -eq 'D') { continue }
        [decimal]$p = $item.Prob
        $weightedSales += $p * [decimal]$caseRows[$item.ID][$i].Sales
        $weightedIncome += $p * [decimal]$caseRows[$item.ID][$i].NI
    }
    # D is valued by recovery and has no forecast P1/P2 income statement.
    [decimal]$goingProb = 1-[decimal]($inputs | Where-Object ID -EQ 'D').Prob
    $weightedSales /= $goingProb
    $weightedIncome /= $goingProb
    [decimal]$incomeGap = $calendarIncome[$i]-[decimal]$mode.NI
    [decimal]$scale = ($calendarSales[$i]-[decimal]$mode.Sales)*[decimal]$mode.NI/[decimal]$mode.Sales
    $gaps.Add([pscustomobject]@{
        Period=($i+1); Gap=$incomeGap; Basis='Not computable'; Scale=$scale
        Margin='Not computable separately'; JointResidual=($incomeGap-$scale)
    })
    [pscustomobject]@{Period=($i+1); Series='Consensus rebased'; Revenue=$calendarSales[$i]; NetIncome=$calendarIncome[$i]; EPS=$calendarIncome[$i]/$shares}
    [pscustomobject]@{Period=($i+1); Series='Probability-weighted going concerns'; Revenue=$weightedSales; NetIncome=$weightedIncome; EPS=$weightedIncome/$shares}
    [pscustomobject]@{Period=($i+1); Series='A most likely'; Revenue=[decimal]$mode.Sales; NetIncome=[decimal]$mode.NI; EPS=[decimal]$mode.NI/$shares}
}
$consensus | Format-Table -AutoSize | Out-String
$gaps | Format-Table -AutoSize | Out-String

[decimal]$weighted=0
[decimal]$pSum=0
$jsonRows=foreach ($item in $inputs) {
    [decimal]$p=$item.Prob
    [decimal]$value=[decimal]::Round([decimal]$item.Final,2)
    $weighted += $p*$value
    $pSum += $p
    $safeName = ConvertTo-Json $item.Name -Compress
    '  {"name": '+$safeName+', "probability": '+$p.ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)+
        ', "fair_value": '+$value.ToString('0.00',[Globalization.CultureInfo]::InvariantCulture)+'}'
}
$json = '['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne 4 -or [math]::Abs($pSum-1) -gt [decimal]0.000000001) { throw 'Outcome array or probability check failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $obj=$parsed[$i]
    if (($obj.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $obj.name -ne $inputs[$i].Name -or [decimal]$obj.probability -ne [decimal]$inputs[$i].Prob -or
        [decimal]$obj.fair_value -ne [decimal]::Round([decimal]$inputs[$i].Final,2)) {
        throw "Outcome object $i differs from the table."
    }
}
'Probabilities {0:F9}, weighted from printed values {1:F8}, published {2:F2}' -f $pSum,$weighted,$weighted
$json
if ($WriteTables) {
    $consensus | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation -Encoding UTF8
    $gaps | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation -Encoding UTF8
    $json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding ASCII
    $tables = foreach ($id in @('A','B','C')) {
        ''
        '### '+$id
        ''
        '| P | Devices / S&C / Lifecycle | Sales | COGS / SG&A / engineering | EBIT / NI | D&A / capex | Change in WC / deals | Net debt raised | Owner CF / PV | NWC / PP&E / goodwill and intangibles | Capital | Debt / operating equity |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $caseRows[$id]) {
            '| {0} | {1:N0} / {2:N0} / {3:N0} | {4:N0} | {5:N0} / {6:N0} / {7:N0} | {8:N0} / {9:N0} | {10:N0} / {11:N0} | {12:N0} / {13:N0} | {14:N0} | {15:N0} / {16:N0} | {17:N0} / {18:N0} / {19:N0} | {20:N0} | {21:N0} / {22:N0} |' -f
                $row.Period,([decimal]$row.Devices),([decimal]$row.Control+[decimal]$row.PaidSoftware),([decimal]$row.Projects+[decimal]$row.FieldService),
                ([decimal]$row.Sales),([decimal]$row.Cogs),([decimal]$row.Sga),([decimal]$row.Eng),([decimal]$row.Ebit),([decimal]$row.NI),
                ([decimal]$row.DA),([decimal]$row.Capex),([decimal]$row.ChangeWC),([decimal]$row.Deals),([decimal]$row.Borrow),
                ([decimal]$row.CF),([decimal]$row.PV),([decimal]$row.WC),([decimal]$row.Assets),([decimal]$row.Intangibles),
                ([decimal]$row.Capital),([decimal]$row.Debt),([decimal]$row.Equity)
        }
    }
    $tables | Set-Content (Join-Path $PSScriptRoot '03-refute-revised-schedules.md') -Encoding UTF8
}
