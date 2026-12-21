$ErrorActionPreference = 'Stop'
$baseFile = Join-Path $PSScriptRoot '..\01-research.md'
$source = Get-Content -LiteralPath $baseFile -Raw -Encoding UTF8
$rows = [System.Collections.Generic.List[string]]::new()
$rows.Add('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |')
$rows.Add('|---|---:|---:|---:|---:|')
$names = @{
    'GAAP operating margin (D)' = 'GAAP operating margin'
    'Working-capital investment (D)' = 'Working-capital investment'
    'SBC expense in costs and expenses' = 'Share-based compensation expense'
    'Purchased intangible amortization, included in D&A' = 'Purchased intangible amortization, included above'
    'Implied capitalized software additions and other balance movements (D)' = 'Implied capitalized software additions and other movements'
    'Operating cash flow less capex (D)' = 'Operating cash flow less capital expenditure'
    'Above less equity SBC cash-flow addback, before acquisitions (D)' = 'Operating cash flow less capital expenditure and equity compensation, before acquisitions'
    'Capex, including purchases of other assets' = 'Capital expenditure, including purchases of other assets'
}
function Format-FinancialCell([string]$cell) {
    if($cell -eq 'Undisclosed'){return $cell}
    if($cell.EndsWith('%')){return ([decimal]$cell.TrimEnd('%')).ToString('0.0')+'%'}
    $parentheses = $cell.StartsWith('(')
    $number = [decimal]$cell.Trim('(',')').Replace(',','')
    $result = $number.ToString('N1',[cultureinfo]::InvariantCulture)
    if($parentheses){return '('+$result+')'}
    return $result
}
$financials = (($source -split '(?m)^### Financials\s*$',2)[1] -split '(?m)^### Segments\s*$',2)[0]
$data=[regex]::Matches($financials,'(?m)^\| ([^|]+) \| ([^|]+) \| ([^|]+) \| ([^|]+) \| ([^|]+) \|\r?$')
foreach($record in $data) {
    $line=$record.Groups[1].Value.Trim()
    if($line -eq 'Line'){continue}
    if($names.ContainsKey($line)){$line=$names[$line]}
    $cells=for($i=2;$i -lt 6;$i++){Format-FinancialCell ($record.Groups[$i].Value.Trim())}
    $rows.Add('| '+$line+' | '+($cells -join ' | ')+' |')
}
if($rows.Count -ne 22){throw "Expected 20 historical financial lines, received $($rows.Count-2)."}
$rows|Set-Content -LiteralPath (Join-Path $PSScriptRoot '14-report-financials.md') -Encoding UTF8
$rows
