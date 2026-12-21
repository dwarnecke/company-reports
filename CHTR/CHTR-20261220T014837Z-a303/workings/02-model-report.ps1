param([switch]$Save)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-dcf.ps1') -SaveSchedules

function Format-ModelRow($Values) {
    '| ' + (($Values | ForEach-Object {
        if ($_ -is [string]) { $_ } else { '{0:F2}' -f $_ }
    }) -join ' | ') + ' |'
}

$tables = [System.Collections.Generic.List[string]]::new()
foreach ($id in $valuation.Keys) {
    $value = $valuation[$id]
    $result = $summary | Where-Object ID -eq $id
    $tables.Add(('## {0}. {1}' -f $id, $result.Name))
    $tables.Add('')
    $tables.Add('| P | Sales | EBIT | Interest | Book / cash tax | Common NI | Capex / D&A | WC / other investment | Net investment | Net borrowing | Owner CF | PV |')
    $tables.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($year in $value.Rows) {
        $tables.Add((Format-ModelRow @(
            [string]$year.P,$year.Sales,$year.EBIT,$year.Interest,
            ('{0:F2} / {1:F2}' -f $year.BookTax,$year.CashTax),$year.NI,
            ('{0:F2} / {1:F2}' -f $year.Capex,$year.DA),('{0:F2} / {1:F2}' -f $year.WC,$year.OtherRe),
            $year.Invest,$year.Borrow,$year.Flow,$year.PV
        )))
    }
    $tables.Add((Format-ModelRow @('11',$value.TS,$value.TE,$value.TI,
        ('{0:F2} / {0:F2}' -f $value.TT),$value.TN,
        ('{0:F2} / {1:F2}' -f $value.TCap,$value.TD),('{0:F2} / {1:F2}' -f $value.Twc,$value.Tother),
        $value.TR,$value.TB,$value.TF,'in TV')))
    $tables.Add('')
    $tables.Add('| Balance at period end | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |')
    $tables.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($metric in @('Operating assets','Operating liabilities','Funded debt','Common book equity')) {
        $property = @{'Operating assets'='Assets'; 'Operating liabilities'='Liabilities'; 'Funded debt'='Debt'; 'Common book equity'='Common'}[$metric]
        $tables.Add((Format-ModelRow (@($metric)+@($value.Rows | ForEach-Object { $_.$property }))))
    }
    $tables.Add('')
}
$tables.Add('| ID/P | Legacy / Cox internet lines | Mobile / video lines | Fixed / mobile yield | Internet | Mobile | Video / voice | SMB / enterprise / Cox commercial | Ads / devices and other | SBC |')
$tables.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($id in $valuation.Keys) {
    foreach ($period in @(1,5,10)) {
        $row = $valuation[$id].Rows[$period-1]
        $p = $row.Product
        $tables.Add((Format-ModelRow @(
            "$id/$period",('{0:F2} / {1:F2}' -f $row.Legacy,$row.Cox),('{0:F2} / {1:F2}' -f $row.MobileLines,$row.VideoSubs),
            ('{0:F2} / {1:F2}' -f $row.Price,$row.MobileYield),$p.Internet,$p.Mobile,
            ('{0:F2} / {1:F2}' -f $p.Video,$p.Voice),('{0:F2} / {1:F2} / {2:F2}' -f $p.Small,$p.Enterprise,$p.Cox),
            ('{0:F2} / {1:F2}' -f $p.Ad,$p.Other),$row.Costs.SBC
        )))
    }
}
$tables.Add('')
$tables.Add('| ID | P10 growth | P10 margin | P10 / P11 capex to sales | P11 NOPAT | PV P1-10 | Terminal value at P10 | PV terminal | PV fixed coupon and option | Raw/share |')
$tables.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($id in $valuation.Keys) {
    $v = $valuation[$id]
    $last = $v.Rows[9]
    $tables.Add((Format-ModelRow @($id,(100*$last.Growth),(100*$last.Margin),
        ('{0:F2} / {1:F2}' -f (100*$last.Capex/$last.Sales),(100*$v.TCap/$v.TS)),
        $v.TNOPAT,$v.PVFlow,$v.TV,$v.PVTerm,('{0:F2} / {1:F2}' -f $v.PVPrefFix,$v.OptionDelta),$v.Raw)))
}
$tables.Add('')
if ($Save) {
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-report-tables.md') -Encoding UTF8 -Value $tables
}
$tables
