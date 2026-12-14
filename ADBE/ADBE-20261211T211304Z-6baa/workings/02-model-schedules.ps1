$ErrorActionPreference = 'Stop'
$culture = [Globalization.CultureInfo]::InvariantCulture
$forecast = Import-Csv -LiteralPath "$PSScriptRoot/02-model-forecast.csv"
$terminal = Import-Csv -LiteralPath "$PSScriptRoot/02-model-terminal.csv"
$sensitivity = Import-Csv -LiteralPath "$PSScriptRoot/02-model-sensitivities.csv"
$screen = Import-Csv -LiteralPath "$PSScriptRoot/02-model-screen.csv"
$researchSizes = @{
    A=@([decimal]38.6,[decimal]54.5)
    B=@([decimal]46.7,[decimal]79.6)
    C=@([decimal]28.6,[decimal]33.5)
    D=@([decimal]23.6,[decimal]21.5)
}

function Decimal-Value($Value) {
    return [decimal]::Parse([string]$Value, $culture)
}

function Format-Number($Value) {
    return (Decimal-Value $Value).ToString('0.00;-0.00;0.00', $culture)
}

function Format-Vector([object[]]$Values) {
    return (($Values | ForEach-Object { Format-Number $_ }) -join '/')
}

function Format-MdRow([object[]]$Cells) {
    return '| ' + ($Cells -join ' | ') + ' |'
}

$annual = foreach ($t in $terminal) {
    $rows = @($forecast | Where-Object ID -eq $t.ID)
    if ($rows.Count -ne [int]$t.N) { throw "Missing forecast periods for $($t.ID)" }
    "### $($t.ID)"
    ''
    '| P | Revenue (Cr/Pr/CXO/other = total) | Growth % | Expenses % (delivery/R&D/S&M/G&A/amort.) | EBIT | Interest/tax/net income | D&A/capex/WC change/other/net borrowing | Owner CF | Assets/op. liabilities/debt/equity |'
    '|---:|---|---:|---|---:|---|---|---:|---|'
    foreach ($a in $rows) {
        [decimal]$balance = (Decimal-Value $a.Assets)-(Decimal-Value $a.OperatingLiabilities)-(Decimal-Value $a.Debt)-(Decimal-Value $a.OperatingEquity)
        [decimal]$cashCheck = (Decimal-Value $a.NetIncome)+(Decimal-Value $a.DA)-(Decimal-Value $a.Capex)-(Decimal-Value $a.WCInvestment)-(Decimal-Value $a.Other)+(Decimal-Value $a.Borrowing)-(Decimal-Value $a.FCFE)
        if ([math]::Abs($balance) -gt .0000001 -or [math]::Abs($cashCheck) -gt .0000001) { throw 'Annual statements fail to reconcile' }
        $sales = Decimal-Value $a.Revenue
        $costs = foreach ($name in 'COGS','RD','SalesCost','GA','OperatingAmort') {
            100*(Decimal-Value $a.$name)/$sales
        }
        Format-MdRow @(
            $a.Period
            (Format-Vector @($a.Creative,$a.Productivity,$a.CXO,$a.Residual)) + ' = ' + (Format-Number $sales)
            (Format-Number (100*(Decimal-Value $a.Growth)))
            (Format-Vector $costs)
            (Format-Number $a.EBIT)
            (Format-Vector @($a.Interest,$a.Tax,$a.NetIncome))
            (Format-Vector @($a.DA,$a.Capex,$a.WCInvestment,$a.Other,$a.Borrowing))
            (Format-Number $a.FCFE)
            (Format-Vector @($a.Assets,$a.OperatingLiabilities,$a.Debt,$a.OperatingEquity))
        )
    }
    ''
}
$annual | Set-Content -LiteralPath "$PSScriptRoot/02-model-annual.md" -Encoding UTF8

$comparison = foreach ($t in $terminal) {
    $rows = @($forecast | Where-Object ID -eq $t.ID)
    $first = $rows[0]
    $last = $rows[-1]
    $sizes = $researchSizes[$t.ID]
    $gap5 = 100*((Decimal-Value $t.Period5)/$sizes[0]-1)
    $gap10 = 100*((Decimal-Value $t.Period10)/$sizes[1]-1)
    if ([math]::Abs($gap5) -gt 25 -or [math]::Abs($gap10) -gt 25) { throw 'Size comparison needs evidence review' }
    Format-MdRow @(
        $t.ID
        (Format-Vector @($first.FiscalRevenue,$first.StubOut,$first.StubIn,$first.Revenue))
        (Format-Vector @($t.Period5,$sizes[0],$gap5))
        (Format-Vector @($t.Period10,$sizes[1],$gap10))
        (Format-Vector @($first.AIIncluded,$rows[4].AIIncluded,$rows[9].AIIncluded,$last.AIIncluded))
        (Format-Vector @($last.Investment,(100*(Decimal-Value $t.LastGrowth)),(100*(Decimal-Value $t.LastMargin))))
    )
}
$terms = foreach ($t in $terminal) {
    Format-MdRow @(
        $t.ID; $t.N
        (Format-Vector @($t.TermRevenue,$t.TermEBIT,$t.TermNOPAT,$t.TermNI))
        (Format-Vector @($t.TermInvestment,$t.TermBorrowing,$t.TermFCFE))
        (Format-Vector @($t.TermValue,$t.PVTerminal,$t.PVFlows,$t.Excess))
        (Format-Vector @($t.Raw,$t.Price))
    )
}
$tests = foreach ($s in $sensitivity) {
    Format-MdRow @($s.ID; (Format-Number $s.Minus); (Format-Number $s.Plus); (Format-Number $s.NoBorrow); (Format-Number $s.Freeze))
}
$endpoints = foreach ($s in $screen) {
    Format-MdRow @($s.Assumption; $s.Low; $s.High; (Format-Number $s.LowValue); (Format-Number $s.HighValue))
}
@(
    '## Forecast comparisons'
    ''
    '| ID | FY27/stub out/stub in/P1 sales | P5 model/research/gap % | P10 model/research/gap % | Paid AI P1/P5/P10/last | Last net investment/growth %/margin % |'
    '|---|---|---|---|---|---|'
    $comparison
    ''
    '## Terminal bridge'
    ''
    '| ID | Last P | Terminal sales/EBIT/NOPAT/NI | Terminal investment/borrowing/owner CF | TV/PV(TV)/PV(annual CF)/excess | Raw/floored per share |'
    '|---|---:|---|---|---|---|'
    $terms
    ''
    '## Sensitivities'
    ''
    '| ID | -100 bp | +100 bp | No new borrowing | Freeze pre-fade ratios |'
    '|---|---:|---:|---:|---:|'
    $tests
    ''
    '## Evidence screen'
    ''
    '| Input | Low | High | Weighted per share at low | At high |'
    '|---|---:|---:|---:|---:|'
    $endpoints
) | Set-Content -LiteralPath "$PSScriptRoot/02-model-valuation-tables.md" -Encoding UTF8

"Verified $($forecast.Count) annual operating balance sheets, $($terminal.Count) going-concern values, $($sensitivity.Count) sensitivity rows and $($screen.Count) one-at-a-time input ranges."
