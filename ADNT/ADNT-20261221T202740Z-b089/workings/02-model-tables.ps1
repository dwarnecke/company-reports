$ErrorActionPreference = 'Stop'
$source = $PSScriptRoot
$rows = @(Import-Csv -LiteralPath (Join-Path $source '02-model-01-annual.csv'))
$terminal = @(Import-Csv -LiteralPath (Join-Path $source '02-model-03-terminal.csv'))
$values = @(Import-Csv -LiteralPath (Join-Path $source '02-model-04-values.csv'))
$sensitivities = @(Import-Csv -LiteralPath (Join-Path $source '02-model-05-sensitivities.csv'))
$recovery = Import-Csv -LiteralPath (Join-Path $source '02-model-06-recovery.csv')
$minorityCapital = 381
$referenceSizes = @{ A=@(16500,19500); B=@(18000,24000); C=@(13500,14500); D=@(14000,16500); F=@(16500,19500) }
$todayMarket = 73280
$period10Market = 99750
$g = 0.0225

function Numbers([object[]]$items, [string]$format = 'N0') {
    $pieces = foreach ($item in $items) { ([double]$item).ToString($format,[cultureinfo]::InvariantCulture) }
    $pieces -join ' / '
}

$schedules = @()
foreach ($valuation in $values | Where-Object ID -in @('A','B','C','D')) {
    $case = @($rows | Where-Object ID -eq $valuation.ID)
    $schedules += "### $($valuation.ID) $($valuation.Name)"
    $schedules += ''
    $schedules += '| P | Revenue AM / EMEA / Asia | Net sales | Materials / labour / other op. | EBIT / margin | Interest / tax / NCI | Common NI | Capex / D&A | WC change / other | Net inv. / borrowing | Owner CF / PV | Plant + intang. / WC / launch | Invested / debt / common book |'
    $schedules += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $case) {
        $cells = @(
            $row.Period
            (Numbers @($row.Americas,$row.EMEA,$row.Asia))
            (Numbers @($row.Sales))
            (Numbers @($row.Materials,$row.Labour,([double]$row.Admin+[double]$row.Corp+[double]$row.SBC+[double]$row.Restructuring)))
            ((Numbers @($row.EBIT)) + ' / ' + (Numbers @($row.Margin) 'P2'))
            (Numbers @($row.Interest,$row.Tax,$row.Minority))
            (Numbers @($row.Net))
            (Numbers @($row.Capex,$row.DA))
            (Numbers @($row.deltaWC,$row.Other))
            (Numbers @($row.Investment,$row.Borrowing))
            (Numbers @($row.Flow,$row.PV))
            (Numbers @($row.Plant,$row.WC,$row.LaunchCapital))
            (Numbers @($row.Invested,$row.Debt,$row.Equity))
        )
        $schedules += '| ' + ($cells -join ' | ') + ' |'
        if ([math]::Abs([double]$row.Invested-[double]$row.Debt-[double]$row.Equity-$minorityCapital) -gt 0.00002) { throw "Independent balance test failed for $($row.ID) $($row.Period)." }
        if ([math]::Abs([double]$row.Flow-([double]$row.Net-[double]$row.Investment+[double]$row.Borrowing)) -gt 0.00002) { throw "Owner cash roll failed for $($row.ID) $($row.Period)." }
    }
    $schedules += ''
}
$schedules += '### F Tax Shield Lost'
$schedules += ''
$schedules += '| P | U.S. shield used | Cash tax | Common NI | Owner CF |'
$schedules += '|---:|---:|---:|---:|---:|'
foreach ($row in $rows | Where-Object ID -eq 'F') {
    $a = $rows | Where-Object { $_.ID -eq 'A' -and $_.Period -eq $row.Period }
    if ($row.Debt -ne $a.Debt -or $row.Equity -ne $a.Equity -or $row.Sales -ne $a.Sales) { throw 'F balance or operations differ from A.' }
    $schedules += '| ' + (@($row.Period,(Numbers @($row.USShield) 'N1'),(Numbers @($row.Tax)),(Numbers @($row.Net)),(Numbers @($row.Flow))) -join ' | ') + ' |'
}
$schedules | Set-Content -LiteralPath (Join-Path $source '02-model-annual-schedules.md') -Encoding UTF8

