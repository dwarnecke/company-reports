$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-dcf.ps1')

$culture=[Globalization.CultureInfo]::InvariantCulture
function Number([double]$Value,[string]$Pattern='0') { $Value.ToString($Pattern,$culture) }
function Bundle([double[]]$Values) { ($Values | ForEach-Object { Number $_ }) -join '/' }

$markdown=[System.Collections.Generic.List[string]]::new()
$annual=[System.Collections.Generic.List[object]]::new()
$valuationRows=[System.Collections.Generic.List[string]]::new()
$valuationRows.Add('| ID | Terminal EBIT | NOPAT | Interest | Tax | NI to common | Net investment | Funding share | New debt | Owner cash | Terminal value | PV cash | PV terminal | Preferred deduction | Value |')
$valuationRows.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')

foreach ($case in $cases.Values) {
    if ($case.ID -eq 'D') { continue }
    $markdown.Add("### $($case.ID) $($case.Name)")
    $markdown.Add('')
    $markdown.Add('| P | EX / native / resale / AI / other | Revenue | COGS / R&D / S&M / G&A | EBIT % | SBC | Interest / cash tax | Common NI | Capex / D&A / WC change / other investment | Net debt raised / owner cash | Operating assets / operating liabilities / debt / equity |')
    $markdown.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $case.Rows) {
        $ex=$row.Products[0]+$row.Products[1]
        $fields=@(
            $row.Year
            (Bundle @($ex,$row.Products[2],$row.Products[3],$row.Products[4],$row.Products[5]))
            (Number $row.Revenue)
            (Bundle @($row.COGS,$row.Research,$row.SalesMarketing,$row.General))
            (Number ($row.Margin*100) '0.0')
            (Number $row.SBC)
            (Bundle @($row.Interest,$row.CashTax))
            (Number $row.CommonIncome)
            (Bundle @($row.Capex,$row.DAndA,$row.WCInvestment,$row.OtherInvestment))
            (Bundle @($row.NetBorrowing,$row.Cash))
            (Bundle @($row.OpAssets,$row.OpLiabilities,$row.Debt,$row.OpEquity))
        )
        $markdown.Add('| '+($fields -join ' | ')+' |')
        $amounts=[ordered]@{ ID=$case.ID; Period=$row.Year; End=$row.EndDate.ToString('yyyy-MM-dd') }
        foreach ($property in $row.PSObject.Properties) {
            if ($property.Value -is [double]) { $amounts[$property.Name]=$property.Value }
        }
        $labels=@('Direct','Partner','Native','Resold','AI','Other')
        for ($i=0; $i -lt $labels.Count; $i++) {
            $amounts["Revenue$($labels[$i])"]=$row.Products[$i]
            if ($i -lt 5) {
                $amounts["CalendarUnits$($labels[$i])"]=$row.CalendarUnits[$i]
                $amounts["CalendarPrice$($labels[$i])"]=$row.CalendarPrice[$i]
            }
        }
        foreach ($key in ($row.Sheet.Keys | Sort-Object)) { $amounts["BS$key"]=$row.Sheet[$key] }
        $annual.Add([pscustomobject]$amounts)
    }
    $markdown.Add('')
    $term=$case.Value
    $valFields=@(
        $case.ID
        (Number $term.TerminalEBIT)
        (Number $term.TerminalNOPAT)
        (Number $term.TerminalInterest '0.0')
        (Number $term.TerminalTax)
        (Number $term.TerminalIncome)
        (Number $term.TerminalInvest)
        (Number $term.TerminalFundingShare '0.0%')
        (Number $term.TerminalBorrow '0.0')
        (Number $term.TerminalCash)
        (Number $term.TerminalValue)
        (Number $term.PVCash)
        (Number $term.PVTerminal)
        (Number $term.ContingentPreferred '0.0')
        (Number $term.PerShare '0.00')
    )
    $valuationRows.Add('| '+($valFields -join ' | ')+' |')
}

$outcomes=[System.Collections.Generic.List[string]]::new()
$outcomes.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |')
$outcomes.Add('|---|---:|---:|---:|---:|')
foreach ($case in $cases.Values) {
    $outcomes.Add(('| {0} | {1:0.00} | {2:0.00} | {3:0.00} | {4:0.00} |' -f $case.ID,$case.Minus,$case.Plus,$case.NoNew,$case.PeakValue))
}
$outcomes.Add('')
$outcomes.Add('| ID | Name | Probability | Per-share value |')
$outcomes.Add('|---|---|---:|---:|')
foreach ($case in $cases.Values) {
    $outcomes.Add(('| {0} | {1} | {2:0.00} | {3:0.00} |' -f $case.ID,$case.Name,$case.Probability,$case.Value.PerShare))
}
$outcomes.Add(('| | **Probability-weighted** | **1.00** | **{0:0.00}** |' -f $weighted))

$checks=[System.Collections.Generic.List[string]]::new()
$checks.Add('| ID | P5 gap | P10 gap | P10 growth | Peak P | P1 net investment | P10 net investment | Unrestricted implied terminal debt | Unrestricted terminal L comparator |')
$checks.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($case in $cases.Values) {
    if ($case.ID -eq 'D') { continue }
    $rows=$case.Rows
    $gap5=$rows[4].Revenue/$paths[$case.ID].Research5-1
    $gap10=$rows[9].Revenue/$paths[$case.ID].Research10-1
    if ([math]::Max([math]::Abs($gap5),[math]::Abs($gap10)) -gt 0.25) { throw "Size exceeds research tolerance for $($case.ID)." }
    if ([math]::Abs($rows[9].Growth-$g) -gt 0.02001) { throw "Terminal growth transition exceeds two points for $($case.ID)." }
    $checks.Add(('| {0} | {1:0.0%} | {2:0.0%} | {3:0.00%} | {4} | {5:0.0} | {6:0.0} | {7:0.0} | {8:0.00} |' -f $case.ID,$gap5,$gap10,$rows[9].Growth,$case.Peak,$rows[0].NetInvestment,$rows[9].NetInvestment,$case.Value.FixedLImpliedOpeningDebt,$case.FixedLValue))
}

$utf8=[Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllLines((Join-Path $PSScriptRoot '02-model-annual-tables.md'),$markdown,$utf8)
[IO.File]::WriteAllLines((Join-Path $PSScriptRoot '02-model-valuation-tables.md'),($valuationRows.ToArray()+@('')+$checks.ToArray()+@('')+$outcomes.ToArray()),$utf8)
$annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation -Encoding UTF8
$markdown
$valuationRows
$checks
$outcomes
