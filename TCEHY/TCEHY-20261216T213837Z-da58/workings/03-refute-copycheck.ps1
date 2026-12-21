$ErrorActionPreference = 'Stop'
$corrected = Get-Content -Raw -LiteralPath '03-refute-audit.json' | ConvertFrom-Json
$previous = Get-Content -LiteralPath '../02-model.md' -Encoding UTF8
$culture = [cultureinfo]::InvariantCulture
$out = [System.Collections.Generic.List[string]]::new()
$id = 'A'
$inside = $false
$compared = 0
foreach ($line in $previous) {
    if ($line -eq '### Annual schedules') { $inside=$true; continue }
    if ($line -eq '### Size and valuation reconciliation') { break }
    if (-not $inside) { continue }
    if ($line -match '^#### ([A-I]) ') { $id=$Matches[1] }
    if ($line -notmatch '^\| (\d+) \|.* / .*\|$') { continue }
    $fields = @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim().Replace([char]0x2212,[char]45) })
    if ($fields.Count -ne 8) { continue }
    $p = [int]$fields[0]
    $outcome = $corrected | Where-Object ID -eq $id
    $row = $outcome.OldBase.Rows[$p-1]
    $expect = @($row.Products.PSObject.Properties.Value) + @($row.Sales,(100*[decimal]$row.Margin),$row.NI,
        $row.DA,$row.Capex,$row.WC,$row.Other,$row.NewDebt,$row.FCFE,$row.Physical,$row.Intangible,$row.Ordinary,$row.Advances,
        $row.Capital,$row.Debt,$row.OpEquity)
    $reported = @($fields[1] -split ' / ') + @($fields[2],$fields[3],$fields[4]) + @($fields[5] -split ' / ') + @($fields[6]) + @($fields[7] -split ' / ')
    $labels = @('DG','IG','Social','Ads','FinTech','Cloud','Merchant','AI','Other','Sales','Margin','Income','D&A','Capex','WC','Other investment',
        'New debt','FCFE','Physical','Intangibles','Ordinary WC','Prepaid','Capital','Debt','Equity')
    for ($j=0;$j -lt $labels.Count;$j++) {
        $actual = [decimal]::Parse($reported[$j],$culture)
        $wanted = [math]::Round([decimal]$expect[$j],2,[MidpointRounding]::AwayFromZero)
        if ([math]::Abs($actual-$wanted) -gt [decimal]0.001) {
            $out.Add("$id P$p $($labels[$j]) printed $actual vs $wanted")
        }
        $compared++
    }
}
$out.Add("Checked $compared printed numeric fields against the independent original-series calculation.")
$out | Set-Content -LiteralPath '03-refute-copycheck.md' -Encoding UTF8
$out