$tables = @(
    '| ID | P5 vs research | P10 vs research | P10 market share | P10 growth | P10 capex / sales | P10 cycle cost |',
    '|---|---:|---:|---:|---:|---:|---:|'
)
foreach ($t in $terminal) {
    $case = @($rows | Where-Object ID -eq $t.ID)
    $size = $referenceSizes[$t.ID]
    $tables += '| ' + (@($t.ID,(Numbers @(([double]$case[4].Sales/$size[0]-1)) 'P1'),(Numbers @(([double]$case[9].Sales/$size[1]-1)) 'P1'),(Numbers @(([double]$case[9].Sales/$period10Market)) 'P1'),(Numbers @(([double]$case[9].Sales/[double]$case[8].Sales-1)) 'P2'),(Numbers @(([double]$case[9].Capex/[double]$case[9].Sales)) 'P2'),(Numbers @($case[9].CycleCost))) -join ' | ') + ' |'
    if ([math]::Abs([double]$case[9].Sales/[double]$case[8].Sales-1-$g) -gt 0.020001) { throw 'Terminal growth not converged.' }
    if ([math]::Abs([double]$case[9].Capex*(1+$g)-[double]$t.TerminalCapex) -gt 0.00002) { throw 'Terminal capex continuity failed.' }
}
$tables += ''
$tables += '| ID | P11 revenue / EBIT | P11 interest / tax / NCI | NOPAT / common NI | Capex / net investment / borrowing | Owner CF / terminal value | P1-10 PV / terminal PV / JV PV | $/share |'
$tables += '|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($t in $terminal) {
    $minority = [double]($rows | Where-Object { $_.ID -eq $t.ID -and $_.Period -eq '10' }).Minority*(1+$g)
    $tables += '| ' + (@($t.ID,(Numbers @($t.TerminalSales,$t.TerminalEBIT)),(Numbers @($t.TerminalInterest,$t.TerminalTax,$minority)),(Numbers @($t.TerminalNOPAT,$t.TerminalNet)),(Numbers @($t.TerminalCapex,$t.TerminalInvestment,$t.TerminalBorrowing)),(Numbers @($t.TerminalFlow,$t.TerminalFullValue)),(Numbers @($t.PV,$t.PVTerminal,$t.PVAffiliate)),(Numbers @($t.Value) 'N2')) -join ' | ') + ' |'
}
$tables += ''
$tables += '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |'
$tables += '|---|---:|---:|---:|---:|'
foreach ($point in $sensitivities) {
    $tables += '| ' + (@($point.ID,(Numbers @($point.RateMinus100) 'N2'),(Numbers @($point.RatePlus100) 'N2'),(Numbers @($point.NoBorrowing) 'N2'),(Numbers @($point.PeakRatios) 'N2')) -join ' | ') + ' |'
}
$tables += ''
$tables += '| ID | Name | Probability | Per-share value |'
$tables += '|---|---|---:|---:|'
foreach ($point in $values) {
    $tables += '| ' + (@($point.ID,$point.Name,(Numbers @($point.Probability) 'N2'),(Numbers @($point.Value) 'N2')) -join ' | ') + ' |'
}
$weighted = ($values | ForEach-Object { [double]$_.Probability*[double]$_.Value } | Measure-Object -Sum).Sum
$tables += '| **Total** | **Probability-weighted value** | **1.00** | **$' + (Numbers @($weighted) 'N2') + '** |'
$tables | Set-Content -LiteralPath (Join-Path $source '02-model-valuation-tables.md') -Encoding UTF8

$first = $rows | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '1' }
$p1GuidanceBasisEBITDA = [double]$first.EBIT+[double]$first.DA+[double]$first.SBC+[double]$first.Restructuring+72.5
$p1GuidanceBasisFCF = [double]$first.Flow-[double]$first.Borrowing+[double]$first.Minority+[double]$first.AffiliateCash+[double]$first.SBC
'P1 approximate comparable EBITDA {0:N2}, comparable company FCF {1:N2}; default unfloored per share at resolution {2:N2}, present {3:N2}; weighted {4:N4}' -f $p1GuidanceBasisEBITDA,$p1GuidanceBasisFCF,([double]$recovery.Unfloored/78.863047),([double]$recovery.PresentUnfloored/78.863047),$weighted
$tables
