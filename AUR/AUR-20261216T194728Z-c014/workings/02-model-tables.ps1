$ErrorActionPreference = 'Stop'

function Format-Number($Number, [int]$Digits=0) {
    return [decimal]::Round([decimal]$Number,$Digits).ToString("F$Digits")
}

function Format-TableRow([string[]]$Values) {
    return '| ' + ($Values -join ' | ') + ' |'
}

$schedules = @{}
foreach ($id in @('A','B','C')) {
    $schedules[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv"))
    "### $id"
    ''
    '| P | Avg. T/D trucks | D paid miles m | T/D revenue | Gross profit | R&D/SG&A/SBC | EBIT (%) | Cash tax | Net income | D&A | Capex | WC investment | Owner cash flow | PV |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedules[$id]) {
        Format-TableRow @(
            $row.P
            "$(Format-Number $row.Owned)/$(Format-Number $row.DaaSTrucks)"
            (Format-Number $row.Dm 1)
            "$(Format-Number $row.TRev)/$(Format-Number $row.DRev)"
            (Format-Number $row.Gross)
            "$(Format-Number $row.RD)/$(Format-Number $row.GA)/$(Format-Number $row.SBC)"
            "$(Format-Number $row.EBIT) ($(Format-Number ([decimal]$row.Margin*100) 1)%)"
            (Format-Number $row.Tax)
            (Format-Number $row.NI)
            (Format-Number $row.DA)
            (Format-Number $row.Capex)
            (Format-Number $row.WCUse)
            (Format-Number $row.Owner)
            (Format-Number $row.PV)
        )
    }
    ''
}

'### Operating balance sheets'
''
'Each cell shows net property and equipment / acquired technology / current operating assets / current operating liabilities / operating equity.'
''
'| P | A | B | C |'
'|---:|---:|---:|---:|'
for ($index=0; $index -lt $schedules['A'].Count; $index++) {
    $cells = foreach ($id in @('A','B','C')) {
        $row = $schedules[$id][$index]
        $accounts = @($row.PPE,$row.IP,$row.CurrentOpAssets,$row.CurrentOpLiabs,$row.Equity)
        ($accounts | ForEach-Object { Format-Number $_ }) -join ' / '
    }
    Format-TableRow (@($index+1) + $cells)
}
