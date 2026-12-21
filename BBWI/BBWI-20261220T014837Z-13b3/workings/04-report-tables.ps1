$ErrorActionPreference = 'Stop'
$reportPath = Join-Path $PSScriptRoot '..\03-refute.md'
$researchPath = Join-Path $PSScriptRoot '..\01-research.md'
$fiscal2025BuybackAmount = 400
$fiscal2025ProgramShares = 15.072

function Read-MarkdownRows($lines, $headerPattern) {
    for ($i=0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match $headerPattern) {
            for($j=$i+2; $j -lt $lines.Count -and $lines[$j].StartsWith('|'); $j++) {
                ,($lines[$j].Trim('|') -split '\s*\|\s*' | ForEach-Object { $_.Trim() })
            }
            return
        }
    }
    throw "Table not found: $headerPattern"
}
function Format-Dollars([decimal]$value) {
    if ($value -lt 5) { return ('\${0:N2}' -f $value) }
    return ('\${0:N0}' -f $value)
}

$refute = Get-Content -LiteralPath $reportPath -Encoding UTF8
$research = Get-Content -LiteralPath $researchPath -Encoding UTF8
$outcomeRows = @(Read-MarkdownRows $refute '^\| ID \| Name \| Probability \| Per-share value')
$sensitivityRows = @(Read-MarkdownRows $refute '^\| ID \| Base minus 100 bp')
$financialRows = @(Read-MarkdownRows $research '^\| Line \| TTM')

$outcomeTable=@('| Outcome | Probability | Value |','|---|---:|---:|')
$sensitivityTable=@('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
foreach($i in 0..($outcomeRows.Count-1)) {
    $o=$outcomeRows[$i]
    $s=$sensitivityRows[$i]
    if ($o[0] -ne $s[0]) { throw 'Sensitivity order differs from outcome order.' }
    $prob=('{0:P0}' -f [decimal]$o[2]).Replace(' %','%')
    $outcomeTable += "| $($o[1]) | $prob | $(Format-Dollars ($o[3].TrimStart('$'))) |"
    $cells=$s[1..4] | ForEach-Object { Format-Dollars ($_.TrimStart('$')) }
    $sensitivityTable += "| $($o[1]) | $($cells -join ' | ') |"
}
$financialTable=@('| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |','|---|---:|---:|---:|---:|')
foreach($f in $financialRows) {
    $cells = $f[1..4] | ForEach-Object {
        if ($_ -match '^[\d,]+$') { '{0:N1}' -f [decimal]$_.Replace(',','') }
        else { $_ }
    }
    $financialTable += "| $($f[0]) | $($cells -join ' | ') |"
}
$segmentRows = @(Read-MarkdownRows $research '^\| Segment \| What it sells')
$latest=[decimal]$segmentRows[0][2].Replace(',','')
$prior=[decimal]$segmentRows[0][3].Replace(',','')
$gaapIncome=[decimal]([regex]::Match($segmentRows[0][4],'[\d,]+').Value.Replace(',',''))
$avgBuyback=$fiscal2025BuybackAmount/$fiscal2025ProgramShares
$calculations=@(
    ('Latest segment revenue share {0:P1}' -f ($latest/$latest))
    ('Latest segment revenue growth {0:P1}' -f ($latest/$prior-1))
    ('Latest segment operating margin {0:P1}' -f ($gaapIncome/$latest))
    ('Latest fiscal-year program buyback price {0}' -f (Format-Dollars $avgBuyback))
)

@($outcomeTable;'';$sensitivityTable;'';$financialTable) |
    Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '04-report-tables.md')
$outcomeTable
$sensitivityTable
$financialTable
$calculations
