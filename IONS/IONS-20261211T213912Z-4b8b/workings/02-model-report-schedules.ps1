$ErrorActionPreference = 'Stop'
$report = & (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Details
$yearNames = [ordered]@{ A='Broad Coverage'; B='Restricted Coverage'; C='Rival Preference'; D='Angelman Breakthrough'; E='Early Generic Entry'; G='Tau Drug Launch' }

function Join-Millions([decimal[]]$Values) {
    $rounded = foreach ($value in $Values) { '{0:0}' -f $value }
    return $rounded -join '/'
}

foreach ($x in $report.Results) {
    if ($x.Id -eq 'F') { continue }
    '### {0}. {1}' -f $x.Id,$yearNames[$x.Id]
    ''
    '| P | T/D/N/R/L | Rev. | COGS/R&D/SG&A/SBC | EBIT % | Sold/interest/tax | NI | D&A/capex/dWC/other | Borrow | FCFE/PV | A/OL/D/E |'
    '|---:|---|---:|---|---:|---|---:|---|---:|---|---|'
    foreach ($row in $x.Rows) {
        $neuro = $row.Zan + $row.Angel
        $royalties = $row.Spin + $row.Wain + $row.Hib + $row.Tau + $row.OtherRoyalty
        $remaining = $row.Supply + $row.License + $row.Reimb
        $liability = $row.OpLiabs + $row.Deferred + $row.LeaseLiabs
        '| {0} | {1} | {2:0} | {3} | {4:P1} | {5} | {6:0} | {7} | {8:0} | {9} | {10} |' -f $row.Period,(Join-Millions @($row.Lipid,$row.Dawn,$neuro,$royalties,$remaining)),$row.Revenue,(Join-Millions @($row.Cogs,$row.RD,$row.SGA,$row.SBC)),$row.Margin,(Join-Millions @($row.SaleRoyalty,$row.Interest,$row.Tax)),$row.NI,(Join-Millions @($row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvest)),$row.NewDebt,(Join-Millions @($row.OCF,$row.PV)),(Join-Millions @($row.Assets,$liability,$row.Debt,$row.CommonBook))
    }
    ''
}
'| ID | P11 sales | EBIT | NOPAT | NI | Net investment | Net debt | FCFE | Terminal value | PV terminal | PV years 1-10 | PV tax tail | Equity | Raw/share |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($x in $report.Results) {
    if ($x.Id -eq 'F') { continue }
    '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N4} |' -f $x.Id,$x.TermRevenue,$x.TermEbit,$x.NOPAT,$x.TermNI,$x.TermInvest,$x.TermBorrow,$x.TermOCF,$x.TerminalValue,$x.PVTerm,$x.PV10,$x.TaxTailPV,$x.EquityValue,$x.Unfloored
}
