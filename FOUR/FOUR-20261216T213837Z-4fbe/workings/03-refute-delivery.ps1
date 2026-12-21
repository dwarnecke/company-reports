[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$rows = Import-Csv -LiteralPath (Join-Path $root '03-refute-corrected-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $root '03-refute-values-final.csv')
$log = Import-Csv -LiteralPath (Join-Path $root '03-refute-change-log.csv')
$consensus = Import-Csv -LiteralPath (Join-Path $root '03-refute-consensus.csv')
$gaps = Import-Csv -LiteralPath (Join-Path $root '03-refute-consensus-gaps.csv')
$markdown = [System.Collections.Generic.List[string]]::new()
$json = [System.Collections.Generic.List[string]]::new()
$culture = [System.Globalization.CultureInfo]::InvariantCulture

function Write-MarkdownTable {
    param($Data,[string[]]$Fields,[string[]]$Textual=@(),[string[]]$TwoDecimals=@())
    $markdown.Add('| '+($Fields -join ' | ')+' |')
    $markdown.Add('| '+((1..$Fields.Count | ForEach-Object { '---' }) -join ' | ')+' |')
    foreach ($record in $Data) {
        $parts = foreach ($field in $Fields) {
            $cell = $record.$field
            if ([string]::IsNullOrEmpty($cell)) { '-'; continue }
            if ($field -in $Textual) { $cell; continue }
            $format = 'F0'
            if ($field -in $TwoDecimals) { $format = 'F2' }
            ([decimal]$cell).ToString($format,$culture)
        }
        $markdown.Add('| '+($parts -join ' | ')+' |')
    }
    $markdown.Add('')
}

$markdown.Add('# Refute model tables')
$markdown.Add('')
$markdown.Add('Amounts are USD millions except per-share amounts. Period 1 ends December 16, 2027.')
$markdown.Add('')
foreach ($id in 'A','B','C','D') {
    $markdown.Add("## $id")
    $markdown.Add('')
    $slice = $rows | Where-Object ID -eq $id
    Write-MarkdownTable $slice @('Period','Gross','EconomicRevenue','EBIT','Interest','CashTax','BookCommon','ClaimAdjustedCommon',
        'DandA','Capex','WCChange','Other','NewDebt','OwnerCash','PV','Assets','OperLiab','Claims','DebtClosing','Equity')
}
$markdown.Add('## Value and terminal year')
$markdown.Add('')
Write-MarkdownTable $values @('ID','Name','Probability','Value','Unfloored','TerminalNOPAT','TerminalCommon','TerminalInvestment',
    'TerminalBorrowing','TerminalOwner','TerminalValue','PVExplicit','PVTerminal','PVClaims','EquityValue','Recovery',
    'EventUnflooredPerShare','RecoveryPeriod') @('ID','Name') @('Probability','Value','Unfloored','EventUnflooredPerShare')
$markdown.Add('## Consensus')
$markdown.Add('')
Write-MarkdownTable $consensus @('Period','Series','Gross','CommonNI','EPS') @('Period','Series') @('Gross','CommonNI','EPS')
$markdown.Add('## Gaps')
$markdown.Add('')
Write-MarkdownTable $gaps @('Period','NetIncomeGap','Basis','Scale','Margin','BasisPlusMargin') @('Period','Basis','Margin') @('NetIncomeGap','Scale','BasisPlusMargin')
$markdown.Add('## Sensitivities')
$markdown.Add('')
Write-MarkdownTable $log @('ID','Minus','Plus','NoBorrow','PreFade') @('ID') @('Minus','Plus','NoBorrow','PreFade')
$markdown.Add('## Outcomes')
$markdown.Add('')
Write-MarkdownTable $values @('ID','Name','Probability','Value') @('ID','Name') @('Probability','Value')
$markdown.Add('## Change log')
$markdown.Add('')
Write-MarkdownTable $log @('ID','Probability','Prior','AfterF1','AfterF2','AfterF3','AfterF4','AfterF5','AfterF6','AfterF7') @('ID') @('Probability','Prior','AfterF1','AfterF2','AfterF3','AfterF4','AfterF5','AfterF6','AfterF7')
$markdown | Set-Content -LiteralPath (Join-Path $root '03-refute-tables.md') -Encoding UTF8

$json.Add('[')
for ($i = 0; $i -lt $values.Count; $i++) {
    $entry = $values[$i]
    $nameToken = $entry.Name | ConvertTo-Json -Compress
    $pToken = ([decimal]$entry.Probability).ToString('F2',$culture)
    $valueToken = ([decimal]$entry.Value).ToString('F2',$culture)
    $line = '  {"name": '+$nameToken+', "probability": '+$pToken+', "fair_value": '+$valueToken+'}'
    if ($i -lt $values.Count-1) { $line += ',' }
    $json.Add($line)
}
$json.Add(']')
$jsonText = $json -join [Environment]::NewLine
$parsed = ConvertFrom-Json -InputObject $jsonText
$sum = [decimal]0
$weight = [decimal]0
if ($parsed.Count -ne $values.Count) { throw 'Decoded count mismatch' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $result = $parsed[$i]
    $data = $values[$i]
    if (($result.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Incorrect decoded shape' }
    $p = [decimal]$result.probability
    $v = [decimal]$result.fair_value
    if ($result.name -cne $data.Name -or $p -ne [decimal]$data.Probability -or
        $v -ne [math]::Round([decimal]$data.Value,2)) { throw 'Decoded value mismatch' }
    $sum += $p
    $weight += $p*$v
}
if ([math]::Abs($sum-1) -gt [decimal]0.000000001) { throw 'Decoded probabilities do not sum to one' }
$jsonText | Set-Content -LiteralPath (Join-Path $root '03-refute-validated-outcomes.json') -Encoding UTF8
Write-Output ('Checked {0} JSON rows, probability {1}, weighted {2}, to cents {3:F2}' -f $parsed.Count,$sum,$weight,$weight)
Write-Output $jsonText

