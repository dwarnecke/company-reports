$ErrorActionPreference = 'Stop'
# EBIT, total book equity, gross debt, cash and short-term investments, USD bn.
# Intel FY2019 Form 10-K and AMD FY2021 Form 10-K, income statements and balance sheets.
$benchmarkRows = [ordered]@{
    'Intel FY2019' = @(22.035,77.504,29.001,5.276)
    'AMD FY2021' = @(3.648,7.497,.313,3.608)
}
$comparisonTax = [decimal]0.225
$knownNOPAT = [decimal]20 * (1 - [decimal]0.25)
if (($knownNOPAT / [decimal]100) -ne [decimal]0.15) { throw 'Known ROIC example failed.' }
foreach ($entry in $benchmarkRows.GetEnumerator()) {
    [decimal[]]$row = $entry.Value
    $investedCapital = $row[1] + $row[2] - $row[3]
    '{0} | closing book invested capital {1:F3} | normalized return {2:P2}' -f $entry.Key,$investedCapital,($row[0]*(1-$comparisonTax)/$investedCapital)
}
