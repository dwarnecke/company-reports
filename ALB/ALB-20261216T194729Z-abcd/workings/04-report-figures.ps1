$ErrorActionPreference = 'Stop'
$Outcome = @(
    @('A1','Brownfield Balance','0.45','150.77'),
    @('A2','Low-Cost Supply','0.20','61.26'),
    @('A3','Costly New Mines','0.15','294.13'),
    @('A4','Chile Restriction','0.08','139.64'),
    @('A5','Direct Extraction','0.05','149.69'),
    @('A6','Greenbushes Restriction','0.05','112.20'),
    @('A7','Credit Restructuring','0.02','0.00')
)
$Segment = @(
    @('Energy Storage','2710.035','3015.121','-65.941'),
    @('Specialties','1366.435','1325.983','215.767'),
    @('Ketjen','1066.263','1036.422','77.665')
)
[decimal]$TotalSegmentSales = 5142.733
[decimal]$Treasury = 0.0484
[decimal]$Premium = 0.0462
[decimal]$Rate = 0.105
[decimal]$Close = 76.77
$QuoteSession = 'December 15, 2026'
$QuoteSource = 'https://chartexchange.com/symbol/nyse-alb/historical'
if (([decimal]0.50 * [decimal]100 + [decimal]0.50 * [decimal]50) -ne 75) {
    throw 'Known weighted mean failed.'
}
function Format-ShareValue([decimal]$Amount) {
    if ($Amount -lt 5) { return ('\$' + $Amount.ToString('F2')) }
    return ('\$' + $Amount.ToString('F0'))
}
$Values = Import-Csv -LiteralPath 03-refute-values.csv
$Sensitivity = Import-Csv -LiteralPath 03-refute-sensitivities.csv
$Annual = Import-Csv -LiteralPath 03-refute-annual.csv
[decimal]$Weighted = 0
[decimal]$Probability = 0
$ValueRows = foreach ($Item in $Outcome) {
    $Recorded = $Values.Where({$_.ID -eq $Item[0]})[0]
    if ($Recorded.Name -ne $Item[1] -or [decimal]$Recorded.Weight -ne [decimal]$Item[2] -or
        [decimal]::Round([decimal]$Recorded.Value,2) -ne [decimal]$Item[3]) { throw 'Final outcome mismatch.' }
    $Weighted += [decimal]$Item[2] * [decimal]$Item[3]
    $Probability += [decimal]$Item[2]
    "| $($Item[1]) | $(([decimal]$Item[2]).ToString('P0')) | $(Format-ShareValue $Item[3]) |"
}
if ($Probability -ne 1) { throw 'Probabilities do not sum to one.' }
$SegmentRows = foreach ($Item in $Segment) {
    [decimal]$Sales = $Item[1]
    [decimal]$Prior = $Item[2]
    [decimal]$Profit = $Item[3]
    "| $($Item[0]) | $(($Sales / $TotalSegmentSales).ToString('P1')) | $(($Sales / $Prior - 1).ToString('P1')) | $($Profit.ToString('F1')) | $(($Profit / $Sales).ToString('P1')) |"
}
$RiskRows = foreach ($Item in $Outcome) {
    $Row = $Sensitivity.Where({$_.ID -eq $Item[0]})[0]
    "| $($Item[1]) | $(Format-ShareValue $Row.Minus) | $(Format-ShareValue $Row.Plus) | $(Format-ShareValue $Row.NoBorrow) | $(Format-ShareValue $Row.PreFade) |"
}
$Lines = @(
    "Exact weighted value from final outcome table: $Weighted"
    "Displayed weighted value: $(Format-ShareValue $Weighted)"
    "Discount rate: $(($Treasury + $Premium).ToString('P2'))"
    "Market rate: $($Rate.ToString('P1'))"
    "Quote: $(Format-ShareValue $Close) ($QuoteSession, $QuoteSource)"
    ''
    '| Outcome | Probability | Value |'
    '|---|---:|---:|'
) + $ValueRows + @(
    ''
    '| Segment | Revenue share | Growth | Operating income (USD millions) | Margin |'
    '|---|---:|---:|---:|---:|'
) + $SegmentRows + @(
    ''
    '| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |'
    '|---|---:|---:|---:|---:|'
) + $RiskRows
$Lines | Set-Content -LiteralPath 04-report-tables.md -Encoding UTF8
$Lines

